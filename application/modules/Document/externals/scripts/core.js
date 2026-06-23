/* $Id: core.js 6590 2016-07-12 00:00:00Z SocialEngineAddOns Copyright 2016-2017 BigStep Technologies Pvt. Ltd. $ */

var tab_content_id_documentplugin = 0;
en4.documentplugin = {};

en4.documentplugin.ajaxTab = {
    click_elment_id: '',
    attachEvent: function (widget_id, params) {
        params.requestParams.content_id = widget_id;
        var element;

        scriptJquery('.tab_' + widget_id).each(function (i, el) {
            el = scriptJquery(el);
            if (el.prop("tagName").toLowerCase() == 'li') {
                element = el;
                return;
            }
        });
        var onloadAdd = true;
        if (element.length) {
            if (element.data('addClickEvent', false))
                return;
            element.on('click', function () {
                if (en4.documentplugin.ajaxTab.click_elment_id == widget_id)
                    return;
                en4.documentplugin.ajaxTab.click_elment_id = widget_id;
                en4.documentplugin.ajaxTab.sendReq(params);
            });
            element.data('addClickEvent', true);
            var attachOnLoadEvent = false;
            if (tab_content_id_documentplugin == widget_id) {
                attachOnLoadEvent = true;
            } else {
                scriptJquery('.tabs_parent').each(function (i, element) {
                    var addActiveTab = true;
                    element.find('ul > li').each(function (i, el) {
                        if (scriptJquery(el).hasClass('active')) {
                            addActiveTab = false;
                            return;
                        }
                    });
                    element.find('#main_tabs').find('li:first-child').each(function (i, el) {
                        el = scriptJquery(el);
                        if (el.closest('div') && el.closest('div').hasClass('tab_pulldown_contents'))
                            return;
                        if (el.attr('class')) {
                            el.attr('class').split(' ').forEach(function (className) {
                                className = className.trim();
                                if (className.match(/^tab_[0-9]+$/) && className == "tab_" + widget_id) {
                                    attachOnLoadEvent = true;
                                    if (addActiveTab || tab_content_id_documentplugin == widget_id) {
                                        element.find('#main_tabs').find('ul > li').removeClass('active');
                                        el.addClass('active');
                                        element.parent().children('div.' + className).css('display', null);
                                    }
                                    return;
                                }
                            });
                        }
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
            en4.documentplugin.ajaxTab.click_elment_id = widget_id;
            en4.documentplugin.ajaxTab.sendReq(params);
        });
    },
    sendReq: function (params) {
        params.responseContainer.forEach(function (i, element) {
            if ((typeof params.loading) == undefined || params.loading == true) {
                scriptJquery(element).empty();
                scriptJquery.crtEle('div', {
                    'class': 'document_profile_loading_image'
                }).appendTo(element);
            }
        });
        var url = en4.core.baseUrl + 'widget';

        if (params.requestUrl)
            url = params.requestUrl;

        var request = scriptJquery.ajax({
            url: url,
            dataType: 'html',
            data: scriptJquery.extend(params.requestParams, {
                format: 'html',
                subject: en4.core.subject.guid,
                is_ajax_load: true
            }),
            evalScripts: true,
            success: function (responseHTML) {
                params.responseContainer.forEach(function (i, container) {
                    scriptJquery(container).empty();
                    scriptJquery(responseHTML).appendTo(container);
                    en4.core.runonce.trigger();
                    Smoothbox.bind(container);
                });

            }
        });
    }
};

/*
 * 
 * ratings
 */
en4.documentplugin.ratings = {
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

var NavigationDocument = function () {
    var main = {
        // obj_nav: $(arguments[0]) || scriptJquery("#nav"),
        obj_nav: document.getElementById("nav"),
        settings: {
            show_delay: 0,
            hide_delay: 0,
            _ie6: /MSIE 6.+Win/.test(navigator.userAgent),
            _ie7: /MSIE 7.+Win/.test(navigator.userAgent)
        },
        init: function (obj, level) {
            // obj.lists = Array.from(obj.children);
            obj.lists = Array.from(obj);
            obj.lists.forEach(function (el, ind) {
                main.handlNavElement(el);
                if ((main.settings._ie6 || main.settings._ie7) && level) {
                    main.ieFixZIndex(el, ind, obj.lists.length);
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
                if (list.getElementsByTagName('ul').length) {
                    main.init(list.getElementsByTagName('ul'), true);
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
            if (ev) {
                elm.setAttribute("class", "over");
                Array.from(elm.getElementsByTagName("a")).forEach((el) => {
                    scriptJquery(el).addClass("over");
                });
                if (elm.children[1]) {
                    main.show(elm.children[1]);
                }
            } else {
                Array.from(elm.getElementsByTagName("a")).forEach((el) => {
                    scriptJquery(el).removeClass("over");
                });
                if (elm.children[1]) {
                    main.hide(elm.children[1]);
                }
            }
        },
        show: function (sub_elm) {
            if (sub_elm.hide_time_id) {
                clearTimeout(sub_elm.hide_time_id);
            }
            sub_elm.show_time_id = setTimeout(function () {
                if (!scriptJquery(sub_elm).hasClass("shown-sublist")) {
                    scriptJquery(sub_elm).addClass("shown-sublist");
                }
            }, main.settings.show_delay);
        },
        hide: function (sub_elm) {
            if (sub_elm.show_time_id) {
                clearTimeout(sub_elm.show_time_id);
            }
            sub_elm.hide_time_id = setTimeout(function () {
                if (scriptJquery(sub_elm).hasClass("shown-sublist")) {
                    scriptJquery(sub_elm).removeClass("shown-sublist");
                }
            }, main.settings.hide_delay);
        }
    };
    if (arguments[1]) {
        main.settings = Object.assign(main.settings, arguments[1]);
    }
    if (main.obj_nav) {
        main.init(main.obj_nav, false);
    }
};
