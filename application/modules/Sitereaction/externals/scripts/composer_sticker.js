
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

  Composer.Plugin.Sticker = function(options){
    this.__proto__ = new Composer.Plugin.Interface(options);

    this.name = 'sticker';
    this.activeIndex = 0;
    this.shouldAutoSubmit = false;
    this.clickEvent = null;
    this.activator = null;
    this.scroller = null;
    this.loaded = false;
    this.stickersLayer = null;
    this.options = {
      title: 'Post a Sticker',
      lang: {},
      attachment: {},
    }
    this.initialize = function (options) {
      this.elements = new Hash(this.elements);
      this.params = new Hash(this.params);
      this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
      // this.parent(options);
    }
    this.attach = function () {
      this.__proto__.attach.call(this);
      // this.parent();
      this.loadPreReq();
      this.makeActivator();
      this.doEditProcess();
      return this;
    }
    this.loadPreReq = function () {
      var self = this;
      var request = scriptJquery.ajax({
        'url': en4.core.baseUrl + 'sitereaction/index/load-sticker',
        method: 'get',
        dataType:'html',
        'data': {
          'format': 'html',
        },
        success: function (responseHTML) {
          scriptJquery.crtEle('div', {
            // html: responseHTML
          }).html(responseHTML).injectSeaoCustom(scriptJquery(document.body));
          self.stickersLayer = scriptJquery('#stickers_layer_dummy').clone().injectSeaoCustom(scriptJquery(document.body));
          self.stickersLayer.addClass('stickers_layer_activtiy_comment');
          self.loaded = true;
        }
      });
      
    }
    this.makeActivator = function () {
      if (!this.elements.activator) {
        this.__proto__.makeActivator.call(this);
        // this.parent();
        this.elements.activator.addClass('stickers_wapper_target aaf_click_ignore');
        this.elements.activator.on('click', this.showBox.bind(this));
        this.elements.activator.off('click', this.activate);
        // this.elements.activator.on('stickerSelected', this.doProcessResponse.bind(this));
        this.activator = this.elements.activator;
      }
    }
    this.refresh = function () {
      this.stickersLayer.html(scriptJquery('#stickers_layer_dummy').html());
      this.bind();
    }
    this.deactivate = function () {
      this.__proto__.deactivate.call(this);
      scriptJquery('#'+this.getComposer().getTopTray().selector).parent().removeClass('sticker_added');
      return this;
    }
    this.detach = function () {
      this.__proto__.detach.call(this);
      return this;
    }
    this.activate = function (event) {
      if (event) {
        if (scriptJquery(event.target).hasClass('stickers_wapper_target') || scriptJquery(event.target).closest('.stickers_wapper_target')) {
          return;
        }
      }
      if (this.active)
        return;
      this.__proto__.activate.call(this);
      this.makeMenu();
      this.makeTopBody();
    }
    this.makeMenu = function () {
      if (!this.elements.menu) {
        var tray = this.getComposer().getTopTray();
        tray = scriptJquery('#'+this.getComposer().getTopTray().selector);
        this.elements.menu = scriptJquery.crtEle('div', {
          'id': 'compose-' + this.getName() + '-menu',
          'class': 'nested-compose-menu'
        }).injectSeaoCustom(tray);

        this.elements.menuClose = scriptJquery.crtEle('a', {
          'href': 'javascript:void(0);',
          'class': 'aaf-composer-cancel-menu',
          // 'html': '',
          // 'events': {
          //   'click': function (e) {
          //     e.preventDefault();
          //     this.getComposer().deactivate();
          //   }.bind(this)
          // }
        }).html('').injectSeaoCustom(this.elements.menu).click(function (e) {
              e.preventDefault();
              this.getComposer().deactivate();
            }.bind(this));

      }
    }
    this.bind = function () {
      this.stickersLayer.on('click', function (event) {
        event.preventDefault();
        // event.preventDefault();
      });
      this.stickersLayer.find('.tab').on('click', this.tabClickHandler.bind(this));
      this.stickersLayer.find('.prev,.next').on('click', this.tabsShow.bind(this));
      this.stickersLayer.find('.stickers_layer_hide').on('click', this.hideBox.bind(this));
      this.stickersLayer.find('.str_search_text input').on('keyup', this.searchHandler.bind(this));
      this.stickersLayer.find('.str_search_button').on('click', this.clickSearchHandler.bind(this));
      this.stickersLayer.find('.sticker_icons .icon').on('click', this.iconClickHandler.bind(this));
      this.stickersLayer.find('.stickers_search_clear').on('click', this.clearSearch.bind(this));
      SmoothboxSEAO.bind(this.stickersLayer);
    }
    this.clearSearch = function () {
      this.stickersLayer.find('.str_search_text input').val('');
      this.search('');
    }
    this.iconClickHandler = function (event) {
      var $icon = scriptJquery(event.target);
      if (!$icon.hasClass('icon')) {
        $icon = $icon.parent('.icon');
      }
      this.clickEvent = event;
      this.shouldAutoSubmit = true;
      // this.activator.trigger('stickerSelected', $icon);
      this.doProcessResponse($icon);
      this.hideBox();
    }
    this.clickSearchHandler = function (event) {
      var target = scriptJquery(event.target);
      if (!target.hasClass('str_search_button')) {
        target = target.closest('.str_search_button');
      }
      this.stickersLayer.find('.str_search_text input').val(target.attr('data-tag'));
      this.search(target.attr('data-tag'));
    }
    this.searchHandler = function (event) {
      var target = scriptJquery(event.target);
      this.search(target.val());
    }
    this.search = function (text) {
      text = text.trim(); // .split(" ");
      this.stickersLayer.find('.str_search_not_found').addClass('dnone');
      if (!text) {
        this.stickersLayer.find('.sticker_search_icons').addClass('dnone');
        this.stickersLayer.find('.sticker_search_list').removeClass('dnone');
        this.stickersLayer.find('.stickers_search_clear').addClass('dnone');
        return;
      }
      this.stickersLayer.find('.sticker_search_icons').removeClass('dnone');
      this.stickersLayer.find('.sticker_search_list').addClass('dnone');
      this.stickersLayer.find('.stickers_search_clear').removeClass('dnone');
      this.stickersLayer.find('.sticker_search_icons .icon').addClass('dnone');
      this.stickersLayer.find('.sticker_search_icons .icon').each(function (key,el) {
        var title = scriptJquery(el).attr('data-title');
        if (title.search(new RegExp(text, "i")) < 0) {
          return;
        }
        scriptJquery(el).removeClass('dnone');
      });
      if (this.stickersLayer.find('.sticker_search_icons .icon.dnone').length === this.stickersLayer.find('.sticker_search_icons .icon').length) {
        this.stickersLayer.find('.str_search_not_found').removeClass('dnone');
      }
    }
    this.tabsShow = function (event) {
      // var target = scriptJquery(event.target);
      // if (target.prop("tagName").toLowerCase() != 'a') {
      //   target = target.closest('a');
      // }
      var target = scriptJquery(event.target.parentNode);
      var count = this.stickersLayer.find('.stickers_tab_wapper .inline_row').length;
      var targetIndex = (target.hasClass('prev')) ? this.activeIndex - 1 : this.activeIndex + 1;
      targetIndex = targetIndex < 0 ? 0 : targetIndex;
      targetIndex = targetIndex < count ? targetIndex : count - 1;
      this.updateBoard(targetIndex);
    }
    this.updateBoard = function (index) {
      var left = 0;
      var count = this.stickersLayer.find('.stickers_tab_wapper .inline_row').length;
      this.stickersLayer.find('.stickers_tab_wapper .inline_row').each(function (key,el) {
        if (key < index) {
          left += scriptJquery(el).seaoGetCoordinates().width;
        }
      }.bind(this));
      scriptJquery(scriptJquery(this.stickersLayer).find('.stickers_tab_wapper .inline_row')[index]).addClass('row_active');
      // scriptJquery(scriptJquery(this.stickersLayer).find('.stickers_tab_wapper .inline_row')[index]).find('.tab').click();
      if (index === 0) {
        this.stickersLayer.find('.prev').addClass('dnone');
      } else {
        this.stickersLayer.find('.prev').removeClass('dnone');
      }
      if (index === count - 1) {
        this.stickersLayer.find('.next').addClass('dnone');
      } else {
        this.stickersLayer.find('.next').removeClass('dnone');
      }

      this.stickersLayer.find('.scroll_tabs').css({
        'left': -left
      });
      this.activeIndex = index;
    }
    this.hideBox = function (event) {
      if (event) {
        var el = scriptJquery(event.target);
        if (el.closest('.stickers_layer').length != 0 || el.closest('.stickers_wapper_target').length != 0) {
            return;
        }
      }
      this.stickersLayer.addClass('dnone');
      this.scroller = null;
      scriptJquery(document).off('click', this.hideBox);
    }
    this.shouldShowOnBottom = function () {
      var globalFooterElement = en4.seaocore.getDomElements('footer');
      return scriptJquery( '#' + globalFooterElement).seaoGetCoordinates().top - (this.activator.seaoGetCoordinates().top + 450) > 0;
    }
    this.showBox = function (event) {
      if (!this.loaded) {
        return;
      }
      this.refresh();
      if (this.getComposer().options.template == 'activator_icon') {
        this.stickersLayer.css({
          left: (this.activator.seaoGetCoordinates().left - 200) + 'px',
          top: (this.activator.seaoGetCoordinates().top + 20) + 'px'
        });
        this.stickersLayer.find('.stickers_arrow').css({
          left: '200px'
        });
      } else {
        setTimeout(function () {
          this.stickersLayer.css({
            left: (this.activator.seaoGetCoordinates().left) + 'px',
            top: (this.activator.seaoGetCoordinates().top + 35) + 'px'
          });
        }.bind(this),10);
      }
      var el = scriptJquery(event.target);
      if (!el.hasClass('stickers_wapper_target')) {
        el = el.closest('.stickers_wapper_target');
      }
      scriptJquery(document).on('click', this.hideBox.bind(this));
      if (this.shouldShowOnBottom()) {
        this.stickersLayer.removeClass('stickers_layer_bottom');
      } else {
        this.stickersLayer.addClass('stickers_layer_bottom');
      }
      // dnone
      this.stickersLayer.removeClass('dnone');
      if (!this.scroller) {
        // this.scroller = new SEAOMooVerticalScroll(this.stickersLayer.find('.stickers_icon_wapper'), this.stickersLayer.find('.stickers_icon_content'), {});
      }
//      this.stickersLayer.find('.str_search_text input').set('value', '');
//      this.search('');
      this.updateBoard(0);
    }
    this.tabClickHandler = function (event) {
      event.preventDefault();
      var el = scriptJquery(event.target);
      if (!el.hasClass('tab')) {
        el = el.closest('.tab');
      }
      el.closest('.stickers_tab_wapper').find('.tab').removeClass('active');
      this.stickersLayer.find('.sticker_icons').addClass('dnone');
      this.stickersLayer.find('.' + el.attr('data-target')).removeClass('dnone');
      el.addClass('active');
      this.stickersLayer.find('.stickers_icon_wapper').css('height', '320px');
      // this.scroller.update();
    }
    this.doProcessResponse = function (iconEl) {
      // Success
      var iconEl = scriptJquery(iconEl);
      this.activate();
      this.getComposer().getTray().css('display', 'none');
      scriptJquery('#'+this.getComposer().getTopTray().selector).parent().addClass('sticker_added');
      this.params.set('stikcer_guid', iconEl.attr('data-guid'));
      this.params.set('src', iconEl.attr('data-img'));
      this.elements.body.empty();
      this.elements.stickerBody = scriptJquery.crtEle('div', {
        class: 'sticker-content-wapper'
      }).injectSeaoCustom(this.elements.body);
      this.elements.menuClose.injectSeaoCustom(this.elements.stickerBody);
      this.elements.preview = scriptJquery.crtEle('img', {
        'id': 'compose-activity-sticker-preview-image',
        'class': 'compose-preview-image',
        'src': iconEl.attr('data-img'),
        // 'onload': this.doImageLoaded.bind(this)
      });
      this.doImageLoaded();
      if (this.activator && this.activator.closest('.more-menu-compose-activator')) {
        scriptJquery('#adv_post_container_icons').removeClass('composer_activator_expand_more_options');
        scriptJquery('#adv_post_container_icons').addClass('composer_activator_collapse_more_options');
      }
    }
    this.doImageLoaded = function () {
      this.elements.preview.remove('width');
      this.elements.preview.remove('height');
      this.elements.preview.injectSeaoCustom(this.elements.stickerBody);
      this.getComposer().autogrow.handle();
      this.makeFormInputs();
    }
    this.makeFormInputs = function () {
      this.ready();
      if (document.getElementsByName("attachment[stikcer_guid]")[0]) {
        document.getElementsByName("attachment[stikcer_guid]")[0].value = this.params.stikcer_guid;
        document.getElementsByName("attachment[src]")[0].value = this.params.src;
      } else {
      this.__proto__.makeFormInputs.call(this,{
          'stikcer_guid': this.params.stikcer_guid,
          'src': this.params.src
        });

        // this.parent({
        //   'stikcer_guid': this.params.stikcer_guid,
        //   'src': this.params.src
        // });
      }
    }
    this.initialize(options);
  };
})(); // END NAMESPACE
