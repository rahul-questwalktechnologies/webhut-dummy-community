/* $Id: core.js 2011-08-26 9:40:21Z SocialEngineAddOns Copyright 2010-2011 BigStep Technologies Pvt. Ltd. $ */
en4.sitealbum = {
    rotate: function (photo_id, angle) {
        request = scriptJquery.ajax({
            dataType : 'json',
            url: en4.core.baseUrl + 'sitealbum/photo/rotate',
            data: {
                format: 'json',
                photo_id: photo_id,
                angle: angle
            },
            success: function (response) {
                // Check status
                if ($type(response) == 'object' &&  $type(response.status) && response.status == false) {
                        en4.core.showError('An error has occurred processing the request. The target may no longer exist.' + '<br /><br /><button onclick="Smoothbox.close()">Close</button>');
                        return;
                } else if ($type(response) != 'object' ||
                    !$type(response.status)) {
                    en4.core.showError('An error has occurred processing the request. The target may no longer exist.' + '<br /><br /><button onclick="Smoothbox.close()">Close</button>');
                    return;
                }
                // Ok, let's refresh the page I guess
                //        scriptJquery('#canReloadSitealbum').value = 1;
                if(scriptJquery('#media_photo').length) {
                    scriptJquery('#media_photo').attr('src',response.href);
                    scriptJquery('#media_photo').css('marginTop','0px');
                } else {
                    scriptJquery('#media_photo_'+photo_id).attr("src",response.href);
                    scriptJquery('#media_photo_'+photo_id).css('marginTop','0px');
                }
            }
        });
        return request;
    },
    flip: function (photo_id, direction, url) {
        request = scriptJquery.ajax({
            dataType : 'json',
            url: en4.core.baseUrl + 'sitealbum/photo/flip',
            data: {
                format: 'json',
                photo_id: photo_id,
                direction: direction
            },
            success: function (response) {
                // Check status
                if ($type(response) == 'object' && $type(response.status) && response.status == false) {
                    en4.core.showError('An error has occurred processing the request. The target may no longer exist.' + '<br /><br /><button onclick="Smoothbox.close()">Close</button>');
                    return;
                } else if ($type(response) != 'object' || !$type(response.status)) {
                    en4.core.showError('An error has occurred processing the request. The target may no longer exist.' + '<br /><br /><button onclick="Smoothbox.close()">Close</button>');
                    return;
                }
                scriptJquery('#media_photo').attr('src',response.href);
                scriptJquery('#media_photo').css("marginTop","0px");
            } 
        });
        return request;
    }
};
/**
 * likes
 */
 en4.sitealbum.likes = {
    like: function (type, id, comment_id) {
        en4.core.request.send(scriptJquery.ajax({
            dataType : 'json',
            method:'post',
            url: en4.core.baseUrl + 'core/comment/like',
            data: {
                format: 'json',
                type: type,
                id: id,
                comment_id: 0
            },
            success: function (responseJSON) {
                if ($type(responseJSON) == 'object' && $type(responseJSON.status)) {
                    if (scriptJquery('#'+type + 'like_link').length)
                        scriptJquery('#'+type + 'like_link').css("display","none");
                    if (scriptJquery('#'+type + 'unlike_link').length)
                        scriptJquery('#'+type + 'unlike_link').css("display", "inline-block");
                }
            } 
        }), {
            'element': scriptJquery('#comments')
        }, true);
    },
    unlike: function (type, id, comment_id) {
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'core/comment/unlike',
            method:'post',
            data: {
                format: 'json',
                type: type,
                id: id,
                comment_id: comment_id
            },
            success: function (responseJSON) {
                if ($type(responseJSON) == 'object' && $type(responseJSON.status)) {
                    if (scriptJquery('#'+type + 'unlike_link').length)
                        scriptJquery('#'+type + 'unlike_link').css("display","none");
                    if (scriptJquery('#'+type + 'like_link').length)
                        scriptJquery('#'+type + 'like_link').css("display", "inline-block");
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


 var NavigationSitealbum = function () {
    var main = {
        obj_nav: scriptJquery(arguments[0]) || scriptJquery("#nav"),
        settings: {
            show_delay: 0,
            hide_delay: 0,
            _ie6: /MSIE 6.+Win/.test(navigator.userAgent),
            _ie7: /MSIE 7.+Win/.test(navigator.userAgent)
        },
        init: function (obj, level) {
            obj.lists = obj.getChildren();
            obj.lists.each(function (el, ind) {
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
                if (list.find("ul")) {
                    main.init(list.find("ul"), true);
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
                elm.find("a").addClass("over");
                if (elm.getChildren()[1]) {
                    main.show(elm.getChildren()[1]);
                }
            } else {
                elm.removeClass("over");
                elm.find("a").removeClass("over");
                if (elm.getChildren()[1]) {
                    main.hide(elm.getChildren()[1]);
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
        main.settings = Object.extend(main.settings, arguments[1]);
    }
    if (main.obj_nav) {
        main.init(main.obj_nav, false);
    }
};

var tab_content_id_sitestore = 0;
en4.sitealbum.ajaxTab = {
    click_elment_id: '',
    attachEvent: function (widget_id, params) {
        params.requestParams.content_id = widget_id;
        var element;

        scriptJquery('.tab_' + widget_id).each(function (el) {
            if (el.prop("tagName").toLowerCase() == 'li') {
                element = el;
                return;
            }
        });
        var onloadAdd = true;
        if (element) {
            if (element.retrieve('addClickEvent', false))
                return;
            element.on('click', function () {
                if (en4.sitealbum.ajaxTab.click_elment_id == widget_id)
                    return;
                en4.sitealbum.ajaxTab.click_elment_id = widget_id;
                en4.sitealbum.ajaxTab.sendReq(params);
            });
            element.store('addClickEvent', true);
            var attachOnLoadEvent = false;
            if (tab_content_id_sitestore == widget_id) {
                attachOnLoadEvent = true;
            } else {
                scriptJquery('.tabs_parent').each(function (element) {
                    var addActiveTab = true;
                    element.find('ul > li').each(function (el) {
                        if (el.hasClass('active')) {
                            addActiveTab = false;
                            return;
                        }
                    });
                    element.getElementById('main_tabs').find('li:first-child').each(function (el) {
                        el = scriptJquery(el)
                        if (el.closest('div').length && el.closest('div').hasClass('tab_pulldown_contents'))
                            return;
                        el.attr('class').split(' ').each(function (className) {
                            className = className.trim();
                            if (className.match(/^tab_[0-9]+$/) && className == "tab_" + widget_id) {
                                attachOnLoadEvent = true;
                                if (addActiveTab || tab_content_id_sitestore == widget_id) {
                                    element.getElementById('main_tabs').find('ul > li').removeClass('active');
                                    el.addClass('active');
                                    element.parent().getChildren('div.' + className).css('display', null);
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
            en4.sitealbum.ajaxTab.click_elment_id = widget_id;
            en4.sitealbum.ajaxTab.sendReq(params);
        });


    },
    sendReq: function (params) {
        scriptJquery(params.responseContainer).each(function (element) {
            if ((typeof params.loading) == 'undefined' || params.loading == true) {
                element.empty();
                jQuery('<div>', {
                    class: 'sitealbum_profile_loading_image'
                }).appendTo(element);
            }
        });
        var url = en4.core.baseUrl + 'widget';

        if (params.requestUrl)
            url = params.requestUrl;

        var request = scriptJquery.ajax({
            dataType : 'html',
            url: url,
            data: scriptJquery.extend(params.requestParams, {
                format: 'html',
                subject: en4.core.subject.guid,
                is_ajax_load: true
            }),
            evalScripts: true,
            success: function (responseHTML) {
                scriptJquery(params.responseContainer).each(function (container) {
                    scriptJquery(this).empty();
                    scriptJquery(responseHTML).appendTo(scriptJquery(this));
                    en4.core.runonce.trigger();
                    Smoothbox.bind(scriptJquery(this));
                    if(SmoothboxSEAO) {
                       SmoothboxSEAO.bind( scriptJquery(this));
                    }
                    if (params.requestParams.hasOwnProperty('justifiedViewId') && params.requestParams.showPhotosInJustifiedView == 1) {
                        showJustifiedView( params.requestParams.justifiedViewId, params.requestParams.rowHeight, params.requestParams.maxRowHeight, params.requestParams.margin, params.requestParams.lastRow );
                    }
                });

            }
        });
    }
};

function showJustifiedView(id,rowHeight,maxRowHeight,margin,lastRow) {
    if ('undefined' != typeof window.jQuery) {
        var justifiedObj = scriptJquery("#" + id);
        if (justifiedObj.length > 0) {
            justifiedObj.justifiedGallery({
                rowHeight: rowHeight,
                maxRowHeight: maxRowHeight,
                margins: margin,
                lastRow: lastRow
            }).on('jg.complete', function (e) {
                 //Write complete trigger
             });
        }
    }
} 


function openAlbumViewPage(href) {
    window.location.href= href;
}
