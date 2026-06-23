
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereaction
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: composer_nested_comment_activity_sticker.js 2016-07-07 00:00:00 SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

(function() { // START NAMESPACE
  var $ = 'id' in document ? document.id : window.$;
  ComposerNestedComment.Plugin.Sticker = function(options) {
    this.__proto__ = new ComposerNestedComment.Plugin.Interface(options);
    this.name= 'sticker';
    this.activeIndex= 0;
    this.shouldAutoSubmit = false;
    this.clickEvent= null;
    this.scroller= null;
    this.stickersLayer= null;
    this.options= {
      title: 'Post a sticker',
      lang: {},
    }
    this.initialize= function(options) {
      this.elements = new Hash(this.elements);
      this.params = new Hash(this.params);
      // this.parent(options);
      this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
    }
    this.attach= function() {
      // this.parent();
      this.__proto__.attach.call(this);
      // this.__proto__.makeActivator.call(this);
      this.makeActivator();
      this.elements.activator.addClass('stickers_wapper_target');
      this.stickersLayer = scriptJquery('#stickers_layer_dummy').clone().injectSeaoCustom(this.elements.activator, 'after');
      this.stickersLayer.addClass('stickers_layer_content_comment');
      this.elements.activator.on('click', this.showBox.bind(this));
      this.elements.activator.off('click', this.activate);
      // this.elements.activator.on('stickerSelected', this.doProcessResponse.bind(this));
      return this;
    }
    this.refresh= function() {
      this.stickersLayer.html(scriptJquery('#stickers_layer_dummy').html());
      this.bind();
    }
    this.detach= function() {
      // this.parent();
      this.__proto__.detach.call(this);
      return this;
    }
    this.activate= function(event) {
      console.log('here we are');
      if (event) {
        if (scriptJquery(event.target).hasClass('stickers_wapper_target') || scriptJquery(event.target).closest('.stickers_wapper_target')) {
          return;
        }
      }
      if (this.active)
        return;
      var activator = this.elements.activator;
      // this.parent();
      this.__proto__.activate.call(this);
      this.makeMenu();
      this.makeBody();
      this.elements.activator = activator;
      this.elements.activator.css('display', 'none');
      // Generate form
      //this.elements.body

    }
    this.deactivate= function() {
      if (!this.active)
        return;
      var activator = this.elements.activator;
      // this.parent();
      this.__proto__.deactivate.call(this);
      this.elements.activator = activator;
      this.elements.activator.css('display', '');
    }
    this.bind= function() {
      this.stickersLayer.find('.tab').on('click', this.tabClickHandler.bind(this));

      this.stickersLayer.find('.prev,.next').on('click', this.tabsShow.bind(this));
      this.stickersLayer.find('.stickers_layer_hide').on('click', this.hideBox.bind(this));
      this.stickersLayer.find('.str_search_text input').on('keyup', this.searchHandler.bind(this));
      this.stickersLayer.find('.str_search_button').on('click', this.clickSearchHandler.bind(this));
      this.stickersLayer.find('.sticker_icons .icon').on('click', this.iconClickHandler.bind(this));
      this.stickersLayer.find('.stickers_search_clear').on('click', this.clearSearch.bind(this));
      SmoothboxSEAO.bind(this.stickersLayer);
    }
    this.clearSearch= function() {
      this.stickersLayer.find('.str_search_text input').val('');
      this.search('');
    }
    this.iconClickHandler= function(event) {
      var $icon = scriptJquery(event.target);
      if (!$icon.hasClass('icon')) {
        $icon = $icon.closest('.icon');
      }
      this.shouldAutoSubmit = true;
      this.clickEvent = event;
      // this.elements.activator.trigger('stickerSelected', $icon);
      this.doProcessResponse($icon);
      this.hideBox();
    }
    this.clickSearchHandler= function(event) {
      var target = scriptJquery(event.target);
      if(!target.hasClass('str_search_button')){
          target = target.closest('.str_search_button');
      }
      this.stickersLayer.find('.str_search_text input').val(target.attr('data-tag'));
      this.search(target.attr('data-tag'));
    }
    this.searchHandler= function(event) {
      var target = scriptJquery(event.target);
      this.search(target.attr('value'));
    }
    this.search= function(text) {
      // text = text.trim(); // .split(" ");
      this.stickersLayer.find('.str_search_not_found').addClass('dnone');
      if (!text) {
        this.stickersLayer.find('.sticker_search_icons').addClass('dnone');
        this.stickersLayer.find('.sticker_search_list').removeClass('dnone');
        this.stickersLayer.find('.stickers_search_clear').addClass('dnone');
        return;
      }
      this.stickersLayer.find('.sticker_search_icons').removeClass('dnone');
      this.stickersLayer.find('.stickers_search_clear').removeClass('dnone');
      this.stickersLayer.find('.sticker_search_list').addClass('dnone');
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
    this.tabsShow= function(event) {
      var target = scriptJquery(event.target);
      if (target.prop("tagName").toLowerCase() != 'a') {
        target = target.closest('a');
      }
      var count = this.stickersLayer.find('.stickers_tab_wapper .inline_row').length;
      var targetIndex = (target.hasClass('prev')) ? this.activeIndex - 1 : this.activeIndex + 1;
      targetIndex = targetIndex < 0 ? 0 : targetIndex;
      targetIndex = targetIndex < count ? targetIndex : count - 1;
      this.updateBoard(targetIndex);
    }
    this.updateBoard= function(index) {
      var left = 0;
      var count = this.stickersLayer.find('.stickers_tab_wapper .inline_row').length;
      this.stickersLayer.find('.stickers_tab_wapper .inline_row').each(function(el, key) {
        if (key < index) {
          left += el.offsetWidth;
        }
      }.bind(this));
      scriptJquery(this.stickersLayer.find('.stickers_tab_wapper .inline_row')[index]).addClass('row_active');
      // this.stickersLayer.find('.stickers_tab_wapper .inline_row')[index].find('.tab').click();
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
    this.hideBox= function(event) {
      console.log('hideBox');
      if (event) {
        var el = scriptJquery(event.target);
        if (el.closest('.stickers_layer').length != 0 || el.closest('.stickers_wapper_target').length != 0) {
            return;
        }
      }
      this.stickersLayer.addClass('dnone');
      this.scroller = null;
      scriptJquery( document).off('click', this.hideBox);
    }
    this.shouldShowOnBottom= function() {
      var globalFooterElement = en4.seaocore.getDomElements('footer');
      return scriptJquery( '#' + globalFooterElement).seaoGetCoordinates().top - (this.elements.activator.seaoGetCoordinates().top + 450) > 0;
    }
    this.showBox= function(event) {
      this.refresh();
      var el = scriptJquery(event.target);
      if (!el.hasClass('stickers_wapper_target')) {
        el = el.closest('.stickers_wapper_target');
      }
      scriptJquery( document).on('click', this.hideBox.bind(this));
      // dnone
      var lEl = this.stickersLayer;
      if (this.shouldShowOnBottom()) {
        this.stickersLayer.removeClass('stickers_layer_bottom');
      } else {
        this.stickersLayer.addClass('stickers_layer_bottom');
      }
      lEl.removeClass('dnone');

      // if (!this.scroller) {
      //   this.scroller = new SEAOMooVerticalScroll(this.stickersLayer.find('.stickers_icon_wapper'), this.stickersLayer.find('.stickers_icon_content'), {});
      // }
      // this.stickersLayer.find('.str_search_text input').set('value', '');
      // this.search('');
      this.updateBoard(0);
    }
    this.tabClickHandler= function(event) {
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
    this.doEditProcess= function () {
      if( this.options.attachment &&  this.options.attachment.type === 'sitereaction_sticker') {
        this.refresh();
        var iconEl = this.stickersLayer.find('[data-guid="'+ this.options.attachment.guid +'"]');
        this.doProcessResponse(iconEl);
      }
    }
    this.doProcessResponse= function(iconEl) {
      // Success
      this.activate();
      this.params.set('stikcer_guid', iconEl.attr('data-guid'));
      if (this.shouldAutoSubmit) {
        this.makeFormInputs();
        this.getComposer().getForm().trigger('submit',  new Event(this.clickEvent));
        if (scriptJquery('#nested-compose-sticker-menu').length)
            scriptJquery('#nested-compose-sticker-menu').css( 'display', 'none' );
        return;
      }
      this.elements.preview = Asset.image(iconEl.attr('data-img'), {
        'id': 'compose-sticker-preview-image',
        'class': 'compose-preview-image',
        'onload': this.doImageLoaded.bind(this)
      });
      if (scriptJquery('#nested-compose-sticker-menu').length)
        scriptJquery('#nested-compose-sticker-menu').css( 'display', 'block' );
    }
    this.doImageLoaded= function() {
      this.elements.preview.erase('width');
      this.elements.preview.erase('height');
      this.elements.preview.inject(this.elements.body);
      this.makeFormInputs();
    }
    this.makeFormInputs= function() {
      this.ready();
      this.__proto__.makeFormInputs.call(this,{
          'stikcer_guid': this.params.stikcer_guid,
        });
      // this.parent({
      //   'stikcer_guid': this.params.stikcer_guid,
      // });
    }
    this.initialize(options);

  };
})(); // END NAMESPACE
