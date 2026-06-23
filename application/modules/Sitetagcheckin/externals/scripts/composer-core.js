
/* $Id: composer.js 9572 2011-12-27 23:41:06Z john $ */

(function() { // START NAMESPACE

ComposerCheckin = function(element, options) {
  
  elements = {};

  plugins = {};

  options = {
    lang : {},
    overText : true,
    allowEmptyWithoutAttachment : false,
    allowEmptyWithAttachment : true,
    hideSubmitOnBlur : true,
    submitElement : false,
    useContentEditable : true
  };

  this.initialize = function(element, options) {
    scriptJquery.extend(this.options,options);
    this.elements = new Hash(this.elements);
    this.plugins = new Hash(this.plugins);
    
    this.elements.textarea = scriptJquery('#'+options.target_element);
    this.elements.textarea.data('Composer');

    this.attach();
    this.getTray();
    this.getMenu();

    this.pluginReady = false;

    this.getForm().on('submit', function(e) {
      this.getForm().trigger('editorSubmit');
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
  };

  this.getMenu = function() {
    if( !typeof(this.elements.menu) ) {
      try {
        this.elements.menu = scriptJquery(this.options.menuElement);
      } catch(err){console.log(err);}

      if( !typeof(this.elements.menu) ) {
        this.elements.menu = scriptJquery.crtEle('div',{
          'id' : 'compose-menu',
          'class' : 'compose-menu'
        }).injectSeaoCustom(this.getForm(), 'after');
      }
    }
    return this.elements.menu;
  };

  this.getTray = function() {
    if( !typeof(this.elements.tray) ) {
      try {
        this.elements.tray = scriptJquery(this.options.trayElement);
      } catch(err){console.log(err);}

      if( !typeof(this.elements.tray) ) {
        this.elements.tray =  scriptJquery.crtEle('div',{
          'id' : 'compose-tray',
          'class' : 'compose-tray'
        }).css('display', 'none').injectSeaoCustom(this.getForm(), 'after');
      }
    }
    return this.elements.tray;
  };

  this.getInputArea = function() {
    if( !typeof(this.elements.inputarea) ) {
      var form = this.elements.textarea.closest('form');
      this.elements.inputarea = scriptJquery.crtEle('div', {
      }).css('display', 'none').injectSeaoCustom(form);
    }
    return this.elements.inputarea;
  };

  this.getForm = function() {
    return this.elements.textarea.closest('form');
  };



  // Editor
  
  this.attach = function() {
    var size = this.elements.textarea.getSize();

    // Modify textarea
    this.elements.textarea.addClass('compose-textarea').css('display', 'none');

    // Create container
    this.elements.container = scriptJquery.crtEle('div', {
      'id' : 'compose-container',
      'class' : 'compose-container'
    });
    this.elements.container.wrap(this.elements.textarea);
    
    // Create body
    var supportsContentEditable = this._supportsContentEditable();
    
    if( supportsContentEditable ) {
      this.elements.body = scriptJquery.crtEle('div', {
        'class' : 'compose-content'
      })
      .css('display', 'block')
      .on('keypress', function(event) {
        if( event.key == 'a' && event.control ) {
          // FF only
          // if( Browser.Engine.gecko ) {
          //   fix_gecko_select_all_contenteditable_bug(this, event);
          // }
        }
      })
      .injectSeaoCustom(this.elements.textarea, 'before');
    } else {
      this.elements.body = this.elements.textarea;
    }
    
    // Attach blur event
    var self = this;
    this.elements.body.on('blur', function(e) {
      var curVal;
      if( supportsContentEditable ) {
        curVal = this.html().replace(/\s/, '').replace(/<[^<>]+?>/ig, '');
      } else {
        curVal = this.val().replace(/\s/, '').replace(/<[^<>]+?>/ig, '')
      }
      if( '' == curVal ) {
        if( !en4.seaocore.browser.msieversion() ) {
          if( supportsContentEditable ) {
            this.html('<br />');
          } else {
            this.val('');
          }
        }
        if( self.options.hideSubmitOnBlur ) {
          setTimeout(function() {
            if( !self.hasActivePlugin() ) {
              self.getMenu().css('display', 'none');
            }
          }, 250);
        }
      }
    });

    if( self.options.hideSubmitOnBlur ) {
      this.getMenu().css('display', 'none');
      this.elements.body.on('focus', function(e) {
        self.getMenu().css('display', '');
      });
    }

    if( supportsContentEditable ) {
      scriptJquery(this.elements.body);
      this.elements.body.contentEditable = true;
      this.elements.body.designMode = 'On';

      ['MouseUp', 'MouseDown', 'ContextMenu', 'Click', 'Dblclick', 'KeyPress', 'KeyUp', 'KeyDown'].forEach(function(eventName) {
        var method = (this['editor' + eventName] || function(){}).bind(this);
        this.elements.body.on(eventName.toLowerCase(), method);
      }.bind(this));

      this.setContent(this.elements.textarea.value);

      this.selection = new ComposerCheckin.Selection(this.elements.body);
    } else {
      this.elements.textarea.css('display', '');
    }

    if( this.options.overText ) {
      new ComposerCheckin.OverText(this.elements.body, scriptJquery.extend({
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
    }
    
    this.trigger('attach', this);
    
    /*
    this.plugins.each(function(){

    });
    */
  };

  this.detach = function() {
    this.saveContent();
    this.textarea.css('display', '').removeClass('compose-textarea').injectSeaoCustom(this.container, 'before');
    this.container.dispose();
    this.trigger('detach', this);
    return this;
  };

  this.focus = function(){
    // needs the delay to get focus working
    setTimeout(function(){
      this.elements.body.focus();
      this.trigger('focus', this);
    }, 10).bind(this);
    return this;
  };



  // Content
  
  this.getContent = function(){
    if( this._supportsContentEditable() ) {
      return this.cleanup(this.elements.body.html());
    } else {
      return this.cleanup(this.elements.body.val());
    }
  };

  this.setContent = function(newContent) {
    if( this._supportsContentEditable() ) {
      if( !newContent.trim() && !en4.seaocore.browser.msieversion() ) newContent = '<br />';
      this.elements.body.html(newContent);
    } else {
      this.elements.body.val(newContent);
    }
    return this;
  };

  this.saveContent = function(){
    if( this._supportsContentEditable() ) {
      this.elements.textarea.val(this.getContent());
    }
    return this;
  };

  this.cleanup = function(html) {
    // @todo
    return html
      .replace(/<(br|p|div)[^<>]*?>/ig, "\r\n")
      .replace(/<[^<>]+?>/ig, ' ')
      .replace(/(\r\n?|\n){3,}/ig, "\n\n")
      .trim();
  };



  // Plugins

  this.addPlugin = function(plugin) {
    var key = plugin.getName();
    this.plugins.set(key, plugin);
    plugin.setComposer(this);
    return this;
  };

  this.addPlugins = function(plugins) {
    plugins.each(function(i, plugin) {
      this.addPlugin(plugin);
    }.bind(this));
  };

  this.getPlugin = function(name) {
    return this.plugins.get(name);
  };

  this.activate = function(name) {
    this.deactivate();
    this.getMenu().css();
    this.plugins.get(name).activate();
  };

  this.deactivate = function() {
    this.plugins.each(function(i, plugin) {
      scriptJquery(plugin).deactivate();
    });
    this.getTray().empty();
  };

  this.signalPluginReady = function(state) {
    this.pluginReady = state;
  };

  this.hasActivePlugin = function() {
    var active = false;
    this.plugins.each(function(i, plugin) {
      active = active || plugin.active;
    });
    return active;
  };



  // Key events

  this.editorMouseUp = function(e){
    this.trigger('editorMouseUp', e);
  };

  this.editorMouseDown= function(e){
    this.trigger('editorMouseDown', e);
  };

  this.editorContextMenu= function(e){
    this.trigger('editorContextMenu', e);
  };

  this.editorClick= function(e){
    // make images selectable and draggable in Safari
    if (Browser != undefined && Browser.Engine.webkit){
      var el = e.target;
      if (el.get('tag') == 'img'){
        this.selection.selectNode(el);
      }
    }

    this.trigger('editorClick', e);
  };

  this.editorDoubleClick= function(e){
    this.trigger('editorDoubleClick', e);
  };

  this.editorKeyPress= function(e){
    this.keyListener(e);
    this.trigger('editorKeyPress', e);
  };

  this.editorKeyUp= function(e){
    this.trigger('editorKeyUp', e);
  };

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
        if (en4.seaocore.browser.msieversion()){
          var r = this.selection.getRange();
          var node = this.selection.getNode();
          if (node.get('tag') != 'li'){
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

    this.trigger('editorKeyDown', e);
  };

  this.keyListener= function(e){
    
  };
  

  this._lang = function() {
    try {
      if( arguments.length < 1 ) {
        return '';
      }

      var string = arguments[0];
      if( typeof(this.options.lang) && typeof(this.options.lang[string]) ) {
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
  };
  
  this._supportsContentEditable = function() {
    if( 'useContentEditable' in this.options && this.options.useContentEditable ) {
      return true;
    } else {
      return false;
    }
  }
};



ComposerCheckin.Selection = function(win) {

  this.initialize= function(win){
    this.win = win;
  };

  this.getSelection= function(){
    //this.win.focus();
    return window.getSelection();
  };

  this.getRange= function(){
    var s = this.getSelection();

    if (!s) return null;

    try {
      return s.rangeCount > 0 ? s.getRangeAt(0) : (s.createRange ? s.createRange() : null);
    } catch(e) {
      // IE bug when used in frameset
      return document.body.createTextRange();
    }
  };

  this.setRange= function(range){
    if (range.select){
      try{
        range.select();
      }catch(e){};
    } else {
      var s = this.getSelection();
      if (s.addRange){
        s.removeAllRanges();
        s.addRange(range);
      }
    }
  };

  this.selectNode= function(node, collapse){
    var r = this.getRange();
    var s = this.getSelection();

    if (r.moveToElementText){
      try{
        r.moveToElementText(node);
        r.select();
      }catch(e){};
    } else if (s.addRange){
      collapse ? r.selectNodeContents(node) : r.selectNode(node);
      s.removeAllRanges();
      s.addRange(r);
    } else {
      s.setBaseAndExtent(node, 0, node, 1);
    }

    return node;
  };

  this.isCollapsed= function(){
    var r = this.getRange();
    if (r.item) return false;
    return r.boundingWidth == 0 || this.getSelection().isCollapsed;
  };

  this.collapse= function(toStart){
    var r = this.getRange();
    var s = this.getSelection();

    if (r.select){
      r.collapse(toStart);
      r.select();
    } else {
      toStart ? s.collapseToStart() : s.collapseToEnd();
    }
  };

  this.getContent= function(){
    var r = this.getRange();
    var body = scriptJquery.crtEle('body');

    if (this.isCollapsed()) return '';

    if (r.cloneContents){
      body.appendChild(r.cloneContents());
    } else if ($defined(r.item) || $defined(r.htmlText)){
      body.set('html', r.item ? r.item(0).outerHTML : r.htmlText);
    } else {
      body.set('html', r.toString());
    }

    var content = body.get('html');
    return content;
  };

  this.getText = function(){
    var r = this.getRange();
    var s = this.getSelection();

    return this.isCollapsed() ? '' : r.text || s.toString();
  };

  this.getNode= function(){
    var r = this.getRange();

    if (!en4.seaocore.browser.msieversion()){
      var el = null;

      if (r){
        el = r.commonAncestorContainer;

        // Handle selection a image or other control like element such as anchors
        if (!r.collapsed)
          if (r.startContainer == r.endContainer)
            if (r.startOffset - r.endOffset < 2)
              if (r.startContainer.hasChildNodes())
                el = r.startContainer.childNodes[r.startOffset];

        while (typeof(el) != 'element') el = el.parentNode;
      }

      return scriptJquery(el);
    }

    return scriptJquery(r.item ? r.item(0) : r.parentElement());
  };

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


ComposerCheckin.OverText = function() {

  // this.__proto__ = new OverText({});

  this.test = function() {
    var v;
    if( !typeof(this.options.isPlainText) || !this.options.isPlainText ) {
      v = this.element.html().replace(/\s+/, '').replace(/<br.*?>/, '');
    } else {
      v = !this.parent();
    }
    return !v;
  };
  
  this.hide= function(suppressFocus, force){
    if (this.text && (this.text.isDisplayed() && (!this.element.attr('disabled') || force))){
      this.text.hide();
      this.trigger('textHide', [this.text, this.element]);
      this.pollingPaused = true;
      try {
        this.element.trigger('focus');
        this.element.focus();
      } catch(e){} //IE barfs if you call focus on hidden elements
    }
    return this;
  }

};


ComposerCheckin.Plugin = {};

ComposerCheckin.Plugin.Interface = function(options) {

  name = 'interface';

  active = false;

  composer = false;

  options = {
    loadingImage : en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/core/loading.gif'
  };
  
  elements = {};

  persistentElements = ['activator', 'loadingImage'];

  params = {};

  this.initialize = function(options) {
    this.params = new Hash();
    this.elements = new Hash();
    this.reset();
    scriptJquery.extend(this.options, options)
  };

  this.getName = function() {
    return this.name;
  };

  this.setComposer = function(composer) {
    this.composer = composer;
    this.attach();
    return this;
  };

  this.getComposer = function() {
    if( !this.composer ) throw "No composer defined";
    return this.composer;
  };

  this.attach = function() {
    this.reset();
  };

  this.detach = function() {
    this.reset();
    if( this.elements.activator ) {
      this.elements.activator.remove();
      this.elements.erase('menu');
    }
  };

  this.reset = function() {
    this.elements.each(function(key, element) {
      if( typeof(element) == 'element' && !this.persistentElements.contains(key) ) {
        element.remove();
        this.elements.erase(key);
      }
    }.bind(this));
    this.params = new Hash();
    this.elements = new Hash();
  };

  this.activate = function() {
    if( this.active ) return;
    this.active = true;

    this.reset();

    this.getComposer().getTray().css('display', '');
    this.getComposer().getMenu().css('display', 'none');
    var submitButtonEl = scriptJquery(this.getComposer().options.submitElement);
    if( submitButtonEl.length ) {
      submitButtonEl.css('display', 'none');
    }

    this.getComposer().getMenu().css('border', 'none');

    this.getComposer().getMenu().find('.compose-activator').each(function(i, element) {
      scriptJquery(element).css('display', 'none');
    });
   
    switch( typeof(this.options.loadingImage) ) {
      case 'element':
        break;
      case 'string':
        this.elements.loadingImage = new Asset.image(this.options.loadingImage, {
          'id' : 'compose-' + this.getName() + '-loading-image',
          'class' : 'compose-loading-image'
        });
        break;
      default:
        this.elements.loadingImage = new Asset.image('loading.gif', {
          'id' : 'compose-' + this.getName() + '-loading-image',
          'class' : 'compose-loading-image'
        });
        break;
    }
  };

  this.deactivate = function() {
    if( !this.active ) return;
    this.active = false;

    this.reset();

    this.getComposer().getTray().css('display', 'none');
    this.getComposer().getMenu().css('display', '');
    var submitButtonEl = $(this.getComposer().options.submitElement);
    if( submitButtonEl ) {
      submitButtonEl.css('display', '');
    }
    this.getComposer().getMenu().find('.compose-activator').each(function(i, element) {
      scriptJquery(element).css('display', '');
    });

    this.getComposer().getMenu().css();

    this.getComposer().signalPluginReady(false);
  };

  this.ready = function() {
    this.getComposer().signalPluginReady(true);
    this.getComposer().getMenu().css('display', '');

    var submitEl = scriptJquery(this.getComposer().options.submitElement);
    if( submitEl ) {
      submitEl.css('display', '');
    }
  };


  // Utility

  this.makeActivator = function() {
    if( !this.elements.activator ) {
      this.elements.activator = scriptJquery.crtEle('a', {
        'id' : 'compose-' + this.getName() + '-activator',
        'class' : 'compose-activator buttonlink',
        'href' : 'javascript:void(0);'
      })
      .html(this._lang(this.options.title))
      .on('click', this.activate.bind(this))
      .injectSeaoCustom(this.getComposer().getMenu());
    }
  };

  this.makeMenu = function() {
    if( !this.elements.menu ) {
      var tray = this.getComposer().getTray();

      this.elements.menu = scriptJquery.crtEle('div', {
        'id' : 'compose-' + this.getName() + '-menu',
        'class' : 'compose-menu'
      }).injectSeaoCustom(tray);

      this.elements.menuTitle = scriptJquery.crtEle('span', {
        'html' : this._lang(this.options.title) + ' ('
      }).injectSeaoCustom(this.elements.menu);

      this.elements.menuClose = scriptJquery.crtEle('a', {
        'href' : 'javascript:void(0);'
      })
      .html(this._lang('cancel'))
      .on('click', function(e) {
        e.preventDefault();
        e.stopPropagation();
        this.getComposer().deactivate();
      }.bind(this))
      .injectSeaoCustom(this.elements.menuTitle);

      this.elements.menuTitle.append(')');
    }
  };
  
  this.makeBody = function() {
    if( !this.elements.body ) {
      var tray = this.getComposer().getTray();
      this.elements.body = scriptJquery.crtEle('div', {
        'id' : 'compose-' + this.getName() + '-body',
        'class' : 'compose-body'
      }).injectSeaoCustom(tray);
    }
  };

  this.makeLoading = function(action) {
    if( !this.elements.loading ) {
      if( action == 'empty' ) {
        this.elements.body.empty();
      } else if( action == 'hide' ) {
        this.elements.body.children().each(function(i, element){ element.css('display', 'none')});
      } else if( action == 'invisible' ) {
        this.elements.body.children().each(function(i, element){ element.css('height', '0px').css('visibility', 'hidden')});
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
      }).injectSeaoCustom(this.elements.loading);
    }
  };

  this.makeError = function(message, action) {
    if( !typeof(action) ) action = 'empty';
    message = message || 'An error has occurred';
    message = this._lang(message);
    
    this.elements.error = scriptJquery.crtEle('div', {
      'id' : 'compose-' + this.getName() + '-error',
      'class' : 'compose-error',
      'html' : message
    }).injectSeaoCustom(this.elements.body);
  };

  this.makeFormInputs = function(data) {
    this.ready();
    
    this.getComposer().getInputArea().empty();

    data.type = this.getName();

    Object.entries(data).forEach(function([key,value]) {
      this.setFormInputValue(key, value);
    }.bind(this));

  };

  this.setFormInputValue = function(key, value) {
    var elName = 'attachmentForm' + key.capitalize();
    if( !this.elements.has(elName) ) {
      this.elements.set(elName, scriptJquery.crtEle('input', {
        'type' : 'hidden',
        'name' : 'attachment[' + key + ']'
      }).val(value || '').injectSeaoCustom(this.getComposer().getInputArea()));
    }
    this.elements.get(elName).value = value;
  };

  this._lang = function() {
    try {
      if( arguments.length < 1 ) {
        return '';
      }

      var string = arguments[0];
      if( typeof(this.options.lang) && typeof(this.options.lang[string]) ) {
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
