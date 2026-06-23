
/* $Id: composer.js 10019 2013-03-27 01:52:21Z john $ */



(function() { // START NAMESPACE
var $ = 'id' in document ? document.id : window.$;
ComposerNestedActivityComment = function(element,options){
  
  // Implements : [Events, Options],

  this.elements = {};

  this.plugins = {};

  this.options = {
    lang : {},
    overText : true,
    allowEmptyWithoutAttachment : false,
    allowEmptyWithAttachment : true,
    hideSubmitOnBlur : true,
    submitElement : false,
    useContentEditable : true
  };

  this.initialize = function(element, options) {
    this.options = scriptJquery.extend(this.options,options);

    // this.setOptions(options);
    this.elements = new Hash(this.elements);
    this.plugins = new Hash(this.plugins);
    
    this.elements.textarea = scriptJquery(element);
    this.elements.textarea.data('Composer');

    this.attach();
   // this.getTray();
   // this.getMenu();

    this.pluginReady = false;

    this.getForm().on('submit', function(e) {
      if( this.pluginReady ) {
        if( !this.options.allowEmptyWithAttachment && this.getContent() == '' ) {
          e.preventDefault();
          return;
        }
      } else {
        if( !this.options.allowEmptyWithoutAttachment && this.getContent() == '' ) {
          e.preventDefault();
          return;
        }
      }
      this.saveContent();
    }.bind(this));
  }

  this.getMenu = function() {
    if( !$type(this.elements.menu) ) {
      try {
          this.elements.menu = scriptJquery(this.options.menuElement);
        } catch(err){ console.log(err); }

      if( !$type(this.options.menuElement) ) {
        this.elements.menu = scriptJquery.crtEle('div',{
          'id' : 'compose-menu',
          'class' : 'compose-menu'
        }).injectSeaoCustom(this.getForm());
      }
    }
    return this.elements.menu;
  }

  this.getTray = function() {
    if (!$type(this.elements.tray)) {
        try {
        this.elements.tray = scriptJquery(this.options.trayElement);
      } catch(err){  console.log(err); }
      
      if( !$type(this.options.trayElement)) {
        this.elements.tray =  scriptJquery.crtEle('div',{
          'id' : 'compose-tray',
          'class' : 'compose-tray',
          'styles' : {
            'display' : 'none'
          }
        }).injectSeaoCustom(this.getForm());
      }
    }
    return this.elements.tray;
  }

  this.getInputArea = function() {
    if( !$type(this.elements.inputarea) ) {
      var form = this.elements.textarea.closest('form');
      this.elements.inputarea = scriptJquery.crtEle('div', {
        'styles' : {
          'display' : 'none'
        }
      }).injectSeaoCustom(form);
    }
    return this.elements.inputarea;
  }

  this.getForm = function() {
    return this.elements.textarea.closest('form');
  }



  // Editor
  
  this.attach = function() {
    var size = this.elements.textarea.size();

    // Modify textarea
    this.elements.textarea.addClass('compose-textarea').css('display', 'none');

    // Create container
    this.elements.container = scriptJquery.crtEle('div', {
      'id' : 'compose-container',
      'class' : 'compose-container',
      'styles' : {
        
      }
    });
    this.elements.textarea.wrap(this.elements.container);
    
    // Create body
    var supportsContentEditable = this._supportsContentEditable();
    
    if( supportsContentEditable ) {
      this.elements.body = scriptJquery.crtEle('div', {
        'class' : 'compose-content',
        // 'styles' : {
        //   'display' : 'block'
        // },
        // 'events' : {
        //   'keypress' : function(event) {
        //     if( event.key == 'a' && event.control ) {
        //       // FF only
        //       if( Browser.Engine.gecko ) {
        //         fix_gecko_select_all_contenteditable_bug(this, event);
        //       }
        //     }
        //   }
        // }
      }).css('display','block').injectSeaoCustom(this.elements.textarea, 'before').keypress(function(event) {
            if( event.key == 'a' && event.control ) {
              // FF only
              if( Browser.Engine.gecko ) {
                fix_gecko_select_all_contenteditable_bug(this, event);
              }
            }
          });
    } else {
      this.elements.body = this.elements.textarea;
    }
    
    
    // Attach blur event
    var self = this;
    this.elements.body.on('blur', function(e) {
      var curVal;
      if( supportsContentEditable ) {
        curVal = scriptJquery(this).html().replace(/\s/, '').replace(/<[^<>]+?>/ig, '');
      } else {
        curVal = scriptJquery(this).val().replace(/\s/, '').replace(/<[^<>]+?>/ig, '')
      }
      if( '' == curVal ) {
        // if( !Browser.Engine.trident ) {
          // if( supportsContentEditable ) {
            scriptJquery(this).html('<br />');
          // } else {
            // this.val('');
          // }
        // }
        if( self.options.hideSubmitOnBlur ) {
          setTimeout(function() {
            if( !self.hasActivePlugin() ) {
              self.getMenu().css('display', 'none');
            }
          }.bind(this),250);
        }
      }
      //self.getForm().style.display ='none';
    });
    if( self.options.hideSubmitOnBlur ) {
      this.getMenu().css('display', 'none');
      this.elements.body.on('focus', function(e) {
        self.getMenu().css('display', '');
      });
    }

    if( supportsContentEditable ) {
      scriptJquery(this.elements.body);
      this.elements.body.attr('contenteditable','true');
      this.elements.body.designMode = 'On';

      ['MouseUp', 'MouseDown', 'ContextMenu', 'Click', 'Dblclick', 'KeyPress', 'KeyUp', 'KeyDown', 'Paste', 'Cut'].forEach(function (eventName) {
        var method = (this['editor' + eventName] || function(){}).bind(this);
        this.elements.body.on(eventName.toLowerCase(), method);
      }.bind(this));

      this.setContent(this.elements.textarea.val());

      this.selection = new ComposerNestedActivityComment.Selection(this.elements.body);
    } else {
      this.elements.textarea.css('display', '');
    }
    // if( this.options.overText && supportsContentEditable ) {
      new ComposerNestedActivityCommentOverText(this.elements.body, scriptJquery.extend({
        textOverride : this._lang('Post Something...'),
        poll : true,
        isPlainText : !supportsContentEditable,
        positionOptions: {
          position: ( en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft' ),
          edge: ( en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft' ),
          offset: {
            x: ( en4.orientation == 'rtl' ? -4 : 4 ),
            y: 2
          }
        }
      }, this.options.overTextOptions));
    // }

    setTimeout(function(){
      this.elements.body.focus();
      // this.focus();
    }.bind(this),10);
    // this.attach();
    
    /*
    this.plugins.each(function(){

    });
    */
  }

  this.detach = function() {
    this.saveContent();
    this.textarea.css('display', '').removeClass('compose-textarea').injectSeaoCustom(this.container, 'before');
    this.container.dispose();
    // this.trigger('detach', this);
    return this;
  }

  this.focus= function(){
    // needs the delay to get focus working
    setTimeout(function(){
      this.elements.body.focus();
      
      // this.trigger('focus', this);
      
      if(this.elements.body.html()) {
          setTimeout(function() {
            var parent = this.elements.body.parent();
            var ele = parent.children()[0];
            var range = document.createRange();
            var sel = window.getSelection();
            // range.setStart(ele,1);
            // range.collapse(true);
            sel.removeAllRanges();
            sel.addRange(range);
            ele.focus();
          }.bind(this),10);
      }
      
    }.bind(this),10);
    return this;
  }



  // Content
  
  this.getContent= function(){
    if( this._supportsContentEditable() ) {
      return this.cleanup(this.elements.body.html());
    } else {
      return this.cleanup(this.elements.body.val());
    }
  }

  this.setContent= function(newContent) {
    if( this._supportsContentEditable() ) {
    //   if( !newContent.trim() && !Browser.Engine.trident ) newContent = '<br />';
      this.elements.body.html(newContent);
    } else {
      this.elements.body.html(newContent);
    }
    return this;
  }

  this.saveContent= function(){
    if( this._supportsContentEditable() ) {
      this.elements.textarea.val(this.getContent());
    }
    return this;
  }

  this.cleanup = function(html) {
    // @todo
    return html
      .replace(/<(br|p|div)[^<>]*?>/ig, "\r\n")
      .replace(/<[^<>]+?>/ig, ' ')
      .replace(/(\r\n?|\n){3,}/ig, "\n\n")
      .trim();
  }



  // Plugins

  this.addPlugin = function(plugin) {
    var key = plugin.getName();
    this.plugins.set(key, plugin);
    plugin.setComposer(this);
    return this;
  }

  this.addPlugins = function(plugins) {
    plugins.each(function(plugin) {
      this.addPlugin(plugin);
    }.bind(this));
  }

  this.getPlugin = function(name) {
    return this.plugins.get(name);
  }

  this.activate = function(name) {
    this.deactivate();
    this.getMenu().css();
    this.plugins.get(name).activate();
  }

  this.deactivate = function() {
    this.plugins.each(function(plugin) {
      plugin.deactivate();
    });
    this.getTray().empty();
  }

  this.signalPluginReady = function(state) {
    this.pluginReady = state;
  }

  this.hasActivePlugin = function() {
    var active = false;
    this.plugins.each(function(plugin) {
      active = active || plugin.active;
    });
    return active;
  }



  // Key events

  this.editorMouseUp= function(e){
    // this.trigger('editorMouseUp', e);
  }

  this.editorMouseDown= function(e){
    // this.trigger('editorMouseDown', e);
  }

  this.editorContextMenu= function(e){
    // this.trigger('editorContextMenu', e);
  }

  this.editorClick= function(e){
    // make images selectable and draggable in Safari
    // if (Browser.Engine.webkit){
      var el = scriptJquery(e.target);
      if (el.prop("tagName").toLowerCase() == 'img'){
        this.selection.selectNode(el);
      }
    // }

    // this.trigger('editorClick', e);
  }

  this.editorDoubleClick= function(e){
    // this.trigger('editorDoubleClick', e);
  }

  this.editorKeyPress= function(e){
    this.keyListener(e);
    // this.trigger('editorKeyPress', e);
  }

  this.editorKeyUp= function(e){
      if(e.key == 'esc') {
          
          
          if(this.getForm().action_id.value && this.getForm().comment_id && this.getForm().comment_id.value) {
              this.getForm().style.display ='none';
          }
        
          if(this.getForm().comment_id && this.getForm().comment_id.value) {
             if(scriptJquery('#comments_body_' + this.getForm().comment_id.value)) {
                 scriptJquery('#comments_body_' + this.getForm().comment_id.value).css( 'display', 'inline-block' );
             }
             
             if(scriptJquery('#comment_edit_' + this.getForm().comment_id.value)) {
                 scriptJquery('#comment_edit_' + this.getForm().comment_id.value).css( 'display', 'none' );
             }
          }
            
          if(this.getForm().comment_id && this.getForm().comment_id.value) {
             if(scriptJquery('#reply_body_' + this.getForm().comment_id.value)) {
                 scriptJquery('#reply_body_' + this.getForm().comment_id.value).css( 'display', 'inline-block' );
             }
             
             if(scriptJquery('#reply_edit_' + this.getForm().comment_id.value)) {
                 scriptJquery('#reply_edit_' + this.getForm().comment_id.value).css( 'display', 'none' );
             }
          }  
      }
    // this.trigger('editorKeyUp', e);
  }

  this.editorKeyDown= function(e){
    if (e.key == 'enter'){
      /*
      if (this.options.paragraphise && !e.shift){
        if (Browser.Engine.gecko || Browser.Engine.webkit){
          var node = this.selection.getNode();
          var blockEls = /^(H[1-6]|P|DIV|ADDRESS|PRE|FORM|TABLE|LI|OL|UL|TD|CAPTION|BLOCKQUOTE|CENTER|DL|DT|DD)$/;
          var isBlock = node.getParents().include(node).some(function(el){
            return el.nodeName.test(blockEls);
          });
          if (!isBlock) this.execute('insertparagraph');
        }
      } else {
        if (Browser.Engine.trident){
          var r = this.selection.getRange();
          var node = this.selection.getNode();
          if (node.prop("tagName").toLowerCase() != 'li'){
            if (r){
              this.selection.insertContent('<br>');
              this.selection.collapse(false);
            }
          }
          e.preventDefault();
        }
      }
      */
    }

    // this.trigger('editorKeyDown', e);
  }

  this.keyListener= function(e){
    
  }
  

  this._lang = function() {
    try {
      if( arguments.length < 1 ) {
        return '';
      }

      var string = arguments[0];
      if( $type(this.options.lang) && $type(this.options.lang[string]) ) {
        string = this.options.lang[string];
      }

      if( arguments.length <= 1 ) {
        return string;
      }

      var args = new Array();
      for( var i = 1, l = arguments.length; i < l; i++ ) {
        args.push(arguments[i]);
      }

      return string.vsprintf(args);
    } catch( e ) {
      alert(e);
    }
  }
  
  this._supportsContentEditable = function() {
    if( 'useContentEditable' in this.options && 
        this.options.useContentEditable &&
        !en4.isMobile ) {
      return true;
    } else {
      return false;
    }
  }
  this.initialize(element, options);
}



ComposerNestedActivityComment.Selection = function(win){

  this.initialize= function(win){
    this.win = win;
  }

  this.getSelection= function(){
    //this.win.focus();
    return window.getSelection();
  }

  this.getRange= function(){
    var s = this.getSelection();

    if (!s) return null;

    try {
      return s.rangeCount > 0 ? s.getRangeAt(0) : (s.createRange ? s.createRange() : null);
    } catch(e) {
      // IE bug when used in frameset
      return document.body.createTextRange();
    }
  }

  this.setRange= function(range){
    if (range.select){
      $try(function(){
        range.select();
      });
    } else {
      var s = this.getSelection();
      if (s.addRange){
        s.removeAllRanges();
        s.addRange(range);
      }
    }
  }

  this.selectNode= function(node, collapse){
    var r = this.getRange();
    var s = this.getSelection();

    if (r.moveToElementText){
      $try(function(){
        r.moveToElementText(node);
        r.select();
      });
    } else if (s.addRange){
      collapse ? r.selectNodeContents(node) : r.selectNode(node);
      s.removeAllRanges();
      s.addRange(r);
    } else {
      s.setBaseAndExtent(node, 0, node, 1);
    }

    return node;
  }

  this.isCollapsed= function(){
    var r = this.getRange();
    if (r.item) return false;
    return r.boundingWidth == 0 || this.getSelection().isCollapsed;
  }

  this.collapse= function(toStart){
    var r = this.getRange();
    var s = this.getSelection();

    if (r.select){
      r.collapse(toStart);
      r.select();
    } else {
      toStart ? s.collapseToStart() : s.collapseToEnd();
    }
  }

  this.getContent= function(){
    var r = this.getRange();
    var body = scriptJquery.crtEle('body');

    if (this.isCollapsed()) return '';

    if (r.cloneContents){
      body.appendChild(r.cloneContents());
    } else if ($defined(r.item) || $defined(r.htmlText)){
      body.html( r.item ? r.item(0).outerHTML : r.htmlText);
    } else {
      body.html( r.toString());
    }

    var content = body.html();
    return content;
  }

  this.getText = function(){
    var r = this.getRange();
    var s = this.getSelection();

    return this.isCollapsed() ? '' : r.text || s.toString();
  }

  this.getNode= function(){
    var r = this.getRange();

    if (!Browser.Engine.trident){
      var el = null;

      if (r){
        el = r.commonAncestorContainer;

        // Handle selection a image or other control like element such as anchors
        if (!r.collapsed)
          if (r.startContainer == r.endContainer)
            if (r.startOffset - r.endOffset < 2)
              if (r.startContainer.hasChildNodes())
                el = r.startContainer.childNodes[r.startOffset];

        while ($type(el) != 'element') el = el.parentNode;
      }

      return scriptJquery( '#' + el);
    }

    return scriptJquery(r.item ? r.item(0) : '#' + r.parentElement());
  }

  this.insertContent= function(content){
    var r = this.getRange();

    if (r.insertNode){
      r.deleteContents();
      r.insertNode(r.createContextualFragment(content));
    } else {
      // Handle text and control range
      (r.pasteHTML) ? r.pasteHTML(content) : r.item(0).outerHTML = content;
    }
  }

};


class ComposerNestedActivityCommentOverText extends OverText{
  // class ComposerOverText extends OverText{
  // Extends : OverText;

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
 

ComposerNestedActivityComment.Plugin = {};

ComposerNestedActivityComment.Plugin.Interface = function(options){

  // Implements : [Options, Events],

  this.name = 'interface';

  this.active = false;

  this.composer = false;

  this.options = {
    loadingImage : en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/core/loading.gif'
  };
  
  this.elements = {};

  this.persistentElements = ['activator', 'loadingImage'];

  this.params = {};

  this.initialize = function(options) {
    this.params = new Hash();
    this.elements = new Hash();
    this.reset();
    this.options = scriptJquery.extend(this.options,options);
    // this.setOptions(options);
  }

  this.getName = function() {
    return this.name;
  }

  this.setComposer = function(composer) {
    this.composer = composer;
    this.attach();
    return this;
  }

  this.getComposer = function() {
    if( !this.composer ) throw "No composer defined";
    return this.composer;
  }

  this.attach = function() {
    this.reset();
  }

  this.detach = function() {
    this.reset();
    if( this.elements.activator ) {
      this.elements.activator.remove();
      this.elements.erase('menu');
    }
  }

  this.reset = function() {
    Object.entries(this.elements).forEach(function([key,element]) {
      if( $type(element) == 'element' && !this.persistentElements.contains(key) ) {
        element.remove();
        this.elements.erase(key);
      }
    }.bind(this));
    this.params = new Hash();
    this.elements = new Hash();
  }

  this.activate = function() {
    if( this.active ) return;
    this.active = true;

    this.reset();
    scriptJquery('#'+this.getComposer().getTray().selector).css('display', '');
    // this.getComposer().getTray().css('display', '');
    scriptJquery('#'+this.getComposer().getMenu().selector).css('display', '');
    // this.getComposer().getMenu().css('display', 'none');
    var submitButtonEl = scriptJquery(this.getComposer().options.submitElement);
    if( submitButtonEl ) {
      submitButtonEl.css('display', 'none');
    }

    scriptJquery('#'+this.getComposer().getMenu().selector).css('border', 'none');
    // this.getComposer().getMenu().css('border', 'none');

    // this.getComposer().getMenu().find('.compose-activator').each(function(id,element) {
    scriptJquery('#'+this.getComposer().getMenu().selector).find('.compose-activator').each(function(id,element) {
      element.css('display', 'none');
    });

    if (scriptJquery('#compose-photo-form-fancy-file').length) {
      scriptJquery('#compose-photo-form-fancy-file').addClass('dnone');
    }
    switch( $type(this.options.loadingImage) ) {
      case 'element':
        break;
      case 'string':
        scriptJquery.crtEle('img', {
          'id': 'compose-' + this.getName() + '-loading-image',
          'class': 'compose-loading-image',
          'src': this.options.loadingImage,
        });
        // this.elements.loadingImage = new Asset.image(this.options.loadingImage, {
        //   'id' : 'compose-' + this.getName() + '-loading-image',
        //   'class' : 'compose-loading-image'
        // });
        break;
      default:
        scriptJquery.crtEle('img', {
              'id': 'compose-' + this.getName() + '-loading-image',
              'class': 'compose-loading-image',
              'src': 'loading.gif',
            });
        // this.elements.loadingImage = new Asset.image('loading.gif', {
        //   'id' : 'compose-' + this.getName() + '-loading-image',
        //   'class' : 'compose-loading-image'
        // });
        break;
    }
  }

  this.deactivate = function() {
    if( !this.active ) return;
    this.active = false;

    this.reset();
    if (scriptJquery('#compose-photo-form-fancy-file').length) {
      scriptJquery('#compose-photo-form-fancy-file').removeClass('dnone');
    }
    this.getComposer().getTray().css('display', 'none');
    this.getComposer().getMenu().css('display', '');
    var submitButtonEl = scriptJquery(this.getComposer().options.submitElement);
    if( submitButtonEl ) {
      submitButtonEl.css('display', '');
    }
    this.getComposer().getMenu().find('.compose-activator').each(function(element) {
      scriptJquery(element).css('display', '');
    });

    this.getComposer().getMenu().attr('style', '');

    this.getComposer().signalPluginReady(false);
  }

  this.ready = function() {
    this.getComposer().signalPluginReady(true);
    this.getComposer().getMenu().css('display', '');

    var submitEl = scriptJquery(this.getComposer().options.submitElement);
    if( submitEl ) {
      submitEl.css('display', '');
    }
  }


  // Utility

  this.makeActivator = function() {
    if( !this.elements.activator ) {
      this.elements.activator = scriptJquery.crtEle('a', {
        'id' : 'compose-' + this.getName() + '-activator',
        'class' : 'compose-activator menu_index_'+ this.options.menuIndex,
        'href' : 'javascript:void(0);',
        'title': this._lang(this.options.title),
        // 'events' : {
        //   'click' : this.activate.bind(this)
        // }
      }).injectSeaoCustom(this.getComposer().getMenu()).click(this.activate.bind(this));
    }
  }

  this.makeMenu = function() {
    if( !this.elements.menu ) {
      var tray = this.getComposer().getTray();

      this.elements.menu = scriptJquery.crtEle('div', {
        'id' : 'compose-' + this.getName() + '-menu',
        'class' : 'compose-menu'
      }).injectSeaoCustom(tray);

      this.elements.menuTitle = scriptJquery.crtEle('span', {
        // 'html' : this._lang(this.options.title) + ' ('
      }).html(this._lang(this.options.title) + ' (').injectSeaoCustom(this.elements.menu);

      this.elements.menuClose = scriptJquery.crtEle('a', {
        'href' : 'javascript:void(0);',
        // 'html' : this._lang('cancel'),
        // 'events' : {
        //   'click' : function(e) {
        //     e.preventDefault();
        //     this.getComposer().deactivate();
        //   }.bind(this)
        // }
      }).html(this._lang('cancel')).injectSeaoCustom(this.elements.menuTitle);

      this.elements.menuTitle.appendText(')');
    }
  }
  
  this.makeBody = function() {
    if( !this.elements.body ) {
      // var tray = this.getComposer().getTray();
      var tray = scriptJquery('#'+this.getComposer().getTray().selector)
      this.elements.body = scriptJquery.crtEle('div', {
        'id' : 'compose-' + this.getName() + '-body',
        'class' : 'compose-body'
      }).injectSeaoCustom(tray);
    }
  }

  this.makeLoading = function(action) {
    if( !this.elements.loading ) {
      if( action == 'empty' ) {
        this.elements.body.empty();
      } else if( action == 'hide' ) {
        this.elements.body.getChildren().each(function(element){ element.css('display', 'none')});
      } else if( action == 'invisible' ) {
        this.elements.body.getChildren().each(function(element){ element.css('height', '0px').css('visibility', 'hidden')});
      }

      this.elements.loading = scriptJquery.crtEle('div', {
        'id' : 'compose-' + this.getName() + '-loading',
        'class' : 'compose-loading'
      }).injectSeaoCustom(this.elements.body);

      var image = this.elements.loadingImage || (scriptJquery.crtEle('img', {
        'id' : 'compose-' + this.getName() + '-loading-image',
        'class' : 'compose-loading-image'
      }));
      
      image.injectSeaoCustom(this.elements.loading);

      scriptJquery.crtEle('span', {
        'html' : this._lang('Loading...')
      }).html(this._lang('Loading...')).injectSeaoCustom(this.elements.loading);
    }
  }

  this.makeError = function(message, action) {
    if( !$type(action) ) action = 'empty';
    message = message || 'An error has occurred';
    message = this._lang(message);
    
    this.elements.error = scriptJquery.crtEle('div', {
      'id' : 'compose-' + this.getName() + '-error',
      'class' : 'compose-error',
      'html' : message
    }).html(message).injectSeaoCustom(this.elements.body);
  }

  this.makeFormInputs = function(data) {
    this.ready();
    
    this.getComposer().getInputArea().empty();

    data.type = this.getName();

    Object.entries(data).forEach(function([key,value]) {
    // $H(data).each(function(value, key) {
      this.setFormInputValue(key, value);
    }.bind(this));
    // return;
  }

  this.setFormInputValue = function(key, value) {
    // var elName = 'attachmentForm' + key.capitalize();
    var elName = 'attachmentForm' + key.replace(/\b[a-z]/g, function(match){
      return match.toUpperCase();
    });
    if( !this.elements.has(elName) ) {
      this.elements.set(elName, scriptJquery.crtEle('input', {
        'type' : 'hidden',
        'id': key,
        'name' : 'attachment[' + key + ']',
        // 'value' : value || ''
      }).val(value || '').injectSeaoCustom(this.getComposer().getInputArea()));
    }
    this.elements.get(elName).val(value);
  }

  this._lang = function() {
    try {
      if( arguments.length < 1 ) {
        return '';
      }

      var string = arguments[0];
      if( $type(this.options.lang) && $type(this.options.lang[string]) ) {
        string = this.options.lang[string];
      }

      if( arguments.length <= 1 ) {
        return string;
      }

      var args = new Array();
      for( var i = 1, l = arguments.length; i < l; i++ ) {
        args.push(arguments[i]);
      }

      return string.vsprintf(args);
    } catch( e ) {
      alert(e);
    }
  }
  
};



})(); // END NAMESPACE
