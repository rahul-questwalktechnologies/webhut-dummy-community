/* $Id: composer_tag.js 2014-11-07 00:00:00Z SocialEngineAddOns Copyright 2014-2015 BigStep Technologies
 Pvt.Ltd. $ */

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Nestedcomment
 * @copyright  Copyright 2014-2015 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: composer_tag.js 2014-11-07 00:00:00 SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
(function() { // START NAMESPACE
var $ = 'id' in document ? document.id : window.$;

ComposerNestedActivityComment.Plugin.Tag = function(options){
    this.__proto__ = new ComposerNestedActivityComment.Plugin.Interface(options);
    this.name= 'tag';
    this.options= {
        'enabled': false,
        requestOptions: {},
        'suggestOptions': {
            'minLength': 0,
            'maxChoices': 100,
            'delay': 250,
            'selectMode': 'pick',
            'multiple': false,
            'filterSubset': true,
            'tokenFormat': 'object',
            'tokenValueKey': 'label',
            'injectSeaoCustomChoice': function(){},
            'onPush': function(){},
            'prefetchOnInit': true,
            'alwaysOpen': false,
            'ignoreKeys': true,
            'stopKeysEvent': false
        }
    };
    this.initialize= function(options) {
        this.params = new Hash(this.params);
        // this.parent(options);
        this.__proto__.initialize.call(this,options);
        // this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
    }
    this.suggest= false;
    this.attach= function() {
      //  if (!this.options.enabled)
          //  return;
        // this.parent();
        this.__proto__.attach.call(this);

        // Poll for links
        /*
         this.interval = (function() {
         this.poll();
         }).periodical(250, this);
         */

        // Key Events
        var self = this;

        this.getComposer().elements.body.on('keydown',function (event) {
            // if (self.suggest && self.suggest.visible && event) {
            //   self.suggest.onCommand(event);
            //   if (self.suggest.stopKeysEvent){
            //     event.stop();
            //     return;
            //   }
            // }
            self.monitor.bind(self)(event);
          }
        );

        // this.getComposer().on((1) ? 'editorKeyDown' : 'editorKeyPress',
        //         function(event) {
        //             if (self.suggest && self.suggest.visible && event) {
        //                 self.suggest.onCommand(event);
        //                 if (self.suggest.stopKeysEvent) {
        //                     event.preventDefault();
        //                     return;
        //                 }
        //             }
                    // self.monitor.bind(self)(event);
        //         }
        // );
        this.getComposer().getForm().on('editorClick', this.monitor.bind(this));
        // // Submit
        // this.submit();
        this.getComposer().getForm().on('keydown', this.submit.bind(this));
        /*
         this.monitorLastContent = '';
         this.monitorLastMatch = '';
         this.monitorLastKeyPress = $time();
         this.getComposer().on('editorKeyPress', function() {
         this.monitorLastKeyPress = $time();
         }.bind(this));
         */

        return this;
    }
    this.detach= function() {
        if (!this.options.enabled)
            return;
        // this.parent();
        this.__proto__.detach.call(this);
        this.getComposer().getForm().off('editorKeyPress', this.monitor.bind(this));
        this.getComposer().getForm().off('editorSubmit', this.submit.bind(this));
        this.getComposer().getForm().off('editorClick', this.monitor.bind(this));
        if (this.interval)
            clearInterval(this.interval);
        return this;
    }
    this.activate= function(){};
    this.deactivate= function(){};
    this.poll= function() {

    }
    this.monitor= function(e) {
        //  if(activity_type!=1) return;
        // seems like we have to do this stupid delay or otherwise the last key
        // doesn't get in the content
        setTimeout(function() {
            var selection = this.getComposer().selection;
            var range = selection.getRange();
            if (!range)
                return;
            //  var start = selection.startOffset();
            var start = 0;
            if (window.getSelection) {
                start = range.startOffset;
            } else if (document.selection) {
                var range_t = document.selection.createRange();
                if (range_t == null || range_t['text'] == null) {
                } else {
                    var textlength = selection.win.innerText.length;
                    range.moveStart("character", -textlength);
                    start = range.text.length;
                }

            }

            var content = null;
            if (range.startContainer) {
                content = range.startContainer.data;
            } else if (selection.win) {
                content = selection.win.innerText;
            }
            if (!content)
                return;

            this.filterAAFTagsFromComposer();

            var currentIndex = false;
            content = content.substring(0, start);
            currentIndex = content.lastIndexOf('@');
            //   var nextIndex = false;
            if (currentIndex == -1 || currentIndex >= start || currentIndex + 10 <= start) {
                this.endSuggest();
                return;
            }

            // Get the current at segment
            var segment = content.substring(currentIndex + 1, start);

            // Check next space
            var spaceIndex = segment.indexOf(' ');
            if (spaceIndex > -1) {
                if (currentIndex + spaceIndex < start) {
                    // If the space index is less than the cursor pos, return
                    this.endSuggest();
                    return;
                } else {
                    // Otherwise remove after      
                    segment = segment.substring(0, spaceIndex);
                }
            }

            if (segment == '') {
                this.endSuggest();
                return;
            }

            this.doSuggest(segment);

        }.bind(this),5);
    }
    this.doSuggest= function(text) {
        this.currentText = text;
        var suggest = this.getSuggest();
        var input = this.getHiddenInput();
        input.val(text);
        // suggest.prefetch();
        suggest.autocomplete('search').autocomplete( "widget" ).addClass("d-none");
    }
    this.endSuggest= function() {
        // this.currentText = '';
        // this.positions = {};
        // if (this.suggest) {
        //     this.getSuggest().remove();
        //     delete this.suggest;
        // }
        this.currentText = '';
        this.positions = {};
        if( this.suggest ) {
          this.getSuggest().remove();
          delete this.suggest;
        }
        if(this.choices && this.choices.length){
          this.choices.remove();
          delete this.choices;
        }
    }
    this.getHiddenInput= function() {
        if (!this.hiddenInput) {
            this.hiddenInput = scriptJquery.crtEle('input', {
                'type': 'text',
                'styles': {
                    'display': 'none'
                }
            }).injectSeaoCustom(document.body);
        }
        return this.hiddenInput;
    }
    this.cache = {};
    this.getSuggest= function() {
        if( !this.suggest ) {
          var width = this.getComposer().elements.body.width();
          this.choices = scriptJquery.crtEle('ul', {
            'class':'tag-autosuggest',
            'tabindex' : "0",
          }).css({
              'width' : (width-2 )+ 'px'
          }).injectSeaoCustom(this.getComposer().elements.body,"after");

          var self = this;
          var options = {
            disabledSuggest: true,
            response: function(event, ui ) {
              if(self.choices)
                self.choices.html("");
              
              if(typeof ui.content === "undefined"){
                return false;
              }
              ui.content.forEach((token)=>{
                var choice = scriptJquery.crtEle('li', {
                  'class': 'autocompleter-choices',
                  'id': token.guid,
                  'tabindex' : "-1"
                }).html(token.photo || '');

                scriptJquery.crtEle('div', {
                  'class' : 'autocompleter-choice'
                }).html(token.label).appendTo(choice);

                scriptJquery.crtEle('input', {
                  'type' : 'hidden',
                  'value' : JSON.stringify(token)
                }).appendTo(choice);
                
                choice.data('autocompleteChoice', token);
                
                choice.click(function(e){
                  options.select.call(this,e);
                });
                choice.appendTo(self.choices);

              });
            },
            select: function(event) { 
                var data = JSON.parse(scriptJquery(this).find('input').val());
                var composer = self.getComposer();
                var body = composer.elements.body;

                // var content = self.getComposer().getContent();  //(it remove html tag so we use simple content)
                var content = null;
                if (composer._supportsContentEditable()) {
                    content = composer.elements.body.html();
                } else {
                    content = composer.elements.body.val();
                }

                var replaceString = '@' + self.currentText;
                var newString = '<span class="aaf_feed_composer_tag" rel="' + data.guid + '" rev="' + data.label + '" >' + data.label + '</span>&nbsp;';

                content = content.replace(/\<span\>\<\/span\>/ig, '');
                content = content.replace(new RegExp(replaceString, 'i'), newString);
                composer.setContent(content);
                var tagElement = self.getAAFTagElementFromComposer(data.label);
                if (window.getSelection) {  // all browsers, except IE before version 9         
                    composer.selection.getSelection().collapse(tagElement.nextSibling, 1);
                } else if (document.selection) {  // Internet Explorer before version 9            
                    composer.selection.getRange().moveToElementText(tagElement);
                }
                self.choices.remove();
                delete self.choices;
            },
            close: function(event, ui ) {
              if(self.choices)
                self.choices.remove();
              delete self.choices;
            },
          };
          if( this.options.suggestProto == 'local' ) {
            options['source'] = this.options.suggestParam;
            this.suggest = this.getHiddenInput().autocomplete(options);
          } else if( this.options.suggestProto == 'request.json' ) {

            options['source'] = function(request, response) { 
                if(self.cache[self.currentText]){
                   response(self.cache[self.currentText]);
                } else {
                  scriptJquery.ajax({
                    url: self.options.suggestOptions.url,
                    dataTyp: 'json',
                    method: 'post',
                    data: scriptJquery.extend({ value: self.currentText },self.options.suggestOptions.postData),
                    success: function (transformed) {
                      response(transformed);
                      self.cache[self.currentText] = transformed;
                    },
                    error: function () {
                        response([]);
                    }
                });
              }
            };
            this.suggest = this.getHiddenInput().autocomplete(options);
          }
        }
    return this.suggest;
    }

    this.filterAAFTagsFromComposer= function() {
        var body = this.getComposer().elements.body;
        body.find('.aaf_feed_composer_tag').each(function(i,tag) {
            var tag = scriptJquery(tag);
            if (tag.text() != tag.attr('rev')) {
                tag.removeClass('aaf_feed_composer_tag');
            }
        });
    }
    this.getAAFTagElementFromComposer= function(text) {
        var body = this.getComposer().elements.body;
        var element = null;
        body.find('.aaf_feed_composer_tag').each(function(i,tag) {
            var tag = scriptJquery(tag);
            // composerTags[tag.attr('rel')] = tag.text();
            if (tag.text() == tag.attr('rev') && tag.text() == text.replace(/&#039;/ig, '\'')) {
                element = tag;
            }
        });
        return element;
    }

    this.submit= function() {
        this.makeFormInputs({
            tag: objToString(this.getAAFTagsFromComposer())
        });
    }

    function objToString (obj) {
        var str = '';
        for (var p in obj) {
            if (Object.prototype.hasOwnProperty.call(obj, p)) {
                str += p + '=' + obj[p] + '&';
            }
        }
        return str;
    }
    // get the tags which are in composer
    this.getAAFTagsFromComposer= function()
    {
        // filter the tags which are uncorrect formate or lable 
        this.filterAAFTagsFromComposer();
        var composerTags = {};
        var body = this.getComposer().elements.body;

        body.find('.aaf_feed_composer_tag').each(function(i,tag) {
            var tag = scriptJquery(tag);
            composerTags[tag.attr('rel')] = tag.text();
        });
        return composerTags;
    }
    this.makeFormInputs= function(data) {
        Object.entries(data).forEach(function([key,value]) {
          this.setFormInputValue(key, value);
        }.bind(this));
    }
    // make tag hidden input and set value into composer form
    this.setFormInputValue= function(key, value) {
        // var elName = 'aafComposerForm' + key.capitalize();
        var elName = 'aafComposerForm' + key.replace(/\b[a-z]/g, function(match){
          return match.toUpperCase();
        });
        
        var composerObj = this.getComposer();
        
        if (composerObj.elements.has(elName))
            composerObj.elements.get(elName).remove();
        composerObj.elements.set(elName, scriptJquery.crtEle('input', {
            'type': 'hidden',
            'name': 'composer[' + key + ']',
            'value': value || ''
        }).injectSeaoCustom(composerObj.getInputArea()));
        
        composerObj.elements.get(elName).val(value);
    }

    this.initialize(options);
};
})(); // END NAMESPACE
