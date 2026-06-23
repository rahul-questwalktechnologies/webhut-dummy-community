/* $Id: core.js 2012-26-01 00:00:00Z SocialEngineAddOns Copyright 2011-2012 BigStep Technologies Pvt. Ltd. $
 */

var adfShare = 0, Share_Translate = en4.core.language.translate('ADVADV_SHARE'), maxAutoScrollAAF = 0, countScrollAAFSocial = 0, countScrollAAFFB = 0, countScrollAAFTweet = 0, countScrollAAFLinkedin = 0, countScrollAAFInstagram = 0;
en4.advancedactivity = {    
  pinboard: {
    columnWidth: 0,
    oldHtml: '',
    delay : 200,
    init: function () {
      if(window.getSize().x < 768){
          return;
      }
      if(!this.hasDisable()) {
        en4.advancedactivity.pinboard.oldHtml = scriptJquery('#activity-feed').html();
      }
      en4.advancedactivity.pinboard.attachEvents();
      en4.advancedactivity.pinboard.setLayout();
    },
    hasDisable: function() {
        return (activity_type != 1) || !scriptJquery('#activity-feed') || !scriptJquery('#activity-feed').hasClass('_feed_sections_pinboard');
    },
    setLayout: function () {
      if(this.hasDisable()) {
          return;
      }
    if (!scriptJquery('#activity-feed').html()) {
        scriptJquery('#activity-feed').css('height', '');
    } else {
        if (this.columnWidth == 0) {
          this.columnWidth = scriptJquery('#activity-feed').getSize().x / parseInt(scriptJquery('#activity-feed').getSize().x / scriptJquery('#activity-feed').find('.activity-item').getSize().x);
        }
        scriptJquery('#activity-feed').pinBoardSeaoMasonry({
            columnWidth: this.columnWidth, //224 columnWidth does not need to be set if singleMode is set to true.
            singleMode: true,
            itemSelector: '.activity-item'
        });
    }
    },
    attachEvents: function () {
      this.interval = (function() {
        if (!this.hasDisable() && this.oldHtml !== scriptJquery('#activity-feed').html()) {        
          this.setLayout();
          this.oldHtml = scriptJquery('#activity-feed').html();
        }
      }).periodical(this.delay, this);
      if(scriptJquery('.tab_layout_advancedactivity_home_feeds').length && scriptJquery('.tab_layout_advancedactivity_home_feeds').closest('ul')){
        scriptJquery('.tab_layout_advancedactivity_home_feeds').closest('ul').on('click', function () {
          en4.advancedactivity.pinboard.setLayout();
        });
      }
    }
  },
  bindEditFeed: function (action_id, composerOptions) {
    var editComposeInstance = new Composer('edit-body-' + action_id, {
      lang: composerOptions.lang,
      menuElement: 'edit_advanced_compose-menu',
      hideSubmitOnBlur: false,
      allowEmptyWithoutAttachment: composerOptions.allowEmptyWithoutAttachment,
    });
    scriptJquery(document).data('editComposeInstance' + action_id, editComposeInstance);
    if (composerOptions.inPopup == 0) {
      scriptJquery('#activity-item-' + action_id).find('.feed_item_option_edit').on('click', function (event) {

        var el = scriptJquery(event.target);
        var parent = el.closest('.activity-item');
        parent.find('.feed_item_body_content').css('display', 'none');
        parent.find('.feed_item_body_edit_content').css('display', 'block');
      });
    }
    editComposeInstance.getForm().find('.feed-edit-cancel').on('click', function (event) {
      var el = scriptJquery(event.target);
      if (composerOptions.inPopup) {
        SmoothboxSEAO.close();
      } else {
        var parent = el.closest('.activity-item');
        parent.find('.feed_item_body_edit_content').css('display', 'none');
        parent.find('.feed_item_body_content').css('display', 'block');
      }
    });

    var wapper = scriptJquery('#edit_feed_' + action_id + '_emoticons-nested-comment-icons_emoji');
    if (wapper) {
      var iconSrc = wapper.data('iconPathPrefix');
      var str = editComposeInstance.getContent();
      wapper.find(".seaocore_emoji_icon").each(function (icon) {
        var iconCode = scriptJquery(this).attr('data-icon');
        if (str.indexOf(iconCode) >= 0)
          editComposeInstance.iconCodes[iconCode] = iconSrc + scriptJquery(this).attr('data-url');
      });
      editComposeInstance.setHighlighterContent();
      wapper.find('.aaf_emoj_icon').on('click', function (event) {
        var el = scriptJquery(event.target);
        if (el.prop("tagName").toLowerCase() == 'span') {
          el = el.find('i');
        }
        wapper.addClass('dnone');
        editComposeInstance.attachEmotionIcon(el, wapper.data('iconPathPrefix'));
      });
      // wapper.on('seaoEmojiSelected', function (el) {
      //   editComposeInstance.attachEmotionIcon(el, iconSrc);
      // });
    }
    editComposeInstance.getForm().on('submit', function (event) {
      event.preventDefault();
      if (!editComposeInstance.options.allowEmptyWithoutAttachment && editComposeInstance.getContent() == '') {
        return;
      }
      // this.trigger('editorSubmit');
      var params = editComposeInstance.getForm().seaoSerializeObject();
      en4.core.request.send(scriptJquery.ajax({
        dataType:'json',
        url: editComposeInstance.getForm().attr('action'),
        data: scriptJquery.extend({
          format: 'json',
          subject: en4.core.subject.guid,
          feedSettings: window.feedAafSettings
        }, params),
        method: 'POST', //or post
        beforeSend: function () {
          editComposeInstance.getForm().find('#edit_advanced_compose-menu-buttons').empty();
          en4.core.loader.injectSeaoCustom(editComposeInstance.getForm().find('#edit_advanced_compose-menu-buttons'));
          en4.core.runonce.add(function () {
            if (composerOptions.inPopup) {
              setTimeout(function () {
                SmoothboxSEAO.close();
                hidestatusbox();
              }.bind(this),50);
            }
          });
        }
      }), {
        'force': true,
        'element': scriptJquery('#activity-item-' + action_id),
        'updateHtmlMode': 'comments'
      });
    }).bind(editComposeInstance);
  },
  addfriend: function (action_id, user_id) {
    en4.core.request.send(scriptJquery.ajax({
      url: en4.core.baseUrl + 'advancedactivity/index/add-friend',
      data: {
        format: 'json',
        action_id: action_id,
        user_id: user_id,
        subject: en4.core.subject.guid,
        feedSettings: window.feedAafSettings
      }
    }), {
      'force': true,
      'element': scriptJquery('#activity-item-' + action_id),
      'updateHtmlMode': 'comments'
    });
  },
  cancelfriend: function (action_id, user_id) {
    en4.core.request.send(scriptJquery.ajax({
      url: en4.core.baseUrl + 'advancedactivity/index/cancel-friend',
      data: {
        format: 'json',
        action_id: action_id,
        user_id: user_id,
        subject: en4.core.subject.guid,
        feedSettings: window.feedAafSettings
      }
    }), {
      'force': true,
      'element': scriptJquery('#activity-item-' + action_id),
      'updateHtmlMode': 'comments'
    });
  },
  like: function (el, action_id, comment_id, reaction) {
    var el = scriptJquery(el);
    if (!el.data('isActive', false)){
      return;
    }
    var oldHtml = el.innerHTML;
    el.data('isActive', true);
    el.innerHTML = el.attr('action-title');
    var element = el.closest('.comment-likes-activity-item');
    var hasViewPage = element.attr('id').indexOf('view') < 0 ? 0 : 1;
    en4.core.request.send(scriptJquery.ajax({
      url: en4.core.baseUrl + 'advancedactivity/index/like',
      method: 'POST',
      dataType: 'json',
      data: {
        format: 'json',
        action_id: action_id,
        comment_id: comment_id,
        subject: en4.core.subject.guid,
        isShare: adfShare,
        reaction: reaction,
        onViewPage: hasViewPage,
        feedSettings: window.feedAafSettings
      },
      success: function (response, response2, response3, response4) {
        if ((!response && !response3 && $type(options.updateHtmlElement)) || ($type(response) == 'object' && $type(response.status) && response.status == false)) {
          el.data('isActive', false);
          el.innerHTML = oldHtml;
        }
      }
    }), {
      'force': true,
      'element': element
    });
  },
  unlike: function (el, action_id, comment_id) {
    var el = scriptJquery(el);
    if (!el.data('isActive', false))
      return;
    var oldHtml = el.innerHTML;
    el.data('isActive', true);
    el.innerHTML = el.attr('action-title');
    var element = el.closest('.comment-likes-activity-item');
    var hasViewPage = element.attr('id').indexOf('view') < 0 ? 0 : 1;
    en4.core.request.send(scriptJquery.ajax({
      url: en4.core.baseUrl + 'advancedactivity/index/unlike',
      method: 'POST',
      dataType: 'json',
      data: {
        format: 'json',
        action_id: action_id,
        comment_id: comment_id,
        subject: en4.core.subject.guid,
        isShare: adfShare,
        onViewPage: hasViewPage,
        feedSettings: window.feedAafSettings
      },
      success: function (response, response2, response3, response4) {
        if ((!response && !response3 && $type(options.updateHtmlElement)) || ($type(response) == 'object' && $type(response.status) && response.status == false)) {
          el.data('isActive', false);
          el.innerHTML = oldHtml;
        }
      }
    }), {
      'force': true,
      'element': element
    });
  },
  comment: function (action_id, body, extendClass) {
    if (body.trim() == '')
    {
      return;
    }
    var show_all_comments_value = 0;
    if (typeof show_all_comments != 'undefined') {
      show_all_comments_value = show_all_comments.value;
    }
    var CommentHTML = '<div class="comments_author_photo"><a href="' + en4.user.viewer.href + '" ><img src="' + en4.user.viewer.iconUrl + '"  class="thumb_icon item_photo_user  thumb_icon"></a></div><div class="comments_info"><span class="comments_author"><a href="' + en4.user.viewer.href + '" class="sea_add_tooltip_link" rel="user 1">' + en4.user.viewer.title + '</a></span><span class="comments_body">' + body + '</span><ul class="comments_date"><li class="comments_timestamp">' + en4.advancedactivity.fewSecHTML + '</li></ul></div>';
    if (scriptJquery("#feed-comment-form-open-li_" + extendClass + action_id).length) {
      scriptJquery.crtEle('li', {
        'html': CommentHTML
      }).injectSeaoCustom(scriptJquery("#feed-comment-form-open-li_" + extendClass + action_id), 'before');
    } else {
      scriptJquery.crtEle('li', {
        'html': CommentHTML
      }).injectSeaoCustom(scriptJquery('#comment-likes-activity-item-' + extendClass + action_id).find('.comments').find('ul'));
    }

    en4.core.request.send(scriptJquery.ajax({
      url: en4.core.baseUrl + 'advancedactivity/index/comment',
      method: 'POST',
      dataType: 'json',
      data: {
        format: 'json',
        action_id: action_id,
        body: body,
        subject: en4.core.subject.guid,
        isShare: adfShare,
        show_all_comments: show_all_comments_value,
        onViewPage: extendClass,
        feedSettings: window.feedAafSettings
      }
    }), {
      'force': true,
      'element': scriptJquery('#comment-likes-activity-item-' + extendClass + action_id)
    });
  },
  attachComment: function (formElement, is_enter_submit) {
    var bind = this;
    formElement.style.display = "none";
    var hasViewPage = scriptJquery(formElement).attr('id').indexOf('view') < 0 ? 0 : 1;
    var extendClass = '';
    if (hasViewPage) {
      extendClass = 'view-';
    }
    if (is_enter_submit == 1) {
      formElement.addEventListener((en4.seaocore.browser.msieversion()) ? 'keydown' : 'keypress', function (event) {
        if (event.shift && event.key == 'Enter') {
        } else if (event.key == 'Enter') {
          event.preventDefault();
          if (formElement.body.value.trim() == '' || jQuery(formElement).attr('sendReq') == "done")
          {
            return;
          }
          bind.comment(formElement.action_id.value, formElement.body.value, extendClass);
          //       formElement.data('sendReq', true);
//          setTimeout(function() {
          formElement.body.value = '';
          formElement.style.display = "none";
//          }, 2000);
        }
      });

      // add blur event
      formElement.body.addEventListener('blur', function () {
        //  setTimeout(function(){ 
        formElement.style.display = "none";
        if (scriptJquery("#feed-comment-form-open-li_" + extendClass + formElement.action_id.value).length)
          scriptJquery("#feed-comment-form-open-li_" + extendClass + formElement.action_id.value).css( 'display', "block" );
        // },20);
      });
    }
    formElement.addEventListener('submit', function (event) {
      event.preventDefault();
      if (formElement.body.value.trim() == '' || jQuery(formElement).attr('sendReq') == "done")
      {
        return;
      }
      bind.comment(formElement.action_id.value, formElement.body.value, extendClass);
      formElement.body.value = '';
      formElement.style.display = "none";
    });
  },
  viewComments: function (action_id) {

    if (scriptJquery('#show_view_all_loading').length) {
      scriptJquery('#show_view_all_loading').css( 'display', 'block' );
    }

    if (scriptJquery('#comments_viewall').length) {
      scriptJquery('#comments_viewall').css( 'display', 'none' );
    }
    en4.core.request.send(scriptJquery.ajax({
      url: en4.core.baseUrl + 'advancedactivity/index/viewComment',
      data: {
        format: 'json',
        action_id: action_id,
        nolist: true,
        isShare: adfShare,
        feedSettings: window.feedAafSettings
      }
    }), {
      'element': scriptJquery('#activity-item-' + action_id),
      'updateHtmlMode': 'comments'
    });
  },
  viewLikes: function (action_id) {
    en4.core.request.send(scriptJquery.ajax({
      url: en4.core.baseUrl + 'advancedactivity/index/viewLike',
      data: {
        format: 'json',
        action_id: action_id,
        nolist: true,
        isShare: adfShare,
        feedSettings: window.feedAafSettings
      }
    }), {
      'element': scriptJquery('#activity-item-' + action_id),
      'updateHtmlMode': 'comments'
    });
  },
  updateCommentable: function (action_id) {
    en4.core.request.send(scriptJquery.ajax({
      url: en4.core.baseUrl + 'advancedactivity/index/update-commentable',
      data: {
        format: 'json',
        action_id: action_id,
        subject: en4.core.subject.guid,
        feedSettings: window.feedAafSettings
      }
    }), {
      'element': scriptJquery('#activity-item-' + action_id),
      'updateHtmlMode': 'comments'
    });
  },
  updateShareable: function (action_id) {
    en4.core.request.send(scriptJquery.ajax({
      url: en4.core.baseUrl + 'advancedactivity/index/update-shareable',
      data: {
        format: 'json',
        action_id: action_id,
        subject: en4.core.subject.guid,
        feedSettings: window.feedAafSettings
      }
    }), {
      'element': scriptJquery('#activity-item-' + action_id),
      'updateHtmlMode': 'comments'
    });
  },
  updateSaveFeed: function (action_id) {
    en4.core.request.send(scriptJquery.ajax({
      url: en4.core.baseUrl + 'advancedactivity/index/update-save-feed',
      data: {
        format: 'json',
        action_id: action_id,
        subject: en4.core.subject.guid,
        feedSettings: window.feedAafSettings
      }
    }), {
      'element': scriptJquery('#activity-item-' + action_id),
      'updateHtmlMode': 'comments'
    });
  },
  translateFeed: function (body) {
    if (!body)
      return;
    var userLang = navigator.language || navigator.userLanguage;
    var lang = userLang.substring(0, userLang.indexOf("-"));
    window.open("https://translate.google.com/#auto/" + lang + "/" + body, "Translated Feed", "toolbar=no, menubar=no,location=no status=1,resizable=1,width=950,height=300", "POS");
  },
  bindOnLoadForViewerFeeds: function (options) {
    var CommentLikesTooltips;
    scriptJquery('#activity-feed').find('.seao_icons_toolbar_attach').each(function (id,el) {
      if ((scriptJquery('#activity-feed').seaoGetCoordinates().right * 0.65) < scriptJquery(el).seaoGetCoordinates().left) {
        scriptJquery(el).addClass('seao_icons_toolbar_right');
      } else {
        scriptJquery(el).removeClass('seao_icons_toolbar_right');
      }
    });

    if (scriptJquery('#activity-feed').attr('class').indexOf('feed_sections_pinboard_col') !== false) {
      scriptJquery('#activity-feed').find('.seao_icons_toolbar_attach').on('mouseover', function () {
        var el = scriptJquery(this);
        if ((scriptJquery('#activity-feed').seaoGetCoordinates().right * 0.65) < el.seaoGetCoordinates().left) {
          if (el.find('.icons-toolbar-container').seaoGetCoordinates().width + el.seaoGetCoordinates().left > scriptJquery('#activity-feed').seaoGetCoordinates().right) {
            var diff = el.find('.icons-toolbar-container').seaoGetCoordinates().width - (el.seaoGetCoordinates().left + el.find('.icons-toolbar-container').seaoGetCoordinates().width - scriptJquery('#activity-feed').seaoGetCoordinates().right);
          } else {
            var diff = el.find('.icons-toolbar-container').seaoGetCoordinates().width;
          }
          el.find('.icons-toolbar-container').css('right', '-' + (diff - el.seaoGetCoordinates().width - 10) + 'px');
          el.addClass('seao_icons_toolbar_right');
        } else {
          el.removeClass('seao_icons_toolbar_right');
          el.find('.icons-toolbar-container').css('right', '');
        }
      });
    }
    if (options.allowReaction) {
      try {
        en4.sitereaction.attachReaction();
      } catch (e) {
      }
    }

    SmoothboxSEAO.bind(scriptJquery('#activity-feed'));
    // Add hover event to get likes
    scriptJquery('.comments_comment_likes').on('mouseover', function (event) {
      var el = scriptJquery(event.target);
      if (!el.retrieve('tip-loaded', false)) {
        el.data('tip-loaded', true);
        el.data('tip:title', en4.core.language.translate('Loading...'));
        el.data('tip:text', '');
        var id = el.attr('id').match(/\d+/)[0];
        // Load the likes
        var url = options.likeLoadUrl;
        var req = scriptJquery.ajax({
          url: url,
          data: {
            format: 'json',
            //type : 'core_comment',
            action_id: el.closest('li').closest('li').closest('li').attr('id').match(/\d+/)[0],
            comment_id: id
          },
          success: function (responseJSON) {
            el.data('tip:title', responseJSON.body);
            el.data('tip:text', '');
            CommentLikesTooltips.elementEnter(event, el); // Force it to update the text

          }
        });
         
      }
    });
    // Add tooltips
    CommentLikesTooltips = new Tips(scriptJquery('.comments_comment_likes'), {
      fixed: true,
      className: 'comments_comment_likes_tips',
      offset: {
        'x': 20,
        'y': 10
      }
    });
    // Enable links in comments
    scriptJquery('.comments_body').enableLinks();

  },
  resetTargetPost: function (force) {
    if (!scriptJquery('#advancedactivity_post_target_options')) {
      return;
    }
    if (!scriptJquery('#advancedactivity_post_target_options').hasClass('target_added') || force) {
      scriptJquery('#min_age').val(0);
      scriptJquery('#max_age').val(0);
      scriptJquery('#who-').attr('checked', 'checked');
      scriptJquery('#advancedactivity_post_target_options').removeClass('target_added');
      scriptJquery('.adv_button_target_post').removeClass('active');
    }
    scriptJquery('#advancedactivity_post_target_options').addClass('dnone');
  },
  resetScheduleTime: function () {
    if (!scriptJquery('#schedule_time-wrapper')) {
      return;
    }
    if (scriptJquery("#schedule_time-date").attr('value') && scriptJquery("#tab_advFeed_schedule_post").closest('.aaf_tabs_feed')) {
      getTabBaseContentFeed('schedule_post', '0');
      scriptJquery("#tab_advFeed_schedule_post").closest('.aaf_tabs_feed').parent().find('ul > li').removeClass('aaf_tab_active');
      scriptJquery("#tab_advFeed_schedule_post").addClass('aaf_tab_active');
    }
    scriptJquery('#schedule_time-date').val('');
    scriptJquery('#schedule_time-hour').val('');
    scriptJquery('#schedule_time-minute').val('');
    if (scriptJquery('#schedule_time-ampm').length)
      scriptJquery('#schedule_time-ampm').val('');
    // cal_schedule_time.calendars[0].val = null;
    // cal_schedule_time.write(cal_schedule_time.calendars[0]);
    
    // clear the schedule_time-date hidden value 
    scriptJquery('#schedule_time-wrapper').find('[name="schedule_time[date]"]').val('');
    scriptJquery('#aaf_schedule_time').addClass('dnone');
    scriptJquery('.adv_button_schedule_post').removeClass('active');
    if(scriptJquery('#composer_twitter_toggle').length)
      scriptJquery('#composer_twitter_toggle').css( 'display', 'block' );
    if(scriptJquery('#composer_facebook_toggle').length)
      scriptJquery('#composer_facebook_toggle').css( 'display', 'block' );
    if(scriptJquery('#composer_linkedin_toggle').length)
      scriptJquery('#composer_linkedin_toggle').css( 'display', 'block' );
  },
  bindEmojiIcons: function (idPrefix) {
    var wapper = scriptJquery( '#' + idPrefix + 'emoticons-nested-comment-icons_emoji');
    if (wapper) {
      wapper.remove();
    }
    wapper = scriptJquery( '#' + idPrefix + 'emoticons-nested-comment-icons_emoji_dummy');
    wapper.attr('id', idPrefix + 'emoticons-nested-comment-icons_emoji');
    wapper.css('zIndex', 1000);
    var injectSeaoCustomOffestParent = scriptJquery(document.body);
    if (SmoothboxSEAO.active) {
      injectSeaoCustomOffestParent = SmoothboxSEAO.contentHTML;
    }
    wapper.injectSeaoCustom(injectSeaoCustomOffestParent);
    wapper.data('iconPathPrefix', en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/emoji/');
    scriptJquery( '#' + idPrefix + 'adv_post_smile').on('click', function (event) {

      wapper.css({
        left: (scriptJquery( '#' + idPrefix + 'adv_post_smile').offset().left - 293) + 'px',
        top: (scriptJquery( '#' + idPrefix + 'adv_post_smile').offset().top + 35) + 'px'
      });
      if (wapper.data('iconsLoaded', false)) {
        var path = en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/emoji/';
        wapper.find(".seaocore_emoji_icon").each(function (item) {
          scriptJquery(this).css('backgroundImage', 'url(' + path + scriptJquery(this).attr('data-url') + ')');
        });
        wapper.data('iconsLoaded', true);
      }
      wapper.toggleClass('dnone');

      // scriptJquery( '#' + idPrefix + 'seaocore_emoji_category').data('scrollbars').updateScrollBars();
    });
    wapper.find('.aaf_emoj_icon').on('click', function (event) {
      var el = scriptJquery(event.target);
      if (el.prop("tagName").toLowerCase() == 'span') {
        el = el.find('i');
      }
      wapper.addClass('dnone');
      composeInstance.attachEmotionIcon(el, wapper.data('iconPathPrefix'));
      // wapper.trigger('seaoEmojiSelected', el);
    });
    scriptJquery(document.body).on('click', function (event) {
      if (scriptJquery(event.target).closest('.seaoemoji_noclose').length != 0) {
        return;
      }
      if (!wapper.hasClass('dnone'))
        wapper.addClass('dnone');
    });

    wapper.find('.seaocore_emoji_tabs li').on('click', function (event) {
      event.preventDefault();
      var el = scriptJquery(event.target).prop("tagName").toLowerCase() == 'li' ? event.target : event.target.closest('li');
      el = scriptJquery(el);
      wapper.find('.seaocore_emoji_tab_content').removeClass('active');
      scriptJquery( '#' +idPrefix + 'seaocore_emoji_category_' + el.attr('data-target')).addClass('active');
      var scrollbarContent = scriptJquery( '#' + idPrefix + 'seaocore_emoji_category');
      
      // scrollbarContent.seaoscrollTo(
      //         scrollbarContent.scrollLeft(),
      //         scriptJquery( '#' +idPrefix + 'seaocore_emoji_category_' + el.attr('data-target')).offset().top - scrollbarContent.position().top
      //         );
    });
    en4.core.runonce.add(function () {
      scriptJquery('#' +idPrefix + 'seaocore_emoji_tab_emoticons').click(function() {
      //animate html body and use jQuery scrollTop
          scriptJquery('#' +idPrefix + 'seaocore_emoji_category').animate({
              scrollTop: scriptJquery('#' +idPrefix + 'seaocore_emoji_category').position().top
          }, 5);
      });
      scriptJquery('#' +idPrefix + 'seaocore_emoji_tab_nature').click(function() {
      //animate html body and use jQuery scrollTop
          scriptJquery('#' +idPrefix + 'seaocore_emoji_category').animate({
              scrollTop: scriptJquery('#' +idPrefix + 'seaocore_emoji_category_emoticons').height()
          }, 5);
      });
      scriptJquery('#' +idPrefix + 'seaocore_emoji_tab_objects').click(function() {
      //animate html body and use jQuery scrollTop
          scriptJquery('#' +idPrefix + 'seaocore_emoji_category').animate({
              scrollTop: scriptJquery('#' +idPrefix + 'seaocore_emoji_category_emoticons').height() + scriptJquery('#' +idPrefix + 'seaocore_emoji_category_nature').height()
          }, 5);
      });
      scriptJquery('#' +idPrefix + 'seaocore_emoji_tab_dingbats').click(function() {
      //animate html body and use jQuery scrollTop
          scriptJquery('#' +idPrefix + 'seaocore_emoji_category').animate({
              scrollTop: scriptJquery('#' +idPrefix + 'seaocore_emoji_category_emoticons').height() + scriptJquery('#' +idPrefix + 'seaocore_emoji_category_nature').height() + scriptJquery('#' +idPrefix + 'seaocore_emoji_category_objects').height()
          }, 5);
      });
      scriptJquery('#' +idPrefix + 'seaocore_emoji_tab_places').click(function() {
      //animate html body and use jQuery scrollTop
          scriptJquery('#' +idPrefix + 'seaocore_emoji_category').animate({
              scrollTop: scriptJquery('#' +idPrefix + 'seaocore_emoji_category_emoticons').height() + scriptJquery('#' +idPrefix + 'seaocore_emoji_category_nature').height() + scriptJquery('#' +idPrefix + 'seaocore_emoji_category_objects').height() + scriptJquery('#' +idPrefix + 'seaocore_emoji_category_dingbats').height()
          }, 5);
      });
      scriptJquery('#' +idPrefix + 'seaocore_emoji_tab_symbols').click(function() {
      //animate html body and use jQuery scrollTop
          scriptJquery('#' +idPrefix + 'seaocore_emoji_category').animate({
              scrollTop: scriptJquery('#' +idPrefix + 'seaocore_emoji_category_emoticons').height() + scriptJquery('#' +idPrefix + 'seaocore_emoji_category_nature').height() + scriptJquery('#' +idPrefix + 'seaocore_emoji_category_objects').height() + scriptJquery('#' +idPrefix + 'seaocore_emoji_category_dingbats').height() + scriptJquery('#' +idPrefix + 'seaocore_emoji_category_places').height()
          }, 5);
      });
    });

    scriptJquery( '#' + idPrefix + 'seaocore_emoji_category').scrollbars({
      scrollBarSize: 10,
      fade: true
    });
    scriptJquery( '#' + idPrefix + 'seaocore_emoji_category').on('scroll', function () {
      var activeli = '';
      wapper.find('.seaocore_emoji_tab_content').each(function (el) {
        var scrollbarContent = scriptJquery( '#' + idPrefix + 'seaocore_emoji_category');
        if (el.offset().top - scrollbarContent.position().top - 150 <= scrollbarContent.scrollTop()) {
          activeli = el.attr('id').replace(idPrefix + 'seaocore_emoji_category_', '');
        }
      });
      if (scriptJquery( '#' + idPrefix + 'seaocore_emoji_tab_' + activeli).length) {
        wapper.find('.seaocore_emoji_tabs li').removeClass('active');
        scriptJquery( '#' + idPrefix + 'seaocore_emoji_tab_' + activeli).addClass('active');
      }
    });
  }
};


var autoScrollFeedAAFEnable = 1;
var feedToolTipAAFEnable = 1;
var activity_type = 1;
var aaf_feed_type_tmp = 1;
var current_window_url = window.location.href;
var aaf_showImmediately = false;
var AdvancedactivityUpdateHandler = function(options){
  this.options = {
    debug: true,
    baseUrl: '/',
    identity: false,
    delay: 5000,
    admin: false,
    idleTimeout: 600000,
    last_id: 0,
    next_id: null,
    subject_guid: null,
    showImmediately: false,
    showloading: true
  };
  this.state = true;
  this.activestate = 1;
  this.fresh = true;
  this.lastEventTime = false;
  this.title = document.title;
  //loopId : false,

  this.initialize = function (options) {
    this.options = scriptJquery.extend(this.options,options);
  },
  this.start = function () {
    this.state = true;
    // Do idle checking
    // this.idleWatcher = new IdleWatcher(this, {
    //   timeout: this.options.idleTimeout
    // });
    // this.idleWatcher.register();
    scriptJquery(this).on({
      'onStateActive': function () {
        this._log('activity loop onStateActive');
        this.activestate = 1;
        this.state = true;
      }.bind(this),
      'onStateIdle': function () {
        this._log('activity loop onStateIdle');
        this.activestate = 0;
        this.state = false;
      }.bind(this)
    });
    this.loop();
    //this.loopId = this.loop.periodical(this.options.delay, this);
  },
  this.stop = function () {
    this.state = false;
  },
  this.checkFeedUpdate = function (action_id, subject_guid) {
    //  if (en4.core.request.isRequestActive())  return;
    var req = scriptJquery.ajax({
      dataType:'html',
      method:'post',
      url: en4.core.baseUrl + 'widget/index/name/advancedactivity.feed',
      data: {
        'format': 'html',
        'minid': this.options.last_id + 1,
        'feedOnly': true,
        'nolayout': true,
        'subject': this.options.subject_guid,
        'checkUpdate': true,
        'actionFilter': this.options.actionFilter
      },
      success: function (responseHTML) {
        if (activity_type == 1 && scriptJquery('#feed-update').length) {
          scriptJquery('#feed-update').html(responseHTML);
        }

      }

    });
    // en4.core.request.send(req, {
    //   'force': true
    // });
    req.complete(function () {
      setTimeout(function () {

        if (this.options.showImmediately && scriptJquery('#feed-update').children().length > 0) {
          scriptJquery('#feed-update').css('display', 'none');
          scriptJquery('#feed-update').empty();
          this.getFeedUpdate(this.options.next_id);
        }
      }.bind(this),50);
    }.bind(this));
    return req;
  },
  this.getFeedUpdate = function (last_id) {
    //if( en4.core.request.isRequestActive() ) return;

    var min_id = this.options.last_id + 1;
    this.options.last_id = last_id;
    document.title = this.title;
    if (scriptJquery('#update_advfeed_blink').length)
      scriptJquery('#update_advfeed_blink').css( 'display', 'none' );
    if (this.options.showloading && scriptJquery('#aaf_feed_update_loading').length)
      scriptJquery('#aaf_feed_update_loading').css( 'display', 'block' );

    var req = scriptJquery.ajax({
      dataType:'html',
      method:'post',
      url: en4.core.baseUrl + 'widget/index/name/advancedactivity.feed',
      data: {
        'format': 'html',
        'minid': min_id,
        'feedOnly': true,
        'nolayout': true,
        'getUpdate': true,
        'subject': this.options.subject_guid,
        'actionFilter': this.options.actionFilter,
        feedSettings: window.feedAafSettings
      },
      success: function (responseHTML) {
        if (scriptJquery('#aaf_feed_update_loading').length)
          scriptJquery('#aaf_feed_update_loading').css( 'display', 'none' );

        var htmlBody;
        // var jsBody;
        // Get response
        if ($type(responseHTML) == 'string') { // HTML response
          htmlBody = scriptJquery.parseHTML(responseHTML);
          // jsBody = responseJavaScript;
        }
        // An error probably occurred
        if (!responseHTML) {
          en4.core.showError(en4.core.language.translate('An error has occurred processing the request. The target may no longer exist.'));
          return;
        }

        var newUl = document.createElement('ul', {
        });
        newUl.className = "feed";
        // scriptJquery(htmlBody).injectSeaoCustom(newUl, 'top');
        // scriptJquery('#activity-feed').parent().insertBefore(newUl, scriptJquery('#activity-feed'));

        scriptJquery(htmlBody).injectSeaoCustom(newUl, 'top');
        // document.getElementById('activity-feed').parentNode.insertBefore(newUl, document.getElementById('activity-feed'));
        //Smoothbox.bind(scriptJquery( '#' + options.updateHtmlElement));
        // var feedSlide = new Fx.Slide(newUl, {
        //   resetHeight: true
        // }).hide();
        // feedSlide.slideIn();
        setTimeout(function () {
          // feedSlide.wrapper.remove();
          // if (htmlBody)
          //   htmlBody.stripScripts(true);
          // if (jsBody)
          //   eval(jsBody);
          scriptJquery(htmlBody).injectSeaoCustom(scriptJquery('#activity-feed'), 'top');
          Smoothbox.bind(scriptJquery('#activity-feed'));
          en4.core.runonce.trigger();
        }.bind(this),450);
      }
    });
    // en4.core.request.send(req, {
    //   'force': true
    // });
    return req;
  },
  this.loop = function () {
    this._log('activity update loop start');

    if (!this.state) {
      setTimeout(this.loop.bind(this),this.options.delay);
      return;
    }

    try {
      this.checkFeedUpdate().complete(function () {
        try {
          this._log('activity loop req complete');
          setTimeout(this.loop.bind(this),this.options.delay);
        } catch (e) {
          setTimeout(this.loop.bind(this),this.options.delay);
          this._log(e);
        }
      }.bind(this));
    } catch (e) {
      setTimeout(this,this.options.delay);
      // this.loop.delay(this.options.delay, this);
      this._log(e);
    }

    this._log('activity update loop stop');
  },
  // Utility
  this._log = function (object) {
    if (!this.options.debug) {
      return;
    }

    try {
      if ('console' in window && typeof (console) && 'log' in console) {
        console.log(object);
      }
    } catch (e) {
      // Silence
    }
  }

  this.initialize(options);
}

var update_freq_aaf, aaf_last_id, aaf_subjectGuid, advancedactivityUpdateHandler;
var Call_aafcheckUpdate = function () {

  en4.core.runonce.add(function () {
    try {
      advancedactivityUpdateHandler = new AdvancedactivityUpdateHandler({
        'baseUrl': en4.core.baseUrl,
        'basePath': en4.core.basePath,
        'identity': 4,
        'delay': update_freq_aaf,
        'last_id': aaf_last_id,
        'subject_guid': aaf_subjectGuid,
        'actionFilter': 'all',
        'showImmediately': aaf_showImmediately,
        'showloading': !aaf_showImmediately

      });

      setTimeout("advancedactivityUpdateHandler.start()", 1250);
      // advancedactivityUpdateHandler.start();

      window._advancedactivityUpdateHandler = advancedactivityUpdateHandler;



    } catch (e) {

      // if( $type(console) ) console.log(e);

    }

  });

}


window.addEventListener('DOMContentLoaded', function () {

  hidestatusbox();
});

var submitFormAjax = function (submitUri, dumpComposeInstance) {
  if (activity_type == 2) {
    active_submitrequest = 1;
    if (Tweet_lenght == 1) {
      en4.core.showError("<div class='aaf_show_popup'><p>" + en4.core.language.translate("Your Tweet was over 140 characters. You'll have to be more clever.") + '</p><button onclick="Smoothbox.close()">Close</button></div>');
      return;
    }
    scriptJquery("#aaf-twitter_aaf_composer_loading").css('display', 'block');
  } else {
    scriptJquery("#aaf_composer_loading").css('display', 'block');
  }
  if (!dumpComposeInstance) {
    dumpComposeInstance = composeInstance;
  }
  dumpComposeInstance.saveContent();
  currentSearchParams = dumpComposeInstance.getForm().seaoSerializeObject();
  var request = scriptJquery.ajax({
    dataType:'json',
    method:'post',
    url: submitUri,
    data: scriptJquery.extend({
      format: 'json',
      is_ajax: 1,
      activity_type: activity_type,
      method: 'post',
      subject: en4.core.subject.guid,
      feedSettings: window.feedAafSettings,
    }, currentSearchParams),
    error: function (xhr) { //XMLHTTPREQUEST
      en4.core.showError("<div class='aaf_show_popup'><p>" + en4.core.language.translate("An error occured. Please try again after some time.") + '</p><button onclick="Smoothbox.close()">Close</button></div>');
      active_submitrequest = 1;
    },
    success: function (responseJSON) {
      active_submitrequest = 1;

      dumpComposeInstance.getForm().trigger('editorSubmitAfter');
      if ($type(responseJSON) && responseJSON.post_fail == 1) {
        en4.core.showError("<div class='aaf_show_popup'><p>" + en4.core.language.translate("The post was not added to the feed. Please check your privacy settings.") + '</p><button onclick="Smoothbox.close()">Close</button></div>');
      } else if ($type(responseJSON) && responseJSON.status == false) {
        en4.core.showError("<div class='aaf_show_popup'><p>" + responseJSON.error + '</p><button onclick="Smoothbox.close()">Close</button></div>');
      } else if ($type(responseJSON) && responseJSON.flood == true) {
        en4.core.showError("<div class='aaf_show_popup'><p>" + en4.core.language.translate(responseJSON.floodMessage) + '</p><button onclick="Smoothbox.close()">Close</button></div>');
      } else {
        dumpComposeInstance.getForm().trigger('editorSubmitSucess');
        if (activity_type == 1) {
          if (scriptJquery('#activity-feed').length && typeof advancedactivityUpdateHandler != 'undefined' && typeof aaf_last_id != 'undefined' && aaf_last_id != 0) {
            scriptJquery("#feed-update").empty();
            document.title = advancedactivityUpdateHandler.title;

            var htmlBody;
            // Get response
            if (responseJSON.feed_stream) { // HTML response

              advancedactivityUpdateHandler.options.last_id = responseJSON.last_id;
              htmlBody = responseJSON.feed_stream;
              // if (htmlBody)
              //   htmlBody.stripScripts(true);
              // scriptJquery(htmlBody).reverse().injectSeaoCustom(scriptJquery('#activity-feed'), 'top');
              scriptJquery(htmlBody).injectSeaoCustom(scriptJquery('#activity-feed'), 'top');
              Smoothbox.bind(scriptJquery('#activity-feed'));
              en4.core.runonce.trigger();
            }
          } else {
            showDefaultContent();
          }
          scriptJquery("#aaf_composer_loading").css('display', 'none');
          // if(Object.keys(dumpComposeInstance.plugins).length != 0){
            Object.entries(dumpComposeInstance.plugins).forEach(function([key,plugin]) {
              plugin.detach();
              if (plugin.name == 'advanced_facebook' || plugin.name == 'advanced_twitter' || plugin.name == 'advanced_linkedin' || plugin.name == 'advanced_instagram') {
                plugin.attach();
              }
            });
          // }
        } else if (activity_type == 2) {

          var htmlBody;
          var divwrapper;
          // Get response
          if (responseJSON.feed_stream) { // HTML response
            htmlBody = responseJSON.feed_stream;
            if (htmlBody)
              htmlBody.stripScripts(true);
            scriptJquery(htmlBody).each(function (element) {
              divwrapper = element;
            });

            // scriptJquery(divwrapper.innerHTML).reverse().injectSeaoCustom(activityFeed_tweet, 'top');
            scriptJquery(divwrapper.innerHTML).injectSeaoCustom(activityFeed_tweet, 'top');
            feedUpdate_tweet.empty();
            scriptJquery("#aaf-twitter_aaf_composer_loading").css('display', 'none');
          }
        }
      }
      resetAAFTextarea();

    }
  });
  

}

var resetAAFTextarea = function () {
  if (activity_type != 1 && scriptJquery('#activity-post-container').length) {
    scriptJquery('#activity-post-container').css( 'display', 'none' );
  }
  if (activity_type == 2) {
    if (window.checkTwitter) {
      checkTwitter();
    }
    scriptJquery('#show_loading_main').css( 'display', 'none' );
    scriptJquery('#aaf-twitter_show_loading_main').html(140);
//    scriptJquery('#compose-submit').innerHTML = en4.core.language.translate('Tweet');
    if (!scriptJquery('#aaf_main_tab_logout')) {
      return;
    }
    scriptJquery('#aaf_main_tab_logout').css( 'display', action_logout_taken_tweet != 1 ? 'block' : 'none' );
    scriptJquery('#aaf_main_tab_logout').html( '<span onclick="logout_aaftwitter() );" title="' + en4.core.language.translate('Disconnect from Twitter') + '"><img src="application/modules/Advancedactivity/externals/images/logout.png" alt="Logout" /></span>');
    return;
  }

  if (activity_type != 1 || !scriptJquery('#activity-post-container')) {
    return;
  }
  scriptJquery('#show_loading_main').css( 'display', 'block' );
  scriptJquery('#activity-post-container').css( 'display', 'block' );
  // scriptJquery('#activity-form').innerHTML = formhtml;
  composeInstance.reset();
  if (scriptJquery('#aaf_main_tab_logout').length)
    scriptJquery('#aaf_main_tab_logout').css( 'display', 'none' );
  if (scriptJquery('.advancedactivity_privacy_list').length)
    scriptJquery('.advancedactivity_privacy_list').css('display', 'inline-block');
  if (scriptJquery('#composer_facebook_toggle').length) {
    scriptJquery('#composer_facebook_toggle').removeClass('composer_facebook_toggle_active');
    var spanelement = scriptJquery('#composer_facebook_toggle').find('.aaf_composer_tooltip');
    spanelement.html(en4.core.language.translate('Publish this on Facebook') + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />');
  }
  if (scriptJquery('#composer_twitter_toggle').length) {
    scriptJquery('#composer_twitter_toggle').removeClass('composer_twitter_toggle_active');
    var spanelement = scriptJquery('#composer_twitter_toggle').find('.aaf_composer_tooltip');
    spanelement.html(en4.core.language.translate('Publish this on Twitter') + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />');
  }

  if (scriptJquery('#composer_linkedin_toggle').length) {
    scriptJquery('#composer_linkedin_toggle').removeClass('composer_linkedin_toggle_active');
    var spanelement = scriptJquery('#composer_linkedin_toggle').find('.aaf_composer_tooltip');
    spanelement.html(en4.core.language.translate('Publish this on LinkedIn') + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />');
  }
  if (window.checkFB) {
    checkFB();
  }

  if (window.checkTwitter) {
    checkTwitter();
  }

  if (window.checkLinkedin) {
    checkLinkedin();
  }

  if (scriptJquery('#adv_post_container_icons').length)
    scriptJquery('#adv_post_container_icons').css('display', 'block');
  if (scriptJquery('.adv_post_add_user').length)
    scriptJquery('.adv_post_add_user').css('display', 'block');
  if (scriptJquery('#emoticons-button').length)
    scriptJquery('#emoticons-button').css('display', 'block');
  if (scriptJquery('#compose-checkin-activator').length)
    scriptJquery('#compose-checkin-activator').css('display', 'block');
  if (composeInstance.options.template == 'activator_buttons')
    composeInstance.getMenu().addClass('dnone');

  scriptJquery('#show_loading_main').css( 'display', 'none' );
  scriptJquery('#compose-submit').html( Share_Translate );

  if (scriptJquery('#adv_post_container_icons').hasClass('adv_post_compose_menu_anactive'))
    scriptJquery('#adv_post_container_icons').removeClass('adv_post_compose_menu_anactive');
  // composeInstance.trigger('editorReset');
  composeInstance.elements.textarea.css('display', 'none');
  composeInstance.elements.body.css('display', '');
  if (scriptJquery('#adv_post_container_icons').attr('data-expand-always') == 0) {
    scriptJquery('#adv_post_container_icons').removeClass('composer_activator_expand_more_options');
    scriptJquery('#adv_post_container_icons').addClass('composer_activator_collapse_more_options');
  }

  if (scriptJquery('#compose-feeling-container-feeling').length) {
    scriptJquery('#compose-feeling-container-feeling').addClass('dnone');
  }
  if (scriptJquery('#feed_box').length) {
    scriptJquery('#feed_box').removeClass("feed_box");
  }
  if (scriptJquery('#aaf_feed_box_container').length) {
    scriptJquery('#aaf_feed_box_container').removeClass('aaf_feed_box_container_active');
  }

  en4.advancedactivity.resetTargetPost(true);
  en4.advancedactivity.resetScheduleTime();
  composeInstance.getForm().removeClass('compose-container-text-decoration');

//  if (scriptJquery('.adv_post_close')[0])
//    scriptJquery('.adv_post_close')[0].addClass('dnone');
}

var getLinkContent = function (event) {
  //var hasActive = composeInstance.hasActivePlugin(); 

  // IF TWITTER IS ACTIVE THEN WE WILL NOT DETECTE LINK AUTO.
  if (activity_type == 2)
    return;

  if (composeInstance.pluginReady)
    return;

  var content = composeInstance.getContent();
  content = content ? content.replace('&nbsp;', ' ') : '';

  if (!content)
    return;
  var splitContent = content.split(" ");
  var uri_link = '', i = (splitContent.length - 1), matcheslink;

  for (i; i >= 0; i--) {
    uri_link = splitContent[i].trim();
    matcheslink = uri_link.match(/(https?\:\/\/|www\.)+([a-zA-Z0-9._-]+\.[a-zA-Z.]{2,5})?[^\s]*/i);
    if (matcheslink && matcheslink.length > 0) {
      break;
    }
  }

  var matchesvideolink = uri_link.match(/(www\.|)youtube\.com\/watch/ig) || uri_link.match(/(www\.|)youtu\.be/ig) || uri_link.match(/(www\.|)vimeo\.com\/[0-9]{1,}/ig);
  if (!matchesvideolink) {
    if (!matcheslink) {
      return;
    }
    if (matcheslink.length != 3) {
      return;
    }
    if (!matcheslink[0] || !matcheslink[1] || !matcheslink[2]) {
      return;
    }
  }
  var linkPlugin = composeInstance.getPlugin('link');
  var videoPlugin = composeInstance.getPlugin('video');
  var sitepagevideoPlugin = composeInstance.getPlugin('sitepagevideo');
  var sitebusinessvideoPlugin = composeInstance.getPlugin('sitebusinessvideo');
  var sitegroupvideoPlugin = composeInstance.getPlugin('sitegroupvideo');
  var sitestorevideoPlugin = composeInstance.getPlugin('sitestorevideo');
  // Add in page video
  if (sitepagevideoPlugin && matchesvideolink) {
    sitepagevideoPlugin.activate();
    var videoType = 1;
    if (uri_link.match(/(www\.|)vimeo\.com\/[0-9]{1,}/ig))
      videoType = 2;
    scriptJquery("#compose-sitepagevideo-form-type").options[videoType].selected = true;
    sitepagevideoPlugin.updateSitepagevideoFields.bind(sitepagevideoPlugin)();
    sitepagevideoPlugin.elements.formInput.value = matcheslink[0];
    sitepagevideoPlugin.doAttach();
    sitepagevideoPlugin.active = true;
    // deactivate_plugins();
  } else if (sitebusinessvideoPlugin && matchesvideolink) {
    sitebusinessvideoPlugin.activate();
    var videoType = 1;
    if (uri_link.match(/(www\.|)vimeo\.com\/[0-9]{1,}/ig))
      videoType = 2;
    scriptJquery("#compose-sitebusinessvideo-form-type").options[videoType].selected = true;
    sitebusinessvideoPlugin.updateSitebusinessvideoFields.bind(sitepagevideoPlugin)();
    sitebusinessvideoPlugin.elements.formInput.value = matcheslink[0];
    sitebusinessvideoPlugin.doAttach();
    sitebusinessvideoPlugin.active = true;
    // deactivate_plugins();
  } else if (sitegroupvideoPlugin && matchesvideolink) {
    sitegroupvideoPlugin.activate();
    var videoType = 1;
    if (uri_link.match(/(www\.|)vimeo\.com\/[0-9]{1,}/ig))
      videoType = 2;
    scriptJquery("#compose-sitegroupvideo-form-type").options[videoType].selected = true;
    sitegroupvideoPlugin.updateSitegroupvideoFields.bind(sitegroupvideoPlugin)();
    sitegroupvideoPlugin.elements.formInput.value = matcheslink[0];
    sitegroupvideoPlugin.doAttach();
    sitegroupvideoPlugin.active = true;
    // deactivate_plugins();
  } else if (sitestorevideoPlugin && matchesvideolink) {
    sitestorevideoPlugin.activate();
    var videoType = 1;
    if (uri_link.match(/(www\.|)vimeo\.com\/[0-9]{1,}/ig))
      videoType = 2;
    scriptJquery("#compose-sitestorevideo-form-type").options[videoType].selected = true;
    sitestorevideoPlugin.updateSitestorevideoFields.bind(sitestorevideoPlugin)();
    sitestorevideoPlugin.elements.formInput.value = matcheslink[0];
    sitestorevideoPlugin.doAttach();
    sitestorevideoPlugin.active = true;
    // deactivate_plugins();
  } else if (videoPlugin && matchesvideolink) {
    videoPlugin.activate();
    var videoType = 1;
    if (uri_link.match(/(www\.|)vimeo\.com\/[0-9]{1,}/ig))
      videoType = 2;
    scriptJquery("#compose-video-form-type").options[videoType].selected = true;
    videoPlugin.updateVideoFields.bind(videoPlugin)();
    videoPlugin.elements.formInput.value = matcheslink[0];
    videoPlugin.doAttach();
    videoPlugin.active = true;
    // deactivate_plugins();
  } else if (linkPlugin && !linkPlugin.active) {
    linkPlugin.activate();
    linkPlugin.elements.formInput.value = matcheslink[0];
    linkPlugin.doAttach();
    linkPlugin.active = true;

    // deactivate_plugins();
  }

}

var current_activeplugin;
var doAttachment = function () {
}

var deactivate_plugins = function () {
}

var create_tooltip = function (plugin_temp) {
}

var hidestatusbox = function () {
  if (typeof composeInstance != 'undefined') {
    resetAAFTextarea();
    setTimeout(function () {
      composeInstance.getForm().removeClass('adv-active');
      if (scriptJquery('#aaf_feed_box_container').length) {
        scriptJquery('#aaf_feed_box_container').removeClass('aaf_feed_box_container_active');
      }
    }, 100);
  }
}
// End Composer JS

var aaffeedOnScroll, facebookOnScroll, twitterOnScroll, linkedinOnScroll, instagramOnScroll;
var tabSwitchAAFContent = function (element, type) {
  //if(aafReqActive)return;
  if (element.prop("tagName").toLowerCase() == 'a') {
    element = element.closest('li');
  }
  var element_id = "aaf_main_contener_feed_" + activity_type;
  if (scriptJquery( '#' + element_id).length)
    scriptJquery( '#' + element_id).css( 'display', "none" );
  if (scriptJquery('#aaf_main_tab_logout').length)
    scriptJquery('#aaf_main_tab_logout').css( 'display', "none" );
  scriptJquery("#aaf_main_container_lodding").css( 'display', "none" );
  if (activity_type == 1) {
    if (autoScrollFeedAAFEnable)
      aaffeedOnScroll = window.onscroll;
  } else if (activity_type == 2) {
    if (autoScrollFeedAAFEnable)
      twitterOnScroll = window.onscroll;
  }
  var myContainer = element.closest('.aaf_main_tabs_feed');
  myContainer.find('ul > li').removeClass('aaf_tab_active');
  element.addClass('aaf_tab_active');
  var activityfeedtype;
  if (type == "aaffeed") {
    activity_type = 1;
    activityfeedtype = 'site';
    if (scriptJquery('#activity-post-container').length)
      scriptJquery('#activity-post-container').css( 'display', 'block' );
  } else if (type == "twitter") {
    if (scriptJquery('#activity-post-container').length)
      scriptJquery('#activity-post-container').css( 'display', 'none' );
    activity_type = 2;
    activityfeedtype = 'twitter';
    if (scriptJquery('#aaf_main_tab_logout').length)
      scriptJquery('#aaf_main_tab_logout').html( '<span onclick="logout_aaftwitter() );" title="' + en4.core.language.translate('Disconnect from Twitter') + '"><img src="application/modules/Advancedactivity/externals/images/logout.png" alt="Logout" /></span>');
    if (action_logout_taken_tweet != 1) {
      scriptJquery('#aaf_main_tab_logout').css( 'display', 'block' );

    } else {
      scriptJquery('#aaf_main_tab_logout').css( 'display', 'none' );
      if (scriptJquery('#aaf_main_tab_refresh').length)
        scriptJquery('#aaf_main_tab_refresh').css( 'display', 'none' );
    }
  } else if (type == "welcome") {
    activity_type = 4;
    activityfeedtype = 'welcome';
  }
  element_id = "aaf_main_contener_feed_" + activity_type;
  if (scriptJquery( '#' + element_id)) {
    showDefaultContent();
  } else {
    if (activity_type == 2) {
      if (scriptJquery('#aaf_main_tab_refresh').length)
        scriptJquery('#aaf_main_tab_refresh').css( 'display', 'block' );
    } else if (activity_type == 4) {
      if (scriptJquery('#aaf_main_tab_refresh').length)
        scriptJquery('#aaf_main_tab_refresh').css( 'display', 'none' );
    }

    scriptJquery( '#' + element_id).css( 'display', "block" );
    Smoothbox.bind(scriptJquery( '#' + element_id));

    resetAAFTextarea();
    if (activity_type == 1) {
      if (autoScrollFeedAAFEnable)
        window.onscroll = aaffeedOnScroll;
      if (scriptJquery('#update_advfeed_blink').length && scriptJquery('#update_advfeed_blink').css( 'display' ) == 'block') {
        if (typeof previousActionFilter == "undefined" || previousActionFilter == 'all') {
          if (typeof advancedactivityUpdateHandler != 'undefined')
            advancedactivityUpdateHandler.getFeedUpdate(advancedactivityUpdateHandler.options.last_id);
        } else {
          getTabBaseContentFeed('all', '0');
          if (typeof activeAAFAllTAb != 'undefined')
            activeAAFAllTAb();
        }
        scriptJquery("#feed-update").empty();
        scriptJquery("#feed-update").css( 'display', "none" );
      }


    } else if (activity_type == 2) {
      if (autoScrollFeedAAFEnable)
        window.onscroll = twitterOnScroll;
      if (action_logout_taken_tweet == 0 && !$type(scriptJquery('#feed-update-tweet'))) {
        showDefaultContent();
      } else if (scriptJquery('#update_advfeed_tweetblink').length && scriptJquery('#update_advfeed_tweetblink').css( 'display' ) == 'block') {
        if (typeof activityUpdateHandler_Tweet != 'undefined')
          activityUpdateHandler_Tweet.getFeedUpdate(activityUpdateHandler_Tweet.options.last_id);

      }
    }

  }
  if (history.pushState)
    history.pushState({}, document.title, current_window_url + "?activityfeedtype=" + activityfeedtype);
}

var aaf_feed_actionId, show_likes = 0, show_comments = 0;
var showDefaultContent = function () {
  if (activity_type == 4) {
    showDefaultContent_Welcome();
  } else {
    var current_tab_type = activity_type;
    var URL = null;
    var action_id = 0;
    if (scriptJquery('#activity-post-container').length)
      scriptJquery('#activity-post-container').css( 'display', 'none' );
    if (scriptJquery('#aaf_main_tab_refresh').length)
      scriptJquery('#aaf_main_tab_refresh').css( 'display', 'none' );
    if (activity_type == 1) {
      countScrollAAFSocial = 0;
      URL = en4.core.baseUrl + 'widget/index/name/advancedactivity.feed';
      if (typeof aaf_feed_actionId != 'undefined')
        action_id = aaf_feed_actionId;
    } else if (activity_type == 2) {
      countScrollAAFTweet = 0;
      URL = en4.core.baseUrl + 'widget/index/name/advancedactivity.advancedactivitytwitter-userfeed';
    } else if (activity_type == 4) {
      URL = en4.core.baseUrl + 'advancedactivity/index/welcometab';
    }
    scriptJquery("#aaf_main_container_lodding").css( 'display', "block" );
    var element_id = "aaf_main_contener_feed_" + activity_type;
    if (scriptJquery( '#' + element_id).length)
      scriptJquery( '#' + element_id).css( 'display', "none" );

    var request = scriptJquery.ajax({
      url: URL,
      data: {
        format: 'html',
        homefeed: true,
        subject: en4.core.subject.guid,
        action_id: action_id,
        show_likes: show_likes,
        show_comments: show_comments,
        feedSettings: window.feedAafSettings
      },
      evalScripts: true,
      success: function (responseHTML) {

        var element_id = "aaf_main_contener_feed_" + current_tab_type;
        var element;
        if (scriptJquery( '#' + element_id).length) {
          element = scriptJquery( '#' + element_id);
        } else {
          element = scriptJquery.crtEle('div', {
            'id': element_id,
            'styles': {
              'display': 'none'
            }
          });
          element.injectSeaoCustom(scriptJquery('#adv_activityfeed'));
        }
        scriptJquery("#aaf_main_container_lodding").css( 'display', "none" );
        element.html(responseHTML);
        en4.core.runonce.trigger();
        Smoothbox.bind(element);
        if (element && current_tab_type == activity_type) {
          element.css('display','block');
        }
        setContentAfterLoad(current_tab_type);
      }
    });
    
  }
}

var setContentAfterLoad = function (current_tab_type) {
  if (current_tab_type == 1) {
    if (typeof composeInstance != 'undefined')
      resetAAFTextarea();
    if (scriptJquery('#aaf_main_tab_refresh').length)
      scriptJquery('#aaf_main_tab_refresh').css( 'display', 'block' );
  } else {
    if (scriptJquery('#aaf_main_tab_refresh').length)
      scriptJquery('#aaf_main_tab_refresh').css( 'display', 'none' );
  }
  if (current_tab_type == 2) {

    if (window.getCommonTweetElements) {
      getCommonTweetElements();
    }
    if (!$type(activityUpdateHandler_Tweet) && update_freq_tweet != 0) {
      Call_TweetcheckUpdate(firstfeedid_Tweet);
    }
  } else if (current_tab_type == 1 && typeof update_freq_aaf != 'undefined') {
    Call_aafcheckUpdate();
    en4.core.runonce.trigger();
  }
  //showDefaultContent();
}

var showDefaultContent_Welcome = function () {

  var current_tab_type = activity_type;
  var action_id = false;
  if (scriptJquery('#activity-post-container').length)
    scriptJquery('#activity-post-container').css( 'display', 'none' );
  if (scriptJquery('#aaf_main_tab_refresh').length)
    scriptJquery('#aaf_main_tab_refresh').css( 'display', 'none' );

  scriptJquery("#aaf_main_container_lodding").css( 'display', "block" );
  var element_id = "aaf_main_contener_feed_" + activity_type;
  if (scriptJquery( '#' + element_id).length)
    scriptJquery( '#' + element_id).css( 'display', "none" );
  var element;
  if (scriptJquery( '#' + element_id).length) {
    element = scriptJquery( '#' + element_id);
  } else {
    element = scriptJquery.crtEle('div', {
      'id': element_id,
      'styles': {
        'display': 'none'
      }
    }).injectSeaoCustom(scriptJquery('#adv_activityfeed'));
  }


  var request = scriptJquery.ajax({
    url: en4.core.baseUrl + 'advancedactivity/index/index',
    data: {
      format: 'json',
      homefeed: true,
      activity_type: activity_type,
      subject: en4.core.subject.guid,
      action_id: action_id,
      feedSettings: window.feedAafSettings
    },
    evalScripts: true,
    success: function (response, response2, response3, response4) {
      var htmlBody;
      // Get response
      if ($type(response) == 'object') { // JSON response
        htmlBody = response['body'];
      }
      if (!response) {
        en4.core.showError('An error has occurred processing the request. The target may no longer exist.');
        return;
      }
      var element_id = "aaf_main_contener_feed_" + current_tab_type;
      var element;
      if (scriptJquery( '#' + element_id).length) {
        element = scriptJquery( '#' + element_id);
      } else {
        element = scriptJquery.crtEle('div', {
          'id': element_id,
          'styles': {
            'display': 'none'
          }
        }).injectSeaoCustom(scriptJquery('#adv_activityfeed'));
      }
      scriptJquery("#aaf_main_container_lodding").css( 'display', "none" );
      element.html(htmlBody);
      Smoothbox.bind(element);
      if (element && current_tab_type == activity_type) {
        element.css('display','block');
      }
      if (scriptJquery('#activity-post-container').length)
        scriptJquery('#activity-post-container').css( 'display', 'none' );
      if (scriptJquery('#aaf_main_tab_refresh').length)
        scriptJquery('#aaf_main_tab_refresh').css( 'display', 'none' );

    }
  });


  en4.core.request.send(request, {
    'force': true,
    'element': element
  });

}
var editPostStatusPrivacy = function (el, privacy) {
  if (en4.core.request.isRequestActive())
    return;
  var action_id = 'edit';
  switch (privacy) {
    case "custom_0":
      en4.core.showError('<div class=\'aaf_show_popup\'><div class=\'tip\'><span>You have currently not organized your friends into lists. To create new friend lists, go to the "Friends" section of your profile."</span></div><div><button onclick="Smoothbox.close()">Close</button></div></div>');
      scriptJquery("#TB_window").css('zIndex', 1050);
      break;
    case "custom_1":
      en4.core.showError('<div class=\'aaf_show_popup\'><div class=\'tip\'><span>You have currently created only one list to organize your friends. Create more friend lists from the "Friends" section of  your profile."</span></div><div><button onclick="Smoothbox.close()">Close</button></div></div>');
      scriptJquery("#TB_window").css('zIndex', 1050);
      break;
    case "custom_2":
      Smoothbox.open(en4.core.baseUrl + 'advancedactivity/index/add-more-list?action_id=' + action_id);
      scriptJquery("#TB_window").css('zIndex', 1050);
      break;
    case "network_custom":
      Smoothbox.open(en4.core.baseUrl + 'advancedactivity/index/add-more-list-network?action_id=' + action_id);
      scriptJquery("#TB_window").css('zIndex', 1050);
      break;
    default:
      var oldValue = scriptJquery('#aaf_edit_auth_view').val();
      var oldValueArray = oldValue.split(",");
      for (var i = 0; i < oldValueArray.length; i++) {
        var tempListElement = scriptJquery('#aaf_edit_privacy_list_' + oldValueArray[i]);
        tempListElement.removeClass('aaf_tab_active').addClass('aaf_tab_unactive');
      }
      var tempListElement = scriptJquery('#aaf_edit_privacy_list_' + privacy);
      tempListElement.addClass('aaf_tab_active').removeClass('aaf_tab_unactive');
      var iconClass = scriptJquery(el).find('i').attr('class');
      scriptJquery('#show_aaf_edit_privacy').html( '<i class="' + iconClass + ' "></i><span>' + scriptJquery(el).find('div').html() + '</span><i class="aaf_privacy_pulldown_arrow"></i>' );



      scriptJquery("#adv_edit_privacy_lable_tip").html( scriptJquery(el).find('div').attr('title') );
      scriptJquery('#aaf_edit_auth_view').val(privacy);
  }
}


// Insert Webcam
window.addEventListener('DOMContentLoaded', function () {
  if ((typeof _is_webcam_enable != 'undefined') && (typeof _aaf_webcam_type != 'undefined')) {
    setTimeout(function () {
      if ((_is_webcam_enable == 1) && scriptJquery('#compose-photo-activator') && (_aaf_webcam_type == 0)) {
        scriptJquery('#compose-photo-activator').on('click', function () {
          setTimeout("aafWebcam('compose-tray', 0)", 100);
        });
      } else if ((_is_webcam_enable == 1) && scriptJquery('#compose-sitepagephoto-activator') && (_aaf_webcam_type == 1)) {
        scriptJquery('#compose-sitepagephoto-activator').on('click', function () {
          setTimeout("aafWebcam('compose-sitepagephoto-body', 1)", 100);
        });
      } else if ((_is_webcam_enable == 1) && scriptJquery('#compose-sitebusinessphoto-activator') && (_aaf_webcam_type == 2)) {
        scriptJquery('#compose-sitebusinessphoto-activator').on('click', function () {
          setTimeout("aafWebcam('compose-sitebusinessphoto-body', 2)", 100);
        });
      } else if ((_is_webcam_enable == 1) && scriptJquery('#compose-sitegroupphoto-activator') && (_aaf_webcam_type == 3)) {
        scriptJquery('#compose-sitegroupphoto-activator').on('click', function () {
          setTimeout("aafWebcam('compose-sitegroupphoto-body', 3)", 100);
        });
      } else if ((_is_webcam_enable == 1) && scriptJquery('#compose-sitestorephoto-activator') && (_aaf_webcam_type == 4)) {
        scriptJquery('#compose-sitestorephoto-activator').on('click', function () {
          setTimeout("aafWebcam('compose-sitestorephoto-body', 3)", 100);
        });
      }
    }, 300);
  }
});


function aafWebcam(web_class, type) {
    if (!document.getElementById('compose-webcam-body') && scriptJquery( '#' + web_class).length) {
        var activator = scriptJquery( '#' + web_class).parent();
        var composePhotoMenu = null;
        if(web_class !== 'compose-tray' && activator) {
            composePhotoMenu = activator.first('div');
        }else if(web_class === 'compose-tray') {
            composePhotoMenu = scriptJquery( '#' + web_class).first('div');
        }else{
            return;
        }
    
        composePhotoMenu.find("a")[0].remove();
        var webcamURL = "'" + en4.core.baseUrl + 'advancedactivity/index/webcamimage?webcam_type=album_photo&aaf_type=' + type + '&subject_id=' + _subject_id + '' + "'";
        var insertWebcam = scriptJquery.crtEle('div', {
          'id': 'compose-webcam-body',
          'class': 'compose-webcam-body aaf-compose-menu_align'
        });
        // insertWebcam.innerHTML = '<span class="aaf_media_sep"> ' + en4.core.language.translate("OR") + '</span><a class="aaf_icon_webcam" href="javascript: void(0);" onClick="uploadImage(' + webcamURL + ')"> ' + en4.core.language.translate("Use Webcam") + ' </a>';
        // insertWebcam.injectSeaoCustom(scriptJquery( '#' + web_class));
        scriptJquery('#compose-webcam-body').injectSeaoCustom(composePhotoMenu, 'bottom');
        scriptJquery.crtEle('a', {
          'class': 'aaf-composer-cancel-menu',
          'href': 'javascript:void(0)',
          'onclick': 'resetAAFTextarea()',
          'html': en4.core.language.translate("cancel")
        }).injectSeaoCustom(composePhotoMenu, 'bottom');
  }
}

function uploadImage(url) {
  Smoothbox.open(url);
}

function basicAafActivator(menu_name) {
  composeInstance.deactivate();
  scriptJquery('.compose-menu').removeClass('active');
  scriptJquery('#compose-' + menu_name + '-menu-link').addClass('active');
}
function showAafPhotoActivator() {
  basicAafActivator('photo');
  composeInstance.getPlugin('photo').activate();
  scriptJquery('#compose-photo-menu-link').addClass('active');
  setTimeout("aafWebcam('compose-tray', 0)", 100);
}

function showAafVideoActivator() {
  basicAafActivator('video');
  composeInstance.getPlugin('video').activate();
  scriptJquery('#compose-video-menu-link').addClass('active');
}

function showAafDefaultActivator() {
  basicAafActivator('status');
  if (scriptJquery('.compose-container').find('.overTxtLabel')) {
    scriptJquery('.compose-container').find('.overTxtLabel').html(en4.core.language.translate('Post Something...'));
  }
}
window.onbeforeunload = function (event) {
  if (DetectMobileQuick() || (activity_type == 1 && postbyAjax == 0)) {
    return;
  }
  if (composeInstance.pluginReady || composeInstance.getContent().trim() != '') {
    return en4.core.language.translate(' You have not finished your post yet. Do you want to leave without finishing it? ');
  }
};
window.addEventListener('DOMContentLoaded', function() {
  const header = scriptJquery('#global_header').find('.sitefbclone_core_widgets_header');
  if(header){
   window.addEventListener('scroll', function(){ 
    if(scriptJquery(window).scrollTop() >= 50){
      header.addClass("scrolled");
    }else{
      header.removeClass("scrolled");
    }
   })
  }
})
