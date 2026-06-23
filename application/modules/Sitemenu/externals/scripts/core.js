/* $Id: core.js 2014-05-26 00:00:00Z SocialEngineAddOns Copyright 2013-2014 BigStep Technologies Pvt. Ltd. $ */
var menuName = '';
var doAdvancedMiniMenuContentHide = '';
var urlActionName = '';
var tempFlag = 0;
var tempGetTabContent = 0;
var isUserLogin;
var hideUserFormLightBox = '';
var containerElementId = 0;
var previousParent = false; // VARIABLE FOR KEEPING THE PREVIOUSLY CLICKED MENU TAB
var scrollPosition = {
    left: 0,
    top: 0
};

en4.advancedMenu = {
    obj_nav: scriptJquery('#nav'),
    settings: {
        show_delay: 0,
        hide_delay: 0,
        _ie6: /MSIE 6.+Win/.test(navigator.userAgent),
        _ie7: /MSIE 7.+Win/.test(navigator.userAgent)
    },
    init: function (obj, level) {
        obj.lists = scriptJquery(obj).children();
        obj.lists.each(function (ind, el) {
            en4.advancedMenu.handlNavElement(scriptJquery(el));
            if ((en4.advancedMenu.settings._ie6 || en4.advancedMenu.settings._ie7) && level) {
                en4.advancedMenu.ieFixZIndex(el, ind, obj.lists.size());
            }
        });
        if (en4.advancedMenu.settings._ie6 && !level) {
            document.execCommand("BackgroundImageCache", false, true);
        }
    },
    handlNavElement: function (list) {
        if (list !== undefined) {
            if ('ontouchstart' in window) {
                list.find('a').off('mouseover');
                list.find('a').off('mousemove');
                list.find('a').off('mousedown');
                list.find('a').off('mouseup');
                list.find('a').on('click', function (event) {
                    // event.stop();
                    var el = scriptJquery(event.target).closest('li'), open = el.data("open", true);
                    if (el.find("ul")) {
                        event.stopPropagation();
                    }
                    if (open && en4.advancedMenu.previousClick && en4.advancedMenu.previousClick != el) {
                        var prev = en4.advancedMenu.previousClick;
                        if (prev.hasClass('level1parent')) {
                            en4.advancedMenu.fireNavEvent(prev, false);
                            en4.advancedMenu.previousClick.store('open', true);
                            if (!el.hasClass('level1parent')) {
                                var pre_prev = prev.closest('li');
                                en4.advancedMenu.fireNavEvent(pre_prev, false);
                                pre_prev.store('open', true);
                            }

                        } else if (!el.hasClass('level1parent') || el.closest('li') != en4.advancedMenu.previousClick) {
                            en4.advancedMenu.fireNavEvent(en4.advancedMenu.previousClick, false);
                            en4.advancedMenu.previousClick.store('open', true);
                            if (en4.advancedMenu.previousClick.find('a')) {
                                en4.advancedMenu.previousClick.find('a').removeClass('isDown');
                            }
                        }
                    }

                    if (!el.hasClass('level1parent')) {
                        en4.advancedMenu.fireNavEvent(el, open);
                        if (open && el.find('a')) {
                            el.find('a').addClass('isDown');
                        } else if (en4.advancedMenu.previousClick.find('a')) {
                            en4.advancedMenu.previousClick.find('a').removeClass('isDown');
                        }
                        en4.advancedMenu.previousClick = open ? el : false;
                        el.store('open', !open);
                    }
                    if (el.hasClass('level1parent')) {
                        window.location = el.find('a').attr('href');
                    }
                });
            } else {
                list.mouseover(function () {
                    en4.advancedMenu.fireNavEvent(this, true);
                });
                list.mouseleave(function () {
                    en4.advancedMenu.fireNavEvent(this, false);
                });
            }
            if (list.find("ul")) {  
                en4.advancedMenu.init(list.find("ul"), true);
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
            if (elm.find("a")) {
                elm.find("a").addClass("over");
            }

            if (elm.children()[1] && !('ontouchstart' in window)) {
                en4.advancedMenu.show(elm.children()[1]);
                var temp_size = elm.size().x;
                if (temp_size < 200)
                    temp_size = 200;
                if (elm.hasClass('standard_nav'))
                    elm.children()[1].style.width = temp_size + 'px';
                if (scriptJquery(elm.children()[1]).hasClass('sitemenu_standnav_submenu')) {
                    elm.children()[1].style.marginLeft = elm.parent().css('width');
                }
            }
        } else {
            elm.removeClass("over");
            if (elm.find("a")) {
                elm.find("a").removeClass("over");
            }
            if (elm.children()[1]) {
                en4.advancedMenu.hide(elm.children()[1]);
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
        }, en4.advancedMenu.settings.show_delay);
    },
    hide: function (sub_elm) {
        if (sub_elm.show_time_id) {
            clearTimeout(sub_elm.show_time_id);
        }
        sub_elm.hide_time_id = setTimeout(function () {
            if (scriptJquery(sub_elm).hasClass("shown-sublist")) {
                scriptJquery(sub_elm).removeClass("shown-sublist");
            }
        }, en4.advancedMenu.settings.hide_delay);
    }
};

/**
 * @description dropdown Navigation
 * @param {String} id id of ul element with navigation lists
 * @param {Object} settings object with settings
 */

var NavigationSitemenu = function () {
    en4.advancedMenu.obj_nav = scriptJquery('#' + arguments[0])[0] || scriptJquery("#nav")[0];
    if (arguments[1]) {
        en4.advancedMenu.settings = scriptJquery.extend(en4.advancedMenu.settings, arguments[1]);
    }
    if (en4.advancedMenu.obj_nav) {
        en4.advancedMenu.init(en4.advancedMenu.obj_nav, false);
    }
};

function advancedMenuUserLoginOrSignUp(type, isLoginPage, isSignupPage, closable)
{
    if ( !sitemenuSignupLoginPopupContentStorage ) {
        sitemenuSignupLoginPopupContentStorage = document.getElementById('sitemenu_parent_div_user_form').children[0];
    } else {
        sitemenuSignupLoginPopupContentStorage.injectSeaoCustom( scriptJquery('#sitemenu_parent_div_user_form') );
    }
    if( closable == undefined || closable == null ) {
        closable = true;
    }
   
    scrollPosition['top'] = window.getScrollTop();
    scrollPosition['left'] = window.getScrollLeft();
    var handelerOnFocus = function(event) {
      scriptJquery(event.target).closest('.form-wrapper').addClass('form-wapper-focus');
    };
    var handelerOnBlur = function(event) {
      scriptJquery(event.target).closest('.form-wrapper').removeClass('form-wapper-focus');
    };
    if (!isLoginPage)
        isLoginPage = 0;
    if (!isSignupPage)
        isSignupPage = 0;
    if (type == 'login' && isLoginPage == 0)
    {
        if (scriptJquery("#user_login_form_tab").length) {
            scriptJquery("#user_login_form_tab").css( 'display', 'block' );
            if (!scriptJquery("#user_login_form_tab").hasClass("active")) {
                scriptJquery("#user_login_form_tab").addClass("active");
            }
        }

        if (scriptJquery("#user_signup_form_tab").length) {
            scriptJquery("#user_signup_form_tab").css( 'display', 'none' );
            if (scriptJquery("#user_signup_form_tab").hasClass("active")) {
                scriptJquery("#user_signup_form_tab").removeClass("active");
            }
        }

        if (scriptJquery("#user_signup_form").length)
            scriptJquery("#user_signup_form").css( 'display', 'none' );
        if (scriptJquery("#user_login_form").length)
            scriptJquery("#user_login_form").css( 'display', 'block' );
        if (scriptJquery("#user_login_form").find('#user_form_login')) {
          scriptJquery("#user_login_form").find('#user_form_login').find('input').each(function(el){
            el = scriptJquery(el);
            var type =el.attr('type');
            if (type == 'email') {
              el.closest('.form-wrapper').addClass('form-email-wrapper');
            }
            if (el.attr('id') == 'password') {
              var showHideEl  = scriptJquery.crtEle('div', {
                'id': 'show-hide-password-element',
                'class':'show-hide-password-form-element fa fa-eye'
              }).injectSeaoCustom(el.closest('.form-element'));
              showHideEl.click(function() {
                if (el.attr('type') == 'password') {
                  showHideEl.addClass('fa-eye-slash').removeClass('fa-eye');
                  el.attr('type', 'text');
                } else {
                  showHideEl.removeClass('fa-eye-slash').addClass('fa-eye');
                  el.attr('type', 'password');
                }
              });
              scriptJquery("#user_login_form").on('submit', function() {
                el.attr('type', 'password');
                showHideEl.removeClass('fa-eye-slash').addClass('fa-eye');
              });
            }
            if ((type == 'text' || type == 'email' || type == 'password') && el.closest('.form-wrapper').find('label').html()) {
              el.attr('placeholder' , el.closest('.form-wrapper').find('label').html());
              el.closest('.form-wrapper').addClass('sitemenu_popup_form_field');
              el.on('focus', handelerOnFocus);
              el.on('blur', handelerOnBlur);
            }
          });
        }
        SmoothboxSEAO.open({element: scriptJquery("#user_form_default_sea_lightbox").css('display', 'block'), class:'sitemenu_seaolightbox_login', closable: closable});
        SmoothboxSEAO.setHtmlScroll("hidden");
        if (closable) {
          SmoothboxSEAO.content.find('.sitemenu_lightbox_options').removeClass('dnone');
        } else {
          SmoothboxSEAO.content.find('.sitemenu_lightbox_options').addClass('dnone');
        }
    }
    else if (type == 'signup' && isSignupPage == 0)
    {
        // advancedMenuUserSignFormAction();
        if (scriptJquery("#user_signup_form_tab").length) {
            scriptJquery("#user_signup_form_tab").css( 'display', 'block' );
            if (!scriptJquery("#user_signup_form_tab").hasClass("active")) {
                scriptJquery("#user_signup_form_tab").addClass("active");
            }
        }

        if (scriptJquery("#user_login_form_tab").length) {
            scriptJquery("#user_login_form_tab").css( 'display', 'none' );
            if (scriptJquery("#user_login_form_tab").hasClass("active")) {
                scriptJquery("#user_login_form_tab").removeClass("active");
            }
        }

        if (scriptJquery("#user_login_form").length)
            scriptJquery("#user_login_form").css( 'display', 'none' );
        if (scriptJquery("#user_signup_form").length)
            scriptJquery("#user_signup_form").css( 'display', 'block' );
        var className = 'sitemenu_seaolightbox_signup';
        if (scriptJquery("#user_signup_form").find('.plan_subscriptions_container')) {
          className = className + ' sitemenu_seaolightbox_plan_subscriptions';
        }
        if (scriptJquery("#user_signup_form").find('#signup_account_form')) {
          scriptJquery("#user_signup_form").find('#signup_account_form').find('input').each(function(el){
            el = scriptJquery(el);
            var type =el.attr('type');
            if (type == 'email') {
              el.closest('.form-wrapper').addClass('form-email-wrapper');
            }
            if ((type == 'text' || type == 'email' || type == 'password') && el.closest('.form-wrapper').find('label').html()) {
              el.attr('placeholder' , el.closest('.form-wrapper').find('label').html());
              el.closest('.form-wrapper').addClass('sitemenu_popup_form_field');
              el.on('focus', handelerOnFocus);
              el.on('blur', handelerOnBlur);
            }
          });
          if (scriptJquery("#user_signup_form").find('password-element') && scriptJquery("#user_signup_form").find('passconf-element')){
            scriptJquery("#user_signup_form").find('password-element').closest('.form-wrapper').addClass('sitemenu_popup_form_half_field');
            scriptJquery("#user_signup_form").find('passconf-element').closest('.form-wrapper').addClass('sitemenu_popup_form_half_field');
          }
          var canMakeSmallFileds  = !!scriptJquery("#user_signup_form").find('language-element')  && !!scriptJquery("#user_signup_form").find('timezone-element');
          if (scriptJquery("#user_signup_form").find('timezone-element') && !scriptJquery("#user_signup_form").find('timezone-option-label')) {
            var el = scriptJquery("#user_signup_form").find('timezone');
            var options = scriptJquery.crtEle('option', {
              'id': 'timezone-option-label',
              'disabled': 'disabled',
              'class': 'sitemenu_popup_form_field_option_label',
              
            }).html(el.closest('.form-wrapper').find('label').html());
            options.injectSeaoCustom(el, 'top');
            el.closest('.form-wrapper').addClass('sitemenu_popup_form_field');
            if(canMakeSmallFileds) {
              el.closest('.form-wrapper').addClass('sitemenu_popup_form_half_field');
            }
          }
          if (scriptJquery("#user_signup_form").find('language-element') && !scriptJquery("#user_signup_form").find('language-option-label')) {
            var el = scriptJquery("#user_signup_form").find('language');
            var options = scriptJquery.crtEle('option', {
              'id': 'language-option-label',
              'class': 'sitemenu_popup_form_field_option_label',
              'disabled': 'disabled',
              
            }).html(el.closest('.form-wrapper').find('label').html());
            options.injectSeaoCustom(el, 'top');
            el.closest('.form-wrapper').addClass('sitemenu_popup_form_field');
            if(canMakeSmallFileds) {
              el.closest('.form-wrapper').addClass('sitemenu_popup_form_half_field');
            }
          }
          if (scriptJquery("#user_signup_form").find('profile_type') && scriptJquery("#user_signup_form").find('profile_type').attr('type') != 'hidden' && !scriptJquery("#user_signup_form").find('profile_type-option-label')) {
            var el = scriptJquery("#user_signup_form").find('signup_account_form').find('profile_type');
            var addedFields = false;
            el.find('option').each(function(el) {
                el = scriptJquery(el);
              if (el.val() == '') {
                el.html( el.closest('.form-wrapper').find('label').html()).attr('class','sitemenu_popup_form_field_option_label');
                addedFields = true;
              }
            });
            if (!addedFields) {
              var options = scriptJquery.crtEle('option', {
                'id': 'profile_type-option-label',
                'class': 'sitemenu_popup_form_field_option_label',
                'disabled': 'disabled',
                // 'html': el.closest('.form-wrapper').find('label').html()

              }).html(el.closest('.form-wrapper').find('label').html());
              options.injectSeaoCustom(el, 'top');
            }
            el.closest('.form-wrapper').addClass('sitemenu_popup_form_field sitemenu_popup_profile_type_form_field');
          }
        }
        SmoothboxSEAO.open({element: scriptJquery("#user_form_default_sea_lightbox").css('display', 'block'), class:className, closable: closable});
        SmoothboxSEAO.setHtmlScroll("hidden");
        if (closable) {
          SmoothboxSEAO.content.find('.sitemenu_lightbox_options').removeClass('dnone');
        } else {
          SmoothboxSEAO.content.find('.sitemenu_lightbox_options').addClass('dnone');
        }
    }
}

function showAdvancedMiniMenuIconContent(menuIconName, element, actionName, noOfUpdates, showSuggestion) {
    if (scriptJquery(element).hasClass('updates_pulldown') || tempFlag == 1)
    {
        tempFlag = 0;
        if (!actionName)
            return;

        // IF NOT SAME MENU, THEN CLOSE PREVIOUS MENU
        if (menuName && menuIconName != menuName) {
            doAdvancedMiniMenuContentHide = true;
            toggleAdvancedMiniMenu(menuName);
        }

        menuName = menuIconName;
        urlActionName = actionName;
        if (actionName == 'currency') {
            var actionUrl = en4.core.baseUrl + 'sitemulticurrency/index/' + actionName + '/isOtherModule/1';
        } else if (actionName == 'get-cart-products') {
            var actionUrl = en4.core.baseUrl + 'sitestoreproduct/product/' + actionName + '/isOtherModule/1';
        } else if (actionName == 'get-magento-cart-products') {
            var actionUrl = en4.core.baseUrl + 'sitemagento/index/' + actionName + '/isOtherModule/1';
        } else {
            var actionUrl = en4.core.baseUrl + 'sitemenu/index/' + actionName;
        }
        var newContentRequest = scriptJquery.ajax({
            url: actionUrl,
            method: 'POST',
            beforeSend: function () {
                element.classList.remove('updates_pulldown');
                scriptJquery(element).addClass('updates_pulldown_active');
            },
            data: {
                format: 'html',
                page: 1,
                noOfUpdates: noOfUpdates,
                isajax: 1,
                showSuggestion: showSuggestion
            },
            success: function (responseHTML) {
                scriptJquery('#' + menuIconName + '_pulldown_contents').html(responseHTML);
                en4.core.runonce.trigger();

                if (menuIconName == 'sitemenu_mini_friend_request' && scriptJquery("#new_friend_request_count").length)                                                                         {
                    scriptJquery("#new_friend_request_count").attr('style','display:none');
                    if (scriptJquery("#new_friend_request_count_parent").length)
                        scriptJquery("#new_friend_request_count_parent").attr('style','display:none');
                }
                else if (menuIconName == 'core_mini_messages' && scriptJquery("new_message_count").length)                                                                         {
                    scriptJquery("#new_message_count").attr('style','display:none');
                    if (scriptJquery("#new_message_count_parent").length)
                        scriptJquery("#new_message_count_parent").attr('style','display:none');
                }
                else if (menuIconName == 'sitemenu_mini_notification' && scriptJquery("#new_notification_count").length)                                                                         {
                    scriptJquery("#new_notification_count").attr('style','display:none');
                    if (scriptJquery("#new_notification_count_parent").length)
                        scriptJquery("#new_notification_count_parent").attr('style','display:none');
                }

            }
        }
        );
        
    }
}

function advancedMiniMenuContentHide() {
    doAdvancedMiniMenuContentHide = false;
}

function toggleAdvancedMiniMenu(menuName) {
    if (doAdvancedMiniMenuContentHide) {
        scriptJquery('#' + menuName + '_updates_pulldown').removeClass('updates_pulldown_active');
        scriptJquery('#' + menuName + '_updates_pulldown').addClass('updates_pulldown');
        doAdvancedMiniMenuContentHide = false;
    }
    else if (scriptJquery('#' + menuName + '_updates_pulldown').hasClass('updates_pulldown_active'))
        doAdvancedMiniMenuContentHide = true;
}

function advancedMenuUserLoginFormAction()
{
    // INJECT FORGOT PASSWORD LINK
   // var wrapperDiv = document.createElement("div");
   // wrapperDiv.id = "forgot_password";
   // wrapperDiv.innerHTML = "<span class='fright'><a href='" + en4.core.baseUrl + "user/auth/forgot'>" + en4.core.language.translate('Forgot Password?') + "</a></span>";
   // wrapperDiv.injectSeaoCustom(scriptJquery('#password-wrapper'), 'after');
   // scriptJquery("#remember-wrapper").injectSeaoCustom(scriptJquery("#forgot_password"), 'before');
    // INJECT TWITTER AND FACEBOOK LINK
    if  (scriptJquery("#sociallogin_signup_popup").length) {
      return;
    }
    if (scriptJquery("#twitter-wrapper").length || scriptJquery("#facebook-wrapper").length) {
        var wrapperDiv = document.createElement("div");
        wrapperDiv.id = "sitemenu_loginform_sociallinks";
        wrapperDiv.appendTo(scriptJquery('#user_form_login'), 'top');

        if (scriptJquery("#facebook-wrapper").length) {
            scriptJquery("#facebook-element").attr("title" , en4.core.language.translate("Login with Facebook"));
            scriptJquery("#facebook-wrapper").appendTo(scriptJquery("#sitemenu_loginform_sociallinks"), 'top');
        }

        if (scriptJquery("#twitter-wrapper").length) {
            scriptJquery("#twitter-element").attr("title" , en4.core.language.translate("Login with Twitter"));
            scriptJquery("#twitter-wrapper").appendTo(scriptJquery("#sitemenu_loginform_sociallinks"), 'top');
        }
        if (scriptJquery("#google-wrapper").length) {
            scriptJquery("#google-element").attr("title" , en4.core.language.translate("Login with Google"));
            scriptJquery("#linkedin-element").find('.btn-google').html('<i class="fa fa-google"></i>' + en4.core.language.translate("Sign in with Google"));
            scriptJquery("#google-wrapper").appendTo(scriptJquery("#sitemenu_loginform_sociallinks"));
        }

        if (scriptJquery("#linkedin-wrapper").length) {
            scriptJquery("#linkedin-element").attr("title" , en4.core.language.translate("Sign in with LinkedIn"));
            scriptJquery("#linkedin-element").find('.btn-linkedin').html('<i class="fa fa-linkedin"></i>' + en4.core.language.translate("Login with LinkedIn"));
            scriptJquery("#linkedin-wrapper").injectSeaoCustom(scriptJquery("#sitemenu_loginform_sociallinks"));
        }
    }
}
function advancedMenuUserSignFormAction() {

    if  (scriptJquery("#sociallogin_signin_popup").length) {
      return;
    }
    if (scriptJquery("#twitter-wrapper").length || scriptJquery("#facebook-wrapper").length) {
        var wrapperDiv = document.createElement("div");
        wrapperDiv.id = "sitemenu_signupform_sociallinks";
        wrapperDiv.appendTo(scriptJquery('#user_signup_form'), 'top');

        if (scriptJquery("#facebook-wrapper").length) {
            var wrapperDiv = document.createElement("span");
            wrapperDiv.id = "facebook";
            wrapperDiv.innerHTML = "<div id='facebook-wrapper'><div class='form-element' id='facebook-element'><a href='" + en4.core.baseUrl + "user/auth/facebook'><img border='0' alt='Connect with Facebook' title = 'Login with Facebook' src='" + en4.core.baseUrl + "application/modules/User/externals/images/facebook-sign-in.gif'></a></div></div>";
            wrapperDiv.appendTo(scriptJquery('#sitemenu_signupform_sociallinks'), 'top');
        }

        if (scriptJquery("#twitter-wrapper").length) {
            var wrapperDiv = document.createElement("span");
            wrapperDiv.id = "twitter";
            wrapperDiv.innerHTML = "<div id='twitter-wrapper'><div class='form-element' id='twitter-element'><a href='" + en4.core.baseUrl + "user/auth/twitter'><img border='0' alt='Connect with Twitter' title = 'Login with Twitter' src='" + en4.core.baseUrl + "application/modules/User/externals/images/twitter-sign-in.gif'></a></div></div>";
            wrapperDiv.appendTo(scriptJquery('#sitemenu_signupform_sociallinks'), 'top');
        }
    }




//    if (!scriptJquery("#sitemenu_signupform_sociallinks").length) {
//        if (scriptJquery("#facebook-wrapper").length) {
//            var wrapperDiv = document.createElement("div");
//            wrapperDiv.id = "sitemenu_signupform_sociallinks";
//            wrapperDiv.class = 'fleft';
//            wrapperDiv.innerHTML = "<div id='facebook-wrapper'><div class='form-element' id='facebook-element'><a href='" + en4.core.baseUrl + "user/auth/facebook'><img border='0' alt='Connect with Facebook' title = 'Login with Facebook' src='" + en4.core.baseUrl + "application/modules/User/externals/images/facebook-sign-in.gif'></a></div></div>";
//            wrapperDiv.injectSeaoCustom(scriptJquery('#user_signup_form'), 'top');
//        }
//    }

}

function advancedMenuCloseUserLightBoxForm()
{

    document.getElementById('sitemenu_user_form_lightbox').style.display = 'none';
    SmoothboxSEAO.setHtmlScroll("auto");
    window.scroll(scrollPosition['left'], scrollPosition['top']); // horizontal and vertical scroll targets

}

function advancedMenuStopLightBoxClickEvent()
{
    hideUserFormLightBox = false;
}

/**
 * MARK ALL NOTIFICATIONS AS READ
 */
function advancedMenuMarkNotificationsAsRead()
{
    scriptJquery("#notifications_main").children('li').each(function (el) {
        if (scriptJquery(el).hasClass("notifications_unread"))
            scriptJquery(el).removeClass("notifications_unread");
    });

    en4.core.request.send(scriptJquery.ajax({
        url: en4.core.baseUrl + 'sitemenu/index/mark-notifications-as-read',
        method: 'POST',
        data: {
            format: 'json'
        },
        success: function (responseJSON)
        {
        }
    })
            );
}

function advancedMenuNotificationClick(event) {
    var current_link = event.target;
    var notification_li = scriptJquery('#' + current_link).parent('li');

    var forward_link;
    if (current_link.attr('href')) {
        forward_link = current_link.attr('href');
    } else {
        forward_link = scriptJquery('#' + current_link).find('a:last-child').attr('href');
        if (forward_link == '' || scriptJquery('#' + current_link).attr('tag') == 'img') {
            var a_el = scriptJquery('#' + current_link).parent('a');
            if (a_el)
                forward_link = scriptJquery('#' + current_link).parent('a').attr('href');
        }
        if (forward_link == '' || scriptJquery('#' + current_link).attr('tag') == 'span') {
//      if(scriptJquery( '#' + notification_li).length && scriptJquery( '#' + notification_li).find('a:last-child') && scriptJquery( '#' + notification_li).find('a:last-child')[0])
//        forward_link = scriptJquery( '#' + notification_li).find('a:last-child')[0].attr('href');
            forward_link = scriptJquery('#' + notification_li).find('a:last-child').attr('href');
        }
    }
    if (forward_link) {
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'activity/notifications/markread',
            data: {
                format: 'json',
                'actionid': notification_li.attr('value')
            },
            success: window.location = forward_link
        }));
    }
}

function advancedMenuAddMessageIconHtml(message_id)
{
    if (scriptJquery("#message_conversation_" + message_id).hasClass("seocore_pulldown_item_list_new"))
        scriptJquery("#sitemenu_message_icon_" + message_id).setAttribute("title", en4.core.language.translate("Mark as Read"));
    else
        scriptJquery("#sitemenu_message_icon_" + message_id).setAttribute("title", en4.core.language.translate("Mark as Unread"));
}

function advancedMenuRemoveMessageIconHtml(message_id)
{
    if (scriptJquery("#sitemenu_message_icon_" + message_id).hasClass("seocore_message_icon"))
        scriptJquery("#sitemenu_message_icon_" + message_id).html( "" );
}

/**
 * Mark message as read or unread
 * @param {int} message_id
 */
function advancedMenuMarkMessageReadUnread(message_id)
{
    var is_message_read;
    // Mark Unread
    if (scriptJquery("#message_conversation_" + message_id).hasClass("seocore_pulldown_item_list_new"))
    {
        scriptJquery("#message_conversation_" + message_id).removeClass("seocore_pulldown_item_list_new");
        scriptJquery("#sitemenu_message_icon_" + message_id).setAttribute("title", en4.core.language.translate("Mark as Read"));
        is_message_read = 1;
    }
    else
    {
        scriptJquery("#message_conversation_" + message_id).addClass("seocore_pulldown_item_list_new");
        scriptJquery("#sitemenu_message_icon_" + message_id).setAttribute("title", en4.core.language.translate("Mark as Unread"));
        is_message_read = 0;
    }

    en4.core.request.send(scriptJquery.ajax({
        url: en4.core.baseUrl + 'sitemenu/index/mark-message-read-unread',
        method: 'POST',
        data: {
            format: 'json',
            messgae_id: message_id,
            is_read: is_message_read
        },
        success: function (responseJSON)
        {
        }
    }));
}

/**
 * Get Total no of products in cart
 */
function getCartItemCount()
{
    var request = scriptJquery.ajax({
        url: en4.core.baseUrl + 'sitemenu/index/get-cart-item-count',
        method: 'GET',
        data: {
            format: 'json'
        },
        success: function (responseJson) {
            if (scriptJquery("#main_menu_cart_item_count").length)
            {
                if (responseJson.cartProductCounts)
                {
                    scriptJquery("#main_menu_cart_item_count").css( 'display', 'block' );
                    scriptJquery("#main_menu_cart_item_count").html( responseJson.cartProductCounts );
                    if (!scriptJquery("#main_menu_cart_item_count").hasClass('seaocore_pulldown_count'))
                        scriptJquery("#main_menu_cart_item_count").addClass('seaocore_pulldown_count');
                }
                else
                    scriptJquery("#main_menu_cart_item_count").css( 'display', 'none' );
            }
            if (scriptJquery("#new_item_count").length)
            {
                if (responseJson.cartProductCounts)
                {
                    scriptJquery("#new_item_count").css( 'display', 'block' );
                    scriptJquery("#new_item_count").html( responseJson.cartProductCounts );
                    if (!scriptJquery("#new_item_count").hasClass('seaocore_pulldown_count'))
                        scriptJquery("#new_item_count").addClass('seaocore_pulldown_count');
                }
                else
                    scriptJquery("#new_item_count").css( 'display', 'none' );
            }
        }
    });
    
}

function getSettingUrlLink(settingsUrl) {
    window.location = settingsUrl;
}

function checkNewUpdates() {
    en4.core.request.send(scriptJquery.ajax({
        url: en4.core.baseUrl + 'sitemenu/index/check-new-updates',
        method: 'POST',
        data: {
            format: 'json'
        },
        sucess: function (responseJSON)
        {
            if (responseJSON.newFriendRequest && scriptJquery("#new_friend_request_count").length)
            {
                scriptJquery("#new_friend_request_count").css( 'display', 'inline-block' );
                if (scriptJquery("#new_friend_request_count_parent").length) {
                    scriptJquery("#new_friend_request_count_parent").css( 'display', 'inline-block' );
                }
                scriptJquery("#new_friend_request_count").html( responseJSON.newFriendRequest );
                if (!scriptJquery("#new_friend_request_count_parent") && !scriptJquery("#new_friend_request_count").hasClass('seaocore_pulldown_count'))
                    scriptJquery("#new_friend_request_count").addClass('seaocore_pulldown_count');
            }
            else if (scriptJquery("#new_friend_request_count").length) {
                scriptJquery("#new_friend_request_count").css( 'display', 'none' );
                if (scriptJquery("#new_friend_request_count_parent").length) {
                    scriptJquery("#new_friend_request_count_parent").css( 'display', 'none' );
                }
            }
            if (responseJSON.newMessage && scriptJquery("#new_message_count").length)
            {
                scriptJquery("#new_message_count").css( 'display', 'inline-block' );
                if (scriptJquery("#new_message_count_parent").length) {
                    scriptJquery("#new_message_count_parent").css( 'display', 'inline-block' );
                }
                scriptJquery("#new_message_count").html( responseJSON.newMessage );
                if (!scriptJquery("#new_message_count_parent") && !scriptJquery("#new_message_count").hasClass('seaocore_pulldown_count'))
                    scriptJquery("#new_message_count").addClass('seaocore_pulldown_count');
            }
            else if (scriptJquery("#new_message_count").length) {
                scriptJquery("#new_message_count").css( 'display', 'none' );
                if (scriptJquery("#new_message_count_parent").length) {
                    scriptJquery("#new_message_count_parent").css( 'display', 'none' );
                }
            }

            if (responseJSON.newNotification && scriptJquery("#new_notification_count").length)
            {
                scriptJquery("#new_notification_count").css( 'display', 'inline-block' );
                if (scriptJquery("#new_notification_count_parent").length) {
                    scriptJquery("#new_notification_count_parent").css( 'display', 'inline-block' );
                }
                scriptJquery("#new_notification_count").html( responseJSON.newNotification );
                if (!scriptJquery("#new_notification_count_parent") && !scriptJquery("#new_notification_count").hasClass('seaocore_pulldown_count'))
                    scriptJquery("#new_notification_count").addClass('seaocore_pulldown_count');
            }
            else if (scriptJquery("#new_notification_count").length) {
                scriptJquery("#new_notification_count").css( 'display', 'none' );
                if (scriptJquery("#new_notification_count_parent").length) {
                    scriptJquery("#new_notification_count_parent").css( 'display', 'none' );
                }
            }
        }
    }));
}

function mainMenuScrolling(height_dif) {
    var scrollTop = document.body.scrollTop ? document.body.scrollTop : document.documentElement.scrollTop;
    var globalHeaderElement = en4.seaocore.getDomElements('header');
    if (height_dif < scrollTop) {
        if (globalHeaderElement)
            if (!document.getElementById(globalHeaderElement).classList.contains('fixed')){
                document.getElementById(globalHeaderElement).classList.add('fixed');
            }
    } else {
        if (globalHeaderElement)
            if (document.getElementById(globalHeaderElement).classList.contains('fixed')) {
                document.getElementById(globalHeaderElement).classList.remove('fixed');
            }
    }
}

function mainMenuDropdownContent() {
    if (!(typeof NavigationSitemenu == 'function')) {
        new Asset.javascript(en4.core.staticBaseUrl + 'application/modules/Sitemenu/externals/scripts/core.js', {
            onLoad: addDropdownMenu
        });
    } else {
        addDropdownMenu();
    }
}

function getTabContent(tab_id, module_id, viewby_field, content_limit, is_category, category_limit, truncation_limit_content, truncation_limit_category, category_id, content_height, is_title_inside, sub_menu_id) {
    if (sub_menu_id) {
        if (scriptJquery("#sub_menu_" + containerElementId).length && scriptJquery("#sub_menu_" + containerElementId).hasClass('over')) {
            scriptJquery("#sub_menu_" + containerElementId).removeClass('over');
        }
        containerElementId = sub_menu_id;
    }
    else {
        if (scriptJquery("#sub_menu_" + containerElementId).length && scriptJquery("#sub_menu_" + containerElementId).hasClass('over')) {
            scriptJquery("#sub_menu_" + containerElementId).removeClass('over');
        }
        containerElementId = tab_id;
    }
    if (!document.getElementById('tab_content_' + tab_id).innerHTML) {
        if (tempGetTabContent == 0) {
//        tempGetTabContent = 1;

            var newContentRequest = scriptJquery.ajax({
                url: en4.core.baseUrl + 'sitemenu/index/get-tab-content/',
                method:'post',
                dataType:'html',
                data: {
                    format: 'html',
                    moduleId: module_id,
                    viewby_field: viewby_field,
                    content_limit: content_limit,
                    is_category: is_category,
                    category_limit: category_limit,
                    truncation_limit_content: truncation_limit_content,
                    truncation_limit_category: truncation_limit_category,
                    category_id: category_id,
                    content_height: content_height,
                    is_title_inside: is_title_inside
                },
                beforeSend: function () {
                    document.getElementById('tab_content_' + tab_id).innerHTML = "<div class='menu_loader'></div>";
                    if (sub_menu_id)
                        document.getElementById('tab_content_' + sub_menu_id).innerHTML = "<div class='menu_loader'></div>";
                },
                success: function (responseHTML) {
//            tempGetTabContent = 0;
                document.getElementById('tab_content_' + tab_id).innerHTML = responseHTML;
                // if( !scriptJquery('#tab_content_' + tab_id).parent().hasClass('shown-sublist') )
                //     scriptJquery('#tab_content_' + tab_id).parent().addClass('shown-sublist');
                // if( !scriptJquery('#main_menu_' + tab_id).hasClass('over') )
                //     scriptJquery('#main_menu_' + tab_id).addClass('over');

                // scriptJquery('#tab_content_' + tab_id).mouseleave(function() {
                //     if( scriptJquery('#tab_content_' + tab_id).parent().hasClass('shown-sublist') )
                //         scriptJquery('#tab_content_' + tab_id).parent().removeClass('shown-sublist');
                // });
                // scriptJquery('#main_menu_' + tab_id).mouseleave(function() {
                //     if( scriptJquery('#main_menu_' + tab_id).hasClass('over') )
                //         scriptJquery('#main_menu_' + tab_id).removeClass('over');
                // });
                    if (sub_menu_id)
                        document.getElementById('tab_content_' + sub_menu_id).innerHTML = responseHTML;
                    if (en4.sitevideoview)
                        en4.sitevideoview.attachClickEvent(Array('video_title', 'video_title'));
                    if (en4.sitevideolightboxview)
                        en4.sitevideolightboxview.attachClickEvent(Array('video_title', 'video_title'));
                }
            });

        }
    }
}

function removeTabContent() {
    document.getElementById('detail').innerHTML = "";
}

function getStoreProductSuggest(advancedMenuContainerId, tempIndex, autoSuggestUrl) {
    if (tempIndex && autoSuggestUrl)
        advancedMenuGetProductSearch(advancedMenuContainerId, tempIndex, autoSuggestUrl);

    scriptJquery( '#' + advancedMenuContainerId).on('keyup', function (e) {
        if (e.key == 'enter')
            scriptJquery( '#' + advancedMenuContainerId + 'Form').submit();
    });
}

function storeProductSelect(element, selected) {
    if (element.key == 'enter') {
        if (selected.retrieve('autocompleteChoice') != 'null') {
            var url = selected.retrieve('autocompleteChoice').sitestoreproduct_url;
            if (url == 'seeMoreLink') {
                advancedMenuSeemore();
            }
            else {
                window.location.href = url;
            }
        }
    }
}

function advancedMenuGetPageResults(url) {
    if (url != 'null') {
        if (url == 'seeMoreLink') {
            advancedMenuSeemore();
        }
        else {
            window.location.href = url;
        }
    }
}

function advancedMenuGetProductSearch(textContainerId, productInjectContainerNo, autoSuggestUrl)
{      

    scriptJquery(textContainerId).selectize({
      maxItems: 1,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: true,
      render: {
        option: function(item, escape) {
         return `<div>
         <span class="option-image">${item.photo}</span>
         <span class="option-label">${item.label}</span>
         </div>`;
       }
     },
     onItemAdd: function(value, $item) {
    },
    load: function(query, callback) {
      if (!query.length) return callback();
      scriptJquery.ajax({
        url: autoSuggestUrl,
        data: { text: query },
        success: function (token) {
          callback(token);
        },
        error: function () {
          callback([]);
        }
      });
    }
  });

}

var advancedMenuDoSearching = function (el) {
    el.submit();
};

function manageMiniMenus() {
    if (scriptJquery("sitemenu_user_form_lightbox").length)
        scriptJquery("sitemenu_user_form_lightbox").appendTo(document.body);

    document.body.addEventListener('click', function (event) {
        scriptJquery('.sitemenu_lightbox_content_wrapper').on('click', function (event) {
            if (scriptJquery(event.target).hasClass('sitemenu_lightbox_content_wrapper')) {
                event.stopPropagation();
                advancedMenuCloseUserLightBoxForm();
            }
        });

        if (menuName) {
            toggleAdvancedMiniMenu(menuName);
        }
    });
}

function messageConversation(messageUrl) {
    if (messageUrl != 'null') {
        window.location.href = messageUrl;
    }
}

/**
 * Responsive work for mobile
 * @param {string} container
 */
function sitemenuMobileMenuLink(container)
{
    scriptJquery( '#' + container).toggle();
    scriptJquery( '#' + container).injectSeaoCustom(scriptJquery("#sitemenu_mobile_menu_link"), 'after');
}

function sitemenuSearchToggle(type) {
    if (type == 1)
        scriptJquery("#sitemenu_search_toggle_content").attr('style','display:block');
    else
        scriptJquery("sitemenu_search_toggle_content").attr('style','display:none');
}

//function advancedMenuOnBodyClick()
//{
//  if(scriptJquery('#more_link_li').length && scriptJquery('#more_link_li').hasClass('over')){
//    scriptJquery('#more_link_li').removeClass('over');
//  }else if(scriptJquery('#more_link_li').length && !scriptJquery('#more_link_li').hasClass('over')){
//    scriptJquery('#more_link_li').addClass('over');
//  }
//  
//}

//FUNCTION FOR RESPONSIVE MENU IN MOBILE AND TABLETS
function advancedMenuMainClick(menu_tab) {
    //APPLY CLASS OPEN ON MAIN MENU TABS AND REMOVE OPEN CLASS FROM MAIN MENU AND SUB MENUS IF DIFFERENT MAIN MENU IS TABBED
    if (menu_tab && (menu_tab.parent().hasClass('level0parent') || menu_tab.parent().hasClass('level0 standard_nav')) && previousParent != menu_tab.parent()) {
        if (previousParent) {
            previousParent.removeClass('open');
            var temp_child_elements = previousParent.find('li');
            Array.each(temp_child_elements, function (value, key) {
                temp_child_elements[key].removeClass('open');
            });
            previousParent.getChildren('open').removeClass('open');
        }
        previousParent = menu_tab.parent();


        if (menu_tab && (menu_tab.parent().hasClass('level0parent') || menu_tab.parent().hasClass('level0 standard_nav')) && menu_tab.parent().hasClass('over') && !menu_tab.parent().hasClass('open')) {
            menu_tab.parent().addClass('open');
            return false;
        }

        if (menu_tab && menu_tab.parent().hasClass('level0parent') && menu_tab.parent().hasClass('mixed_menu') && !menu_tab.parent().hasClass('open')) {
            menu_tab.parent().addClass('open');
            return false;
        }

    }

    //REMOVE SUB ELEMENTS OPEN CLASS IF CHILDREN OF SAME MENU TAB ARE CLICKED
    if (menu_tab && menu_tab.parent().hasClass('level1parent') && previousParent == menu_tab.parent().parent().parent()) {
        var temp_child_elements = previousParent.find('li');
        Array.each(temp_child_elements, function (value, key) {
            temp_child_elements[key].removeClass('open');
        });
        previousParent.getChildren('open').removeClass('open');
    }

    if (menu_tab && menu_tab.parent().hasClass('level1parent') && menu_tab.parent().hasClass('over') && !menu_tab.parent().hasClass('open')) {
        menu_tab.parent().addClass('open');
        return false;
    }
    return true;
}

function toggleMobileMenu(id) {
  scriptJquery( '#' + id).toggle();
  document.getElementsByTagName("BODY")[0].toggleClass('expandedMenu');
}

function display_submenus(el) {
  el = scriptJquery(el)
  el.siblings('ul').toggleClass('expand_submenu');
   el.toggleClass('expand');
}
