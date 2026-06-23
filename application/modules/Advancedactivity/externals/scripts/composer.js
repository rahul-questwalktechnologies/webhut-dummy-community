/* $Id: composer.js 2012-26-01 00:00:00Z SocialEngineAddOns Copyright 2011-2012 BigStep Technologies Pvt.
 Ltd. $ */



(function () { // START NAMESPACE
  var $ = 'id' in document ? document.id : window.$;
  Composer = function(element, options){
    this.elements = {};
    this.plugins = {};
    this.autogrow = null;
    this.highlighterBody = null;
    this.hiddenBody = null;
    this.options = {
      lang: {},
      overText: true,
      allowEmptyWithoutAttachment: false,
      allowEmptyWithAttachment: true,
      hideSubmitOnBlur: true,
      submitElement: false,
      userPhoto: false,
      maxAllowActivator: 100,
    };
    this.iconCodes = [];
    this.highlighterText = '';
    this.initialize = function (element, options) {
      this.options = scriptJquery.extend(this.options,options);
      this.elements = new Hash(this.elements);
      this.plugins = new Hash(this.plugins);
      this.elements.textarea = scriptJquery( '#' + element);
      this.elements.textarea.data('Composer');
      this.attach();
      this.getTray();
      this.getTopTray();
      this.getMenu();
      this.pluginReady = false;

      this.getForm().on('submit', function (e) {
        this.getForm().trigger('editorSubmit');
        this.saveContent();
        if (this.options.submitCallBack) {
          this.options.submitCallBack(this, e);
        }
      }.bind(this));
    }
    this.getMenu = function () {
      if (!$type(this.elements.menu)) {
          try {
          this.elements.menu = scriptJquery(this.options.menuElement);
        } catch(err){ console.log(err); }
        if (!$type(this.options.menuElement)) {
          this.elements.menu = scriptJquery.crtEle('div', {
            'id': 'compose-menu',
            'class': 'compose-menu'
          });
          this.elements.menu.injectSeaoCustom(this.getForm(), 'after');
        }
      }
      return this.elements.menu;
    }
    this.getActivatorContent = function () {
      if (!$type(this.elements.activatorContent)) {
        this.elements.activatorContent =  scriptJquery('#'+this.options.activatorContent);
        if (!$type(this.elements.activatorContent)) {
          this.elements.menu = scriptJquery.crtEle('div', {
            'id': 'compose-activator-content',
            'class': 'adv_post_compose_menu'
          }).injectSeaoCustom(this.getForm(), 'after');
        }
      }
      
      return this.elements.activatorContent;
    }
    this.getTopTray = function () {
      if (!$type(this.elements.topTray)) {
        this.elements.topTray = scriptJquery(this.options.topTrayElement);
        
        if (!$type(this.options.topTrayElement)) {
          this.elements.topTray = scriptJquery.crtEle('div', {
            'id': 'compose-top-tray',
            'class': 'compose-top-tray',
            'styles': {
              'display': 'none'
            }
          })
          this.elements.topTray.injectSeaoCustom(this.getForm(), 'after');
        }
      }
      return this.elements.topTray;
    }
    this.getTray = function () {
      if (!$type(this.elements.tray)) {
        try {
        this.elements.tray = scriptJquery(this.options.trayElement);
      } catch(err){  console.log(err); }
      if( !$type(this.options.trayElement)) {
        this.elements.tray = scriptJquery.crtEle('div',{
          'id' : 'compose-tray',
          'class' : 'compose-tray',
        }).css({
            'display' : 'none'
          })
        this.elements.tray.injectSeaoCustom(this.getForm(), 'after');
        }
      }
      return this.elements.tray;
    }
    this.getInputArea = function () {
      if (!$type(this.elements.inputarea)) {
        var form = this.getForm();
        this.elements.inputarea = scriptJquery.crtEle('div', {
          'styles': {
            'display': 'none'
          }
        });
        this.elements.inputarea.injectSeaoCustom(form);
      }
      return this.elements.inputarea;
    }
    this.getForm = function () {
      return this.elements.textarea.closest('form');
    }
    // Editor
    this.attach = function () {
      // Create container
      this.elements.container = scriptJquery.crtEle('div', {
        'id': 'compose-container',
        'class': 'compose-container',
        'styles': {
        }
      });
      this.elements.textarea.wrap(this.elements.container);
      // Create body
      if (this.options.userPhoto) {
        this.elements.photo = scriptJquery.crtEle('div', {
          'class': 'composer-adv-photo',
          // 'html': this.options.userPhoto,
          'styles': {
            'display': 'inline-block',
          //  'position': 'absolute',
           // 'zIndex': 20
          }
        }).html(this.options.userPhoto).injectSeaoCustom(this.elements.textarea.parent().parent(), 'before');
        this.elements.container.parent().parent().addClass('adv-photo');
      }

      this.elements.body = this.elements.textarea;
      this.addHighlighter();
      // Attach blur event
      var self = this;
      var foucsMethod = function () {
        if (!self.getForm().hasClass('adv-active')) {
          self.elements.body.html('');
          self.getForm().addClass('adv-active');
          if (self.getActivatorContent().hasClass('adv_post_compose_menu_anactive'))
            self.getActivatorContent().removeClass('adv_post_compose_menu_anactive');
        }
        self.getForm().closest('.aaf_feed_box_container').addClass('aaf_feed_box_container_active');
        self.getMenu().css('display', '');
        self.getMenu().removeClass('dnone');
      };
      if (self.options.hideSubmitOnBlur) {
        this.getMenu().css('display', 'none');
        this.elements.textarea.on('focus', foucsMethod);
        if (self.options.template !== 'activator_buttons') {
          scriptJquery('#activity-post-container').on('click', foucsMethod);
        }
        // this.on((Browser.Engine.trident || Browser.Engine.webkit) ? 'editorKeyDown' : 'editorKeyPress', function (event) {
          if (!self.getForm().hasClass('adv-active')) {
            foucsMethod();
          }
        // }.bind(this));
      }
      if (self.options.template === 'activator_buttons') {
        scriptJquery('#activity-post-container').on('click', function (event) {
          if (!scriptJquery(event.target).hasClass('adv_post_close') && !scriptJquery('#feed_box').hasClass("feed_box")) {
            foucsMethod();
            self.getActivatorContent().addClass('composer_activator_expand_more_options');
            self.getActivatorContent().removeClass('composer_activator_collapse_more_options');
            scriptJquery('#feed_box').addClass("feed_box");
            if (scriptJquery('.adv_post_close'))
              scriptJquery('.adv_post_close').removeClass('dnone');
            this.focus();
            // var fx = self.getForm().data('fxScroll');
            // if (!fx && window.Fx && Fx.Scroll) {
            //   var form = self.getForm();
            //   fx = new Fx.Scroll(document.body, {
            //     transition: 'quad:out',
            //   });
            //   form.data('fvScroller', fx);
            // }
            // if (fx && window.getSize().x > 1024) {
            //   fx.toElementEdge(form, null, {y: 100});
            // }
          }
        }.bind(this));
        scriptJquery('#feed_box').on('click', function () {
          scriptJquery('#feed_box').removeClass("feed_box");
          self.getForm().closest('.aaf_feed_box_container').removeClass('aaf_feed_box_container_active');
          self.getActivatorContent().removeClass('composer_activator_expand_more_options');
          self.getActivatorContent().addClass('composer_activator_collapse_more_options');
          if (scriptJquery('.adv_post_close'))
            scriptJquery('.adv_post_close').addClass('dnone');
          scriptJquery('#composer_preview_display_tray').addClass('dnone');
          self.getMenu().addClass('dnone');
          self.close();
        }.bind(this));
      } else if (self.options.template === 'activator_top') {
        scriptJquery('#aaf_top_expand_more_options').on('click', function (event) {
          var el = scriptJquery(event.target);
          if (el.closest('.aaf_click_ignore').length != 0 ) {
            return;
          }
        console.log(el,'herere we are');
          self.getActivatorContent().toggleClass('composer_activator_expand_more_options');
          self.getActivatorContent().toggleClass('composer_activator_collapse_more_options');
        });
        scriptJquery( document).on('click', function (event) {
          var el = scriptJquery(event.target);
          if (!el || el.closest('.aaf_click_ignore') || scriptJquery(event.target).hasClass('aaf_click_ignore') || el.closest('.aaf_activaor_more') || scriptJquery(event.target).hasClass('aaf_activaor_more')) {
            return;
          }
          self.getActivatorContent().removeClass('composer_activator_expand_more_options');
          self.getActivatorContent().addClass('composer_activator_collapse_more_options');
        });
      }

      // console.log(this.highlighterBody);
      this.autogrow = new Composer.Autogrow(this.elements.body, this.highlighterBody);
      this.elements.body.designMode = 'On';
      ['MouseUp', 'MouseDown', 'ContextMenu', 'Click', 'Dblclick', 'KeyPress', 'KeyUp', 'KeyDown', 'Paste', 'Cut'].forEach(function (eventName) {
        var method = (this['editor' + eventName] || function () {
        }).bind(this);
        this.elements.body.on(eventName.toLowerCase(), method);
      }.bind(this));
      this.setContent(this.elements.textarea.val());
      // this.trigger('attach', this);
      this.prepareTag();
    }
    this.detach = function () {
      this.saveContent();
      this.textarea.css('display', '').removeClass('compose-textarea').injectSeaoCustom(this.container, 'before');
      this.container.dispose();
      this.trigger('detach', this);
      return this;
    }
    this.focus = function () {
      // needs the delay to get focus working
      setTimeout(function () {
        this.elements.textarea.css('display', '');
        // this.elements.textarea.focus();
        // this.trigger('focus', this);
        this.focus();
      }.bind(this),10);
      return this;
    }
    this.close = function () {
      // this.close();
      return this;
    }
    this.reset = function () {
      this.signalPluginReady(false);
      this.setContent('');
      this.deactivate();
    }
    this.getContent = function () {
      // return this.cleanup(this.elements.textarea.val());
      return this.elements.textarea.val();
    }
    this.setContent = function (newContent) {
      this.elements.textarea.val(newContent);
      this.autogrow.handle();
      this.extractTag();
      this.setHighlighterContent();
      return this;
    }
    this.saveContent = function () {
      this.elements.textarea.val(this.getContent());
      return this;
    }
    this.cleanup = function (html) {
      // @todo
      return unescape(html).replace(/<(br|p|div)[^<>]*?>/ig, "\r\n").replace(/<[^<>]+?>/ig, ' ');
    }
    this.getCaretPosition = function () {
      var caretPosition = 0;
      var element = this.elements.body[0];
      var caretPos = 0;
      if (typeof window.getSelection != "undefined") {
        var range = window.getSelection().getRangeAt(0);
        var caretRange = range.cloneRange();
        caretRange.selectNodeContents(element);
        caretRange.setEnd(range.endContainer, range.endOffset);
        caretPos = caretRange.toString().length;
      } else if (typeof document.selection != "undefined" && document.selection.type != "Control") {
        var range = document.selection.createRange();
        var caretRange = document.body.createTextRange();
        caretRange.expand(element);
        caretRange.setEndPoint("EndToEnd", range);
        caretPos = caretRange.text.length;
      }

      return caretPos;
    }

    //Tag code Start--------
    this.prepareTag = function () {
      this.hiddenTagContent = scriptJquery.crtEle('input', {
        'type': 'hidden'
      }).insertAfter(this.elements.body);
      // if (!this.isMobileorIE()) {
        //this.on('editorKeyDown', this.extractTag);
      // }
      this.elements.body.on('input', this.extractTag.bind(this));
      this.elements.body.on('click', this.extractTag.bind(this));
    }

    this.extractTag = function () {

      if (this.getSelectedText() !== "") {
        return;
      }
      var content = this.getContent();
      this.tagText = content;
      this.extractHashTag();
      this.getForm().trigger('editorExtractTag');
      try {
        var pos = this.getCaretPosition();
      } catch (e) {
        // Listen empty caret error.
      }

      // if (!this._supportsContentEditable()) {
      //   return;
      // }

      if ( this.tagText.trim() === '' && this.tagText.split(/\r\n|\r|\n/).length <= 2) {
        this.lastCaretPos = 0;
        return;
      }


      //this.elements.body.html(this.tagText);
      this.setCaretPosition(pos);
      // this.hiddenTagContent.val(this.hiddenTags);
    }

    this.extractHashTag = function() {
      if (!this.options.hashtagEnabled) {
        return;
      }

      var content = this.tagText;
      content = content.replace(/\<span\>\<\/span\>/ig, '');
      var hashTags = content.split(this.hashRegex);
      if (hashTags.length === 0) {
        return;
      }

      var tagString = '';
      var updateString = true;
      for (var i=0; i < hashTags.length; i++) {
        var subString = hashTags[i] || '';
        if (subString.indexOf('#') === 0 && updateString) {
          // extract hashTags
          tagString += this.getTagString(subString);
          updateString = false;
          continue;
        }
        updateString = true;
        tagString += subString;
      }

      this.tagText = tagString;
    }

    this.getTagString = function (str) {
      return '<span class="feed_composer_hashtag">' + str + '</span>';
    }

    this.getSelectedText = function() {
      var text = "";
      if (typeof window.getSelection != "undefined") {
        text = window.getSelection().toString();
      } else if (typeof document.selection != "undefined" && document.selection.type == "Text") {
        text = document.selection.createRange().text;
      }
      return text;
    }
    //Tag Code end---------

    this.setCaretPosition = function (pos) {
      if (this.elements.textarea.createTextRange) {
        var range = this.elements.textarea.createTextRange();
        range.move("character", pos);
        range.select();
      } else if (this.elements.textarea.selectionStart) {
        this.elements.textarea.focus();
        this.elements.textarea.setSelectionRange(pos, pos);
      }
    }
    this.addHighlighter = function () {
      var wapper = scriptJquery.crtEle('div', {
        'id': element + '-highlighter-wapper',
        'class': 'compose-highlighter-wapper',
      });
      wapper.injectSeaoCustom(this.elements.textarea.parent(), 'before');

      this.highlighterBody = scriptJquery.crtEle('div', {
        'id': element + '-hightlighter',
        'class': 'compose-highlighter',
        'styles': {
          'height': /*this.elements.body.size().y +*/ '0px'
        }
      });
      this.highlighterBody.injectSeaoCustom(wapper, 'bottom');
      this.hiddenBody = scriptJquery.crtEle('input', {
        'type': 'hidden'
      });
      this.hiddenBody.injectSeaoCustom(wapper);

      scriptJquery(this).on('editorKeyUp', this.setHighlighterContent);
      this.elements.body.on('input', this.setHighlighterContent.bind(this));
      this.elements.textarea.parent().css('position','relative');
    }
    this.setHighlighterContent = function () {
      var content = this.getContent();
      this.highlighterText = content;
      this.highlighterSegment = content;
      this.getForm().trigger('editorHighlighter');

      // this.trigger('editorHighlighter');
      Object.entries(this.iconCodes).forEach(function([iconCode,iconSrc]) {
        var iconSRC = ('<i class="seaocore_emoji_composer_icon" style="background-image: IMG_SRC;" rev="' + iconCode + '">' + iconCode + '</i>').replace('IMG_SRC', "url('" + iconSrc + "')");
        this.highlighterText = this.highlighterText.replace(new RegExp(iconCode, 'g'), iconSRC);
      }.bind(this));
      this.highlighterBody.html(this.highlighterText);
      this.hiddenBody.val(this.highlighterSegment);
    }
    this.getHighlightString = function (str) {
      return '<span class="aaf_feed_composer_highlight_tag">' + str + '</span>';
    }
    this.getCaretCoordinates = function (stringLength) {
      var a, b, c, d, e, f, g, h, i, j, k;
      i = this.elements.body;
      if (i.selectionEnd == null)
        return;

      if (!stringLength || stringLength > i.selectionEnd) {
        stringLength = i.selectionEnd;
      }
      g = {
        position: "absolute",
        overflow: "auto",
        whiteSpace: "pre-wrap",
        wordWrap: "break-word",
        boxSizing: "content-box",
        top: 0,
        left: 9999
      }, h = ["boxSizing", "fontFamily", "fontSize", "fontStyle", "fontVariant", "fontWeight", "height", "letterSpacing", "lineHeight", "paddingBottom", "paddingLeft", "paddingRight", "paddingTop", "textAlign", "textDecoration", "textIndent", "textTransform", "width", "wordSpacing"];

      for (j = 0, k = h.length; j < k; j++) {
        e = h[j], g[e] = i.css(e);
      }

      c = scriptJquery.crtEle('div', {styles: g}).injectSeaoCustom(i, 'after');
      b = document.createTextNode(i.value.substring(0, stringLength)), c.appendChild(b);
      d = scriptJquery.crtEle('span', {'html': "&nbsp;"}).injectSeaoCustom(c);
      a = document.createTextNode(i.value.substring(stringLength)), c.appendChild(a);
      c.scrollTop = i.scrollTop;
      f = d.getCoordinates(i.getOffsetParent());
      f.x = f.left - g.left;
      f.y = f.top - g.top;
      c.remove();
      return f;
    }
    // Add Emotion Icon
    this.attachEmotionIcon = function (icon, iconSrc) {
      var pos = this.getCaretPosition();
      var text = this.elements.textarea.val();
      var t1 = text.substring(0, pos);
      var t2 = text.substring(pos);
      var iconCode = icon.attr('data-icon');
      this.iconCodes[iconCode] = iconSrc + icon.attr('data-url');
      iconCode = ' ' + iconCode + ' ';
      t1 = t1.trim();
      this.setContent(t1 + iconCode + t2);
      this.setCaretPosition(t1.length + iconCode.length);
    }
    // Plugins

    this.addPlugin = function (plugin) {
      var key = plugin.getName();
      this.plugins.set(key, plugin);
      plugin.setComposer(this);
      return this;
    }
    this.addPlugins = function (plugins) {
      plugins.each(function (plugin) {
        this.addPlugin(plugin);
      }.bind(this));
    }
    this.getPlugin = function (name) {
      return this.plugins.get(name);
    }
    this.activate = function (name) {
      this.deactivate();
      this.getMenu().css();
      this.plugins.get(name).activate();
    }
    this.deactivate = function () {
      Object.entries(this.plugins).forEach(function([key,plugin]) {
      plugin.deactivate();
    });
      scriptJquery('#'+this.getTray().selector).empty();
      scriptJquery('#'+this.getTopTray().selector).empty();
      scriptJquery('#compose-tray').css('display','none');
      // this.getTopTray().empty();
    }
    this.signalPluginReady = function (state) {
      this.pluginReady = state;
      en4.core.runonce.trigger('changePluginReady', this);
    }
    this.hasSignalPluginReady = function () {
      return this.pluginReady;
    }
    this.hasActivePlugin = function () {
      var active = false;
      this.plugins.each(function (plugin) {
        active = active || plugin.active;
      });
      return active;
    }
    // Key events
    this.editorMouseUp = function (e) {
      // this.trigger('editorMouseUp', e);
    }
    this.editorMouseDown = function (e) {
      // this.trigger('editorMouseDown', e);
    }
    this.editorContextMenu = function (e) {
      // this.trigger('editorContextMenu', e);
    }
    this.editorClick = function (e) {
      // make images selectable and draggable in Safari
      // if (Browser.Engine.webkit) {
      //   var el = e.target;
      //   if (el.prop("tagName").toLowerCase() == 'img') {
      //     this.selection.selectNode(el);
      //   }
      // }

      // this.trigger('editorClick', e);
    }
    this.editorDoubleClick = function (e) {
      // this.trigger('editorDoubleClick', e);
    }
    this.editorKeyPress = function (e) {
      this.keyListener(e);
      // this.trigger('editorKeyPress', e);
    }
    this.editorKeyUp = function (e) {
      this.setHighlighterContent();
    }
    this.editorKeyDown = function (e) {

      // if (this.isMobileorIE()) {
      //   //this.fireEvent('editorKeyDown', e);
      //   return;
      // }
      // Work for line break
      if (e.key == 'enter') {
        var content = this.getContent();
        content = content.replace(/&nbsp;/g, ' ');
        content = content.replace(/&amp;/g, '&');
        content = content.replace(/&lt;/g, '<'); 
        content = content.replace(/&gt;/g, '>');
        var textBeforeCaret = content.substr(0, this.getCaretPos());
        var textAfterCaret = content.substr(this.getCaretPos());
        var text = textBeforeCaret.endsWith('\n') || content.trim() == '' || textAfterCaret.startsWith('\n') ? '<br>' : '<br>\n';
        this.setContent(textBeforeCaret + text + textAfterCaret);
        this.setCaretPos(textBeforeCaret.length + 1);
        this.extractTag();
        e.preventDefault();
      }

      // Handle selection with ctrl+a
      if (e.ctrlKey) {
        if (e.keyCode == 65 || e.keyCode == 97) { // 'A' or 'a'
          return;
        }
      }
      // Handle deletion with ctrl+a
      if (e.keyCode == 8 || e.keyCode == 46) {
        return;
      }
    }
    this.editorPaste = function (e) {
      getLinkContent();
      // this.trigger('editorPaste', e);
    }
    this.keyListener = function (e) {

    }
    this._lang = function () {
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
    this._supportsContentEditable = function () {
      return false;
    }
    this.initialize(element, options);
  };

  Composer.Autogrow = function(element, highlighter) {
    this.resizing = false;
    this.element = null;
    this.highlighter = null;
    this.process = false;
    this.initialize = function (element, highlighter) {
      this.element = element;
      this.highlighter = highlighter;
      this.setStyles();
      this.attach();
      this.handle();
    }
    this.setStyles = function () {
      this.element.css({
        'overflow-x': 'auto',
        'overflow-y': 'hidden',
        '-mox-box-sizing': 'border-box',
        '-ms-box-sizing': 'border-box',
        'resize': 'none'
      });
    }
    this.handle = function () {
      if (this.process) {
        return;
      }
      this.process = true;
      this.resetHeight();
      
      // if (Browser.Engine.webkit || Browser.Engine.gecko) {
        this.shrink();
      // }
      this.process = false;
    }
    this.resetHeight = function () {
      if (this.element[0].scrollHeight) {
        var newHeight = this.getHeight();
        if (newHeight !== this.element.seaogetSize().y) {
          var height = newHeight+ 'px';
          this.element.css({'height': height,'max-height':height});
          this.setHighlighterHeight(height);
        }
      } else {
        this.element.css({
          maxHeight: '',
          height: 'auto'
        });
        this.element.rows = this.element.length + 1;
      }
    }
    this.setHighlighterHeight = function (height) {
      if (this.highlighter) {
        this.highlighter.css({
          maxHeight: height,
          height: height
        });
      }
    }
    this.shrink = function () {
      var useNullHeightShrink = true;
      if (useNullHeightShrink) {
        this.element.css('height','0px');
        this.resetHeight();
      } else {
        var scrollHeight = this.element[0].scrollHeight;
        var paddingBottom = this.element.css('padding-bottom').seaotoInt();
        this.element.style.paddingBottom = paddingBottom + 1 + "px";
        var newHeight = this.getHeight() - 1;
        if (parseInt(this.element.css('max-height')) != newHeight) {
          this.element.style.paddingBottom = paddingBottom + scrollHeight + "px";
          this.element.scrollTop = 0;
          var h = _getHeight() - scrollHeight + "px";
          this.element.css('max-height',h);
        }
        this.element.css('paddingBottom',paddingBottom + 'px');
      }
    }
    this.attach = function () {
      ['keyup', 'focus', 'paste', 'cut'].forEach(function (eventName) {
        this.element.on(eventName, this.handle.bind(this));
      }.bind(this));
      // if (Browser.Engine.webkit || Browser.Engine.trident) {
        // this.element.on('scroll', this.handle.bind(this));
      // }
    }
    this.getHeight = function () {
      var height = this.element[0].scrollHeight;
      // if (Browser.Engine.gecko || Browser.Engine.trident) {
      //   height += this.element.offsetHeight - this.element.clientHeight;
      // } else
      //  if (en4.seaocore.browser.msieversion()) {
      //   height += this.element.css('border-top-width').toInt() + this.element.css('border-bottom-width').toInt();
      // } 
      // else if (Browser.Engine.presto) {
      //   height += this.element.css('padding-bottom').toInt();
      // }
      return height;
    }
    this.initialize(element, highlighter);
  };


  Composer.Plugin = {};
  Composer.Plugin.Interface = function(options){
    this.name = 'interface';
    this.active = false;
    this.composer = false;
    this.options = {
      loadingImage: en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/core/loading.gif'
    };
    this.elements = {};
    this.persistentElements = ['activator', 'loadingImage'];
    this.params = {};
    this.initialize = function (options) {
      this.params = new Hash();
      this.elements = new Hash();
      this.options = scriptJquery.extend(this.options,options);
      this.reset();
      // this.setOptions(options);
    }
    this.getName = function () {
      return this.name;
    }
    this.setComposer = function (composer) {
      this.composer = composer;
      this.attach();
      return this;
    }
    this.getComposer = function () {
      if (!this.composer)
        throw "No composer defined";
      return this.composer;
    }
    this.attach = function () {
      this.reset();
    }
    this.detach = function () {
      this.reset();
      if (this.elements.activator) {
        this.elements.activator.remove();
        this.elements.erase('menu');
      }
    }
    this.reset = function () {
      Object.entries(this.elements).forEach(function([key,element]) {
      if(!this.persistentElements.includes(key)) {
        // console.log(element,"element");
        if(scriptJquery(element).length)
          scriptJquery(element).remove();
        this.elements.erase(key);
      }
    }.bind(this));
    this.params = new Hash();
    this.elements = new Hash();
    }
    this.activate = function () {
      if (this.active)
        return;
      this.getComposer().deactivate();
      this.active = true;
      this.reset();
      this.getComposer().getTray().css('display', '');
      scriptJquery('#'+this.getComposer().getTopTray().selector).css('display', '');
      scriptJquery('#'+this.getComposer().getMenu().selector).css('display', 'none');
      var submitButtonEl = scriptJquery(this.getComposer().options.submitElement);
      if (submitButtonEl) {
        submitButtonEl.css('display', 'none');
      }

      scriptJquery('#'+this.getComposer().getMenu().selector).css('border', 'none');
      this.getComposer().getForm().addClass('adv-active');
      this.getComposer().getActivatorContent().addClass('adv_post_compose_menu_anactive');
      if (this.getName() == "questionpoll" || this.getName() == "question") {
        this.getComposer().getTray().injectSeaoCustom(this.getComposer().getForm(), "after");
      }
      switch ($type(this.options.loadingImage)) {
        case 'element':
          break;
        case 'string':
          this.elements.loadingImage = scriptJquery.crtEle('img', {
            'id' : 'compose-' + this.getName() + '-loading-image',
            'class' : 'compose-loading-image',
            'src' : this.options.loadingImage
          });
          break;
       default:
          this.elements.loadingImage = scriptJquery.crtEle('img', {
            'id' : 'compose-' + this.getName() + '-loading-image',
            'class' : 'compose-loading-image',
            'src' : en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/loading.gif',
          });
          break;
      }
      if (this.getName().indexOf('photo') >= 0 || this.getName().indexOf('music') >= 0) {
        var self = this;
        setTimeout(function () {
          if (self.elements.formFancyUpload) {
            self.elements.body.css('position', 'relative');
            self.elements.formFancyUpload.on('reposition', function (coords, box, target) {
              box.css(target.getCoordinates(self.elements.body));
            }.bind(self.elements.formFancyUpload));
          }
        }.bind(this),100);
      }
    }
    this.deactivate = function () {
      if (!this.active)
        return;
      this.active = false;
      this.reset();
      this.getComposer().getTray().css('display', 'none');
      tray = scriptJquery('#'+this.getComposer().getTopTray().selector).css('display', 'none');
      scriptJquery('#'+this.getComposer().getMenu().selector).css('display', '');
      var submitButtonEl = scriptJquery(this.getComposer().options.submitElement);
      if (submitButtonEl) {
        submitButtonEl.css('display', '');
      }
      this.getComposer().getActivatorContent().removeClass('adv_post_compose_menu_anactive');
      if (this.getName() == "questionpoll" || this.getName() == "question") {
        this.getComposer().getTray().injectSeaoCustom(scriptJquery('#'+this.getComposer().getMenu().selector), "before");
      }

      scriptJquery('#'+this.getComposer().getMenu().selector).css('','');
      this.getComposer().signalPluginReady(false);
    }
    this.ready = function () {
      this.getComposer().signalPluginReady(true);
      scriptJquery('#'+this.getComposer().getMenu().selector).css('display', '');
      var submitEl = scriptJquery(this.getComposer().options.submitElement);
      if (submitEl) {
        submitEl.css('display', '');
      }
    }
    // Utility

    this.makeActivator = function () {
      if (!this.elements.activator) {
        this.elements.activator = scriptJquery.crtEle('span', {
          'id': 'compose-' + this.getName() + '-activator',
          'class': 'compose-activator',
          'href': 'javascript:void(0);',
          // 'html': '<span>' + this._lang(this.options.title) + '</span>',
          // 'events': {
          //   'click': this.activate.bind(this)
          // }
        });
        this.elements.activator.html('<span>' + this._lang(this.options.title) + '</span>').injectSeaoCustom(this.getComposer().getActivatorContent().find(".aaf_activaor_end"), "before");
        this.elements.activator.click(this.activate.bind(this));
        create_tooltip(this).injectSeaoCustom(this.elements.activator);
        this.setActivatorPositions();
        this.setTextareaListener();
      }
    }
    this.setActivatorPositions = function () {
      var maxAllowActivator = this.getComposer().options.maxAllowActivator;
      var activatorContent = this.getComposer().getActivatorContent();
      var activators = this.getComposer().getActivatorContent().find('.compose-activator');
      if (activators.length <= maxAllowActivator) {
        activatorContent.find('.aaf_activaor_more').addClass('dnone');
        return;
      }
      activatorContent.find('.aaf_activaor_more').removeClass('dnone');

      Object.entries(scriptJquery.makeArray( activators )).forEach(function([key,activator]) {
        scriptJquery(activator).removeClass('compose-activator-collapse');
          if (key >= maxAllowActivator) {
            scriptJquery(activator).addClass('compose-activator-collapse');
          }
      });

      Object.entries(scriptJquery.makeArray( activators )).forEach(function([key,activator]) {
        scriptJquery(activator).removeClass('compose-activator-collapse')
        if (key >= maxAllowActivator) {
          scriptJquery(activator).addClass('compose-activator-collapse');
        }
      });
      if (!activatorContent.find(".more-menu-compose-activator-list")) {
        return;
      }
      activatorContent.addClass('dnone');

      /*Object.entries(scriptJquery.makeArray( activators )).forEach(function([key,activator]) {
        if (key < maxAllowActivator) {
          scriptJquery(activator).injectSeaoCustom(activatorContent.find(".aaf_activaor_end"),"after");
        } else {
          if (scriptJquery(activator).closest('.more-menu-compose-activator-list')){
            scriptJquery(activator).injectSeaoCustom(activatorContent.find(".more-menu-compose-activator-list"));
          }
        }
      }.bind(this));*/

      Object.entries(scriptJquery.makeArray( activators )).forEach(function([key,activator]) {
        if (key < maxAllowActivator) {
          // scriptJquery(activator).injectSeaoCustom(activatorContent.find(".aaf_activaor_end"), "before");
        } else {
          if (scriptJquery(activator).closest('.more-menu-compose-activator-list'))
            scriptJquery(activator).injectSeaoCustom(activatorContent.find(".more-menu-compose-activator-list"));
        }
      }.bind(this));
      activatorContent.removeClass('dnone');
    }
    this.makeTopMenu = function () {
      if (!this.elements.menu) {
        this.makeMenu();
        var tray = this.getComposer().getTopTray();
        tray = scriptJquery('#'+this.getComposer().getTopTray().selector);
        this.elements.menu.injectSeaoCustom(tray);
      }
    }
    this.makeMenu = function () {
      if (!this.elements.menu) {
        var tray = this.getComposer().getTray();
        this.elements.menu = scriptJquery.crtEle('div', {
          'id': 'compose-' + this.getName() + '-menu',
          'class': 'compose-menu'
        });
        this.elements.menu.injectSeaoCustom(scriptJquery('#'+tray.selector));
        this.elements.menuTitle = scriptJquery.crtEle('span', {
          // 'html': this._lang(this.options.title)
        }).html(this._lang(this.options.title));
        this.elements.menuTitle.injectSeaoCustom(this.elements.menu);
        this.elements.menuClose = scriptJquery.crtEle('a', {
          'href': 'javascript:void(0);',
          // 'html': this._lang('cancel'),
          'class': 'aaf-composer-cancel-menu',
          // 'events': {
          //   'click': function (e) {
          //     e.preventDefault();
          //     this.getComposer().deactivate();
          //   }.bind(this)
          // }
        });
        this.elements.menuClose.html(this._lang('cancel')).injectSeaoCustom(this.elements.menuTitle);
        this.elements.menuClose.click(function (e) {
              e.preventDefault();
              this.getComposer().deactivate();
            }.bind(this));
      //  this.elements.menuTitle.appendText(')');
        if (showVariousTabs == 0 && this.getName() == 'photo' && typeof sitealbumInstalled != 'undefined') {

          this.elements.albumMenu = scriptJquery.crtEle('div', {
            'id': 'compose-album-' + this.getName() + '-menu',
            'class': 'compose-menu aaf-compose-menu_align'
          });
          this.elements.albumMenu.injectSeaoCustom(this.elements.menu);
          this.elements.albumMenuseperator = scriptJquery.crtEle('span', {
            'class': 'aaf_media_sep',
          });
          this.elements.albumMenuseperator.injectSeaoCustom(this.elements.albumMenu);
          this.elements.albumMenuseperator.html(en4.core.language.translate("OR"));
          if (showAddPhotoInLightbox) {
            this.elements.albumMenuTitle = scriptJquery.crtEle('a', {
              'href': 'javascript:void(0)',
              'class': 'seao_smoothbox item_icon_photo',
              // 'html': this._lang(this.options.albumTitle),
              // 'events': {
              //   'click': function (e) {
              //     e.preventDefault();
              //     SmoothboxSEAO.open({
              //       class: 'seao_add_photo_lightbox',
              //       request: {
              //         url: en4.core.baseUrl + 'albums/upload/'
              //       }
              //     });
              //   }.bind(this)
              // }
            });
            this.elements.albumMenuTitle.injectSeaoCustom(this.elements.albumMenu);
            this.elements.albumMenuTitle.html(this._lang(this.options.albumTitle)).click(function (e) {
                  e.preventDefault();
                  SmoothboxSEAO.open({
                    class: 'seao_add_photo_lightbox',
                    request: {
                      url: en4.core.baseUrl + 'albums/upload/'
                    }
                  });
                }.bind(this));
          } else {
            this.elements.albumMenuTitle = scriptJquery.crtEle('a', {
              'href': 'javascript:void(0)',
              'class': 'item_icon_photo',
              // 'html': this._lang(this.options.albumTitle),
              // 'events': {
              //   'click': function (e) {
              //     e.preventDefault();
              //     window.location.href = en4.core.baseUrl + 'albums/upload/';
              //   }.bind(this)
              // }
            });
            this.elements.albumMenuTitle.injectSeaoCustom(this.elements.albumMenu);
            this.elements.albumMenuTitle.html(this._lang(this.options.albumTitle)).click(function (e) {
                  e.preventDefault();
                  window.location.href = en4.core.baseUrl + 'albums/upload/';
                }.bind(this));
          }
        }
      }
    }
    this.makeTopBody = function () {
      if (!this.elements.body) {
        this.makeBody();
        var tray = this.getComposer().getTopTray();
        tray = scriptJquery('#'+this.getComposer().getTopTray().selector);
        this.elements.body.injectSeaoCustom(tray);
      }
    }
    this.makeBody = function () {
      if (!this.elements.body) {
        var tray = this.getComposer().getTray();
        this.elements.body = scriptJquery.crtEle('div', {
          'id': 'compose-' + this.getName() + '-body',
          'class': 'compose-body'
        });
        this.elements.body.injectSeaoCustom(scriptJquery('#'+tray.selector));
        scriptJquery('#'+tray.selector).css('display','block');
      }
    }
    this.makeLoading = function (action) {
      if (!this.elements.loading) {
        if (action == 'empty') {
          this.elements.body.empty();
        } else if (action == 'hide') {
          this.elements.body.getChildren().each(function (element) {
            element.css('display', 'none')
          });
        } else if (action == 'invisible') {
          this.elements.body.getChildren().each(function (element) {
            element.css('height', '0px').css('visibility', 'hidden')
          });
        }

        this.elements.loading = scriptJquery.crtEle('div', {
          'id': 'compose-' + this.getName() + '-loading',
          'class': 'compose-loading'
        }).injectSeaoCustom(this.elements.body);
        var image = this.elements.loadingImage || (scriptJquery.crtEle('img', {
          'id': 'compose-' + this.getName() + '-loading-image',
          'class': 'compose-loading-image'
        }));
        image.injectSeaoCustom(this.elements.loading);
        scriptJquery.crtEle('span', {
          'html': this._lang('Loading...')
        }).injectSeaoCustom(this.elements.loading);
      }
    }
    this.makeError = function (message, action) {
      if (!$type(action))
        action = 'empty';
      message = message || 'An error has occurred';
      message = this._lang(message);
      this.elements.error = scriptJquery.crtEle('div', {
        'id': 'compose-' + this.getName() + '-error',
        'class': 'compose-error',
        'html': message
      }).injectSeaoCustom(this.elements.body);
    }
    this.makeFormInputs = function (data) {
      this.ready();
      this.getComposer().getInputArea().empty();
      data.type = this.getName();
      Object.entries(data).forEach(function([key,value]) {
        this.setFormInputValue(key, value);
      }.bind(this));
    }
    this.setFormInputValue = function (key, value) {
      var elName = 'attachmentForm' + key.replace(/\b[a-z]/g, function(match){
      return match.toUpperCase();
    });
    if( !this.elements.has(elName) ) {
      this.elements.set(elName,scriptJquery.crtEle('input', {
        'type' : 'hidden',
        'name' : 'attachment[' + key + ']',
        'value' : value || ''
      }).appendTo(this.getComposer().getInputArea()));
    }
    this.elements.get(elName).val(value);
    }
    this._lang = function () {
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
    this.setMdashMdot = function (name) {
      if (!scriptJquery('#composer_preview_display_tray').find('span').hasClass('mdash')) {
        this.elements.spanMdash = scriptJquery.crtEle('span', {
          'class': 'mdash',
          'html': '&mdash;',
        });
        this.elements.spanMdash.html('&mdash;').injectSeaoCustom(scriptJquery('#composer_preview_display_tray'), 'top');
      }
      if (!scriptJquery('#composer_preview_display_tray').find('span').hasClass('dot')) {
        this.elements.spanDot = scriptJquery.crtEle('span', {
          'class': 'dot',
          'html': '.',
        });
        this.elements.spanDot.html('.').injectSeaoCustom(scriptJquery('#composer_preview_display_tray'), 'bottom');
      }
      scriptJquery('#composer_preview_display_tray').removeClass('dnone');
    }
    this.resetMdashMdot = function (name) {
      if (scriptJquery('#compose-feeling-composer-display').length && scriptJquery('#compose-feeling-composer-display').html() != "") {
        return;
      }
      if (scriptJquery('#compose-checkin-composer-display').length && scriptJquery('#compose-checkin-composer-display').html() != "") {
        return;
      }
      if (scriptJquery('#friendas_tag_body_aaf_content').length && scriptJquery('#friendas_tag_body_aaf_content').html() != "") {
        return;
      }
      if(!scriptJquery('#composer_preview_display_tray').length){
         return;
      }
      if (scriptJquery('#composer_preview_display_tray').find('span') && scriptJquery('#composer_preview_display_tray').find('span').hasClass('mdash')) {
          scriptJquery('#composer_preview_display_tray').find('span').remove();
      }
      if (scriptJquery('#composer_preview_display_tray').find('span') && scriptJquery('#composer_preview_display_tray').find('span').hasClass('dot')) {
          scriptJquery('#composer_preview_display_tray').find('span').remove();
      }
      scriptJquery('#composer_preview_display_tray').addClass('dnone');
    }
    this.setTextareaListener = function () {
      scriptJquery('#advanced_activity_body').on('input', function () {
        if (this.value.length > 0 && this.value.length < composeInstance.options.textLimit && !scriptJquery('#activity-form').hasClass('compose-container-banner-image-added')) {
          scriptJquery('#activity-form').addClass('compose-container-text-decoration');
        } else {
          scriptJquery('#activity-form').removeClass('compose-container-text-decoration');
        }
      });
    }

    this.initialize(options);

  };
  // scriptJquery.extend(Element.NativeEvents, {
  //   'paste': 2,
  //   'input': 2
  // });
  // Element.Events.paste = {
  //   base: (Browser.Engine.presto || (Browser.Engine.gecko && Browser.Engine.version < 19)) ? 'input' : 'paste',
  //   condition: function (e) {
  //     this.trigger('paste', e, 1);
  //     return false;
  //   }
  // };

})(); // END NAMESPACE

var create_tooltip = function (plugin_temp) {
  return scriptJquery.crtEle('p', {
    'class': 'adv_post_compose_menu_show_tip adv_composer_tip',
  }).html(plugin_temp.options.title + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png">');
};
