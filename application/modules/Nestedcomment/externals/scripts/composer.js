
/* $Id: composer.js 9572 2011-12-27 23:41:06Z john $ */


/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Nestedcomment
 * @copyright  Copyright 2014-2015 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: composer.js 2014-11-07 00:00:00 SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */


(function() { // START NAMESPACE
    var $ = 'id' in document ? document.id : window.$;
    ComposerNestedComment = function(element,options){
        this.elements= {};
        this.plugins= {};
        this.options= {
            lang: {},
            overText: true,
            allowEmptyWithoutAttachment: false,
            allowEmptyWithAttachment: true,
            hideSubmitOnBlur: true,
            submitElement: false,
            useContentEditable: true,
            type: '',
            id: 0,
            parent_comment_id: 0,
            comment_id:0,
            taggingContent: '',
            showAsNested: 1,
            showAsLike: 1,
            showDislikeUsers: 1,
            showLikeWithoutIcon: 1,
            showLikeWithoutIconInReplies: 1,
            showLangText: 'Write a comment...',
            showSmilies: 1,
            photoLightboxComment:0,
            commentsorder: 1
        };
        this.initialize= function(element, options) {
            this.options = scriptJquery.extend(this.options,options);
            // this.setOptions(options);
            this.elements = new Hash(this.elements);
            this.plugins = new Hash(this.plugins);
           // this.editCommentInfo = new Hash(this.editCommentInfo);

            this.elements.textarea = scriptJquery( '#' + element);
            this.elements.textarea.data('Composer');

            this.attach();
            this.getTray();
            this.getMenu();

            this.pluginReady = false;

            this.getForm().on('submit', function(e) {

                e.preventDefault();
                e.stopPropagation();

                if (this.pluginReady) {
                    if (!this.options.allowEmptyWithAttachment && this.getContent() == '') {
                        
                        return;
                    }
                } else {
                    if (!this.options.allowEmptyWithoutAttachment && this.getContent() == '') {
                        e.preventDefault();
                        return;
                    }
                }
                this.saveContent();

                if(this.getForm()[0].comment_id) {
                    comment_id = this.getForm()[0].comment_id.value;
                    parent_comment_id = this.options.edit_comment_id;
                    url = en4.core.baseUrl + 'nestedcomment/comment/update';
                } else {
                    comment_id = this.options.parent_comment_id;
                    parent_comment_id = this.options.parent_comment_id;
                    url = en4.core.baseUrl + 'nestedcomment/comment/create';
                }
                
                if(this.getForm()[0].comment_id) {
                   if (this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id + '_' + comment_id).length)
                      this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id + '_' + comment_id).css( 'display', 'none' );
                } else {
                     if (this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id).length)
                       this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id).css( 'display', 'none' );
                }
                
                var divEl = scriptJquery.crtEle('div', {
                    'class': 'seaocore_replies_post_loading',
                    'id': 'seaocore_comment_image_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id,
                }).css({
                        'display': 'inline-block'
                    }).html('<img src="application/modules/Seaocore/externals/images/core/loading.gif" alt="Loading">');

                if(this.getForm()[0].comment_id) {
                   if(this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id + '_' + comment_id))
                    divEl.injectSeaoCustom(this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id + '_' + comment_id), 'after');
                } else {
                     if(this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id))
                      divEl.injectSeaoCustom(this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id), 'after');
                }

                var form_values = this.getForm().serialize();
                form_values += '&format=json';
                form_values += '&id=' + this.getForm()[0].identity.value;
                form_values += '&taggingContent=' + this.options.taggingContent;
                form_values += '&showAsNested=' + this.options.showAsNested;
                form_values += '&showAsLike=' + this.options.showAsLike;
                form_values += '&showDislikeUsers=' + this.options.showDislikeUsers;
                form_values += '&showLikeWithoutIcon=' + this.options.showLikeWithoutIcon;
                form_values += '&showLikeWithoutIconInReplies=' + this.options.showLikeWithoutIconInReplies;
                form_values += '&showSmilies=' + this.options.showSmilies;
                form_values += '&photoLightboxComment=' + photoLightboxComment;
                form_values += '&commentsorder=' + commentsorder;     
                 
                en4.core.request.send(scriptJquery.ajax({
                    method:'post',
                    url:url,
                    data: form_values,
                    dataType:'json',
                    type: this.options.type,
                    id: this.options.id,
                    success: function(e) {
                        
                        if(!en4.user.viewer.id)
                                advancedMenuUserLoginOrSignUp('login', '', '');
                            
                        if (parent_comment_id == 0)
                            return;
                        try {
                            var replyCount = scriptJquery('.seaocore_replies_options span')[0];
                            var m = replyCount.html().match(/\d+/);
                            replyCount.html( replyCount.html().replace(m[0], e.commentsCount));
                        } catch (e) {
                        }
                    },
                    error: function(error) { }
                }), {
                    'element': scriptJquery('#comments' + '_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id)
                });

            }.bind(this));

        }
        this.getMenu= function() {
            if (typeof this.elements.menu == 'undefined') {
              try {
              this.elements.menu = scriptJquery('#' + this.options.menuElement);
            } catch(err){ console.log(err); }
            if (typeof this.options.menuElement == 'undefined') {
              this.elements.menu = scriptJquery.crtEle('div', {
                'id': 'compose-menu',
                'class': 'compose-menu'
              });
              this.elements.menu.injectSeaoCustom(this.getForm(), 'after');
            }
          }
            return this.elements.menu;
        }
        this.getTray= function() {
            if (!$type(this.elements.tray)) {
                try {
                  this.elements.tray = scriptJquery(this.options.trayElement);
                } catch(err){ console.log(err); }
                
                if (!$type(this.elements.trayElement)) {
                    this.elements.tray = scriptJquery.crtEle('div', {
                        'id': 'compose-tray',
                        'class': 'compose-tray'
                    }).css({
                            'display': 'none'
                        }).injectSeaoCustom(this.getForm());
                    
                }
            }
            return this.elements.tray;
        }
        this.getInputArea= function() {
            if (!$type(this.elements.inputarea)) {
                var form = this.elements.textarea.closest('form');
                this.elements.inputarea = scriptJquery.crtEle('div', {
                }).css({
                        'display': 'none'
                    }).injectSeaoCustom(form);
            }
            return this.elements.inputarea;
        }
        this.getForm= function() {
            return this.elements.textarea.closest('form');
        }
        // Editor

        this.attach= function() {
            var size = this.elements.textarea.size();
            // Modify textarea
            this.elements.textarea.addClass('compose-textarea').css('display', 'none');

            // Create container
            this.elements.container = scriptJquery.crtEle('div', {
                'id': 'compose-container',
                'class': 'compose-container',
                // 'styles': {
                // }
            });
            this.elements.textarea.wrap(this.elements.container);

            // Create body
            var supportsContentEditable = this._supportsContentEditable();
            if (supportsContentEditable) {
                this.elements.body = scriptJquery.crtEle('div', {
                    'class': 'compose-content',

                    // 'events': {
                    //     'keypress': function(event) {
                    //         if (event.key == 'a' && event.control) {
                    //             // FF only
                    //             if (Browser.Engine.gecko) {
                    //                 fix_gecko_select_all_contenteditable_bug(this, event);
                    //             }
                    //         }
                    //     }
                    // }
                }).css({
                        'display': 'block'
                    }).injectSeaoCustom(this.elements.textarea, 'before');
                // .keypress(function(event) {
                            // if (event.key == 'a' && event.control) {
                                // FF only
                                // if (Browser.Engine.gecko) {
                                //     fix_gecko_select_all_contenteditable_bug(this, event);
                                // }
                            // }
                        // });
            } else {
                this.elements.body = this.elements.textarea;
            }

            // Attach blur event
            var self = this;
            this.elements.body.on('blur', function(e) {
                var curVal;
                if (supportsContentEditable) {
                    curVal = scriptJquery(this).html().replace(/\s/, '').replace(/<[^<>]+?>/ig, '');
                } else {
                    curVal = scriptJquery(this).val().replace(/\s/, '').replace(/<[^<>]+?>/ig, '')
                }
                if ('' == curVal) {
                    if (!en4.seaocore.browser.msieversion()) {
                        if (supportsContentEditable) {
                            scriptJquery(this).val('<br />');
                        } else {
                            scriptJquery(this).val('');
                        }
                    }
                    if (self.options.hideSubmitOnBlur) {
                        setTimeout(function() {
                            if (!self.hasActivePlugin()) {
                               // self.getMenu().css('display', 'none');
                               // if(self.getMenu().parentNode.find('.seao_emoticons')) {
                               //     var ele = self.getMenu().parentNode.find('.seao_emoticons');
                               //     ele[0].css( 'display', 'none' );
                               // }
                            }
                        },250);
                    }
                }
            });
            if (self.options.hideSubmitOnBlur) {
                this.getMenu().css('display', 'none');
                this.elements.body.on('focus', function(e) {
                     self.getMenu().css('display', '');
                     if(self.getMenu().parent().find('.seao_emoticons')) {
                        var ele = self.getMenu().parent().find('.seao_emoticons');
                        if(typeof ele[0] != 'undefined' )
                        ele[0].style.display = 'block';
                     }
                });
            }

            if (supportsContentEditable) {
                // scriptJquery(this.elements.body);
                this.elements.body.attr('contentEditable', true);
                this.elements.body.attr('designMode', 'On');

                ['MouseUp', 'MouseDown', 'ContextMenu', 'Click', 'Dblclick', 'KeyPress', 'KeyUp', 'KeyDown', 'Paste', 'Cut'].forEach(function (eventName) {
                    var method = (this['editor' + eventName] || function(){}).bind(this);
                    this.elements.body.on(eventName.toLowerCase(), method);
                  }.bind(this));
                this.setContent(this.elements.textarea.val());
                this.selection = new ComposerNestedComment.Selection(this.elements.body);
            } else {
                this.elements.textarea.css('display', '');
            }

            if (this.options.overText) {
                new ComposerNestedActivityCommentOverText(this.elements.body, scriptJquery.extend({
                    textOverride: en4.core.language.translate(this._lang(this.options.showLangText)),
                    poll: true,
                    isPlainText: !supportsContentEditable,
                    positionOptions: {
                        position: (en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft'),
                        edge: (en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft'),
                        offset: {
                            x: (en4.orientation == 'rtl' ? -4 : 4),
                            y: 2
                        }
                    }
                }, this.options.overTextOptions));
            }
            // this.trigger('attach', this);

            /*
             this.plugins.each(function(){
             
             });
             */
        }
        this.detach= function() {
            this.saveContent();
            this.textarea.css('display', '').removeClass('compose-textarea').injectSeaoCustom(this.container, 'before');
            this.container.dispose();
            this.trigger('detach', this);
            return this;
        }
        this.focus= function() {
            // needs the delay to get focus working
            (function() {
                this.elements.body.focus();
                this.trigger('focus', this);
            }).bind(this).delay(10);
            return this;
        }
        // Content

        this.getContent= function() {
            if (this._supportsContentEditable()) {
                return this.cleanup(this.elements.body.html());
            } else {
                return this.cleanup(this.elements.body.attr('value'));
            }
        }
        this.setContent= function(newContent) {
            if (this._supportsContentEditable()) {
                if (!newContent.trim() && !en4.seaocore.browser.msieversion())
                    newContent = '<br />';
                 this.elements.body.html(newContent);
            } else {
                 this.elements.body.html(newContent);
            }
            return this;
        }
        this.saveContent= function() {
            if (this._supportsContentEditable()) {
                this.elements.textarea.val(this.getContent());
            }
            return this;
        }
        this.cleanup= function(html) {
            // @todo
            return html
                    .replace(/<(br|p|div)[^<>]*?>/ig, "\r\n")
                    .replace(/<[^<>]+?>/ig, ' ')
                    .replace(/(\r\n?|\n){3,}/ig, "\n\n")
                    .trim();
        }
        // Plugins

        this.addPlugin= function(plugin) {
            var key = plugin.getName();
            this.plugins.set(key, plugin);
            plugin.setComposer(this);
            return this;
        }
        this.addPlugins= function(plugins) {
            plugins.each(function(plugin) {
                this.addPlugin(plugin);
            }.bind(this));
        }
        this.getPlugin= function(name) {
            return this.plugins.get(name);
        }
        this.activate= function(name) {
            this.deactivate();
            this.getMenu().css();
            this.plugins.get(name).activate();
        }
        this.deactivate= function() {
            Object.entries(this.plugins).forEach(function([key,plugin]) {
            console.log(plugin,'here');
                plugin.deactivate();
                
                if(typeof en4.nestedcomment.editCommentInfo[composeInstanceComment.options.parent_comment_id] != 'undefined' && en4.nestedcomment.editCommentInfo[composeInstanceComment.options.parent_comment_id].attachment_type != ''){
                    en4.nestedcomment.editCommentInfo[composeInstanceComment.options.parent_comment_id].attachment_type = '';
                    en4.nestedcomment.editCommentInfo[composeInstanceComment.options.parent_comment_id].attachment_body = '';
                }
                
                 if(typeof composeInstanceComment.getForm()[0].comment_id != 'undefined' && composeInstanceComment.getForm()[0].comment_id.value) {
                    if(scriptJquery('#close_edit_box-'+ composeInstanceComment.getForm()[0].comment_id.value))
                    scriptJquery('#close_edit_box-'+ composeInstanceComment.getForm()[0].comment_id.value).css( 'display', 'block' );
                }
                
            });
            this.getTray().empty();
        }
        this.signalPluginReady= function(state) {
            this.pluginReady = state;
        }
        this.hasActivePlugin= function() {
            var active = false;
            scriptJquery(this.plugins).each(function(id,plugin) {
                active = active || plugin.active;
            });
            return active;
        }
        // Key events

        this.editorMouseUp= function(e) {
            // this.trigger('editorMouseUp', e);
        }
        this.editorMouseDown= function(e) {
            // this.trigger('editorMouseDown', e);
        }
        this.editorContextMenu= function(e) {
            // this.trigger('editorContextMenu', e);
        }
        this.editorClick= function(e) {
            // make images selectable and draggable in Safari
            // if (Browser.Engine.webkit) {
                // var el = scriptJquery(e.target);
                // if (el.prop("tagName").toLowerCase() == 'img') {
                //     this.selection.selectNode(el);
                // }
            // }

            // this.trigger('editorClick', e);
        }
        this.editorDoubleClick= function(e) {
            // this.trigger('editorDoubleClick', e);
        }
        this.editorKeyPress= function(e) {
            this.keyListener(e);
            // this.trigger('editorKeyPress', e);
        }
        this.editorKeyUp= function(e) {
            if(e.key == "Escape") {
                if(this.getForm()[0].comment_id) {
                    comment_id = this.getForm()[0].comment_id.value;
                    if(scriptJquery('#close_edit_box-'+ comment_id).length)
                      scriptJquery('#close_edit_box-'+ comment_id).css( 'display', 'none' );
                    if(scriptJquery('#seaocore_edit_comment_' + comment_id).length)
                     scriptJquery('#seaocore_edit_comment_' + comment_id).css( 'display', 'none' );
                    if(scriptJquery('#seaocore_comment_data-' + comment_id).length)
                     scriptJquery('#seaocore_comment_data-' + comment_id).css( 'display', 'block' );
                 
                    if(scriptJquery('#comments-form_' + this.options.type + '_' + this.options.id + '_' + this.options.edit_comment_id + '_' + comment_id).length)
                    scriptJquery('#comments-form_' + this.options.type + '_' + this.options.id + '_' + this.options.edit_comment_id + '_' + comment_id).css( 'display', 'none' );
                } 
            }
            // this.trigger('editorKeyUp', e);
        }
        this.editorKeyDown= function(e) {
            if (e.key == 'Enter') {
               if(this.getForm()[0].comment_id) {
                    comment_id = this.getForm()[0].comment_id.value;
                    parent_comment_id = this.options.edit_comment_id;
                    url = en4.core.baseUrl + 'nestedcomment/comment/update';
                } else {
                    comment_id = this.options.parent_comment_id;
                    parent_comment_id = this.options.parent_comment_id;
                    url = en4.core.baseUrl + 'nestedcomment/comment/create';
                }
                
                if( this.getForm().find('.seao_emoticons').length ) {
                    var ele = this.getForm().find('.seao_emoticons');
                    if(typeof ele != 'undefined' )
                        ele.css( 'display', 'none' );
                }                
                if(nestedCommentPressEnter == 1) {
                    
                    e.preventDefault();
                    e.stopPropagation();

                    if (this.pluginReady) {
                        if (!this.options.allowEmptyWithAttachment && this.getContent() == '') {
                            e.preventDefault();
                            return;
                        }
                    } else {
                        if (!this.options.allowEmptyWithoutAttachment && this.getContent() == '') {
                            e.preventDefault();
                            return;
                        }
                    }
                // TAG WORK
                    // if(composeInstanceComment.getPlugin('tag') && composeInstanceComment.getPlugin('tag').getAAFTagsFromComposer().serialize() != '')
                    //     composeInstanceComment.getPlugin('tag').getComposer().trigger('editorSubmit');
                    
                    if (scriptJquery('#seaocore_comment_image_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id).length)
                        scriptJquery('#seaocore_comment_image_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id).remove();
                    
                    if(this.getForm()[0].comment_id) {
                       if (this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id + '_' + comment_id))
                          this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id + '_' + comment_id).css( 'display', 'none' );
                    } else {
                         if (this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id))
                           this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id).css( 'display', 'none' );
                    }
                    
                    var divEl = scriptJquery.crtEle('div', {
                        'class': 'seaocore_replies_post_loading',
                        'id': 'seaocore_comment_image_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id,
                    }).css({
                            'display': 'inline-block'
                        }).html('<img src="application/modules/Seaocore/externals/images/core/loading.gif" alt="Loading">');

                    if(this.getForm()[0].comment_id) {
                       if(this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id + '_' + comment_id))
                        divEl.injectSeaoCustom(this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id + '_' + comment_id), 'after');
                    } else {
                         if(this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id))
                          divEl.injectSeaoCustom(this.getForm().find('#compose-containe-menu-items_' + this.options.type + '_' + this.options.id + '_' + parent_comment_id), 'after');
                    }
                    
                    
                    this.getForm()[0].body.value = this.getContent();
                    var form_values = this.getForm().serialize();
                    form_values += '&format=json';
                    form_values += '&id=' + this.getForm()[0].identity.value;
                    form_values += '&taggingContent=' + this.options.taggingContent;
                    form_values += '&showAsNested=' + this.options.showAsNested;
                    form_values += '&showAsLike=' + this.options.showAsLike;
                    form_values += '&showDislikeUsers=' + this.options.showDislikeUsers;
                    form_values += '&showLikeWithoutIcon=' + this.options.showLikeWithoutIcon;
                    form_values += '&showLikeWithoutIconInReplies=' + this.options.showLikeWithoutIconInReplies;
                    form_values += '&showSmilies=' + this.options.showSmilies;
                    form_values += '&photoLightboxComment=' + photoLightboxComment;
                    form_values += '&commentsorder=' + commentsorder;
                    
                    const self = this;
                    en4.core.request.send(scriptJquery.ajax({
                        method:'post',
                        dataType:'json',
                        url: url,
                        data: form_values,
                        type: self.options.type,
                        id: self.options.id,
                        complete: function(e) {
                            if (parent_comment_id == 0 && postComment == 1)
                                return;
                                if(!en4.user.viewer.id)
                                advancedMenuUserLoginOrSignUp('login', '', '');
                            if(scriptJquery('#seaocore_edit_comment_' + comment_id).length)
                            scriptJquery('#seaocore_edit_comment_' + comment_id).css( 'display', 'none' );
                            if(scriptJquery('#seaocore_comment_data-' + comment_id).length)
                            scriptJquery('#seaocore_comment_data-' + comment_id).css( 'display', 'block' );
                           if(scriptJquery('#seaocore_comment_image_'+ self.options.type + '_' + self.options.id + '_' + parent_comment_id).length)
                            scriptJquery('#seaocore_comment_image_'+ self.options.type + '_' + self.options.id + '_' + parent_comment_id).css( 'display', 'none' );

                            try {
                                var replyCount = scriptJquery('.seaocore_replies_options span')[0];
                                var m = replyCount.html().match(/\d+/);
                                replyCount.html( replyCount.html().replace(m[0], e.commentsCount));
                            } catch (e) {
                            }
                        },
                         success: function(responseJSON) {
                     if(!en4.user.viewer.id)
                                advancedMenuUserLoginOrSignUp('login', '', '');
                         },
                         error: function(error) { }
                    }), {
                         'force': true,
                        'element': scriptJquery('#comments' + '_' + self.options.type + '_' + this.options.id + '_' + parent_comment_id)
                    });
                    return false;
                }
            }
            // this.trigger('editorKeyDown', e);
        }
        this.keyListener= function(e) {

        }
        this._lang= function() {
            try {
                if (arguments.length < 1) {
                    return '';
                }

                var string = arguments[0];
                if ($type(this.options.lang) && $type(this.options.lang[string])) {
                    string = this.options.lang[string];
                }

                if (arguments.length <= 1) {
                    return string;
                }

                var args = new Array();
                for (var i = 1, l = arguments.length; i < l; i++) {
                    args.push(arguments[i]);
                }

                return string.vsprintf(args);
            } catch (e) {
                alert(e);
            }
        }
        this._supportsContentEditable= function() {
            if ('useContentEditable' in this.options && this.options.useContentEditable) {
                return true;
            } else {
                return false;
            }
        }
        this.initialize(element,options);
    }



    ComposerNestedComment.Selection = function(win){
        this.initialize= function(win) {
            this.win = win;
        }
        this.getSelection= function() {
            //this.win.focus();
            return window.getSelection();
        }
        this.getRange= function() {
            var s = this.getSelection();

            if (!s)
                return null;

            try {
                return s.rangeCount > 0 ? s.getRangeAt(0) : (s.createRange ? s.createRange() : null);
            } catch (e) {
                // IE bug when used in frameset
                return document.body.createTextRange();
            }
        }
        this.setRange= function(range) {
            if (range.select) {
                $try(function() {
                    range.select();
                });
            } else {
                var s = this.getSelection();
                if (s.addRange) {
                    s.removeAllRanges();
                    s.addRange(range);
                }
            }
        }
        this.selectNode= function(node, collapse) {
            var r = this.getRange();
            var s = this.getSelection();

            if (r.moveToElementText) {
                $try(function() {
                    r.moveToElementText(node);
                    r.select();
                });
            } else if (s.addRange) {
                collapse ? r.selectNodeContents(node) : r.selectNode(node);
                s.removeAllRanges();
                s.addRange(r);
            } else {
                s.setBaseAndExtent(node, 0, node, 1);
            }

            return node;
        }
        this.isCollapsed= function() {
            var r = this.getRange();
            if (r.item)
                return false;
            return r.boundingWidth == 0 || this.getSelection().isCollapsed;
        }
        this.collapse= function(toStart) {
            var r = this.getRange();
            var s = this.getSelection();

            if (r.select) {
                r.collapse(toStart);
                r.select();
            } else {
                toStart ? s.collapseToStart() : s.collapseToEnd();
            }
        }
        this.getContent= function() {
            var r = this.getRange();
            var body = scriptJquery.crtEle('body');

            if (this.isCollapsed())
                return '';

            if (r.cloneContents) {
                body.appendChild(r.cloneContents());
            } else if ($defined(r.item) || $defined(r.htmlText)) {
                body.html( r.item ? r.item(0).outerHTML : r.htmlText);
            } else {
                body.html( r.toString());
            }

            var content = body.html();
            return content;
        }
        this.getText= function() {
            var r = this.getRange();
            var s = this.getSelection();

            return this.isCollapsed() ? '' : r.text || s.toString();
        }
        this.getNode= function() {
            var r = this.getRange();

            if (!Browser.Engine.trident) {
                var el = null;

                if (r) {
                    el = r.commonAncestorContainer;

                    // Handle selection a image or other control like element such as anchors
                    if (!r.collapsed)
                        if (r.startContainer == r.endContainer)
                            if (r.startOffset - r.endOffset < 2)
                                if (r.startContainer.hasChildNodes())
                                    el = r.startContainer.childNodes[r.startOffset];

                    while ($type(el) != 'element')
                        el = el.parentNode;
                }

                return scriptJquery( '#' + el);
            }

            return scriptJquery(r.item ? r.item(0) : '#' + r.parentElement());
        }
        this.insertContent= function(content) {
            var r = this.getRange();

            if (r.insertNode) {
                r.deleteContents();
                r.insertNode(r.createContextualFragment(content));
            } else {
                // Handle text and control range
                (r.pasteHTML) ? r.pasteHTML(content) : r.item(0).outerHTML = content;
            }
        }

    }


    class ComposerNestedActivityCommentOverText extends OverText{
      // class ComposerOverText extends OverText{

      test() {
        if( !$type(this.options.isPlainText) || !this.options.isPlainText ) {
          return !this.element.html().replace(/\s+/, '').replace(/<br.*?>/, '');
        } else {
          return this.parent();
        }
      }
      
      hide(suppressFocus, force){
        if (this.text && (this.text.is(":visible") && (!this.element.attr('disabled') || force))){
          this.text.hide();
          // this.trigger('textHide', [this.text, this.element]);
          this.pollingPaused = true;
          try {
            this.element.trigger('focus');
            this.element.focus();
          } catch(e){} //IE barfs if you call focus on hidden elements
        }
        return this;
      }

    }


    ComposerNestedComment.Plugin = {};

    ComposerNestedComment.Plugin.Interface = function(options){
        this.name= 'interface';
        this.active= false;
        this.composer= false;
        this.options= {
            loadingImage: en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/core/loading.gif'
        };
        this.elements= {};
        this.persistentElements= ['activator', 'loadingImage'];
        this.params= {};
        this.initialize= function(options) {
            this.params = new Hash();
            this.elements = new Hash();
            this.reset();
            // this.setOptions(options);
            this.options = scriptJquery.extend(this.options,options);
        }
        this.getName= function() {
            return this.name;
        }
        this.setComposer= function(composer) {
            this.composer = composer;
            this.attach();
            return this;
        }
        this.getComposer= function() {
            if (!this.composer)
                throw "No composer defined";
            return this.composer;
        }
        this.attach= function() {
            this.reset();
        }
        this.detach= function() {
            this.reset();
            if (this.elements.activator) {
                this.elements.activator.remove();
                this.elements.erase('menu');
            }
        }
        this.reset= function() {
            Object.entries(this.elements).forEach(function([key,element]) {
                if ($type(element) == 'element' && !this.persistentElements.contains(key)) {
                    element.remove();
                    this.elements.remove(key);
                }
            }.bind(this));
            this.params = new Hash();
            this.elements = new Hash();
        }
        this.activate= function() {
            if (this.active)
                return;
            this.active = true;
            this.reset();

            this.getComposer().getTray().css('display', '');
            this.getComposer().getMenu().css('display', 'none');
            var submitButtonEl = scriptJquery(this.getComposer().options.submitElement);
            if (submitButtonEl) {
                submitButtonEl.css('display', 'none');
            }

            this.getComposer().getMenu().css('border', 'none');

            this.getComposer().getMenu().find('.compose-activator').each(function(id,element) {
                scriptJquery(element).css('display', 'none');
            });

            switch ($type(this.options.loadingImage)) {
                case 'element':
                    break;
                case 'string':
                    this.elements.loadingImage = scriptJquery.crtEle('img', {
                        'id': 'nested-compose-' + this.getName() + '-loading-image',
                        'class': 'compose-loading-image',
                        'src': this.options.loadingImage
                    });
                    break;
                default:
                    this.elements.loadingImage = scriptJquery.crtEle('img', {
                        'id': 'nested-compose-' + this.getName() + '-loading-image',
                        'class': 'compose-loading-image',
                        'src':'loading.gif'
                    });
                    break;
            }
        }
        this.deactivate= function() {
            if (!this.active)
                return;
            this.active = false;

            this.reset();

            this.getComposer().getTray().css('display', '');
            this.getComposer().getMenu().css('display', '');
            var submitButtonEl = scriptJquery(this.getComposer().options.submitElement);
            if (submitButtonEl) {
                submitButtonEl.css('display', '');
            }
            this.getComposer().getMenu().find('.compose-activator').each(function(id,element) {
                scriptJquery(element).css('display', '');
            });

            this.getComposer().getMenu().attr('style', '');

            this.getComposer().signalPluginReady(false);
        }
        this.ready= function() {
            this.getComposer().signalPluginReady(true);
            this.getComposer().getMenu().css('display', '');

            var submitEl = scriptJquery(this.getComposer().options.submitElement);
            if (submitEl) {
                submitEl.css('display', '');
            }
        }
        // Utility

        this.makeActivator= function() {
            if (!this.elements.activator) {
              
                this.elements.activator = scriptJquery.crtEle('a', {
                        'id': 'nested-comment-compose-' + this.getName() + '-activator',
                        'class': 'compose-activator buttonlink',
                        'href': 'javascript:void(0);',
                        // 'html': this._lang(this.options.title),
                        'title': this._lang(this.options.title),
                        // 'events': {
                        //     'click': this.activate.bind(this)
                        // }
                        }).html(this._lang(this.options.title)).injectSeaoCustom(scriptJquery("#compose-containe-menu-items_" + this.getComposer().getForm().attr('action-id'))).click(this.activate.bind(this));
               
               if(nestedCommentPressEnter == 0 || nestedCommentPressEnter == '') {
                 this.elements.activator.injectSeaoCustom(scriptJquery("#composer_container_icons_" + this.getComposer().getForm().attr('action-id')));
               }
               return false;
                        
            }
        }
        this.makeMenu= function() {
            if (!this.elements.menu) {
                var tray = this.getComposer().getTray();

                this.elements.menu = scriptJquery.crtEle('div', {
                    'id': 'nested-compose-' + this.getName() + '-menu',
                    'class': 'compose-menu'
                }).injectSeaoCustom(tray);

                this.elements.menuTitle = scriptJquery.crtEle('span', {
                    // 'html': this._lang(this.options.title) + ' ('
                }).html(this._lang(this.options.title) + ' (').injectSeaoCustom(this.elements.menu);

                this.elements.menuClose = scriptJquery.crtEle('a', {
                    'href': 'javascript:void(0);',
                    // 'html': this._lang('cancel'),
                    // 'events': {
                    //     'click': function(e) {
                    //         e.preventDefault();
                    //         this.getComposer().deactivate();
                    //     }.bind(this)
                    // }
                }).html(this._lang('cancel')).injectSeaoCustom(this.elements.menuTitle).click(function(e) {
                            e.preventDefault();
                            this.getComposer().deactivate();
                        }.bind(this));

                this.elements.menuTitle.append(')');
            }
        }
        this.makeBody= function() {
            if (!this.elements.body) {
                var tray = this.getComposer().getTray();
                this.elements.body = scriptJquery.crtEle('div', {
                    'id': 'nested-compose-' + this.getName() + '-body',
                    'class': 'compose-body'
                }).injectSeaoCustom(tray);
            }
        }
        this.makeLoading= function(action) {
            if (!this.elements.loading) {
                if (action == 'empty') {
                    this.elements.body.empty();
                } else if (action == 'hide') {
                    this.elements.body.children().each(function(element) {
                        scriptJquery(element).css('display', 'none')
                    });
                } else if (action == 'invisible') {
                    this.elements.body.children().each(function(element) {
                        scriptJquery(element).css('height', '0px').css('visibility', 'hidden')
                    });
                }

                this.elements.loading = scriptJquery.crtEle('div', {
                    'id': 'nested-compose-' + this.getName() + '-loading',
                    'class': 'compose-loading'
                }).injectSeaoCustom(this.elements.body);

                var image = this.elements.loadingImage || (scriptJquery.crtEle('img', {
                    'id': 'nested-compose-' + this.getName() + '-loading-image',
                    'class': 'compose-loading-image'
                }));

                image.injectSeaoCustom(this.elements.loading);

                scriptJquery.crtEle('span', {
                    'html': this._lang('Loading...')
                }).html(this._lang('Loading...')).injectSeaoCustom(this.elements.loading);
            }
        }
        this.makeError= function(message, action) {
            if (!$type(action))
                action = 'empty';
            message = message || 'An error has occurred';
            message = this._lang(message);

            this.elements.error = scriptJquery.crtEle('div', {
                'id': 'nested-compose-' + this.getName() + '-error',
                'class': 'compose-error',
                'html': message
            }).html(message).injectSeaoCustom(this.elements.body);
        }
        this.makeFormInputs= function(data) {
            this.ready();

            this.getComposer().getInputArea().empty();

            data.type = this.getName();

            Object.entries(data).forEach(function([key,value]) {
                this.setFormInputValue(key, value);
            }.bind(this));
        }
        this.setFormInputValue= function(key, value) {
            var elName = 'attachmentForm' + key.replace(/\b[a-z]/g, function(match){
              return match.toUpperCase();
            });
            if (!this.elements.has(elName)) {
                this.elements.set(elName, scriptJquery.crtEle('input', {
                    'type': 'hidden',
                    'name': 'attachment[' + key + ']',
                    'value': value || ''
                }).injectSeaoCustom(this.getComposer().getInputArea()));
            }
            this.elements.get(elName).value = value;
        }
        this._lang= function() {
            try {
                if (arguments.length < 1) {
                    return '';
                }

                var string = arguments[0];
                if ($type(this.options.lang) && $type(this.options.lang[string])) {
                    string = this.options.lang[string];
                }

                if (arguments.length <= 1) {
                    return string;
                }

                var args = new Array();
                for (var i = 1, l = arguments.length; i < l; i++) {
                    args.push(arguments[i]);
                }

                return string.vsprintf(args);
            } catch (e) {
                alert(e);
            }
        }

        this.initialize(options);

    };

})(); // END NAMESPACE
