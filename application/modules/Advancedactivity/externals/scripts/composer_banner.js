(function () {
  var $ = 'id' in document ? document.id : window.$;

  Composer.Plugin.Banner = function(options){

  this.__proto__ = new Composer.Plugin.Interface(options);

    this.name = 'banner';
    this.loaded = false;
    this.handlerSpan = null,
    this.options = {
      title: 'Add Banner',
      lang: {},
      resetBanner: null,
    };
    this.activeBannerEl = null,
    this.activator = null,
    this.defaultBanner = null,
    this.initialize = function (options) {
      this.params = new Hash(this.params);
      this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
    }
    this.loadPreReq = function () {
      if (this.options.requestOptions.banners.length > 0) {
        this.loaded = true;
        this.attach();
        return;
      }
      var self = this;
      var request = scriptJquery.ajax({
        'url': en4.core.baseUrl + 'advancedactivitys/banners/load-banners',
        method: 'get',
        dataType:'json',
        'data': {
          'format': 'json',
        },
        'success': function (responseJSON, responseHTML) {
          self.options.requestOptions.banners = responseJSON;
          self.loaded = true;
          self.attach();
        }
      });
      
    }
    this.attach = function () {
      if (!this.loaded) {
        this.loadPreReq();
        return;
      }
      this.__proto__.attach.call(this);
      this.makeActivator();
      this.activate();
      var self = this;
      this.getComposer().elements.body.on('focus', function (e) {
        if (self.options.resetBanner) {
          self.setBannerImage(self.options.resetBanner, true);
          self.options.resetBanner = null;
        }
      });
      this.getComposer().elements.body.on('close', function (e) {
        if (this.activeBannerEl) {
          this.options.resetBanner = this.activeBannerEl;
          this.setDefaultBanner();
        }
      }.bind(this));
      this.getComposer().elements.body.on('changePluginReady', function () {
        if (this.getComposer().pluginReady) {
          if (this.activeBannerEl) {
            this.options.resetBanner = this.activeBannerEl;
            this.setDefaultBanner();
          }
          this.activator.addClass('dnone');
        } else {
          if (this.options.requestOptions.feed_length >= this.getComposer().elements.body.value.length) {
            if (this.options.resetBanner) {
              this.setBannerImage(self.options.resetBanner, true);
              this.options.resetBanner = null;
            }
            this.activator.removeClass('dnone');
          }
        }
      }.bind(this));
    }
    this.makeActivator = function () {
      if (!this.activator) {
        this.activator = scriptJquery.crtEle('span', {
          'id': 'compose-' + this.getName() + '-activator',
          'class': 'compose-activator',
          'href': 'javascript:void(0);',

        }).injectSeaoCustom(this.getComposer().getForm().find('.composer_preview_display_tray'), "after");
        this.handlerSpan = scriptJquery.crtEle('div', {
          'class': 'compose-banner-handler compose-banner-activator-expand',
          // 'events': {
          //   'click': this.activate.bind(this)
          // }
        }).injectSeaoCustom(this.activator).click(this.activate.bind(this));

      }
    }
    this.activate = function () {
      if (this.active && this.bannerUl) {
        if (!this.bannerContainer.hasClass('compose-banner-handler-expand')) {
          this.bannerContainer.addClass('compose-banner-handler-expand');
          this.handlerSpan.addClass('compose-banner-activator-expand');
        } else {
          this.bannerContainer.removeClass('compose-banner-handler-expand');
          this.handlerSpan.removeClass('compose-banner-activator-expand');
        }
        return;
      }
      this.active = true;
      this.bannerContainer = scriptJquery.crtEle('div', {
        'id': 'compose-banner-container',
        'class': 'compose-banner-container compose-banner-handler-expand',
      }).injectSeaoCustom(this.activator);

      this.bannerUl = scriptJquery.crtEle('ul', {
        'id': 'compose-banner-wrapper',
        'class': 'compose-banner-wrapper',
      }).injectSeaoCustom(this.bannerContainer);
      this.bannerNoImage = scriptJquery.crtEle('li', {
        'class': 'compose-banner-image compose-banner-no-image aaf_active_banner',
        'data-source': '',
        // 'events': {
        //   'click': function (e) {
        //     this.options.resetBanner = null;
        //     this.setDefaultBanner(e);
        //   }.bind(this)
        // }
      }).injectSeaoCustom(this.bannerUl).click(function (e) {
            this.options.resetBanner = null;
            this.setDefaultBanner(e);
          }.bind(this));
      this.hiddenInput = scriptJquery.crtEle('input', {
        'id': 'feed-banner-image',
        'name': 'composer[banner][image]',
        'type': 'hidden'
      }).injectSeaoCustom(this.activator);
      this.hiddenInputColor = scriptJquery.crtEle('input', {
        'id': 'feed-banner-color',
        'name': 'composer[banner][color]',
        'type': 'hidden'
      }).injectSeaoCustom(this.activator);
      this.hiddenInputBackgroundColor = scriptJquery.crtEle('input', {
        'id': 'feed-banner-color',
        'name': 'composer[banner][background-color]',
        'type': 'hidden'
      }).injectSeaoCustom(this.activator);
      scriptJquery('#compose-tray').css('display', 'none');
      this.setTextareaListener();
      var images = this.options.requestOptions.banners;
      var defaultBannerLi;
      for (var i = 0; i < images.length; i++) {
        var className = 'compose-banner-image';
        if (images[i]['highlighted'] && images[i]['highlighted'] == 1) {
          className += " compose-banner-image-highlighted";
          delete images[i]['highlighted'];
        }
        var bannerImage = scriptJquery.crtEle('li', {
          'class': className,
          // 'events': {
          //   'click': function (e) {
          //     this.setBanner(e);
          //   }.bind(this)
          // }
        }).injectSeaoCustom(this.bannerUl).click(function (e) {
              this.setBanner(e);
            }.bind(this));
        bannerImage.data('bannerConfig', images[i]);
        bannerImage.css(images[i]);
        if (this.options.defaultBanner) {
          var defaultBanner = this.options.defaultBanner;
          if (defaultBanner.color == images[i].color && defaultBanner.backgroundColor == images[i].backgroundColor && defaultBanner.backgroundImage == images[i].backgroundImage) {
            defaultBannerLi = bannerImage;
          }
        }
      }

      if (this.options.defaultBanner && !defaultBannerLi) {
        defaultBannerLi = scriptJquery.crtEle('li', {
          'class': className,
          // 'events': {
          //   'click': function (e) {
          //     this.setBanner(e);
          //   }.bind(this)
          // }
        }).injectSeaoCustom(this.bannerUl).click(function (e) {
              this.setBanner(e);
            }.bind(this));
        defaultBannerLi.data('bannerConfig', this.options.defaultBanner);
        defaultBannerLi.css(this.options.defaultBanner);
      }
      if (this.options.defaultBanner && defaultBannerLi) {
        this.options.resetBanner = null;
        this.setBannerImage(defaultBannerLi, true);
      }
    }
    this.setBanner = function (e) {
      this.options.resetBanner = null;
      this.setBannerImage(e.target, false);
      this.getComposer().autogrow.handle();
    }
    this.reset = function () {
      this.deactivate();
    }
    this.deactivate = function () {
      if (!this.active)
        return;
      //  this.parent();
      this.setDefaultBanner();
    }
    this.setTextareaListener = function () {
      var self = this;
      this.getComposer().elements.body.on('input', function () {
        // Haha !! Blunder,but you can try.
        if (self.options.requestOptions.feed_length < this.value.length) {
          if (!self.options.resetBanner) {
            self.options.resetBanner = self.activeBannerEl;
            self.setDefaultBanner();
          }
          if (!self.activator.hasClass('dnone')) {
            self.activator.addClass('dnone');
          }
        } else {
          if (self.options.resetBanner) {
            self.setBannerImage(self.options.resetBanner, false);
            self.options.resetBanner = null;
          }
          if (!self.getComposer().pluginReady && self.activator.hasClass('dnone')) {
            self.activator.removeClass('dnone');
          }
        }
      });
    }
    this.setDefaultBanner = function (e) {
      this.getComposer().getForm().find('.adv_post_container_box').css({'backgroundImage': '', 'backgroundColor': '', color: ''}).removeClass('compose-box-banner-added');
      this.bannerUl.find('.compose-banner-image').each(function (item) {
        scriptJquery(this).removeClass('aaf_active_banner');
      });
      this.getComposer().getForm().find('.composer-adv-photo').removeClass('dnone');
      this.getComposer().getForm().removeClass('compose-container-banner-image-added');
      if (this.activeBannerEl || !!e) {
        this.getComposer().elements.textarea.focus();
      }
      if (this.getComposer().elements.textarea.val().length > 0 && this.getComposer().elements.textarea.val().length <= composeInstance.options.textLimit) {
        this.getComposer().getForm().addClass('compose-container-text-decoration');
      }
      this.hiddenInputColor.val('');
      this.hiddenInput.val('');
      this.hiddenInputBackgroundColor.val('');
      if (this.bannerNoImage)
        this.bannerNoImage.addClass('aaf_active_banner');
      this.activeBannerEl = null;
    },
    this.setBannerImage = function (element, igonreFocus) {
      var options = scriptJquery(element) ? scriptJquery(element).data('style', {}) : {};
      this.bannerUl.find('.compose-banner-image').each(function (item) {
        scriptJquery(this).removeClass('aaf_active_banner');
      });
      console.log(this.getComposer().getForm().find('.adv_post_container_box'));
      this.getComposer().getForm().find('.adv_post_container_box').css('background-image',scriptJquery(element).css('background-image'));
      this.getComposer().getForm().find('.adv_post_container_box').css('background-color',scriptJquery(element).css('background-color'));
      this.getComposer().getForm().find('.adv_post_container_box').css('color',scriptJquery(element).css('color')).addClass('compose-box-banner-added');
      this.getComposer().getForm().addClass('compose-container-banner-image-added');
      this.getComposer().getForm().find('.composer-adv-photo').addClass('dnone');
      if (this.getComposer().getForm().hasClass('compose-container-text-decoration')) {
        this.getComposer().getForm().removeClass('compose-container-text-decoration');
      }
      var url = scriptJquery(element).css('background-image');
      this.hiddenInput.val(url.replace(/"/g, "'"));
      this.hiddenInputColor.val(scriptJquery(element).css('color'));
      this.hiddenInputBackgroundColor.val(scriptJquery(element).css('background-color'));
      this.activeBannerEl = scriptJquery(element);
      scriptJquery(element).addClass('aaf_active_banner');
      this.getComposer().focus();
    }

    this.initialize(options);
  };
})();
