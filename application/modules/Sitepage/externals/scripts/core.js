/* $Id: core.js 2011-05-05 9:40:21Z SocialEngineAddOns Copyright 2010-2011 BigStep Technologies Pvt. Ltd. $ */
var tab_content_id_sitepage = 0;
var prev_tab_id = 0;
var ads_display = '';
var changeurl = 0;
var content_integration_tab_id = '';
var manageinfo = function (manage_id, owner_id, url, page_id)
{
    var total_div = document.getElementById('count_div').value;
    if (total_div >= 1) {
        total_div = total_div - 1;
    }
    var parentnode = document.getElementById(manage_id + '_page_main').parentNode;
    var childnode = document.getElementById(manage_id + '_page_main');

    en4.core.request.send(scriptJquery.ajax({
        url: url,
        dataType: 'json',
        data: {
            format: 'json',
            managedelete_id: manage_id,
            owner_id: owner_id,
            page_id: page_id
        },
        success: function (responseJSON) {
            parentnode.removeChild(childnode);
            if (owner_id == viewer_id)
            {
                window.location = url;
            }
            if (total_div == 0) {
                //$(manage_id+ '_page').innerHTML = '';
                //parentnode.removeChild(childnode);

            } else {
                // $(manage_id+ '_page').innerHTML = '';
                document.getElementById('count_div').value = total_div;
            }
        }
    }))
};
//var execute_Request = 1;
var ShowContent = function (tabid, execute_Request, temptabid, type, modulename, widgetname,
        page_showtitle, page_url, ads_display, page_communityad_integration, adwithoutpackage, itemCount,
        itemCount_photo, resourcetype, albumorder, changeurl, title_truncation, show_posted_date) {

    //EXECUTE THIS BELOW LINE IF YOU HAVE TO HIDE PAGE LEFT DIV.
    if (typeof page_url == 'undefined' || page_url == null) {
        var page_url = '';
    }

    if ((page_communityads == 1 && ads_display != 0 && page_communityad_integration == 1 && adwithoutpackage == 1) || execute_Request == false)
        hideLeftContainer(ads_display, page_communityad_integration, adwithoutpackage);

    // document.getElementById('id_' + tabid).innerHTML = '<div class="seaocore_content_loader"></div>';
    
    var url = en4.core.baseUrl + 'widget/index/mod/' + modulename + '/name/' + widgetname;

    if (typeof changeurl != 'undefined' && changeurl == 1) {
        var integratedUrl = en4.core.baseUrl + page_url + '/resource_type/' + resourcetype + '/tab/' + tabid;
        if (history.pushState)
            history.pushState({}, document.title, integratedUrl);
        else {
            window.location.hash = integratedUrl;
        }
    }
    scrollToTopForPage(scriptJquery('#id_' + tabid));
    var callBackReturn = function () {
        if (page_showtitle == 1) {
            if (document.getElementById('layout_' + type)) {
                document.getElementById('layout_' + type).style.display = 'block';
            }
        }
        en4.core.runonce.trigger();
        if (typeof type != 'undefined' && type == 'document' && window.addCarousal) {
            addCarousal();
        }

        if (window.InitiateAction) {
            InitiateAction();
        }
    };
    if (modulename == 'sitepagemember') {
        en4.sitepagemember.profileTabRequest({
            content_id: tabid,
            callBackFunction: callBackReturn
        });
    } else if (modulename == 'siteevent') {
        en4.siteeventcontenttype.profileTabRequest({
            content_id: tabid,
            callBackFunction: callBackReturn
        });
    } else {
        temp2 = scriptJquery.ajax({
            method: 'get',
            url: url,
            dataType: 'html',
            data: {
                'page_url': page_url,
                'format': 'html',
                'subject': en4.core.subject.guid,
                'isajax': '1',
                'identity_temp': temptabid,
                'itemCount': itemCount,
                'itemCount_photo': itemCount_photo,
                'resource_type': resourcetype,
                'albumsorder': albumorder,
                'title_truncation': title_truncation,
                'show_posted_date': show_posted_date
            },
            success: function (responseHTML) {
                scriptJquery('#id_' + tabid).html(responseHTML);

                if (modulename == 'sitepagevideo') {
                    showsearchvideocontent();
                    if (en4.sitevideoview)
                        en4.sitevideoview.attachClickEvent(Array('item_photo_sitepagevideo_video', 'sitepagevideo_profile_title'));
                }

                else if (modulename == 'sitepagedocument') {
                    showsearchdocumentcontent();
                }
                else if (modulename == 'sitecrowdfunding') {
                    showsearchcrowdfundingcontent();
                }
                else if (modulename == 'sitemusic') {
                    showsearchsitemusiccontent();
                }
                else if (modulename == 'sitepagenote') {
                    showsearchnotecontent();
                }

                else if (modulename == 'sitepagepoll') {
                    showsearchpollcontent();
                }

                else if (modulename == 'sitepagemember') {
                    showsearchmembercontent(tabid);
                }

                else if (modulename == 'sitepageevent') {
                    showsearcheventcontent();
                }
                else if (modulename == 'sitepageintegration') {
                    showsearchnotecontent();
                }
                else if (modulename == 'sitepagemusic') {
                    if (en4.sitepagemusic)
                        en4.sitepagemusic.player.enablePlayers();
                    if (window.showlink) {
                        showlink();
                    }
                }

                callBackReturn();
                //        if(page_showtitle == 1) {
                //          if($('layout_' + type)) {
                //            $('layout_'+ type).style.display = 'block'; 
                //          }
                //        }
                //        if(typeof type != 'undefined' && type == 'document' && window.addCarousal) {
                //          addCarousal();      	
                //        }
                //
                //        if (window.InitiateAction) {
                //          InitiateAction ();
                //        }     
            }
        });
    }
}

//EXECUTING CODE WHEN DOM IS READY IF NECESSARY

var hideLeftContainer = function (ads_display, page_communityad_integration, adwithoutpackage) {
    if (page_communityads == 1 && ads_display != 0 && page_communityad_integration != 0 && adwithoutpackage == 1) {

        if (typeof page_hide_left_container != 'undefined' && page_hide_left_container == 0)
            return;

        //EXECUTE THIS BELOW LINE IF YOU HAVE TO HIDE PAGE LEFT DIV.
        var globalContentElement = en4.seaocore.getDomElements('content');
        var leftcontainer = scriptJquery('#'+globalContentElement).find('.layout_left');
        var rightcontainer = scriptJquery('#'+globalContentElement).find('.layout_right');
        if (leftcontainer.length) {
            if (leftcontainer.css('display') != 'none') {
                leftcontainer.css('display', 'none');
                if (scriptJquery('#thumb_icon').length) {
                    scriptJquery('#thumb_icon').css('display', 'block');
                }
            }
            else {
                return;
            }
        }
        if (rightcontainer) {
            if (rightcontainer.css('display') != 'none') {
                rightcontainer.css('display', 'none');
                if (scriptJquery('#thumb_icon').length) {
                    scriptJquery('#thumb_icon').css('display', 'block');
                }
            }
            else {
                return;
            }
        }
        if (scriptJquery('#'+globalContentElement).find('.layout_sitepage_page_cover_information_sitepage')) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepage_page_cover_information_sitepage').css('display', 'none');
        }

        if (scriptJquery('#'+globalContentElement).find('.layout_sitecontentcoverphoto_content_cover_photo')) {
            scriptJquery('#'+globalContentElement).find('.layout_sitecontentcoverphoto_content_cover_photo').css('display', 'block');
        }
        if (scriptJquery('#'+globalContentElement).find('.layout_sitepagemember_pagecover_photo_sitepagemembers')) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepagemember_pagecover_photo_sitepagemembers').css('display', 'none');
        }
    }
}

var ShowUrlColumn = function (page_id) {
    var e4 = document.getElementById('page_url_msg-wrapper');
    if (document.getElementById('page_url_msg-wrapper')) {
        document.getElementById('page_url_msg-wrapper').style.display = 'none';
    }
    if (document.getElementById('page_url-element')) {
        var pageurlcontainer = document.getElementById('page_url-element');
        var language = en4.core.language.translate('Check Availability');
        var newdiv = document.createElement('div');
        newdiv.id = 'url_varify';
        newdiv.innerHTML = '<a href="javascript:void(0);"  name="check_availability" id="check_availability" onclick="PageUrlBlur(\'' + page_id + '\');return false;" class="check_availability_button">' + language + '</a> <br />';

        pageurlcontainer.insertBefore(newdiv, pageurlcontainer.childNodes[2]);
        checkDraft();
    }
}


function checkDraft() {
    if (document.getElementById('draft')) {
        if (document.getElementById('draft').value == 0) {
            document.getElementById("search-wrapper").style.display = "none";
            document.getElementById("search").checked = false;
        } else {
            document.getElementById("search-wrapper").style.display = "block";
            document.getElementById("search").checked = true;
        }
    }
}


function PageUrlBlur(page_id) {
    if (document.getElementById('page_url_alert') == null) {
        var pageurlcontainer = document.getElementById('page_url-element');
        var newdiv = document.createElement('span');
        newdiv.id = 'page_url_alert';
        newdiv.innerHTML = '<img src="' + en4.core.staticBaseUrl + 'application/modules/Sitepage/externals/images/loading.gif" />';
        pageurlcontainer.insertBefore(newdiv, pageurlcontainer.childNodes[3]);
    }
    else {
        document.getElementById('page_url_alert').innerHTML = '<img src="' + en4.core.staticBaseUrl + 'application/modules/Sitepage/externals/images/loading.gif" />';
    }

    //var url = '<?php echo $this->url(array('action' => 'pageurlvalidation' ), 'sitepage_general', true);?>';
    en4.core.request.send(scriptJquery.ajax({
        url: en4.core.baseUrl + 'sitepage/index/pageurlvalidation',
        method: 'get',
        dataType: 'json',
        data: {
            page_url: document.getElementById('page_url').value,
            check_url: 1,
            page_id: page_id,
            format: 'html'
        },
        success: function (responseJSON) {
            //document.getElementById('page_url_msg-wrapper').setStyle('display', 'block');
            responseJSON = JSON.parse(responseJSON);
            if (responseJSON.success == 0) {
                document.getElementById('page_url_alert').innerHTML = responseJSON.error_msg;
                if (document.getElementById('page_url_alert')) {
                    document.getElementById('page_url_alert').innerHTML = responseJSON.error_msg;
                }
            }
            else {
                document.getElementById('page_url_alert').innerHTML = responseJSON.success_msg;
                if (document.getElementById('page_url_alert')) {
                    document.getElementById('page_url_alert').innerHTML = responseJSON.success_msg;
                }
            }
        }
    }));
}

var ShowDashboardPageContent = function (PageUrl, PageId, show_url, edit_url, page_id) {

    document.getElementById('show_tab_content').innerHTML = '<center><img src="' + en4.core.staticBaseUrl + 'application/modules/Sitepage/externals/images/spinner_temp.gif" /></center>';
    var request = scriptJquery.ajax({
        url: PageUrl,
        dataType:'html',
        method: 'get',
        data: {
            'format': 'html',
            'is_ajax': 1

        },
        success: function (responseHTML) {
            if (Show_Tab_Selected) {
                document.getElementById('id_' + Show_Tab_Selected).setAttribute('class', '');
                Show_Tab_Selected = PageId;
            }
            document.getElementById('id_' + PageId).setAttribute('class', 'selected');

            document.getElementById('show_tab_content').innerHTML = responseHTML;
            if (window.InitiateAction) {
                InitiateAction();
            }

            if ((typeof(show_url) && show_url == 1) && (typeof(edit_url) && edit_url == 1)) {
                ShowUrlColumn(page_id);
            }
            if (window.activ_autosuggest) {
                activ_autosuggest();
            }

            var e4 = document.getElementById('page_url_msg-wrapper');
            if (document.getElementById('page_url_msg-wrapper'))
                document.getElementById('page_url_msg-wrapper').style.display = 'none';

            if (typeof cat != 'undefined' && typeof subcatid != 'undefined' && typeof subcatname != 'undefined' && typeof subsubcatid != 'undefined') {
                subcategory(cat, subcatid, subcatname, subsubcatid);
            }

            if (document.getElementById("category_name")) {
                document.getElementById('category_name').focus();
            }
            en4.core.runonce.trigger();
        }

    });

    en4.core.request.send(request);
}


var requestActive = false;
window.addEventListener('load', function () {
    var globalWrapperElement = en4.seaocore.getDomElements('contentWrapper');
    var globalContentElement = en4.seaocore.getDomElements('content');

    if (scriptJquery('#'+globalWrapperElement).length && scriptJquery('#'+globalWrapperElement).find('#'+globalContentElement)) {
        formElement = scriptJquery('#'+globalWrapperElement).find('#'+globalContentElement).find('.global_form');
        if (formElement.length && (scriptJquery.type(formElement) != 'undefined')) {
            formElement.on('submit', function (event) {
                if ((typeof submitformajax != 'undefined') && submitformajax == 1) {
                    submitformajax = 0;
                    event.preventDefault();
                    event.stopPropagation();
                    Savevalues();
                }
            })
        }
    }
});

var InitiateAction = function () {
    var globalWrapperElement = en4.seaocore.getDomElements('contentWrapper');
    var globalContentElement = en4.seaocore.getDomElements('content');

    if (document.getElementById(globalWrapperElement) && scriptJquery('#'+globalWrapperElement).find("#"+globalContentElement)) {
        formElement = scriptJquery('#'+globalWrapperElement).find('#'+globalContentElement).find('.global_form');
        if (formElement.length && (scriptJquery.type(formElement) != 'undefined')) {
            formElement.on('submit', function (event) {
                if ((typeof submitformajax != 'undefined') && submitformajax == 1) {
                    submitformajax = 0;
                    event.preventDefault();
                    event.stopPropagation();
                    Savevalues();
                }
            })
        }
    }
}

var Savevalues = function () {
    if (requestActive)
        return;

    if (!(scriptJquery('#category_name').length)) {
        if ((typeof(manage_admin_formsubmit) != 'undefined') && manage_admin_formsubmit == 1) {
            if (scriptJquery('#user_id').val() == '')
            {
                submitformajax = 1;
                return;
            }
            else
            {
                manage_admin_formsubmit = 1;
            }
        }
    } else {
        if (scriptJquery('#category_name').val() == '')
        {
            submitformajax = 1;
            return;
        }
        else
        {
            manage_admin_formsubmit = 1;
        }

    }
    requestActive = true;
    var globalContentElement = en4.seaocore.getDomElements('content');
    var page_url = scriptJquery('#'+globalContentElement).find('.global_form').attr('action');
    if (scriptJquery('#subject').length && pages_id) {
        scriptJquery('#subject').val('sitepage_page_' + pages_id);
    }

    // var currentValues = {};
    // formElement.serializeArray().forEach((item)=>{
    //     currentValues[item.name] = item.value;
    // });
    currentValues = jQuery(formElement).serialize();
    scriptJquery('#show_tab_content_child').html('<center><img src="' + en4.core.staticBaseUrl + 'application/modules/Sitepage/externals/images/spinner_temp.gif" /></center>');
    if (typeof business_url != 'undefined') {
        var param = (currentValues ? currentValues + '&' : '') + 'is_ajax=1&format=html&page_url=' + page_url;
    }
    else {
        var param = (currentValues ? currentValues + '&' : '') + 'is_ajax=1&format=html';
    }
    // document.getElementById('show_tab_content_child').innerHTML = '<center><img src="' + en4.core.staticBaseUrl + 'application/modules/Sitepage/externals/images/spinner_temp.gif" /></center>';
    // if ((typeof(page_url) != 'undefined')) {
    //     var param = (currentValues ? currentValues + '&' : '') + 'is_ajax=1&format=html&page_url=' + page_url;
    // }
    // else {
    //     var param = (currentValues ? currentValues + '&' : '') + 'is_ajax=1&format=html';
    // }
    // param = Object.assign(currentValues, {'is_ajax':'1', 'format': 'html'});

    var request = scriptJquery.ajax({
        url: page_url,
        dataType: 'html',
        method: 'POST',
        data: param,
        success: function (responseHTML) {
            if (document.getElementById('show_tab_content')) {
                scriptJquery('#show_tab_content').html(responseHTML);
            }

            else if (document.getElementById('show_tab_content_child')) {
                scriptJquery('#show_tab_content_child').html(responseHTML);
            }
            InitiateAction();
            requestActive = false;
            if (window.activ_autosuggest) {
                activ_autosuggest();
            }
            if (document.getElementById("category_name")) {
                document.getElementById('category_name').focus();
            } 
        }
    });
}


en4.sitepage = {
    rotate: function (photo_id, angle) {
        request = scriptJquery.ajax({
            url: en4.core.baseUrl + 'sitepage/photo/rotate',
            dataType: 'json',
            data: {
                format: 'json',
                photo_id: photo_id,
                angle: angle
            },
            complete: function (response) {
                // Check status
                if ((scriptJquery.type(response) == 'object') &&
                        scriptJquery.type(response.status) &&
                        response.status == false) {
                    en4.core.showError('An error has occurred processing the request. The target may no longer exist.' + '<br /><br /><button onclick="Smoothbox.close()">Close</button>');
                    return;
                } else if ((scriptJquery.type(response) != 'object') ||
                        !scriptJquery.type(response.status)) {
                    en4.core.showError('An error has occurred processing the request. The target may no longer exist.' + '<br /><br /><button onclick="Smoothbox.close()">Close</button>');
                    return;
                }
                document.getElementById('media_image').src = response.href;
                // Ok, let's refresh the page I guess
                if (document.getElementById('canReload'))
                    document.getElementById('canReload').value = 1;
                else
                    window.location.reload(true);
                document.getElementById('media_image').style.marginTop = "0px";
            }
        });
        en4.core.request.send(request);
        return request;
    },
    flip: function (photo_id, direction) {
        request = scriptJquery.ajax({
            url: en4.core.baseUrl + 'sitepage/photo/flip',
            dataType: 'json',
            data: {
                format: 'json',
                photo_id: photo_id,
                direction: direction
            },
            complete: function (response) {
                // Check status
                if ((scriptJquery.type(response) == 'object') &&
                        scriptJquery.type(response.status) &&
                        response.status == false) {
                    en4.core.showError('An error has occurred processing the request. The target may no longer exist.' + '<br /><br /><button onclick="Smoothbox.close()">Close</button>');
                    return;
                } else if ((scriptJquery.type(response) != 'object') ||
                        !scriptJquery.type(response.status)) {
                    en4.core.showError('An error has occurred processing the request. The target may no longer exist.' + '<br /><br /><button onclick="Smoothbox.close()">Close</button>');
                    return;
                }
                document.getElementById('media_image').src = response.href;
                // Ok, let's refresh the page I guess
                if (document.getElementById('canReload'))
                    document.getElementById('canReload').value = 1;
                else
                    window.location.reload(true);
                document.getElementById('media_image').style.marginTop = "0px";
            }
        });
        en4.core.request.send(request);
        return request;
    },
    pageStatistics: function (page_id) {
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'sitepage/insights/page-statistics',
            dataType: 'json',
            data: {
                format: 'json',
                page_id: page_id
            }
        }));
    }

};

en4.sitepage.ajaxTab = {
    click_elment_id: '',
    attachEvent: function (widget_id, params) {
        params.requestParams.content_id = widget_id;
        var element;

        scriptJquery('.tab_' + widget_id).each(function (i, el) {
            if (scriptJquery(el).prop('nodeName').toLowerCase() == 'li') {
                element = el;
                return;
            }
        });
        element = scriptJquery(element);
        var onloadAdd = true;
        if (element.length) {    
            // if (element.data('addClickEvent', false))
                // return;
            element.on('click', function () {
                if (en4.sitepage.ajaxTab.click_elment_id == widget_id)
                    return;
                en4.sitepage.ajaxTab.click_elment_id = widget_id;
                en4.sitepage.ajaxTab.sendReq(params);
            });
            element.data('addClickEvent', true);
            var attachOnLoadEvent = false;
            if (tab_content_id_sitepage == widget_id) {
                attachOnLoadEvent = true;
            } else {
                scriptJquery('.tabs_parent').each(function (i, element) {
                    element = scriptJquery(element);
                    var addActiveTab = true;
                    element.find('ul > li').each(function (i, el) {
                        if (el.classList.contains('active')) {
                            addActiveTab = false;
                            return;
                        }
                    });
                    element.find('#main_tabs').find('li:first-child').each(function (i, el) {
                        el = scriptJquery(el);
                        if (el.find('div') && el.find('div').hasClass('tab_pulldown_contents'))
                            return;
                        el.attr('class').split(' ').forEach(function (className) {
                            className = className.trim();
                            if (className.match(/^tab_[0-9]+$/) && className == "tab_" + widget_id) {
                                attachOnLoadEvent = true;
                                if (addActiveTab) {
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
            en4.sitepage.ajaxTab.click_elment_id = widget_id;
            en4.sitepage.ajaxTab.sendReq(params);
        });


    },
    sendReq: function (params) {
        params.responseContainer.each(function (i, element) {
            if (typeof(params.loading) == 'undefined' || params.loading == true) {
                scriptJquery(element).empty();
                scriptJquery.crtEle('div', {
                    'class': 'sitepage_profile_loading_image'
                }).appendTo(element);
            }
        });
        var url = en4.core.baseUrl + 'widget';
        if (params.requestUrl)
            url = params.requestUrl;

        var request = scriptJquery.ajax({
            url: url,
            dataType: 'html',
            method: 'post',
            data: scriptJquery.extend(params.requestParams, {
                format: 'html',
                subject: en4.core.subject.guid,
                is_ajax_load: true
            }),
            evalScripts: true,
            error: function (err) {
                console.warn(err);
            },
            success: function (responseHTML) {
                params.responseContainer.each(function (i, container) {
                    if (container) {
                        scriptJquery(container).empty();
                        scriptJquery(responseHTML).appendTo(container);
                        en4.core.runonce.trigger();
                        Smoothbox.bind(container);
                    }
                });
            }
        });
        // en4.core.request.send(request);
    }
};

var hideWidgetsForModule = function (widgetname) {

// 	if(widgetname == 'sitepagemember') {
// 		if(sitepage_layout_setting == 0) {
// 			if($(globalContentElement).getElement('.layout_sitepage_page_cover_information_sitepage')) {
// 				$(globalContentElement).getElement('.layout_sitepage_page_cover_information_sitepage').style.display = 'block';
// 			}
// 
// 			if($(globalContentElement).getElement('.layout_sitepagemember_pagecover_photo_sitepagemembers')) {
// 				$(globalContentElement).getElement('.layout_sitepagemember_pagecover_photo_sitepagemembers').style.display = 'block';
// 			}
// 		} else {
// 			if($(globalContentElement).getElement('.layout_sitepage_page_cover_information_sitepage')) {
// 				$(globalContentElement).getElement('.layout_sitepage_page_cover_information_sitepage').style.display = 'block';
// 			}
// 
// 			if($(globalContentElement).getElement('.layout_sitepagemember_pagecover_photo_sitepagemembers')) {
// 				$(globalContentElement).getElement('.layout_sitepagemember_pagecover_photo_sitepagemembers').style.display = 'block';
// 			}
// 		}
// 	}
// 	else {
// 		if(sitepage_layout_setting == 0) {
// 			if($(globalContentElement).getElement('.layout_sitepage_page_cover_information_sitepage')) {
// 				$(globalContentElement).getElement('.layout_sitepage_page_cover_information_sitepage').style.display = 'block';
// 			}
// 
// 			if($(globalContentElement).getElement('.layout_sitepagemember_pagecover_photo_sitepagemembers')) {
// 				$(globalContentElement).getElement('.layout_sitepagemember_pagecover_photo_sitepagemembers').style.display = 'block';
// 			}
// 		} else {
// 			if($(globalContentElement).getElement('.layout_sitepage_page_cover_information_sitepage')) {
// 				$(globalContentElement).getElement('.layout_sitepage_page_cover_information_sitepage').style.display = 'block';
// 			}
// 
// 			if($(globalContentElement).getElement('.layout_sitepagemember_pagecover_photo_sitepagemembers')) {
// 				$(globalContentElement).getElement('.layout_sitepagemember_pagecover_photo_sitepagemembers').style.display = 'block';
// 			}
// 		}
// 	}

    if (sitepage_layout_setting == 1) {
        return;
    }
    var globalContentElement = en4.seaocore.getDomElements('content');

    if (widgetname == 'sitepageactivityfeed') {
        if (scriptJquery('#'+globalContentElement).find('.layout_activity_feed').length) {
            scriptJquery('#'+globalContentElement).find('.layout_activity_feed').css('display', 'block');
        }
    }
    else {
        if (scriptJquery('#'+globalContentElement).find('.layout_activity_feed').length) {
            scriptJquery('#'+globalContentElement).find('.layout_activity_feed').css('display', 'none');
        }
    }
    if (widgetname == 'sitepageadvancedactivityactivityfeed') {
        if (scriptJquery('#'+globalContentElement).find('.layout_advancedactivity_home_feeds').length) {
            scriptJquery('#'+globalContentElement).find('.layout_advancedactivity_home_feeds').css('display', 'block');
        }
    }
    else {
        if (scriptJquery('#'+globalContentElement).find('.layout_advancedactivity_home_feeds').length) {
            scriptJquery('#'+globalContentElement).find('.layout_advancedactivity_home_feeds').css('display', 'none');
        }
    }

    if (widgetname == 'sitepageseaocoreactivityfeed') {
        if (scriptJquery('#'+globalContentElement).find('.layout_seaocore_feed').length) {
            scriptJquery('#'+globalContentElement).find('.layout_seaocore_feed').css('display', 'block');
        }
    } else {
        if (scriptJquery('#'+globalContentElement).find('.layout_seaocore_feed').length) {
            scriptJquery('#'+globalContentElement).find('.layout_seaocore_feed').css('display', 'none');
        }
    }

    if (widgetname == 'sitepageinfo') {
        if (scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').length) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').css('display', 'block');
        }
    }
    else {
        if (scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').length) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').css('display', 'none');
        }
    }
    if (widgetname == 'sitepageoverview') {
        if (scriptJquery('#'+globalContentElement).find('.layout_sitepage_overview_sitepage').length) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepage_overview_sitepage').css('display', 'block');
        }
    }
    else {
        if (scriptJquery('#'+globalContentElement).find('.layout_sitepage_overview_sitepage').length) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepage_overview_sitepage').css('display', 'none');
        }
    }
    if (widgetname == 'sitepagelocation') {
        if (scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').length) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').css('display', 'block');
        }
    }
    else {
        if (scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').length) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').css('display', 'none');
        }
    }
    if (widgetname == 'sitepagelink') {
        if (scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').length) {
            scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').css('display', 'block');
        }
    }
    else {
        if (scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').length) {
            scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').css('display', 'none');
        }
    }

    if (widgetname == 'sitepageintegration') {
        if (scriptJquery('#'+globalContentElement).find('.layout_sitepageintegration_profile_items').length) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepageintegration_profile_items').css('display', 'block');
        }
    }
    else {
        if (scriptJquery('#'+globalContentElement).find('.layout_sitepageintegration_profile_items').length) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepageintegration_profile_items').css('display', 'none');
        }
    }
//   if(widgetname == 'sitepagetwitter') {
//     if(scriptJquery('#'+globalContentElement).find('.layout_sitepagetwitter_feeds_sitepagetwitter').length) {
//       scriptJquery('#'+globalContentElement).find('.layout_sitepagetwitter_feeds_sitepagetwitter').css('display', 'block');
//     }
//   }
//   else {
//     if(scriptJquery('#'+globalContentElement).find('.layout_sitepagetwitter_feeds_sitepagetwitter').length) {
//       scriptJquery('#'+globalContentElement).find('.layout_sitepagetwitter_feeds_sitepagetwitter').css('display', 'none');
//     }
//   }
}

var deleteMemberCategory = function (manage_id, url, page_id)
{
    var total_div = document.getElementById('count_div').value;
    if (total_div >= 1) {
        total_div = total_div - 1;
    }
    var parentnode = document.getElementById(manage_id + '_page').parentNode;
    var childnode = document.getElementById(manage_id + '_page');

    en4.core.request.send(scriptJquery.ajax({
        url: url,
        dataType: 'json',
        data: {
            format: 'json',
            category_id: manage_id,
            page_id: page_id
        },
        success: function (responseJSON) {
            parentnode.removeChild(childnode);
            if (total_div == 0) {
                //document.getElementById(manage_id+ '_page').innerHTML = '';
                //parentnode.removeChild(childnode);
            } else {
                // document.getElementById(manage_id+ '_page').innerHTML = '';
                document.getElementById('count_div').value = total_div;
            }
            if (document.getElementById("category_name")) {
                document.getElementById('category_name').focus();
            }
        }
    }))
};
en4.sitepagemember = {
    profileTabParams: Array(),
    profileTabRequest: function (options) {

        var params = en4.sitepagemember.profileTabParams[options.content_id];
        var url = en4.core.baseUrl + 'widget';
        if (params.requestUrl)
          url = params.requestUrl;

        params.requestParams.content_id = options.content_id;
        if (params.searchFormElement && document.getElementById(params.searchFormElement)) {
          let form = document.getElementById(params.searchFormElement);
          url = url + '?';
          for(var i=0; i<form.elements.length; i++) {
            var element = form.elements[i];
            url += (i>0 ? '&' : '') + encodeURIComponent(element.name) + '=' + encodeURIComponent(element.value);
          }
        }

        if (params.loadingElement && document.getElementById(params.loadingElement)) {
          document.getElementById(params.loadingElement).innerHTML = '<div class="seaocore_content_loader"></div>';
        }

        if (options.requestParams) {
          params.requestParams = Object.assign(params.requestParams, options.requestParams);
        }

        if (params.loadingElement && document.getElementById(params.loadingElement)) {
          document.getElementById(params.loadingElement).innerHTML = '<div class="seaocore_content_loader"></div>';
        }
        
        if (options.requestParams) {
          params.requestParams = Object.assign(params.requestParams, options.requestParams, currentValues);
        }

        var request = scriptJquery.ajax({
            url: url,
            dataType: 'html',
            method: 'POST',
            data: Object.assign(params.requestParams, {
                format: 'html',
                subject: en4.core.subject.guid,
                is_ajax_load: true
            }),
            evalScripts: true,
            success: function (responseHTML) {
                var container = scriptJquery('#id_' + options.content_id);
                //  params.responseContainer.each(function(container){
                container.empty();
                scriptJquery(responseHTML).appendTo(container);
                en4.core.runonce.trigger();
                Smoothbox.bind(container);
                //  });
                if (options.callBackFunction) {
                    options.callBackFunction();
                }
            }
        });
        en4.core.request.send(request);
    }
}


en4.siteeventcontenttype = {
    profileTabParams: Array(),
    profileTabRequest: function (options) {

        var params = en4.siteeventcontenttype.profileTabParams[options.content_id];
        var url = en4.core.baseUrl + 'widget';
        if (params.requestUrl)
          url = params.requestUrl;

        params.requestParams.content_id = options.content_id;

        if (params.searchFormElement && document.getElementById(params.searchFormElement)) {
          let form = document.getElementById(params.searchFormElement);
          url = url + '?';
          for(var i=0; i<form.elements.length; i++) {
            var element = form.elements[i];
            url += (i>0 ? '&' : '') + encodeURIComponent(element.name) + '=' + encodeURIComponent(element.value);
          }
        }
        
        if (params.loadingElement && document.getElementById(params.loadingElement)) {
          document.getElementById(params.loadingElement).innerHTML = '<div class="seaocore_content_loader"></div>';
        }

        if (options.requestParams) {
          params.requestParams = Object.assign(params.requestParams, options.requestParams);
        }

        if (params.loadingElement && document.getElementById(params.loadingElement)) {
          document.getElementById(params.loadingElement).innerHTML = '<div class="seaocore_content_loader"></div>';
        }
        
        if (options.requestParams) {
          params.requestParams = Object.assign(params.requestParams, options.requestParams, currentValues);
        }

        var request = scriptJquery.ajax({
            url: url,
            dataType: 'html',
            method: 'POST',
            data: Object.assign(params.requestParams, {
                format: 'html',
                subject: en4.core.subject.guid,
                is_ajax_load: true
            }),
            evalScripts: true,
            success: function (responseHTML) {
                var container = scriptJquery('#id_' + options.content_id);
                //  params.responseContainer.each(function(container){
                container.empty();
                scriptJquery(responseHTML).appendTo(container);
                en4.core.runonce.trigger();
                Smoothbox.bind(container);
                //  });
                if (options.callBackFunction) {
                    options.callBackFunction();
                }
            }
        });
        en4.core.request.send(request);
    }
}

var SitepageCoverPhoto = function(options){

    this.options = {
        element: null,
        buttons: 'seao_cover_options',
        photoUrl: '',
        position_url: '',
        position: {
            top: 0,
            left: 0
        }
    }
    this.block = null;
    this.buttons = null;
    this.element = null;
    this.changeButton = null;
    this.saveButton = null;
    this.options = scriptJquery.extend(this.options,options);
    this.block = this.options.block;
    this.initialize = function (options) {
        if (this.options.block == null) {
            return;
        }
        // this.setOptions(options);
        //    this.block = this.element.parents();
        this.getCoverPhoto(0,this);
    }
    this.attach = function () {
        var self = this;
        if (!scriptJquery("#" + this.options.buttons).length) {
          return;
        }
        this.element = self.block.find('.cover_photo');
        this.buttons = scriptJquery("#" + this.options.buttons);
        this.saveButton = this.buttons.find('.save-button');
        this.editButton = this.buttons.find('.edit-button');
        if (this.saveButton) {
            this.saveButton.find('.positions-save').on('click', function () {
                self.reposition.save();
            });
            this.saveButton.find('.positions-cancel').on('click', function () {
                self.reposition.stop(1);
            });
        }
    }
    this.get = function (type) {
        if (type == 'block') {
            return this.block;
        }

        return this.element;
    }
    this.getButton = function (type) {
        if (type == 'save') {
            return this.saveButton;
        }

        return this.editButton;
    }
    this.getCoverPhoto = function (reposition_enable,thisobj = null) {
        var self = this;
        scriptJquery.ajax({
            'method': 'get',
            'url': this.options.photoUrl,
            'data': {
                'format': 'html'
            },
            'success': function (responseHTML) {
                if (responseHTML.length > 0) {
                    scriptJquery(self.block).html(responseHTML);
                    Smoothbox.bind(self.block);
                    Smoothbox.close();
                    self.attach();
                    if (reposition_enable) {
                        Smoothbox.close();
                        self.options.position = {
                            top: 0,
                            left: 0
                        };
                        setTimeout(function () {
                            self.reposition.start()
                        }, '2000');
                    }
                }
            }
        });
    }
    this.reposition = {
        drag: null,
        active: false,
        start: function () {
            if (this.active) {
                return;
            }

            var self = document.seaoCoverPhoto;
            var cover = self.get();
            this.active = true;
            //self.getButton().fireEvent('click');
            self.getButton().addClass('dnone');
            self.buttons.addClass('sitegroup_cover_options_btm');
            self.getButton('save').removeClass('dnone');
            if (self.options.columnHeight && self.block.find('.cover_photo_wap')) {
                self.block.css('height', self.options.columnHeight + 'px');
            }
            self.block.find('.cover_tip_wrap').removeClass('dnone');
            cover.addClass('draggable');
            var cont = cover.parents();

            var verticalLimit = parseInt(cover.offsetHeight) - parseInt(cont.offsetHeight);
            var horizontalLimit = parseInt(cover.offsetWidth) - parseInt(cont.offsetWidth);
            var limit = {
                x: [0, 0],
                y: [0, 0]
            };

            if (verticalLimit > 0) {
                limit.y = [-verticalLimit, 0]
            }

            if (horizontalLimit > 0) {
                limit.x = [-horizontalLimit, 0]
            }

            cover.dragncrop({ instruction: true });
        },
        stop: function (reload) {
            var self = document.seaoCoverPhoto;
            // self.reposition.drag.detach();
            self.getButton('save').addClass('dnone');
            self.block.find('.cover_tip_wrap').addClass('dnone');
            self.buttons.removeClass('sitegroup_cover_options_btm');
            self.getButton().removeClass('dnone');

            self.get().removeClass('draggable');
            self.reposition.drag = null;
            self.reposition.active = false;
            if (reload)
                self.getCoverPhoto();
        },
        save: function () {
            if (!this.active) {
                return;
            }
            var self = document.seaoCoverPhoto;
            var current = this;
            var cover = self.get();
            self.options.position.top = parseInt(cover.css("top"), 10);
            self.options.position.left = parseInt(cover.css("left"), 10);
            scriptJquery.ajax({
                method: 'get',
                url: self.options.positionUrl,
                data: {
                    'format': 'json',
                    'position': self.options.position
                },
                success: function (response) {
                    current.stop();
                    scriptJquery(".dragncrop-instruction").remove();
                    if (scriptJquery(".cover_photo_profile_options").length) {
                        scriptJquery(".cover_photo_profile_options").removeClass("dnone");
                    }
                }
            });
        }
    }

    this.initialize(options);
    return this;
};

function scrollToTopForPage(id) {

    if (typeof sitegroup_slding_effect !== 'undefined' && sitegroup_slding_effect == 0)
        return false;
   
    if (document.getElementsByTagName("body").id) {
        scriptJquery('html, body').animate({
            scrollTop: id.offset().top - 100,
            scrollLeft: id.offset().left - 200
        }, 1000, 'easeInOutQuad');
    }
    return;
}

function setLeftLayoutForPage(showLayout) {

    if (typeof page_hide_left_container != 'undefined' && page_hide_left_container == 0)
        return;

    var globalContentElement = en4.seaocore.getDomElements('content');
    if (showLayout == 1) {
        if (scriptJquery('.layout_left').length) {
            scriptJquery('.layout_left').css('display', 'none');
            if (scriptJquery('#thumb_icon').length) {
                scriptJquery('#thumb_icon').css('display', 'block');
            }
        }
        if (scriptJquery('.layout_right').length) {
            scriptJquery('.layout_right').css('display', 'none');
            if (scriptJquery('#thumb_icon').length) {
                scriptJquery('#thumb_icon').css('display', 'block');
            }
        }

        if (scriptJquery('#'+globalContentElement).find('.layout_sitepage_page_cover_information_sitepage').length) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepage_page_cover_information_sitepage').css('display', 'none');
        }

        if (scriptJquery('#'+globalContentElement).find('.layout_sitecontentcoverphoto_content_cover_photo').length) {
            scriptJquery('#'+globalContentElement).find('.layout_sitecontentcoverphoto_content_cover_photo').css('display', 'block');
        }

        if (scriptJquery('#'+globalContentElement).find('.layout_sitepagemember_pagecover_photo_sitepagemembers').length) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepagemember_pagecover_photo_sitepagemembers').css('display', 'none');
        }
    } else {
        if (scriptJquery('.layout_left').length) {
            scriptJquery('.layout_left').css('display', 'block');
            if (scriptJquery('#thumb_icon').length) {
                scriptJquery('#thumb_icon').css('display', 'block');
            }
        }
        if (scriptJquery('.layout_right').length) {
            scriptJquery('.layout_right').css('display', 'block');
            if (scriptJquery('#thumb_icon').length) {
                scriptJquery('#thumb_icon').css('display', 'block');
            }
        }

        if (scriptJquery('#'+globalContentElement).find('.layout_sitepage_page_cover_information_sitepage')) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepage_page_cover_information_sitepage').css('display', 'block');
        }

        if (scriptJquery('#'+globalContentElement).find('.layout_sitecontentcoverphoto_content_cover_photo')) {
            scriptJquery('#'+globalContentElement).find('.layout_sitecontentcoverphoto_content_cover_photo').css('display', 'block');
        }

        if (scriptJquery('#'+globalContentElement).find('.layout_sitepagemember_pagecover_photo_sitepagemembers')) {
            scriptJquery('#'+globalContentElement).find('.layout_sitepagemember_pagecover_photo_sitepagemembers').css('display', 'block');
        }
    }
}
