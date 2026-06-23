
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereaction
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: composer_photo.js 2016-07-07 00:00:00 SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

(function () { // START NAMESPACE
  var $ = 'id' in document ? document.id : window.$;

  Composer.Plugin.Gif = function(options = {}){
    this.__proto__ = new Composer.Plugin.Interface(options);
    this.name = 'gifPhoto';
    this.activeIndex = 0;
    this.shouldAutoSubmit = false;
    this.clickEvent = null;
    this.activator = null;
    this.scroller = null;
    this.loaded = false;
    this.attachment = false;
    this.gifsLayer = null;
    this.options = {
      title: 'Add GIF',
      lang: {},
      attachment: {},
      allowGiphySearch: true
    };
    this.requestCount = 0;
    this.giphySearchResult = {};
    this.targetSettingno = 1;
    this.initialize = function (options) {
      this.elements = new Hash(this.elements);
      this.params = new Hash(this.params);
      this.__proto__.initialize.call(this, scriptJquery.extend(options, this.__proto__.options));
    };
    this.attach = function () {
      this.__proto__.attach.call(this);
      this.loadPreReq();
      this.makeActivator();
//      this.doEditProcess();
      return this;
    };
    this.loadPreReq = function () {
      var self = this;
      var request = scriptJquery.ajax({
        'url': en4.core.baseUrl + 'sitegifplayer/index/load-gif',
        method: 'get',
        'data': {
          'format': 'html',
        },
        success: function (responseHTML) {
          scriptJquery.crtEle('div', {
          }).html(responseHTML).injectSeaoCustom(document.body);
          self.gifsLayer = scriptJquery('#gifs_layer_dummy').clone().injectSeaoCustom(document.body);
          self.gifsLayer.addClass('gifs_layer_activtiy_comment');
          self.loaded = true;
        }
      });
      // request.send();
    };
    this.makeActivator = function () {
      if (!this.elements.activator) {
        this.__proto__.makeActivator.call(this);
        this.elements.activator.addClass('gifs_wapper_target aaf_click_ignore');
        this.elements.activator.on('click', this.showBox.bind(this));
        this.elements.activator.off('click', this.activate);
        this.elements.activator.on('gifSelected', this.doProcessResponse.bind(this));
        this.activator = this.elements.activator;
      }
    };
    this.refresh = function () {
      this.gifsLayer.html(scriptJquery('#gifs_layer_dummy').html());
      this.bind();
    };
    this.deactivate = function () {
      this.__proto__.deactivate.call(this);
      // this.__proto__.getComposer.call(this).elements.container.parent().removeClass('gif_added');
      scriptJquery('#'+this.getComposer().getTray().selector).parent().removeClass('gif_added');
      this.attachment = false;
      return this;
    };
    this.detach = function () {
      this.__proto__.detach.call(this);
      return this;
    };
    this.activate = function (event) {
      if (event) {
        if (scriptJquery(event.target).hasClass('gifs_wapper_target') || scriptJquery(event.target).closest('.gifs_wapper_target').length) {
          return;
        }
      }
      if (this.attachment)
        return;
      this.active = false;
      this.__proto__.activate.call(this);
      this.makeMenu();
      this.makeBody();
    };
    this.makeMenu = function () {
      if (!this.elements.menu) {
        // var tray = this.__proto__.getComposer.call(this).getTray();
        var tray = scriptJquery('#'+this.getComposer().getTray().selector)
        this.elements.menu = scriptJquery.crtEle('div', {
          'id': 'compose-' + this.getName() + '-menu',
          'class': 'nested-compose-menu'
        }).injectSeaoCustom(tray);

        this.elements.menuClose = scriptJquery.crtEle('a', {
          'href': 'javascript:void(0);',
          'class': 'aaf-composer-cancel-menu'
        }).html('').on({
            'click': function (e) {
              e.stopPropagation();
              this.__proto__.getComposer.call(this).deactivate();
            }.bind(this)
          }).injectSeaoCustom(this.elements.menu);

      }
    };
    this.bind = function () {
      this.gifsLayer.on('click', function (event) {
        event.stopPropagation();
        event.preventDefault();
      });
      this.gifsLayer.find('.gifs_layer_hide').on('click', this.hideBox.bind(this));
      this.gifsLayer.find('.sitegifplayer_search_text input').on('keyup', this.searchHandler.bind(this));
      this.gifsLayer.find('.sitegifplayer_search_button').on('click', this.clickSearchHandler.bind(this));
      this.gifsLayer.find('.gif_icons .icon').on('click', this.iconClickHandler.bind(this));
      this.gifsLayer.find('.gifs_search_clear').on('click', this.clearSearch.bind(this));
    };
    this.clearSearch = function () {
      this.gifsLayer.find('.sitegifplayer_search_text input').val('');
      this.search('');
    };
    this.iconClickHandler = function (event) {
      var $icon = scriptJquery(event.target);
      if (!$icon.hasClass('icon')) {
        $icon = $icon.closest('.icon');
      }
      this.clickEvent = event;
      this.shouldAutoSubmit = true;
      this.activator.trigger('gifSelected', [$icon]);
      this.hideBox();
    };
    this.clickSearchHandler = function (event) {
      var target = scriptJquery(event.target);
      if (!target.hasClass('sitegifplayer_search_button')) {
        target = target.closest('.sitegifplayer_search_button');
      }
      this.gifsLayer.find('.sitegifplayer_search_text input').val(target.data('tag'));
      this.search(target.attr('data-tag'));
    };
    this.searchHandler = function (event) {
      var target = scriptJquery(event.target);
      if(target.attr('data-settingno'))
        this.targetSettingno = target.attr('data-settingno');
      this.search(target.val());
    };
    this.search = function (text) {
      text = text.trim(); // .split(" ");
      this.gifsLayer.find('.sitegifplayer_search_not_found').addClass('gif_dnone');
      if (!text) {
        this.gifsLayer.find('.gifs_search_clear').addClass('gif_dnone');
        return;
      }
      var self = this;
      this.gifsLayer.find('.gifs_search_clear').removeClass('gif_dnone');
      this.gifsLayer.find('.gif_search_icons .icon').addClass('gif_dnone');
      this.gifsLayer.find('.gif_search_icons .giphy-icon').remove();
      this.gifsLayer.find('.gif_search_icons .icon').each(function (index, el) {
        el = scriptJquery(el);
        var title = el.attr('data-title');
        if (title.search(new RegExp(text, "i")) < 0) {
          return;
        }
        var i = 0;
        if (i < 15 && el.find('img').length == 0) {
           en4.core.loader.clone().addClass('gif_icon_loader').injectSeaoCustom(el);
           var image = scriptJquery.crtEle('img', {
            'src' : el.attr('data-img')
           }).load(function() {
            el.empty();
            image.injectSeaoCustom(el);
           }.bind(self));
          // var image = Asset.image(el.attr('data-img'), {
          //   'onload': (function () {
          //     el.empty();
          //     image.injectSeaoCustom(el);
          //   }).bind(self)
          // });
        }
        i++;
        el.removeClass('gif_dnone');
      });

      if (this.options.allowGiphySearch == 1) {
        if((this.searchFromGiphy(text)))
          setTimeout(this.searchFromGiphy(text).bind(this), 50);
      } else {
        if (this.gifsLayer.find('.gif_search_icons .icon.gif_dnone').length === this.gifsLayer.find('.gif_search_icons .icon').length) {
          this.gifsLayer.find('.sitegifplayer_search_not_found').removeClass('gif_dnone');
        }
      }
    };
    this.searchFromGiphy = function (search) {
      var self = this;
      if ($type(self.giphySearchResult[search])) {
        self.buildFromGiphyResult(search);
      } else {
        if (search !== this.gifsLayer.find('.sitegifplayer_search_text input').val()) {
          return;
        }
        var request = scriptJquery.ajax({
          'url': en4.core.baseUrl + '?m=lite&module=sitegifplayer&action=search',
          method: 'get',
          dataType: 'json',
          'data': {
            'format': 'json',
            search: search,
          },
          beforeSend: function () {
            self.gifsLayer.find('.sitegifplayer_search_loading').removeClass('gif_dnone');
            self.requestCount++;
          },
          success: function (responseJSON) {
            self.giphySearchResult[search] = responseJSON.body;
            self.requestCount--;
            self.buildFromGiphyResult(search);
          }.bind(this)
        });
      }
    };
    this.buildFromGiphyResult = function (search) {
      var self = this;
      var data = self.giphySearchResult[search];
      if (data.length > 0 && search == this.gifsLayer.find('.sitegifplayer_search_text input').val()) {
        this.gifsLayer.find('.sitegifplayer_search_loading').addClass('gif_dnone');
        this.gifsLayer.find('.gif_search_icons .giphy-icon').remove();
        var wapper = this.gifsLayer.find('.sitegifplayer_search_not_found');
        wapper.addClass('gif_dnone');
        let admin_icons = this.gifsLayer.find('.admin_icons');
        let element = wapper;
        if(admin_icons.length && this.targetSettingno == 3) {
          element = admin_icons;
        } else {
          element = wapper;
        }
        self.giphySearchResult[search].forEach(function (row) {
          var span = scriptJquery.crtEle('span', {
            'class': 'icon giphy-icon',
            'data-guid': '',
            'data-title': search,
            'data-img': row.imgPath,
            'data-code': row.code
          }).injectSeaoCustom(element, 'before');
          en4.core.loader.clone().addClass('gif_icon_loader').injectSeaoCustom(span);
          var image = scriptJquery.crtEle('img', {
            src : row.imgPath
          }).load(function() {
            span.empty();
            image.injectSeaoCustom(span);
          }.bind(self));
          // var image = Asset.image(row.imgPath, {
          //   'onload': (function () {
          //     span.empty();
          //     image.injectSeaoCustom(span);
          //   }).bind(self)
          // });
        });
        this.gifsLayer.find('.gif_icons .giphy-icon').on('click', this.iconClickHandler.bind(this));
      } else if (this.requestCount == 0) {
        if (this.gifsLayer.find('.gif_search_icons .icon.gif_dnone').length === this.gifsLayer.find('.gif_search_icons .icon').length) {
          this.gifsLayer.find('.sitegifplayer_search_not_found').removeClass('gif_dnone');
        }
        this.gifsLayer.find('.sitegifplayer_search_loading').addClass('gif_dnone');
      }
    };
    this.hideBox = function (event) {
      if (event) {
        var el = scriptJquery(event.target);
        if (!el.hasClass('gifs_layer_hide') && el.closest('.gifs_layer').length || el.hasClass('gifs_wapper_target') || el.closest('.gifs_wapper_target').length) {
          // if (el.closest('.gifs_layer') == this.gifsLayer) {
          return;
          //  }
        }
      }
      this.gifsLayer.addClass('gif_dnone');
      if(!this.attachment) {
        this.deactivate();
      }
      this.scroller = null;
      scriptJquery(document).off('click', this.hideBox.bind(this));
    };
    this.shouldShowOnBottom = function () {
      var globalFooterElement = en4.sitegifplayer.getDomElements('footer');
      return scriptJquery('#' + globalFooterElement).seaogetPosition().y - (this.activator.seaogetPosition().y + 450) > 0;
    };
    this.showBox = function (event) {
      if (!this.loaded) {
        return;
      }
      this.active = true;
      this.refresh();
      if (this.__proto__.getComposer.call(this).options.template == 'activator_icon') {
        this.gifsLayer.css({
          left: (this.activator.seaogetPosition().x - 200) + 'px',
          top: (this.activator.seaogetPosition().y + 20) + 'px'
        });
        this.gifsLayer.find('.gifs_arrow').css({
          left: '200px'
        });
      } else {
        setTimeout(function () {
          this.gifsLayer.css({
            left: (this.activator.seaogetPosition().x) + 'px',
            top: (this.activator.seaogetPosition().y + 35) + 'px'
          });
        }.bind(this), 10);
      }
      var el = scriptJquery(event.target);
      if (!el.hasClass('gifs_wapper_target')) {
        el = el.closest('.gifs_wapper_target');
      }
      scriptJquery(document).on('click', this.hideBox.bind(this));
      if (this.shouldShowOnBottom()) {
        this.gifsLayer.removeClass('gifs_layer_bottom');
      } else {
        this.gifsLayer.addClass('gifs_layer_bottom');
      }
      var self = this;
      this.gifsLayer.find('.gif_search_icons .giphy-icon').remove();
      this.gifsLayer.find('.gif_search_icons .icon').addClass('gif_dnone');
      var loadImages = function () {
        var i = 0;
        var searchText = this.gifsLayer.find('.sitegifplayer_search_text input').val();
        this.gifsLayer.find('.gif_search_icons .icon').each(function (key, el) {
          el = scriptJquery(el);
          var title = el.attr('data-title');
          if (searchText && title.search(new RegExp(searchText, "i")) < 0) {
            return;
          }
          if (i < 15 && el.find('img').length == 0) {
            en4.core.loader.clone().addClass('gif_icon_loader').injectSeaoCustom(el);
            var image = scriptJquery.crtEle('img', {
              src : el.attr('data-img')
            }).load(function () {
                el.empty();
                image.injectSeaoCustom(el);
              }.bind(self));

            // var image = Asset.image(el.attr('data-img'), {
            //   'onload': (function () {
            //     el.empty();
            //     image.injectSeaoCustom(el);
            //   }).bind(self)
            // });
            el.removeClass('gif_dnone');
            i++;
          }
        });
      }.bind(this);
      loadImages();
      // gif_dnone
      this.gifsLayer.removeClass('gif_dnone');
      // if (!this.scroller) {
      //   this.scroller = new GIFMooVerticalScroll(this.gifsLayer.find('.gifs_icon_wapper'), this.gifsLayer.find('.gifs_icon_content'), {});
      //   this.scroller.seaoMooVerticalScrool = function () {
      //     var offset = 100;
      //     if ((this.scroller.content.get(0).scrollTop + this.scroller.contentHeight) >= (this.scroller.contentScrollHeight - offset)) {
      //       loadImages();
      //     }
      //   }.bind(this);
      // }
    };

    this.doProcessResponse = function (event, iconEl) {
      // Success
      this.activate();
      this.attachment = true;
      scriptJquery('#'+this.getComposer().getTray().selector).parent().addClass('gif_added');
      // this.__proto__.getComposer.call(this).elements.container.parent().addClass('gif_added');
      this.params.set('gif_guid', iconEl.attr('data-guid'));
      this.params.set('src', iconEl.attr('data-img'));
      this.params.set('code', iconEl.attr('data-code'));
      this.params.set('title', iconEl.attr('data-title'));
      this.elements.body.empty();
      this.elements.gifBody = scriptJquery.crtEle('div', {
        class: 'gif-content-wapper'
      }).injectSeaoCustom(this.elements.body);
      this.elements.menuClose.injectSeaoCustom(this.elements.gifBody);
      this.elements.preview = scriptJquery.crtEle('img', {
        'id': 'compose-activity-gif-preview-image',
        'class': 'compose-preview-image',
        'src': iconEl.attr('data-img')     
      }).load(this.doImageLoaded.bind(this));
      // this.elements.preview = Asset.image(iconEl.attr('data-img'), {
      //   'id': 'compose-activity-gif-preview-image',
      //   'class': 'compose-preview-image',
      //   'onload': this.doImageLoaded.bind(this)
      // });
      if (this.activator.length && this.activator.closest('.more-menu-compose-activator').length) {
        scriptJquery('#adv_post_container_icons').removeClass('composer_activator_expand_more_options');
        scriptJquery('#adv_post_container_icons').addClass('composer_activator_collapse_more_options');
      }
    };
    this.doImageLoaded = function () {
      this.elements.preview.css('width', '');
      this.elements.preview.css('height', '');
      this.elements.preview.injectSeaoCustom(this.elements.gifBody);
      if (this.__proto__.getComposer.call(this).autogrow) {
        this.__proto__.getComposer.call(this).autogrow.handle();
      }
      this.makeFormInputs();
    };
    this.makeFormInputs = function () {
      this.__proto__.ready.call(this);
      if (scriptJquery('[name="attachment[gif_guid]"]').length) {
        scriptJquery('[name="attachment[gif_guid]"]').val(this.params.gif_guid);
        scriptJquery('[name="attachment[src]"]').val(this.params.src);
        scriptJquery('[name="attachment[gif_code]"]').val(this.params.code);
        scriptJquery('[name="attachment[title]"]').val(this.params.title);
      } else {
        this.__proto__.makeFormInputs.call(this, {
          'gif_guid': this.params.gif_guid,
          'src': this.params.src,
          'title': this.params.title,
          'gif_code': this.params.code
        });
      }
    };

    this.initialize(options);
  };
})(); // END NAMESPACE
