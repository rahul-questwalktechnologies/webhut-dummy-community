/* $Id: core.js SocialEngineAddOns $ */


(function () { // START NAMESPACE

  en4.sitepwa = {
    layout: {
      setTabs: function () {
        console.log('in')
        scriptJquery(document).find('.layout_core_container_tabs .tabs_alt > ul ').each(function (el) {
          scriptJquery(el).find('li ul').find('li').each(function (liEl) {
            var a = scriptJquery.crtEle('a', {
              onclick: scriptJquery(liEl).get('onclick'),
              href: 'javascript:void(0);',
              html: scriptJquery(liEl).get('html')
            });
            scriptJquery(liEl).set('html', '');
            scriptJquery(liEl).set('onclick', false);
            a.inject(scriptJquery(liEl));
            scriptJquery(liEl).inject(scriptJquery(el));
          });
          scriptJquery(el).find('li ul').parent('li').remove();
        });
      },
      setNavigationMenu: function () {
        console.log('setNavigationMenu')
        scriptJquery(document).find('.navigation').each(function (el) {
        
          if (scriptJquery(el).parent().hasClass('tabs') && scriptJquery(el).find('li ul')) {
            scriptJquery(el).find('li ul').find('li').each(function (liEl) {
              liEl.appendTo(scriptJquery(el));
            });
            el.getElement('li ul').getParent('li').destroy();
          }
        });
        scriptJquery(document).find('.layout_siteadvsearch_search_contents ul.advsearch').each(function (el) {
        console.log('setNavigationMenu',scriptJquery(document).find('.layout_siteadvsearch_search_contents ul.advsearch'))
          if (scriptJquery(el).getElement('li ul')) {
            scriptJquery(el).find('li ul').find('li').each(function (liEl) {
              liEl.removeClass('fleft').appendTo(scriptJquery(el));
            });
            scriptJquery(el).find('li ul').parent('li').remove();
          }
        });
      },
      setLeftPannelMenu: function (type) {
console.log('setLeftPannelMenu')
        var pannelElement = scriptJquery(document).find('body').addClass('global_sitepwa_left_panel panel-collapsed global_sitepwa_left_panel_' + type);
//        var button = $(document).getElement('.layout_sitepwa_menu_main .panel-toggle');
        var headerEl = pannelElement.find('.layout_page_header .layout_main .generic_layout_container');
        if (headerEl.hasClass('layout_sitepwa_startup')) {
          headerEl = headerEl.nextAll();
        }
        scriptJquery.crtEle('div', {
          'class': 'sitepwa_main_menu_toggle fa header-panel-toggle'
        }).appendTo(headerEl, 'top');
        var navigationElement = pannelElement.find('.layout_sitepwa_menu_main .main_menu_navigation');
        setTimeout(function () {
          scriptJquery.crtEle('div', {
            'class': 'sitepwa_main_menu_body_backdrop'
          }).appendTo(scriptJquery(document.body));
        }, 2000);
        var hasSetOffset = 0;
        pannelElement.find('.sitepwa_main_menu_toggle').on('click', function () {
          pannelElement.toggleClass('panel-collapsed').toggleClass('panel-open');
          hasSetOffset = window.getScrollTop();;
        });
        scriptJquery(document).find('body').on('click', function (event) {
          $el = $(event.target);
          if (!$el.parent('.layout_sitepwa_menu_main') && !$el.parent('.sitepwa_main_menu_toggle') && !$el.hasClass('sitepwa_main_menu_toggle')) {
            pannelElement.addClass('panel-collapsed').removeClass('panel-open');
          }

        });
        navigationElement.find('.sitepwa_main_menu_parent .collapse_icon').on('click', function (event) {
          var hasOpen = scriptJquery(event.target).parent('.sitepwa_main_menu_parent').hasClass('submenu_expand');
          navigationElement.find('.sitepwa_main_menu_parent').removeClass('submenu_expand');
          if (!hasOpen) {
            $(event.target).parent('.sitepwa_main_menu_parent').addClass('submenu_expand');
          }
        });

        function headerScrolling() {
          var scrollTop = scriptJquery(window).scrollTop()
          var diff = scrollTop - hasSetOffset ;
          diff = diff < 0 ? diff * -1 : diff;
          if (diff > 300 && pannelElement.hasClass('panel-open')) {
           pannelElement.addClass('panel-collapsed').removeClass('panel-open');
          }
        }
        window.addEventListener('scroll', headerScrolling);
      }
    },
    loader: function (event) {
      console.log('loader')
      scriptJquery.crtEle('div', {
        'class': 'sitepwa_loader',
      }).appendTo(scriptJquery(document.body));
    },
    onLaod: function () {
      if (en4.user.viewer.id > 0) {
        scriptJquery(document.body).addClass('sitepwa_logged_in_member');
      } else {
        en4.sitepwa.login();
        en4.sitepwa.signup();
      }
      en4.sitepwa.layout.setNavigationMenu();
      en4.sitepwa.layout.setTabs();
      window.onbeforeunload = en4.sitepwa.loader;
      if (!('serviceWorker' in navigator)) {
        return;
      }
      var userId = en4.user.viewer.id ? en4.user.viewer.id : 0;
      if (localStorage) {
        if (navigator.serviceWorker.controller != null && localStorage.getItem("userId") != userId && userId == 0) {
          navigator.serviceWorker.controller.postMessage({'command': 'clearPageCache'});
        }
        localStorage.setItem("userId", userId);
      }

      navigator.serviceWorker.register(en4.core.basePath + 'sitepwa-service-worker.js').then(function (registration) {
        en4.sitepwa.log('ServiceWorker registration successful with scope: ', registration.scope);
      }, function (err) {

        en4.sitepwa.log('ServiceWorker registration failed: ', err);
      });

      navigator.serviceWorker.ready.then(function (serviceWorkerRegistration) {
        window.addEventListener('beforeinstallprompt', function (e) {
          // beforeinstallprompt Event fired: before prompting the add home screen popup
          e.userChoice.then(function (choiceResult) {
            if (choiceResult.outcome === 'dismissed') {
              en4.sitepwa.log('User cancelled home screen install');
            } else {
              en4.sitepwa.log('User added to home screen');
            }
          });
        });
      });

      en4.sitepwa.detectSwipe(document.body, function (direction) {
        console.log(direction)
        if (direction === 'left' && typeof window.history.forward === 'function' ) {
          window.history.forward();
        } else if (direction === 'right' && typeof window.history.back === 'function' ) {
          window.history.back();
        }
      });
      console.log('sadqweqweqweqwe')
    },
    log: function (str) {
      console.log('log')
      if (en4.core.environment == 'production') {
        return;
      }
      console.log(str);
    },
    login: function () {
      scriptJquery(document.body).find("[id='user_form_login']").each(function (el) {
        if (scriptJquery(this).hasClass('sitepwa_user_form_login')) {
          return;
        }
        scriptJquery(this).addClass('sitepwa_user_form_login');
        
        var handelerOnFocus = function (event) {
          scriptJquery(event.target).parent('.form-wrapper').addClass('form-wapper-focus');
        };
        
        var handelerOnBlur = function (event) {
          scriptJquery(event.target).parent('.form-wrapper').removeClass('form-wapper-focus');
        };
        
        // if (scriptJquery(this).getElementById("twitter-wrapper") || scriptJquery(this).getElementById("facebook-wrapper")) {
        //   var wrapperDiv = document.createElement("div");
        //   wrapperDiv.id = "sitepwa_loginform_sociallinks";
        //   wrapperDiv.appendTo(el);
        //   if (scriptJquery(this).getElementById("facebook-wrapper")) {
        //     scriptJquery(this).getElementById("facebook-element").title = en4.core.language.translate("Login with Facebook");
        //     scriptJquery(this).getElementById("facebook-wrapper").appendTo(wrapperDiv);
        //   }

        //   if (scriptJquery(this).getElementById("twitter-wrapper")) {
        //     scriptJquery(this).getElementById("twitter-element").title = en4.core.language.translate("Login with Twitter");
        //     scriptJquery(this).getElementById("twitter-wrapper").appendTo(wrapperDiv);
        //   }
        // }

        scriptJquery(this).find('input').each(function (el) {
        
          var type = scriptJquery(this).attr('type');

          if (type == 'email') {
            scriptJquery(this).parent('.form-wrapper').addClass('form-email-wrapper');
            scriptJquery(this).attr('placeholder','Email Address');
          }
          if (scriptJquery(this).attr('id') == 'password') {
            scriptJquery(this).attr('placeholder','Password');
            var showHideEl = scriptJquery.crtEle('div', {
              'id': 'show-hide-password-element',
              'class': 'show-hide-password-form-element fa fa-eye'
            }).appendTo(scriptJquery(this).getParent('.form-element'));
            showHideEl.addEvent('click', function () {
              if (scriptJquery(this).get('type') == 'password') {
                showHideEl.addClass('fa-eye-slash').removeClass('fa-eye');
                scriptJquery(this).attr('type', 'text');
              } else {
                showHideEl.removeClass('fa-eye-slash').addClass('fa-eye');
                scriptJquery(this).attr('type', 'password');
              }
            });
            scriptJquery("user_form_login").on('submit', function () {
              scriptJquery(this).attr('type', 'password');
              showHideEl.removeClass('fa-eye-slash').addClass('fa-eye');
            });
          }

          if ((type == 'text' || type == 'email' || type == 'password') && scriptJquery(this).parent('.form-wrapper').find('label').html()) {
            scriptJquery(this).attr('placeholder', scriptJquery(el).parent('.form-wrapper').find('label').html());
            scriptJquery(this).parent('.form-wrapper').addClass('sitepwa_popup_form_field');
            scriptJquery(this).on('focus', handelerOnFocus);
            scriptJquery(this).on('blur', handelerOnBlur);
          }
        });
      });
    },
    signup: function () {
      console.log('signup')
      scriptJquery(document.body).find("[id='signup_account_form']").each(function (formEl) {

        formEl.parent('.sitepwa_layout_widget').addClass('sitepwa-signup-account-form');
        formEl.addClass('sitepwa_signup_account_form');
        var handelerOnFocus = function (event) {
          $(event.target).getParent('.form-wrapper').addClass('form-wapper-focus');
        };
        var handelerOnBlur = function (event) {
          $(event.target).getParent('.form-wrapper').removeClass('form-wapper-focus');
        };
        if (formEl.getElementById("twitter-wrapper") || formEl.getElementById("facebook-wrapper")) {
          var wrapperDiv = document.createElement("div");
          wrapperDiv.id = "sitepwa_signupform_sociallinks";
          wrapperDiv.inject(formEl, 'top');
          if (formEl.getElementById("facebook-wrapper")) {
            var wrapperDiv = document.createElement("span");
            wrapperDiv.id = "facebook";
            wrapperDiv.innerHTML = "<div id='facebook-wrapper'><div id='facebook-element'><a href='" + en4.core.baseUrl + "user/auth/facebook'><img border='0' alt='Connect with Facebook' title = 'Login with Facebook' src='" + en4.core.baseUrl + "application/modules/User/externals/images/facebook-sign-in.gif'></a></div></div>";
            wrapperDiv.inject(wrapperDiv);
          }

          if (formEl.getElementById("twitter-wrapper")) {
            var wrapperDiv = document.createElement("span");
            wrapperDiv.id = "twitter";
            wrapperDiv.innerHTML = "<div id='twitter-wrapper'><div id='twitter-element'><a href='" + en4.core.baseUrl + "user/auth/twitter'><img border='0' alt='Connect with Twitter' title = 'Login with Twitter' src='" + en4.core.baseUrl + "application/modules/User/externals/images/twitter-sign-in.gif'></a></div></div>";
            wrapperDiv.inject(wrapperDiv);
          }
        }

        var className = 'sitepwa_seaolightbox_signup';
        if (wrapperDiv && wrapperDiv.getElement('.plan_subscriptions_container')) {
          className = className + ' sitepwa_seaolightbox_plan_subscriptions';
        }

        formEl.getElements('input').each(function (el) {
          if(el.hasAttribute('icon') &&  (el.getAttribute('icon') == 'fa fa-user' || el.getAttribute('icon') == 'fa-user') ){
            el.getParent('.form-wrapper').addClass('form-user-wrapper');
          }
          var type = el.get('type');
          if (type == 'email') {
            el.getParent('.form-wrapper').addClass('form-email-wrapper');
          }
          if ((type == 'text' || type == 'email' || type == 'password') && el.getParent('.form-wrapper').getElement('label').get('html')) {
            el.set('placeholder', el.getParent('.form-wrapper').getElement('label').get('html'));
            el.getParent('.form-wrapper').addClass('sitepwa_signup_popup_form_field');
            el.addEvent('focus', handelerOnFocus);
            el.addEvent('blur', handelerOnBlur);
          }
        });
        if (formEl.getElementById('password-element') && formEl.getElementById('passconf-element')) {
          formEl.getElementById('password-element').getParent('.form-wrapper').addClass('sitepwa_popup_form_half_field');
          formEl.getElementById('passconf-element').getParent('.form-wrapper').addClass('sitepwa_popup_form_half_field');
        }
        var canMakeSmallFileds = !!formEl.getElementById('language-element') && !!formEl.getElementById('timezone-element');
        if (formEl.getElementById('timezone-element') && !formEl.getElementById('timezone-option-label')) {
          $('signup_account_form').getElementById('timezone-wrapper').addClass('sitepwa_popup_form_half_field');
          var el = formEl.getElementById('timezone');
          var options = new Element('option', {
            'id': 'timezone-option-label',
            'disabled': 'disabled',
            'class': 'sitepwa_signup_popup_form_field_option_label',
            'html': el.getParent('.form-wrapper').getElement('label').get('html')

          });
          options.inject(el, 'top');
          el.getParent('.form-wrapper').addClass('sitepwa_signup_popup_form_field');
          if (canMakeSmallFileds) {
            el.getParent('.form-wrapper').addClass('sitepwa_popup_form_half_field');
          }
        }
        if (formEl.getElementById('language-element') && !formEl.getElementById('language-option-label')) {
          $('signup_account_form').getElementById('language-wrapper').addClass('sitepwa_popup_form_half_field')
          var el = formEl.getElementById('language');
          var options = new Element('option', {
            'id': 'language-option-label',
            'class': 'sitepwa_signup_popup_form_field_option_label',
            'disabled': 'disabled',
            'html': el.getParent('.form-wrapper').getElement('label').get('html')

          });
          options.inject(el, 'top');
          el.getParent('.form-wrapper').addClass('sitepwa_signup_popup_form_field');
          if (canMakeSmallFileds) {
            el.getParent('.form-wrapper').addClass('sitepwa_popup_form_half_field');
          }
        }
        if (formEl.getElementById('profile_type') && formEl.getElementById('profile_type').get('type') != 'hidden' && !formEl.getElementById('profile_type-option-label')) {
          var el = $('signup_account_form').getElementById('profile_type');
          var addedFields = false;
          el.getElements('option').each(function (el) {
            if (el.get('value') == '') {
              el.set('html', el.getParent('.form-wrapper').getElement('label').get('html')).addClass('sitepwa_signup_popup_form_field_option_label');
              addedFields = true;
            }
          });
          if (!addedFields) {
            var options = new Element('option', {
              'id': 'profile_type-option-label',
              'class': 'sitepwa_signup_popup_form_field_option_label',
              'disabled': 'disabled',
              'html': el.getParent('.form-wrapper').getElement('label').get('html')

            });
            options.inject(el, 'top');
          }
          el.getParent('.form-wrapper').addClass('sitepwa_signup_popup_form_field sitepwa_popup_profile_type_form_field');
        }

      });
    },

    detectSwipe: function (el, callback) {
      console.log('detectSwipe')
      var touchsurface = el;
      var swipedir;
      var startX;
      var startY;
      var distX;
      var distY;
      var threshold = 150; //REQUIRED MIN DISTANCE FOR SWIPE
      var restraint = 100; // MAXIMUM DISTANCE ALLOWED FOR SWIPE
      var allowedTime = 300; // MAXIMUM TIME ALLOWED TO TRAVEL THAT DISTANCE
      var elapsedTime;
      var startTime;
      var handleswipe = callback || function (swipedir) {}

      touchsurface.addEventListener('touchstart', function (e) {
        var touchobj = e.changedTouches[0];
        swipedir = 'none';
        startX = touchobj.pageX;
        startY = touchobj.pageY;
        startTime = new Date().getTime();
      }, false);

      touchsurface.addEventListener('touchend', function (e) {
        var touchobj = e.changedTouches[0];
        distX = touchobj.pageX - startX;
        distY = touchobj.pageY - startY;
        elapsedTime = new Date().getTime() - startTime;
        if (elapsedTime <= allowedTime) {
          if (Math.abs(distX) >= threshold && Math.abs(distY) <= restraint) {
            swipedir = (distX < 0) ? 'left' : 'right';
          } else if (Math.abs(distY) >= threshold && Math.abs(distX) <= restraint) {
            swipedir = (distY < 0) ? 'up' : 'down';
          }
        }
        handleswipe(swipedir);
      }, false);
    },
  };
  en4.core.runonce.add(en4.sitepwa.onLaod);

})(); // END NAMESPACE
