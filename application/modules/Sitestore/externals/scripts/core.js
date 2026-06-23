/* scriptJqueryId: core.js 2013-09-02 00:00:00Z SocialEngineAddOns Copyright 2012-2013 BigStep Technologies Pvt. Ltd. scriptJquery */

var prev_tab_id = 0;
var ads_display = "";
var changeurl = 0;
var content_integration_tab_id = "";
var manageinfo = function (manage_id, owner_id, url, store_id) {
    var total_div = scriptJquery("#count_div").val();
    if (total_div >= 1) {
        total_div = total_div - 1;
    }
    var parentnode = scriptJquery("#" + manage_id + "_store_main").get(0).parentNode;
    var childnode = scriptJquery("#" + manage_id + "_store_main").get(0);

    en4.core.request.send(
        scriptJquery.ajax({
            url: url,
            dataType: 'json',
            data: {
                format: "json",
                managedelete_id: manage_id,
                owner_id: owner_id,
                store_id: store_id,
            },
            success: function (responseJSON) {
                parentnode.removeChild(childnode);
                if (owner_id == viewer_id) {
                    window.location = url;
                }
                if (total_div == 0) {
                    //scriptJquery(manage_id+ '_store').html('');
                    //parentnode.removeChild(childnode);
                } else {
                    // scriptJquery(manage_id+ '_store').html('');
                    scriptJquery("#count_div").val(total_div);
                }
            },
        })
    );
};
//var execute_Request = 1;
var ShowContent = function (
    tabid,
    execute_Request,
    temptabid,
    type,
    modulename,
    widgetname,
    store_showtitle,
    store_url,
    ads_display,
    store_communityad_integration,
    adwithoutpackage,
    itemCount,
    itemCount_photo,
    resourcetype,
    albumorder,
    changeurl,
    title_truncation,
    show_posted_date,
    statistics
) {
    //EXECUTE THIS BELOW LINE IF YOU HAVE TO HIDE STORE LEFT DIV.
    if (typeof store_url == "undefined" || store_url == null) {
        var store_url = "";
    }

    if (typeof statistics == "undefined" || store_url == null) {
        var statistics = "";
    }

    if (
        (store_communityads == 1 &&
            ads_display != 0 &&
            store_communityad_integration == 1 &&
            adwithoutpackage == 1) ||
        execute_Request == false
    )
        hideLeftContainer(
            ads_display,
            store_communityad_integration,
            adwithoutpackage
        );

    scriptJquery("#id_" + tabid).html('<div class="seaocore_content_loader"></div>');
    var url =
        en4.core.baseUrl +
        "widget/index/mod/" +
        modulename +
        "/name/" +
        widgetname;

        console.log(url);

    if (typeof changeurl != "undefined" && changeurl == 1) {
        var integratedUrl =
            en4.core.baseUrl +
            store_url +
            "/resource_type/" +
            resourcetype +
            "/tab/" +
            tabid;
        if (history.pushState)
            history.pushState({}, document.title, integratedUrl);
        else {
            window.location.hash = integratedUrl;
        }
    }
    scrollToTopForStore(scriptJquery("#id_" + tabid));
    var callBackReturn = function () {
        if (store_showtitle == 1) {
            if (scriptJquery("#layout_" + type).length) {
                scriptJquery("#layout_" + type).css("display", "block");
            }
        }
        if (
            typeof type != "undefined" &&
            type == "document" &&
            window.addCarousal
        ) {
            addCarousal();
        }

        if (window.InitiateAction) {
            InitiateAction();
        }
    };
    if (modulename == "sitestoremember") {
        en4.sitestoremember.profileTabRequest({
            content_id: tabid,
            callBackFunction: callBackReturn,
        });
    } else if (modulename == "siteevent") {
        en4.siteeventcontenttype.profileTabRequest({
            content_id: tabid,
            callBackFunction: callBackReturn,
        });
    } else {
        temp2 = scriptJquery.ajax({
            method: "get",
            url: url,
            data: {
                store_url: store_url,
                format: "html",
                subject: en4.core.subject.guid,
                isajax: "1",
                identity_temp: temptabid,
                itemCount: itemCount,
                itemCount_photo: itemCount_photo,
                resource_type: resourcetype,
                albumsorder: albumorder,
                title_truncation: title_truncation,
                show_posted_date: show_posted_date,
                is_ajax_load: true,
                statistics: statistics,
            },
            success: function (responseHTML) {
                scriptJquery("#id_" + tabid).html(responseHTML);

                if (modulename == "sitestorevideo") {
                    showsearchvideocontent();
                    if (en4.sitevideoview)
                        en4.sitevideoview.attachClickEvent(
                            Array(
                                "item_photo_sitestorevideo_video",
                                "sitestorevideo_profile_title"
                            )
                        );
                } else if (modulename == "sitestoredocument") {
                    showsearchdocumentcontent();
                } else if (modulename == "sitestorenote") {
                    showsearchnotecontent();
                } else if (modulename == "sitestorepoll") {
                    showsearchpollcontent();
                } else if (modulename == "sitestoremember") {
                    showsearchmembercontent(tabid);
                } else if (modulename == "sitestoreevent") {
                    showsearcheventcontent();
                } else if (modulename == "sitestoreintegration") {
                    showsearchnotecontent();
                } else if (modulename == "sitestoremusic") {
                    if (en4.sitestoremusic)
                        en4.sitestoremusic.player.enablePlayers();
                    if (window.showlink) {
                        showlink();
                    }
                }
                callBackReturn();
                //        if(store_showtitle == 1) {
                //          if(scriptJquery('#layout_' + type).length)                                                  {
                //            scriptJquery('#layout_'+ type).css( 'display', 'block' );
                //          }
                //        }
                //        if(typeof type != 'undefined' && type == 'document' && window.addCarousal) {
                //          addCarousal();
                //        }
                //
                //        if (window.InitiateAction) {
                //          InitiateAction ();
                //        }
            },
        });
        // temp2.send();
    }
};

//EXECUTING CODE WHEN DOM IS READY IF NECESSARY

var hideLeftContainer = function (
    ads_display,
    store_communityad_integration,
    adwithoutpackage
) {
    if (
        typeof store_hide_left_container != "undefined" &&
        store_hide_left_container == 0
    )
        return;

    if (
        store_communityads == 1 &&
        ads_display != 0 &&
        store_communityad_integration != 0 &&
        adwithoutpackage == 1
    ) {
        //EXECUTE THIS BELOW LINE IF YOU HAVE TO HIDE STORE LEFT DIV.
        var globalContentElement = en4.seaocore.getDomElements("content");
        var leftcontainer =
            scriptJquery('#' + globalContentElement).find(".layout_left");
        var rightcontainer =
            scriptJquery('#' + globalContentElement).find(".layout_right");
        if (leftcontainer) {
            if (leftcontainer.css("display") != "none") {
                leftcontainer.css("display", "none");
                if (scriptJquery("#thumb_icon").length) {
                    scriptJquery("#thumb_icon").css("display", "block");
                }
            } else {
                return;
            }
        }
        if (rightcontainer) {
            if (rightcontainer.css("display") != "none") {
                rightcontainer.css("display", "none");
                if (scriptJquery("#thumb_icon").length) {
                    scriptJquery("#thumb_icon").css("display", "block");
                }
            } else {
                return;
            }
        }
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_store_cover_information_sitestore"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_store_cover_information_sitestore"
            ).css("display", "block");
        }

        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitecontentcoverphoto_content_cover_photo"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitecontentcoverphoto_content_cover_photo"
            ).css("display", "block");
        }
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestoremember_storecover_photo_sitestoremembers"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestoremember_storecover_photo_sitestoremembers"
            ).css("display", "block");
        }
    }
};

var ShowUrlColumn = function (store_id) {
    var e4 = scriptJquery("#store_url_msg-wrapper");
    if (scriptJquery("#store_url_msg-wrapper").length) {
        scriptJquery("#store_url_msg-wrapper").css("display", "none");
    }
    if (scriptJquery("#store_url-element").length) {
        var storeurlcontainer = scriptJquery("#store_url-element").get(0);
        var language = en4.core.language.translate("Check Availability");
        var newdiv = document.createElement("div");
        newdiv.id = "url_varify";
        newdiv.innerHTML =
            '<a href="javascript:void(0);"  name="check_availability" id="check_availability" onclick="StoreUrlBlur(\'' +
            store_id +
            '\');return false;" class="check_availability_button">' +
            language +
            "</a> <br />";

        storeurlcontainer.insertBefore(newdiv, storeurlcontainer.childNodes[2]);
        checkDraft();
    }
};

function checkDraft() {
    if (scriptJquery("#draft").length) {
        if (scriptJquery("#draft").val() == 0) {
            scriptJquery("search-wrapper").css("display", "none");
            scriptJquery("search").prop('checked', false);
        } else {
            scriptJquery("search-wrapper").css("display", "block");
            scriptJquery("search").prop('checked', true);
        }
    }
}

function StoreUrlBlur(store_id) {
    if (scriptJquery("#store_url_alert").length) {
        var storeurlcontainer = scriptJquery("#store_url-element").get(0);
        var newdiv = document.createElement("span");
        newdiv.id = "store_url_alert";
        newdiv.innerHTML =
            '<img src="' +
            en4.core.staticBaseUrl +
            'application/modules/Sitestore/externals/images/loading.gif" />';
        storeurlcontainer.insertBefore(newdiv, storeurlcontainer.childNodes[3]);
    } else {
        scriptJquery("#store_url_alert").html(
        '<img src="' +
            en4.core.staticBaseUrl +
            'application/modules/Sitestore/externals/images/loading.gif" />');
    }

    //var url = '<?php echo scriptJquerythis->url(array('action' => 'storeurlvalidation' ), 'sitestore_general', true);?>';
    en4.core.request.send(
        scriptJquery.ajax({
            url: en4.core.baseUrl + "sitestore/index/storeurlvalidation",
            method: "get",
            data: {
                store_url: scriptJquery("#store_url").val(),
                check_url: 1,
                store_id: store_id,
                format: "html",
            },
            success: function (responseJSON) {
                //scriptJquery('#store_url_msg-wrapper').css('display', 'block');
                if (responseJSON.success == 0) {
                    scriptJquery("#store_url_alert").html(
                        responseJSON.error_msg
                    );
                    if (scriptJquery("#store_url_alert").length) {
                        scriptJquery("#store_url_alert").html(
                            responseJSON.error_msg
                        );
                    }
                } else {
                    scriptJquery("#store_url_alert").html(
                        responseJSON.success_msg
                    );
                    if (scriptJquery("#store_url_alert").length) {
                        scriptJquery("#store_url_alert").html(
                            responseJSON.success_msg
                        );
                    }
                }
            },
        })
    );
}

var ShowDashboardStoreContent = function (
    StoreUrl,
    show_url,
    edit_url,
    store_id,
    tab_id
) {
    //                          if(document.getElementById('store_dashboard_tax_menu')) {
    //      document.getElementById('store_dashboard_tax_menu').style.display = 'none';
    //                          }

    scriptJquery("#show_tab_content").html('<center><img src="' +
        en4.core.staticBaseUrl +
        'application/modules/Sitestore/externals/images/spinner_temp.gif" /></center>');
    var request = scriptJquery.ajax({
        url: StoreUrl,
        method: "get",
        data: {
            format: "html",
            is_ajax: 1,
        },
        success: function (responseHTML) {
            if (tab_id != 0) {
                if (
                    Show_Tab_Selected &&
                    scriptJquery("#id_" + Show_Tab_Selected).length
                ) {
                    scriptJquery("#id_" + Show_Tab_Selected).attr("class", "");
                    Show_Tab_Selected = tab_id;
                }
                if (scriptJquery("#id_" + tab_id).length)
                    scriptJquery("#id_" + tab_id).attr("class", "selected");
            }

            scriptJquery("#show_tab_content").html(responseHTML);
            if (window.InitiateAction) {
                InitiateAction();
            }

            if (
                typeof show_url &&
                show_url == 1 &&
                typeof edit_url &&
                edit_url == 1
            ) {
                ShowUrlColumn(store_id);
            }
            if (window.activ_autosuggest) {
                activ_autosuggest();
            }

            var e4 = scriptJquery("#store_url_msg-wrapper");
            if (scriptJquery("#store_url_msg-wrapper").length)
                scriptJquery("#store_url_msg-wrapper").css("display", "none");

            if (
                typeof cat != "undefined" &&
                typeof subcatid != "undefined" &&
                typeof subcatname != "undefined" &&
                typeof subsubcatid != "undefined"
            ) {
                subcategory(cat, subcatid, subcatname, subsubcatid);
            }
            if (document.getElementById("category_name")) {
                scriptJquery("#category_name").focus();
            }
            en4.core.runonce.trigger();
            if (SmoothboxSEAO) {
                SmoothboxSEAO.bind(scriptJquery("#show_tab_content"));
            }
        },
    });

    //request.send();
};

var requestActive = false;
window.addEventListener("load", function () {
    formElement = scriptJquery(".global_form")[0];
    if (typeof formElement != "undefined") {
        formElement.addEventListener("submit", function (event) {
            if (typeof submitformajax != "undefined" && submitformajax == 1) {
                submitformajax = 0;
                event.stopPropagation();
                event.preventDefault();
                Savevalues();
            }
        });
    }
});

var InitiateAction = function () {
    formElement = scriptJquery(".global_form")[0];
    if (typeof formElement != "undefined") {
        formElement.addEventListener("submit", function (event) {
            if (typeof submitformajax != "undefined" && submitformajax == 1) {
                submitformajax = 0;
                event.stopPropagation();
                event.preventDefault();
                Savevalues();
            }
        });
    }
};

var Savevalues = function () {
    if (requestActive) return;

    if (!scriptJquery("#category_name").length) {
        if (
            typeof manage_admin_formsubmit != "undefined" &&
            manage_admin_formsubmit == 1
        ) {
            if (scriptJquery("#user_id").val() == "") {
                submitformajax = 1;
                return;
            } else {
                manage_admin_formsubmit = 1;
            }
        }
    } else {
        if (scriptJquery("#category_name").val() == "") {
            submitformajax = 1;
            return;
        } else {
            manage_admin_formsubmit = 1;
        }
    }
    requestActive = true;
    var globalContentElement = en4.seaocore.getDomElements("content");
    var storeurl =
        scriptJquery('#' + globalContentElement).find(".global_form").attr('action');
    if (scriptJquery("#subject").length && stores_id) {
        scriptJquery("#subject")[0].value = "sitestore_store_" + stores_id;
    }
    currentValues = jQuery(formElement).serialize();
    scriptJquery("#show_tab_content_child").html(
        '<center><img src="' +
            en4.core.staticBaseUrl +
            'application/modules/Sitestore/externals/images/spinner_temp.gif" /></center>'
    );
    if (typeof store_url != "undefined") {
        var param =
            (currentValues ? currentValues + "&" : "") +
            "is_ajax=1&format=html&store_url=" +
            store_url;
    } else {
        var param =
            (currentValues ? currentValues + "&" : "") +
            "is_ajax=1&format=html";
    }
    var request = scriptJquery.ajax({
        url: storeurl,
        dataType: 'html',
        type:'POST',
        data: param,
        success: function (responseHTML) {
            if (scriptJquery("#show_tab_content").length) {
                scriptJquery("#show_tab_content").html(responseHTML);
            } else if (scriptJquery("#show_tab_content_child").length) {
                scriptJquery("#show_tab_content_child").html(responseHTML);
            }
            InitiateAction();
            requestActive = false;
            if (window.activ_autosuggest) {
                activ_autosuggest();
            }
            if (document.getElementById("category_name")) {
                scriptJquery("#category_name").focus();
            }
        },
    });
    // request.send(param);
};

en4.sitestore = {
    rotate: function (photo_id, angle) {
        request = scriptJquery.ajax({
            url: en4.core.baseUrl + "sitestore/photo/rotate",
            dataType: 'json',
            data: {
                format: "json",
                photo_id: photo_id,
                angle: angle,
            },
            success: function (response) {
                // Check status
                if (
                    $type(response) == "object" &&
                    $type(response.status) &&
                    response.status == false
                ) {
                    en4.core.showError(
                        "An error has occurred processing the request. The target may no longer exist." +
                            '<br /><br /><button onclick="Smoothbox.close()">Close</button>'
                    );
                    return;
                } else if (
                    $type(response) != "object" ||
                    !$type(response.status)
                ) {
                    en4.core.showError(
                        "An error has occurred processing the request. The target may no longer exist." +
                            '<br /><br /><button onclick="Smoothbox.close()">Close</button>'
                    );
                    return;
                }
                scriptJquery("#media_image").attr('src', response.href);
                // Ok, let's refresh the store I guess
                if (scriptJquery("#canReload").length)
                    scriptJquery("#canReload").val(1);
                else window.location.reload(true);
                scriptJquery("#media_image")[0].style.marginTop = "0px";
            },
        });
        //request.send();
        return request;
    },
    flip: function (photo_id, direction) {
        request = scriptJquery.ajax({
            url: en4.core.baseUrl + "sitestore/photo/flip",
            data: {
                format: "json",
                photo_id: photo_id,
                direction: direction,
            },
            success: function (response) {
                // Check status
                if (
                    $type(response) == "object" &&
                    $type(response.status) &&
                    response.status == false
                ) {
                    en4.core.showError(
                        "An error has occurred processing the request. The target may no longer exist." +
                            '<br /><br /><button onclick="Smoothbox.close()">Close</button>'
                    );
                    return;
                } else if (
                    $type(response) != "object" ||
                    !$type(response.status)
                ) {
                    en4.core.showError(
                        "An error has occurred processing the request. The target may no longer exist." +
                            '<br /><br /><button onclick="Smoothbox.close()">Close</button>'
                    );
                    return;
                }
                scriptJquery("#media_image").attr("src", response.href);
                // Ok, let's refresh the store I guess
                if (scriptJquery("#canReload").length)
                    scriptJquery("#canReload")[0].value = 1;
                else window.location.reload(true);
                scriptJquery("#media_image")[0].style.marginTop = "0px";
            },
        });
        //request.send();
        return request;
    },
    storeStatistics: function (store_id) {
        scriptJquery
            .ajax({
                url: en4.core.baseUrl + "sitestore/insights/store-statistics",
                data: {
                    format: "json",
                    store_id: store_id,
                },
            });
    },
};

var hideWidgetsForModule = function (widgetname) {
    //  if(widgetname == 'sitestoremember') {
    //      if(sitestore_layout_attrting == 0) {
    //          if(scriptJquery('#' + globalContentElement).find('.layout_sitestore_store_cover_information_sitestore')) {
    //              scriptJquery('#' + globalContentElement).find('.layout_sitestore_store_cover_information_sitestore').css( 'display', 'block' );
    //          }
    //
    //          if(scriptJquery('#' + globalContentElement).find('.layout_sitestoremember_storecover_photo_sitestoremembers')) {
    //              scriptJquery('#' + globalContentElement).find('.layout_sitestoremember_storecover_photo_sitestoremembers').css( 'display', 'block' );
    //          }
    //      } else {
    //          if(scriptJquery('#' + globalContentElement).find('.layout_sitestore_store_cover_information_sitestore')) {
    //              scriptJquery('#' + globalContentElement).find('.layout_sitestore_store_cover_information_sitestore').css( 'display', 'block' );
    //          }
    //
    //          if(scriptJquery('#' + globalContentElement).find('.layout_sitestoremember_storecover_photo_sitestoremembers')) {
    //              scriptJquery('#' + globalContentElement).find('.layout_sitestoremember_storecover_photo_sitestoremembers').css( 'display', 'block' );
    //          }
    //      }
    //  }
    //  else {
    //      if(sitestore_layout_attrting == 0) {
    //          if(scriptJquery('#' + globalContentElement).find('.layout_sitestore_store_cover_information_sitestore')) {
    //              scriptJquery('#' + globalContentElement).find('.layout_sitestore_store_cover_information_sitestore').css( 'display', 'block' );
    //          }
    //
    //          if(scriptJquery('#' + globalContentElement).find('.layout_sitestoremember_storecover_photo_sitestoremembers')) {
    //              scriptJquery('#' + globalContentElement).find('.layout_sitestoremember_storecover_photo_sitestoremembers').css( 'display', 'block' );
    //          }
    //      } else {
    //          if(scriptJquery('#' + globalContentElement).find('.layout_sitestore_store_cover_information_sitestore')) {
    //              scriptJquery('#' + globalContentElement).find('.layout_sitestore_store_cover_information_sitestore').css( 'display', 'block' );
    //          }
    //
    //          if(scriptJquery('#' + globalContentElement).find('.layout_sitestoremember_storecover_photo_sitestoremembers')) {
    //              scriptJquery('#' + globalContentElement).find('.layout_sitestoremember_storecover_photo_sitestoremembers').css( 'display', 'block' );
    //          }
    //      }
    //  }

    if (sitestore_layout_attrting == 1) {
        return;
    }

    var globalContentElement = en4.seaocore.getDomElements("content");
    if (widgetname == "sitestoreactivityfeed") {
        if (
            scriptJquery('#' + globalContentElement).find(".layout_activity_feed")
                .length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_activity_feed"
            )[0].style.display = "block";
        }
    } else {
        if (
            scriptJquery('#' + globalContentElement).find(".layout_activity_feed")
                .length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_activity_feed"
            )[0].style.display = "none";
        }
    }
    if (widgetname == "sitestoreadvancedactivityactivityfeed") {
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_advancedactivity_home_feeds"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_advancedactivity_home_feeds"
            )[0].style.display = "block";
        }
    } else {
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_advancedactivity_home_feeds"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_advancedactivity_home_feeds"
            )[0].style.display = "none";
        }
    }

    if (widgetname == "sitestoreseaocoreactivityfeed") {
        if (scriptJquery('#' + globalContentElement).find(".layout_seaocore_feed").length) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_seaocore_feed"
            ).get(0).style.display = "block";
        }
    } else {
        if (
            scriptJquery('#' + globalContentElement).find(".layout_seaocore_feed")
                .length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_seaocore_feed"
            )[0].style.display = "none";
        }
    }

    if (widgetname == "sitestoreinfo") {
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_info_sitestore"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_info_sitestore"
            )[0].style.display = "block";
        }
    } else {
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_info_sitestore"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_info_sitestore"
            )[0].style.display = "none";
        }
    }
    if (widgetname == "sitestoreoverview") {
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_overview_sitestore"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_overview_sitestore"
            ).get(0).style.display = "block";
        }
    } else {
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_overview_sitestore"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_overview_sitestore"
            )[0].style.display = "none";
        }
    }
    if (widgetname == "sitestorelocation") {
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_location_sitestore"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_location_sitestore"
            ).get(0).style.display = "block";
        }
    } else {
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_location_sitestore"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_location_sitestore"
            )[0].style.display = "none";
        }
    }
    if (widgetname == "sitestorelink") {
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_core_profile_links"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_core_profile_links"
            )[0].style.display = "block";
        }
    } else {
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_core_profile_links"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_core_profile_links"
            )[0].style.display = "none";
        }
    }

    if (widgetname == "sitestoreintegration") {
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestoreintegration_profile_items"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestoreintegration_profile_items"
            )[0].style.display = "block";
        }
    } else {
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestoreintegration_profile_items"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestoreintegration_profile_items"
            )[0].style.display = "none";
        }
    }
    //   if(widgetname == 'sitestoretwitter') {
    //     if(scriptJquery('#' + globalContentElement).find('.layout_sitestoretwitter_feeds_sitestoretwitter')) {
    //       scriptJquery('#' + globalContentElement).find('.layout_sitestoretwitter_feeds_sitestoretwitter').css( 'display', 'block' );
    //     }
    //   }
    //   else {
    //     if(scriptJquery('#' + globalContentElement).find('.layout_sitestoretwitter_feeds_sitestoretwitter')) {
    //       scriptJquery('#' + globalContentElement).find('.layout_sitestoretwitter_feeds_sitestoretwitter').css( 'display', 'none' );
    //     }
    //   }
};

var deleteMemberCategory = function (manage_id, url, store_id) {
    var total_div = scriptJquery("#count_div").val();
    if (total_div >= 1) {
        total_div = total_div - 1;
    }
    var parentnode = scriptJquery(manage_id + "_store")[0].parentNode;
    var childnode = scriptJquery(manage_id + "_store")[0];

    en4.core.request.send(
        scriptJquery.ajax({
            url: url,
            dataType: 'json',
            data: {
                format: "json",
                category_id: manage_id,
                store_id: store_id,
            },
            success: function (responseJSON) {
                parentnode.removeChild(childnode);
                if (total_div == 0) {
                    //scriptJquery(manage_id+ '_store').html('');
                    //parentnode.removeChild(childnode);
                } else {
                    // scriptJquery(manage_id+ '_store').html('');
                    scriptJquery("#count_div").val(total_div);
                }
                if (document.getElementById("category_name")) {
                    scriptJquery("#category_name").focus();
                }
            },
        })
    );
};
en4.sitestoremember = {
    profileTabParams: Array(),
    profileTabRequest: function (options) {
        var params = en4.sitestoremember.profileTabParams[options.content_id];
        var url = en4.core.baseUrl + "widget";
        if (params.requestUrl) url = params.requestUrl;

        params.requestParams.content_id = options.content_id;
        if (
            params.searchFormElement &&
            scriptJquery(params.searchFormElement)
        ) {
            url =
                url +
                "?" +
                scriptJquery(params.searchFormElement).serialize();
        }
        if (
            params.loadingElement &&
            scriptJquery(params.loadingElement).length
        ) {
            scriptJquery(params.loadingElement).html('<div class="seaocore_content_loader"></div>');
        }
        if (options.requestParams) {
            params.requestParams = scriptJquery.extend(
                params.requestParams,
                options.requestParams
            );
        }
        var request = scriptJquery.ajax({
            url: url,
            data: scriptJquery.extend(params.requestParams, {
                format: "html",
                subject: en4.core.subject.guid,
                is_ajax_load: true,
            }),
            evalScripts: true,
            success: function (responseHTML) {
                var container = scriptJquery("#id_" + options.content_id);
                //  params.responseContainer.each(function(container){
                container.empty();
                scriptJquery.ajax(responseHTML).appendTo(container);
                en4.core.runonce.trigger();
                Smoothbox.bind(container);
                //  });
                if (options.callBackFunction) {
                    options.callBackFunction();
                }
            },
        });
        //request.send();
    },
};

var SitestoreCoverPhoto = function (options) {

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
    this.block = null,
    this.buttons = null,
    this.element = null,
    this.changeButton = null,
    this.saveButton = null,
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
        if (!scriptJquery('#'+this.options.buttons).length) {
          return;
        }
        this.element = self.block.find('.cover_photo:first');
        this.buttons = scriptJquery('#'+this.options.buttons);
        this.editButton = this.buttons.find('.edit-button:first');
        this.saveButton = this.buttons.find('.save-button:first');
        if (this.saveButton) {
          this.saveButton.find('.positions-save:first').on('click', function () {
            self.reposition.save();
          });
          this.saveButton.find('.positions-cancel:first').on('click', function () {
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
                    console.log('reposition');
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
            console.log(self,'self');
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
            // cover.draggable();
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

            //Drag Photo on cover
            scriptJqueryUIMin('.item_photo_sitestore_photo').dragncrop({instruction: true});
        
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
        save : function () {
            console.log('here save');
          if (!this.active) {
            return;
          }
          var self = document.seaoCoverPhoto;
          var current = this;
          self.options.position.top = parseInt(scriptJquery('.item_photo_sitestore_photo').css('top'), 10);
          self.options.position.left = parseInt(scriptJquery('.item_photo_sitestore_photo').css('left'), 10);
          scriptJquery.ajax({
            method : 'get',
            url : self.options.positionUrl,
            format : 'json',
            data : {
              'position' : self.options.position
            },
            success:function () {
              // if(scriptJquery('.cover_photo_profile_options').length) {
              //   scriptJquery('.cover_photo_profile_options').removeClass('is_hidden');
                self.reposition.stop(1);
                scriptJquery('.dragncrop-instruction').remove();
              // }
              //current.preventDefault();
            }
          });
        }
    }

    this.initialize(options);
    // return this;
};
function scrollToTopForStore(id) {
    if (
        typeof sitestore_slding_effect != "undefined" &&
        sitestore_slding_effect == 0
    )
        return false;

    if (scriptJquery(document).find("body").attr("id")) {
        // var scroll = new Fx.Scroll(
        //     document
        //         .find("body")
        //         .attr("id                                     "),
        //     {
        //         wait: false,
        //         duration: 1000,
        //         offattr: {
        //             x: -200,
        //             y: -100,
        //         },
        //         transition: Fx.Transitions.Quad.easeInOut,
        //     }
        // );
        // scroll.toElement(id);
    }
    return;
}

function setLeftLayoutForStore(showLayout) {
    if (
        typeof store_hide_left_container != "undefined" &&
        store_hide_left_container == 0
    )
        return;

    var globalContentElement = en4.seaocore.getDomElements("content");
    if (showLayout == 1) {
        if (scriptJquery(".layout_left").length) {
            scriptJquery(".layout_left").css("display", "none");
            if (scriptJquery("#thumb_icon").length) {
                scriptJquery("#thumb_icon")[0].style.display = "block";
            }
        }
        if (scriptJquery(".layout_right").length) {
            scriptJquery(".layout_right").css("display", "none");
            if (scriptJquery("#thumb_icon").length) {
                scriptJquery("#thumb_icon")[0].style.display = "block";
            }
        }

        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_store_cover_information_sitestore"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_store_cover_information_sitestore"
            )[0].style.display = "none";
        }
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitecontentcoverphoto_content_cover_photo"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitecontentcoverphoto_content_cover_photo"
            )[0].style.display = "block";
        }

        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestoremember_storecover_photo_sitestoremembers"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestoremember_storecover_photo_sitestoremembers"
            )[0].style.display = "none";
        }
    } else {
        if (scriptJquery(".layout_left").length) {
            scriptJquery(".layout_left").css("display", "block");
            if (scriptJquery("#thumb_icon").length) {
                scriptJquery("#thumb_icon")[0].style.display = "none";
            }
        }
        if (scriptJquery(".layout_right").length) {
            scriptJquery(".layout_right").css("display", "block");
            if (scriptJquery("#thumb_icon").length) {
                scriptJquery("#thumb_icon")[0].style.display = "none";
            }
        }

        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_store_cover_information_sitestore"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestore_store_cover_information_sitestore"
            )[0].style.display = "block";
        }

        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitecontentcoverphoto_content_cover_photo"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitecontentcoverphoto_content_cover_photo"
            )[0].style.display = "block";
        }
        if (
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestoremember_storecover_photo_sitestoremembers"
            ).length
        ) {
            scriptJquery('#' + globalContentElement).find(
                ".layout_sitestoremember_storecover_photo_sitestoremembers"
            )[0].style.display = "block";
        }
    }
}

en4.siteeventcontenttype = {
    profileTabParams: Array(),
    profileTabRequest: function (options) {
        var params =
            en4.siteeventcontenttype.profileTabParams[options.content_id];
        var url = en4.core.baseUrl + "widget";
        if (params.requestUrl) url = params.requestUrl;

        params.requestParams.content_id = options.content_id;
        if (
            params.searchFormElement &&
            scriptJquery(params.searchFormElement)
        ) {
            url =
                url +
                "?" +
                scriptJquery(params.searchFormElement).serialize();
        }
        if (
            params.loadingElement &&
            scriptJquery(params.loadingElement).length
        ) {
            scriptJquery(params.loadingElement).html('<div class="seaocore_content_loader"></div>');
        }
        if (options.requestParams) {
            params.requestParams = scriptJquery.extend(
                params.requestParams,
                options.requestParams
            );
        }
        var request = scriptJquery.ajax({
            url: url,
            data: scriptJquery.extend(params.requestParams, {
                format: "html",
                subject: en4.core.subject.guid,
                is_ajax_load: true,
            }),
            evalScripts: true,
            success: function (responseHTML) {
                var container = scriptJquery("#id_" + options.content_id);
                //  params.responseContainer.each(function(container){
                container.empty();
                scriptJquery.ajax(responseHTML).appendTo(container);
                en4.core.runonce.trigger();
                Smoothbox.bind(container);
                //  });
                if (options.callBackFunction) {
                    options.callBackFunction();
                }
            },
        });
        //request.send();
    },
};

en4.sitestore.ajaxTab = {
    click_elment_id: "",
    attachEvent: function (widget_id, params) {
        params.requestParams.content_id = widget_id;
        var element;

        scriptJquery(".tab_" + widget_id).each(function (index, el) {
            if (scriptJquery(el).prop("tagName").toLowerCase() == "li") {
                element = scriptJquery(el);
                return;
            }
        });
        var onloadAdd = true;
        if (element) {
            if (element.data("addClickEvent", false)) return;
            element.on("click", function () {
                if (en4.sitestore.ajaxTab.click_elment_id == widget_id) return;
                en4.sitestore.ajaxTab.click_elment_id = widget_id;
                en4.sitestore.ajaxTab.sendReq(params);
            });
            element.store("addClickEvent", true);
            var attachOnLoadEvent = false;
            if (tab_content_id_sitestore == widget_id) {
                attachOnLoadEvent = true;
            } else {
                scriptJquery(".tabs_parent").each(function (element) {
                    var addActiveTab = true;
                    element.finds("ul > li").each(function (el) {
                        if (el.hasClass("active")) {
                            addActiveTab = false;
                            return;
                        }
                    });
                    element
                        .findById("main_tabs")
                        .finds("li:first-child")
                        .each(function (el) {
                            if (
                                el.parents("div") &&
                                el
                                    .parents("div")
                                    .hasClass("tab_pulldown_contents")
                            )
                                return;
                            el.attr(
                                "class                                         "
                            )
                                .split(" ")
                                .each(function (className) {
                                    className = className.trim();
                                    if (
                                        className.match(
                                            /^tab_[0-9]+scriptJquery/
                                        ) &&
                                        className == "tab_" + widget_id
                                    ) {
                                        attachOnLoadEvent = true;
                                        if (addActiveTab) {
                                            element
                                                .findById("main_tabs")
                                                .finds("ul > li")
                                                .removeClass("active");
                                            el.addClass("active");
                                            element
                                                .parents()
                                                .children("div." + className)
                                                .css("display", null);
                                        }
                                        return;
                                    }
                                });
                        });
                });
            }
            if (!attachOnLoadEvent) return;
            onloadAdd = false;
        }

        en4.core.runonce.add(function () {
            if (onloadAdd) params.requestParams.onloadAdd = true;
            en4.sitestore.ajaxTab.click_elment_id = widget_id;
            en4.sitestore.ajaxTab.sendReq(params);
        });
    },
    sendReq: function (params) {
        params.responseContainer.each(function (element) {
            if (
                typeof params.loading == "undefined" ||
                params.loading == true
            ) {
                element.empty();
                scriptJquery
                    .crtEle("div", {
                        class: "sitestore_profile_loading_image",
                    })
                    .appendTo(element);
            }
        });
        var url = en4.core.baseUrl + "widget";

        if (params.requestUrl) url = params.requestUrl;

        var request = scriptJquery.ajax({
            url: url,
            data: scriptJquery.extend(params.requestParams, {
                format: "html",
                subject: en4.core.subject.guid,
                is_ajax_load: true,
            }),
            evalScripts: true,
            success: function (
                responseHTML
            ) {
                params.responseContainer.each(function (index, container) {
                    container.empty();
                    scriptJquery.ajax(responseHTML).appendTo(container);
                    en4.core.runonce.trigger();
                    Smoothbox.bind(container);
                });
            },
        });
        //request.send();
    },
};
