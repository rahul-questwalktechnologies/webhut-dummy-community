/* $Id: core.js 2011-08-26 9:40:21Z SocialEngineAddOns Copyright 2010-2011 BigStep Technologies Pvt. Ltd. $ */
en4.sitevideo = {
};
/*
 * 
 * Watch later
 */

en4.sitevideo.watchlaters = {
    add: function (video_id)
    {
        scriptJquery.ajax({
            format: 'json',
            url: en4.core.baseUrl + 'sitevideo/watchlater/add-to-watchlater',
            dataType: 'json',
            data: {
                'format': 'json',
                'video_id': video_id,
            },
            success: function (responseJSON)
            {
                scriptJquery('a.removewatchlater_' + video_id).each(function (index, el) {
                    el.style.display = 'inline-block';
                });
                scriptJquery('a.addwatchlater_' + video_id).each(function (index, el) {
                    el.style.display = 'none';
                });
            }
        })
    },
    remove: function (video_id)
    {
        scriptJquery.ajax({
            dataType: 'json',
            url: en4.core.baseUrl + 'sitevideo/watchlater/remove-from-watchlater-json',
            data: {
                'format': 'json',
                'video_id': video_id,
            },
            success: function (responseJSON)
            {
                scriptJquery('a.removewatchlater_' + video_id).each(function (index, el) {
                    el.style.display = 'none';
                });
                scriptJquery('a.addwatchlater_' + video_id).each(function (index, el) {
                    el.style.display = 'inline-block';
                });
            }
        })
    }
}
/*
 * Subscribe channels
 */
en4.sitevideo.subscriptions = {
    subscribe: function (channel_id)
    {
        en4.core.request.send(scriptJquery.ajax({
            format: 'json',
            url: en4.core.baseUrl + 'sitevideo/subscription/subscribe-channel',
            data: {
                'format': 'json',
                'channel_id': channel_id,
            },
            success: function (responseJSON)
            {
                scriptJquery('a.unsubscription_' + channel_id).each(function (index, el) {
                    el.style.display = 'inline-block';
                });
                scriptJquery('a.subscription_' + channel_id).each(function (index, el) {
                    el.style.display = 'none';
                });
            }
        }));
    },
    unsubscribe: function (channel_id)
    {
        en4.core.request.send(scriptJquery.ajax({
            format: 'json',
            url: en4.core.baseUrl + 'sitevideo/subscription/unsubscribe-channel',
            data: {
                'format': 'json',
                'channel_id': channel_id,
            },
            success: function (responseJSON)
            {
                scriptJquery('a.unsubscription_' + channel_id).each(function (index, el) {
                    el.style.display = 'none';
                });
                scriptJquery('a.subscription_' + channel_id).each(function (index, el) {
                    el.style.display = 'inline-block';
                });
            }
        }));
    }

}
/*
 * 
 * ratings
 */
en4.sitevideo.ratings = {
    setRating: function (subject_pre_rate, resource_id)
    {
        var subject_rating = subject_pre_rate;
        for (var x = 1; x <= parseInt(subject_rating); x++) {
            scriptJquery('#rate_' + resource_id + '_' + x).attr('class', 'seao_rating_star_generic rating_star_y');
        }

        for (var x = parseInt(subject_rating) + 1; x <= 5; x++) {
            scriptJquery('#rate_' + resource_id + '_' + x).attr('class', 'seao_rating_star_generic seao_rating_star_disabled');
        }

        var remainder = Math.round(subject_rating) - subject_rating;
        if (remainder <= 0.5 && remainder != 0) {
            var last = parseInt(subject_rating) + 1;
            scriptJquery('#rate_' + resource_id + '_' + last).attr('class', 'seao_rating_star_generic rating_star_half_y');
        }
    }
}

/**
 * likes
 */
en4.sitevideo.likes = {
    like: function (type, id, comment_id) {
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'core/comment/like',
            method: 'post',
            data: {
                format: 'json',
                type: type,
                id: id,
                comment_id: 0
            },
            complete: function (responseJSON) {
                if ($type(responseJSON) == 'object' && $type(responseJSON.status)) {
                    if (scriptJquery('#' + type + 'like_link').length)
                        scriptJquery('#' + type + 'like_link').css("display", "none");
                    if (scriptJquery('#' + type + 'unlike_link').length)
                        scriptJquery('#' + type + 'unlike_link').css("display", "inline-block");
                }
            }
        }), {
            'element': scriptJquery('#comments')
        }, true);
    },
    unlike: function (type, id, comment_id) {
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'core/comment/unlike',
            method: 'post',
            data: {
                format: 'json',
                type: type,
                id: id,
                comment_id: comment_id
            },
            complete: function (responseJSON) {
                if ($type(responseJSON) == 'object' && $type(responseJSON.status)) {
                    if (scriptJquery( '#' + type + 'unlike_link').length)
                        scriptJquery( '#' + type + 'unlike_link').css("display", "none");
                    if (scriptJquery( '#' + type + 'like_link').length)
                        scriptJquery( '#' + type + 'like_link').css("display", "inline-block");
                }
            }
        }), {
            'element': scriptJquery('#comments')
        }, true);
    }


};

/**
 * @description dropdown Navigation
 * @param {String} id id of ul element with navigation lists
 * @param {Object} settings object with settings
 */

var NavigationSitevideo = function () {
  var main = {
    obj_nav: scriptJquery('#'+arguments[0]) || scriptJquery("#nav"),
    settings: {
      show_delay: 0,
      hide_delay: 0,
      _ie6: /MSIE 6.+Win/.test(navigator.userAgent),
      _ie7: /MSIE 7.+Win/.test(navigator.userAgent)
    },
    init: function (obj, level) {
      obj.lists = obj.children();
      obj.lists.each(function (ind,el) {
        main.handlNavElement(el);
        if ((main.settings._ie6 || main.settings._ie7) && level) {
          main.ieFixZIndex(el, ind, obj.lists.size());
        }
      });
      if (main.settings._ie6 && !level) {
        document.execCommand("BackgroundImageCache", false, true);
      }
    },
    handlNavElement: function (list) {
      if (list !== undefined) {
        list.onmouseover = function () {
          main.fireNavEvent(this, true);
        };
        list.onmouseout = function () {
          main.fireNavEvent(this, false);
        };
        if (scriptJquery(list).find("ul")) {
          main.init(scriptJquery(list).find("ul"), true);
        }
      }
    },
    ieFixZIndex: function (el, i, l) {
      if (el.tagName.toString().toLowerCase().indexOf("iframe") == -1) {
        el.style.zIndex = l - i;
      } else {
        el.onmouseover = "null";
        el.onmouseout = "null";
      }
    },
    fireNavEvent: function (elm, ev) {
      elm = scriptJquery(elm);
      if (ev) {
        elm.addClass("over");
        elm.children().find("a").addClass("over");
        if (elm.children()[1]) {
          main.show(elm.children()[1]);
        }
      } else {
        elm.removeClass("over");
        elm.find("a").removeClass("over");
        if (elm.children()[1]) {
          main.hide(elm.children()[1]);
        }
      }
    },
    show: function (sub_elm) {
      sub_elm = scriptJquery(sub_elm);
      if (sub_elm.hide_time_id) {
        clearTimeout(sub_elm.hide_time_id);
      }
      sub_elm.show_time_id = setTimeout(function () {
        if (!sub_elm.hasClass("shown-sublist")) {
          sub_elm.addClass("shown-sublist");
        }
      }, main.settings.show_delay);
    },
    hide: function (sub_elm) {
      sub_elm = scriptJquery(sub_elm);
      if (sub_elm.show_time_id) {
        clearTimeout(sub_elm.show_time_id);
      }
      sub_elm.hide_time_id = setTimeout(function () {
        if (sub_elm.hasClass("shown-sublist")) {
          sub_elm.removeClass("shown-sublist");
        }
      }, main.settings.hide_delay);
    }
  };
  if (arguments[1]) {
    main.settings = scriptJquery.extend(main.settings, arguments[1]);
  }
  if (main.obj_nav) {
    main.init(main.obj_nav, false);
  }
};


var tab_content_id_sitevideo = 0;
en4.sitevideo.ajaxTab = {
    click_elment_id: '',
    attachEvent: function (widget_id, params) {
        params.requestParams.content_id = widget_id;
        var element;

        scriptJquery('.tab_' + widget_id).each(function (index, el) {
            el = scriptJquery(el);
            if (el.prop('tagName').toLowerCase() == 'li') {
                element = el;
                return;
            }
        });
        var onloadAdd = true;
        if (element && element.length) {
            if (element.data('addClickEvent'))
                return;
            element.on('click', function () {
                if (en4.sitevideo.ajaxTab.click_elment_id == widget_id)
                    return;
                en4.sitevideo.ajaxTab.click_elment_id = widget_id;
                en4.sitevideo.ajaxTab.sendReq(params);
            });
            element.data('addClickEvent', true);
            var attachOnLoadEvent = false;
            if (tab_content_id_sitevideo == widget_id) {
                attachOnLoadEvent = true;
            } else {
                scriptJquery('.tabs_parent').each(function (index, element) {
                    element = scriptJquery(element);
                    var addActiveTab = true;
                    element.find('ul > li').each(function (index, el) {
                        el = scriptJquery(el);
                        if (el.hasClass('active')) {
                            addActiveTab = false;
                            return;
                        }
                    });
                    element.find('#main_tabs').find('li:first-child').each(function (index, el) {
                        el = scriptJquery(el);
                        if (el.parents('div').length && el.parents('div').hasClass('tab_pulldown_contents'))
                            return;
                        el.attr('class').split(' ').forEach(function (className) {
                            className = className.trim();
                            if (className.match(/^tab_[0-9]+$/) && className == "tab_" + widget_id) {
                                attachOnLoadEvent = true;
                                if (addActiveTab || tab_content_id_sitevideo == widget_id) {
                                    element.find('#main_tabs').find('ul > li').removeClass('active');
                                    el.addClass('active');
                                    element.parent().children('div.' + className).css('display', null);
                                }
                                return;
                            }
                        });
                    });
                });
            }
            if (!attachOnLoadEvent)
                return;
            onloadAdd = false;

        }

        en4.core.runonce.add(function () {
            if (onloadAdd)
                params.requestParams.onloadAdd = true;
            en4.sitevideo.ajaxTab.click_elment_id = widget_id;
            en4.sitevideo.ajaxTab.sendReq(params);
        });


    },
    sendReq: function (params) {
        if(!Array.isArray(params.responseContainer)) {
            params.responseContainer = [params.responseContainer]
        }
        params.responseContainer.forEach(function (element, i) {
            if ((typeof params.loading) == 'undefined' || params.loading == true) {
                scriptJquery(element).empty();
                scriptJquery('div', {
                    'class': 'sitevideo_profile_loading_image'
                }).appendTo(element);
            }
        });
        var url = en4.core.baseUrl + 'widget';

        if (params.requestUrl)
            url = params.requestUrl;

        scriptJquery.ajax({
            url: url,
            dataType: 'html',
            data: scriptJquery.extend(params.requestParams, {
                format: 'html',
                subject: en4.core.subject.guid,
                is_ajax_load: true
            }),
            evalScripts: true,
            success: function (responseHTML) {
                params.responseContainer.forEach(function (container, i) {
                    scriptJquery(container).empty();
                    scriptJquery(responseHTML).appendTo(container);
                    en4.core.runonce.trigger();
                    en4.sitevideolightboxview.attachClickEvent(Array('sitevideo_thumb_viewer'));
                    Smoothbox.bind(container);
                    if (params.requestParams.hasOwnProperty('justifiedViewId') && params.requestParams.showPhotosInJustifiedView == 1) {
                        showVideoJustifiedView
                                (
                                        params.requestParams.justifiedViewId,
                                        params.requestParams.rowHeight,
                                        params.requestParams.maxRowHeight,
                                        params.requestParams.margin,
                                        params.requestParams.lastRow
                                        );
                    }
                });

            }
        });
    }
};

function showVideoJustifiedView(id, rowHeight, maxRowHeight, margin, lastRow)
{
    if ('undefined' != typeof window.jQuery) {
        var justifiedObj = jQuery("#" + id);
        if (justifiedObj.length > 0)
            justifiedObj.justifiedGallery(
                    {
                        rowHeight: rowHeight,
                        maxRowHeight: maxRowHeight,
                        margins: margin,
                        lastRow: lastRow
                    }
            ).on('jg.complete', function (e) {
                //Write complete trigger
            });
    }
}

en4.sitevideo.youtubeChannel = {
    searchUrl: 'https://www.googleapis.com/youtube/v3/search',
    queryString: '',
    api_key: '',
    type: "video",
    maxResults: 24,
    pageToken: "",
    channelId: "",
    content: "",
    selectedVideos: [],
    videoId: "",
    keyword: "",
    checkChannelUrl: "",
    isUpdate: false,
    id: "",
    videos: [],
    currentPage: 0,
    pageAllVideoSeleced : [],
    responseContainer: function () {
        if (this.type == 'channel')
            return scriptJquery("#channel_list");
        else
            return scriptJquery("#channel_videos");

    },
    logError: function (message) {
        if (scriptJquery('#youtube_error').length) {
            scriptJquery('#youtube_error').remove();
        }
        var ul =  scriptJquery.crtEle('ul', {
            'class': 'form-errors',
            'id': 'youtube_error'
        });
        var li =  scriptJquery.crtEle('li', {
        }).html(message);
        li.injectSeaoCustom(ul, 'bottom');

        ul.injectSeaoCustom(scriptJquery('#form-channel-upload').children().eq(0).children().eq(0).find('h3'), 'after');
    },
    buildQueryString: function () {
        this.queryString = '';
        args = {};
        args.part = 'snippet';
        args.type = this.type;
        args.order = 'date';
        if (this.type == 'video') {
            args.channelId = this.channelId;
        } else {
            args.q = this.keyword;
        }
        args.maxResults = this.maxResults
        if (this.pageToken.length > 0) {
            args.pageToken = this.pageToken;
        }
        args.key = this.api_key;
        this.queryString = scriptJquery.param(args);
    },
    buildSearchUrl: function () {
        this.buildQueryString();
        return this.searchUrl + "?" + this.queryString;
    },
    getChannelId: function ($channelUrl) {
        var myURI = new URL($channelUrl);
        this.channelId = myURI.pathname.split('/')[2];
    },
    searchVideo: function () {
        if (scriptJquery('#youtube_error').length) {
            scriptJquery('#youtube_error').remove();
        }
        if (this.api_key == '') {
            this.logError('Please configure your Youtube API Key.');
            return;
        }
        url = scriptJquery('#youtube_channel_url').val();
        if (url.trim() == '') {
            this.logError('Please enter the url of Youtube Channel.');
            return;
        }
        this.type = "video";
        this.keyword = "";
        this.selectedVideos = [];
        this.setSelectedVideo();
        this.getChannelId(url);
        obj = this;
        scriptJquery.ajax({
            url: this.checkChannelUrl,
            method: 'get',
            data: {'youtube_channel_id': this.channelId, 'id': this.id},
            evalScripts: true,
            success: function ( responseHTML ) {
                if (responseHTML == 'true') {
                    obj.logError("You have already used this Youtube channel. One Youtube channel can be associated with only one of your channels.")
                    scriptJquery('#youtube_channel_url').val('');
                    obj.channelId = "";
                    obj.setSelectedVideo();
                    obj.emptyResponseContainer();
                    nextButton = scriptJquery('#next_button');
                    prevButton = scriptJquery('#prev_button');
                    nextButton.hide();
                    prevButton.hide();
                } else {
                    obj.search();
                }
            }
        }
        )
    },
    searchChannel: function () {
        if (scriptJquery('#youtube_error').length) {
            scriptJquery('#youtube_error').remove();
        }
        if (this.api_key == '') {
            this.logError('Please configure your Youtube API Key.');
            return;
        }
        this.keyword = scriptJquery('#youtube_channel_keyword').val();
        this.channelId = "";
        this.type = "channel";
        this.selectedVideos = [];
        this.setSelectedVideo();
        this.search();
    },
    search: function () {
        this.setSelectedVideo();
        obj = this;
        fetch(this.buildSearchUrl())
        .then(response => response.json())
        .then(data => {
                scriptJquery('#loding_image').hide();
                obj.content = data;
                if (obj.content.items.length == 0) {
                    obj.logError('No videos found in the selected Youtube Channel.');
                } else {
                    obj.emptyResponseContainer();
                    obj.buildView();
                    obj.buildNextPrevButtons();
                    if (obj.type == 'channel') {
                        Smoothbox.close();
                        content = scriptJquery('#channel_list_div').show().html();
                        scriptJquery('#channel_list_div').hide();
                        scriptJquery('#channel_list').html('');
                        Smoothbox.open(content, {width: "580"});

                    } else {
                        if (obj.content.items.length > 1) {
                            scriptJquery('#chk-select-div').show();
                        }
                        window.scrollTo(0, document.body.scrollHeight);
                    }
                }            
        }).catch(err => {
                scriptJquery('#loding_image').hide();
                object = JSON.decode(err);
                obj.content = "";
                obj.logError(object.error.message);            
        });
    },
    buildView: function () {
        items = this.content;
        obj = this;
        scriptJquery.each(items.items, function (key, item) {
            obj.buildItem(item);
        });
    },
    buildNextPrevButtons: function () {
        items = this.content;
        if (this.type == 'channel') {
            nextButton = scriptJquery('#channel_next_button');
            prevButton = scriptJquery('#channel_prev_button');
        } else {
            nextButton = scriptJquery('#next_button');
            prevButton = scriptJquery('#prev_button');
        }
        nextButton.hide();
        prevButton.hide();
        if ('nextPageToken' in items)
            nextButton.show();

        if ('prevPageToken' in items)
            prevButton.show();

    },
    buildItem: function (item) {

        if (this.type == 'channel') {
            sid = 'c_' + item.id.channelId;
            id = item.id.channelId;
            subjectLink = 'https://www.youtube.com/channel/' + id;
        } else {
            sid = 'v_' + item.id.videoId;
            id = item.id.videoId;
            subjectLink = 'https://youtu.be/' + id;
        }

        container = this.responseContainer();
        if ('high' in item.snippet.thumbnails) {
            thumbnailUrl = item.snippet.thumbnails.high.url;
        } else if ('medium' in item.snippet.thumbnails) {
            thumbnailUrl = item.snippet.thumbnails.medium.url;
        } else {
            thumbnailUrl = item.snippet.thumbnails.default.url;
        }
        // title = (item.snippet.title).truncate(20);
        title = (item.snippet.title);
        title =title.slice(0, 20);
        fullTitle = item.snippet.title;
        // description = item.snippet.description;
        var li = scriptJquery.crtEle('li', {
            'id': sid,
        });
        var img = scriptJquery.crtEle('img', {
            src: thumbnailUrl,
            title: fullTitle,
        });
        var title = jQuery('<a>', {
            class: 'content_title',
            html: title,
            title: fullTitle,
            href: subjectLink,
            target: '_blank',
            style: 'text-decoration: none;'
        });
//        var desc = jQuery('<div>', {
//            class: 'content_desc',
//            html: description,
//        });
        var imgDiv = jQuery('<div>', {
            class: "imgsec"
        });
        img.injectSeaoCustom(imgDiv, 'bottom')
        imgDiv.injectSeaoCustom(li, 'bottom');
        if (this.type == 'video') {

            var pPlusButton = scriptJquery.crtEle('p', {
                class: 'seaocore_plus_icon',
                title: 'Add Video'
            });
            var pMinusButton = scriptJquery.crtEle('p', {
                class: 'seaocore_icon_minus',
                title: 'Remove Video'
            });
            if (this.selectedVideos.includes(id)) {

                var addButton = scriptJquery.crtEle('span', {
                    class: 'video_length add_video',
                    id: 'add_video_' + id,
                    style: 'display:none;',
                    "onclick": "en4.sitevideo.youtubeChannel.addVideo(`" + id + "`)",
                });

                var removeButton = scriptJquery.crtEle('span', {
                    class: 'video_length remove_video',
                    id: 'remove_video_' + id,
                    "onclick": "en4.sitevideo.youtubeChannel.removeVideo(`" + id + "`)",
                });
                pPlusButton.injectSeaoCustom(addButton);
                pMinusButton.injectSeaoCustom(removeButton);
                addButton.injectSeaoCustom(li, 'bottom');
                removeButton.injectSeaoCustom(li, 'bottom');
            } else {
                if (!this.videos.includes(id)) {
                    var addButton = scriptJquery.crtEle('span', {
                        class: 'video_length',
                        id: 'add_video_' + id,
                        "onclick": "en4.sitevideo.youtubeChannel.addVideo(`" + id + "`)",
                    });
                    var removeButton = scriptJquery.crtEle('span', {
                        class: 'video_length',
                        id: 'remove_video_' + id,
                        style: 'display:none;',
                        "onclick": "en4.sitevideo.youtubeChannel.removeVideo(`" + id + "`)",
                    });
                    pPlusButton.injectSeaoCustom(addButton);
                    pMinusButton.injectSeaoCustom(removeButton);
                    addButton.injectSeaoCustom(li, 'bottom');
                    removeButton.injectSeaoCustom(li, 'bottom');
                } else {
                    img.addClass("selected_image");
                }

            }
        } else {
            var selectButton = scriptJquery.crtEle('span', {
                //class: 'video_length',
                id: 'select_channel_' + id,
                "onclick": "en4.sitevideo.youtubeChannel.selectChannel(`" + id + "`)",
            }).html('select');
            selectButton.injectSeaoCustom(li, 'bottom');
        }
        ttlDiv = jQuery('<div>', {
            class: "info_contant"
        });
        title.injectSeaoCustom(ttlDiv, 'bottom');
        //desc.injectSeaoCustom(ttlDiv, 'bottom');
        ttlDiv.injectSeaoCustom(li, 'bottom');
        li.injectSeaoCustom(container, 'bottom');
    },
    selectChannel: function (channelId) {
        url = "https://www.youtube.com/channel/" + channelId;
        scriptJquery('#youtube_channel_url').val(url);
        scriptJquery('#youtube_channel_keyword').val('');
        this.selectedVideos = [];
        this.setSelectedVideo();
        Smoothbox.close();
        items = this.content.items;
        if (scriptJquery('#title').length) {
            scriptJquery.each(items, function (key, item) {
                if (item.snippet.channelId == channelId) {
                    title = scriptJquery('#title');
                    description = scriptJquery('#description');
                    if (title.length) {
                        title.val(item.snippet.title);
                    }
                    if (description.length) {
                        description.val(item.snippet.description);
                    }
                }
            });
        }
        this.searchVideo();

    },
    addVideo: function (videoId) {
        if (!this.selectedVideos.includes(videoId)) {
            this.selectedVideos[this.selectedVideos.length] = videoId;
            scriptJquery('#add_video_' + videoId).hide();
            scriptJquery('#remove_video_' + videoId).show();
            this.setSelectedVideo();
        }
    },
    removeVideo: function (videoId) {
        if (this.selectedVideos.includes(videoId)) {
            var index = this.selectedVideos.indexOf(videoId);
            this.selectedVideos.splice(index, 1);
            scriptJquery('#add_video_' + videoId).show();
            scriptJquery('#remove_video_' + videoId).hide();
            this.setSelectedVideo();
        }
    },
    addAllVideo: function () {
        items = en4.sitevideo.youtubeChannel.content.items;
        scriptJquery.each(items, function (key, item) {
            id = item.id.videoId;
            en4.sitevideo.youtubeChannel.addVideo(id);
        });
        this.pageAllVideoSeleced[this.currentPage] = 1;
    },
    removeAllVideo: function () {
        items = en4.sitevideo.youtubeChannel.content.items;
        scriptJquery.each(items, function (key, item) {
            id = item.id.videoId;
            en4.sitevideo.youtubeChannel.removeVideo(id);
        });
        this.pageAllVideoSeleced[this.currentPage] = 0;
    },
    nextPage: function () {
        scriptJquery('#chk-select').prop('checked', false);
        this.pageToken = this.content.nextPageToken;
        if (this.type == 'video') {
            this.currentPage++;
            if(typeof this.pageAllVideoSeleced[this.currentPage] === 'undefined'){
                this.pageAllVideoSeleced[this.currentPage] = 0
            }else{
                scriptJquery('#chk-select').prop('checked', (this.pageAllVideoSeleced[this.currentPage]==1)?true:false);
            }
        }
        this.search();

    },
    previousPage: function () {
        scriptJquery('#chk-select').prop('checked', false);
        this.pageToken = this.content.prevPageToken;
        if (this.type == 'video') {
            this.currentPage--;
            if(typeof this.pageAllVideoSeleced[this.currentPage] === 'undefined'){
                this.pageAllVideoSeleced[this.currentPage] = 0
            }else{
                scriptJquery('#chk-select').prop('checked', (this.pageAllVideoSeleced[this.currentPage]==1)?true:false);
            }
        }
        this.search();

    },
    emptyResponseContainer: function () {
        this.responseContainer().empty();
    },
    setSelectedVideo: function () {
        scriptJquery('#youtube_channel_id').val(this.channelId);
        if (this.selectedVideos.length > 0)
            scriptJquery('#pending_video').val(this.selectedVideos.join());
        else
            scriptJquery('#pending_video').val('');
    },
    selectAll: function (item) {
        item = scriptJquery(item);
        if (item.prop('checked')) {
            this.addAllVideo();
        } else {
            this.removeAllVideo();
        }
    }
}