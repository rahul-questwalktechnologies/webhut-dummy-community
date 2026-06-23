/* $Id: core.js 6590 2014-01-02 00:00:00Z SocialEngineAddOns Copyright 2013-2014 BigStep Technologies Pvt. Ltd. $ */

var tab_content_id_sitestore = 0;
var eventMemberTipInnerHTML = '';
var eventMemberTipNotGoingInnerHTML = '';
var eventMemberTipMayBeGoingInnerHTML = '';
en4.siteevent = {
    maps: [],
    infowindow: [],
    markers: []
};

en4.siteevent.ajaxTab = {
    click_elment_id: '',
    attachEvent: function (widget_id, params) {
    params.requestParams.content_id = widget_id;
    var element;
    
    scriptJquery('.tab_'+widget_id).each(function(i,el){
      if (scriptJquery(el).prop('nodeName') == 'li') {
        element =el;
        return;
      }
    });
    element = scriptJquery(element);
    var onloadAdd = true;
    if(element.length){
      if(element.data('addClickEvent',false))
        return;
      element.on('click',function(){
        if(en4.siteevent.ajaxTab.click_elment_id == widget_id)
          return;
        en4.siteevent.ajaxTab.click_elment_id = widget_id;
        en4.siteevent.ajaxTab.sendReq(params, widget_id);
      });
      element.data('addClickEvent',true);
      var attachOnLoadEvent = false; 
      if( tab_content_id_sitestore == widget_id){ 
        attachOnLoadEvent=true;
      }else{
        scriptJquery('.tabs_parent').each(function(i,element){
          var addActiveTab= true;
          element.find('ul > li').each(function(i,el){
            if(el.classList.contains('active')){
              addActiveTab = false;
              return;
            }
          }); 
          element.find('#main_tabs').find('li:first-child').each(function(i,el){
            el = scriptJquery(el);
            if(el.find('div') && el.find('div').hasClass('tab_pulldown_contents')) 
              return;  
            el.attr('class').split(' ').each(function(className){
              className = className.trim();
              if( className.match(/^tab_[0-9]+$/) && className =="tab_"+widget_id  ) {
                attachOnLoadEvent=true;
                if(addActiveTab || tab_content_id_sitestore == widget_id){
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
      if(!attachOnLoadEvent)
        return;
      onloadAdd = false;
      
    }
      
    en4.core.runonce.add(function() {
      if(onloadAdd)
        params.requestParams.onloadAdd=true;
      en4.siteevent.ajaxTab.click_elment_id = widget_id;
      en4.siteevent.ajaxTab.sendReq(params, widget_id);
    });
    
    
  },
    sendReq: function (params) {
    
    scriptJquery(params.responseContainer).each(function(id,element){
      scriptJquery(element).empty();
      scriptJquery.crtEle('div', {      
        'class' : 'siteevent_profile_loading_image' 
      }).appendTo(element);
    });
    var url = en4.core.baseUrl+'widget';
   
    if(params.requestUrl)
      url= params.requestUrl;
    
    if(params.pwa_status == true)
     var url = en4.core.baseUrl+'sitepwa/widget/index';
   
    var request = scriptJquery.ajax({
      dataType:'html',
      url : url,
      data : scriptJquery.extend(params.requestParams,{
        format : 'html',
        subject: en4.core.subject.guid,
        is_ajax_load:true
      }),
      evalScripts : true,
      error: function(err) {
        console.log(err);
      },
      success : function( responseHTML) {
        scriptJquery(params.responseContainer).each(function(id,container){
          scriptJquery(container).empty();
        });
        scriptJquery(params.responseContainer).each(function(id,container){
          scriptJquery(responseHTML).appendTo(container);
          en4.core.runonce.trigger();
          Smoothbox.bind(container);
        });
      }
    });
  }
};

/*
 ---
 
 script: Fx.Scroll.Carousel.js
 
 description: Extends Fx.Scroll to work like a carousel
 
 license: MIT-style license.
 
 authors: Ryan Florence
 
 docs: http://moodocs.net/rpflo/mootools-rpflo/Fx.Scroll.Carousel
 
 requires:
 - more/1.2.4.2: [Fx.Scroll]
 
 provides: [Fx.Scroll.Carousel]
 
 ...
 */


// Fx.Scroll.Carousel = function(){
    // this.options = {
    //     mode: 'horizontal',
    //     childSelector: false,
    //     loopOnScrollEnd: true,
    //     noOfItemPerPage: 4,
    //     noOfItemScroll: 1,
    //     navs: {
    //         frwd: 'siteevent_crousal_frwd',
    //         prev: 'siteevent_crousal_prev'
    //     }
    // },
    // this.initialize = function (element, options) {
    //     this.parent(element, options);
    //     this.cacheElements();
    //     this.currentIndex = 0;
    //     this.resetScroll();
    //     var self = this;
    //     scriptJquery('#'+this.options.navs.frwd).on('click', function () {
    //         self.toNext();
    //         self.resetScroll();
    //     });

    //     scriptJquery('#'+this.options.navs.prev).on('click', function () {
    //         self.toPrevious();
    //         self.resetScroll();
    //     });
    // },
    // this.cacheElements = function () {
    //     var cs = this.options.childSelector;
    //     if (cs) {
    //         els = this.element.find(cs);
    //     } else if (this.options.mode == 'horizontal') {
    //         els = this.element.find('.ltItem');
    //     } else {
    //         els = this.element.getChildren();
    //     }
    //     this.elements = els;

    //     return this;
    // },
    // this.toNext = function () {
    //     if (this.checkLink())
    //         return this;
    //     this.currentIndex = this.getNextIndex();
    //     this.toElement(this.elements[this.currentIndex]);
    //     this.trigger('next');
    //     return this;
    // },
    // this.toPrevious = function () {
    //     if (this.checkLink())
    //         return this;
    //     this.currentIndex = this.getPreviousIndex();
    //     this.toElement(this.elements[this.currentIndex]);
    //     this.trigger('previous');
    //     return this;
    // },
    // this.getNextIndex = function () {
    //     //this.currentIndex++;
    //     this.currentIndex = this.currentIndex + this.options.noOfItemScroll;
    //     if (this.currentIndex == this.elements.length || this.checkScroll()) {
    //         this.trigger('loop');
    //         this.trigger('nextLoop');
    //         return 0;
    //     } else {
    //         return this.currentIndex;
    //     }
    // },
    // this.getPreviousIndex = function () {
    //     //this.currentIndex--;
    //     this.currentIndex = this.currentIndex - this.options.noOfItemScroll;
    //     var check = this.checkScroll();
    //     if (this.currentIndex < 0 || check) {
    //         this.trigger('loop');
    //         this.trigger('previousLoop');
    //         return (check) ? this.getOffsetIndex() : this.elements.length - 1;
    //     } else {
    //         return this.currentIndex;
    //     }
    // },
    // this.getOffsetIndex = function () {
    //     var visible = (this.options.mode == 'horizontal') ?
    //             this.element.getStyle('width').toInt() / this.elements[0].getStyle('width').toInt() :
    //             this.element.getStyle('height').toInt() / this.elements[0].getStyle('height').toInt();
    //     return this.currentIndex + 1 - visible;
    // },
    // this.checkLink = function () {
    //     return (this.timer && this.options.link == 'ignore');
    // },
    // this.checkScroll = function () {
    //     if (!this.options.loopOnScrollEnd)
    //         return false;
    //     if (this.options.mode == 'horizontal') {
    //         var scroll = this.element.getScroll().x;
    //         var total = this.element.getScrollSize().x - this.element.getSize().x;
    //     } else {
    //         var scroll = this.element.getScroll().y;
    //         var total = this.element.getScrollSize().y - this.element.getSize().y;
    //     }
    //     return (scroll == total);
    // },
    // this.getCurrent = function () {
    //     return this.elements[this.currentIndex];
    // },
    // this.resetScroll = function () {
    //     if (this.elements.length <= this.options.noOfItemPerPage) {
    //         scriptJquery('#'+this.options.navs.frwd).css( 'visibility', 'hidden' );
    //         scriptJquery('#'+this.options.navs.prev).css( 'visibility', 'hidden' );
    //     } else {
    //         var visibleflag = 'visible';
    //         if (this.currentIndex == 0 || this.elements.length <= this.options.noOfItemPerPage) {
    //             visibleflag = 'hidden';
    //         }
    //         scriptJquery('#'+this.options.navs.prev).css( 'visibility', visibleflag );
    //         visibleflag = 'visible';
    //         if (((this.currentIndex + this.options.noOfItemPerPage) >= this.elements.length)) {
    //             visibleflag = 'hidden';
    //         }
    //         scriptJquery('#'+this.options.navs.frwd).css( 'visibility', visibleflag );
    //     }
    // }

// };

/**
 * @description dropdown Navigation
 * @param {String} id id of ul element with navigation lists
 * @param {Object} settings object with settings
 */


var NavigationSiteevent = function () {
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

function removeAdsWidget(widgetIdentity) {
    en4.core.request.send(scriptJquery.ajax({
        url: en4.core.baseUrl + 'siteevent/index/remove-ads-widget',
        dataType:'json',
        data: {
            content_id: widgetIdentity,
            format: 'json'
        },
        success: function (responseJSON) {
            scriptJquery('#siteevent_ads_plugin_' + widgetIdentity).remove();
            if (scriptJquery(".tab_" + widgetIdentity).length) {
                scriptJquery(".tab_" + widgetIdentity).remove();
            }
        }
    }));
}


en4.siteevent.create = {
    selectRef: {},
    activeEventType: '',
    repeatEventHTML: '',
    counter: 0,
    customdates: new Array(),
    customdates_temp: new Array(),
    customdates_temp_another: new Array(),
    default_counter: 0,
    activemode: 'create',
    prev_eventtype: 'never',
    is_online: function (isonline) {

        if (isonline == true) {
            scriptJquery('#venue_name-wrapper').css('display', 'none');
            scriptJquery('#online_events-wrapper').css('display', 'block');
            if (scriptJquery('#location-wrapper').length)
                scriptJquery('#location-wrapper').css('display', 'none');
            if (scriptJquery('#location_map-wrapper').length)
                scriptJquery('#location_map-wrapper').css('display', 'none');
            scriptJquery('#is_online').val(1);
        } else {
            scriptJquery('#venue_name-wrapper').css('display', 'block');
            scriptJquery('#online_events-wrapper').css('display', 'none');
            if (scriptJquery('#location-wrapper').length)
                scriptJquery('#location-wrapper').css('display', 'block');
            if (scriptJquery('#location_map-wrapper').length && scriptJquery('#location').val() != '')
                scriptJquery('#location_map-wrapper').css('display', 'block');
            scriptJquery('#is_online').val(0);
        }
    },
    getLocation: function (fieldName) {
        // return;
        if (navigator.geolocation) {
            navigator.geolocation.getCurrentPosition(function (position) {
                if (!position.address) {
                    var mapDetect = new google.maps.Map(scriptJquery.crtEle('div'), {
                        mapTypeId: google.maps.MapTypeId.ROADMAP,
                        center: new google.maps.LatLng(0, 0)
                    });
                    var service = new google.maps.places.PlacesService(mapDetect);
                    var request = {
                        location: new google.maps.LatLng(position.coords.latitude, position.coords.longitude),
                        radius: 500
                    };
                    service.search(request, function (results, status) {
                        if (status == 'OK') {
                            var index = 0;
                            var radian = 3.141592653589793 / 180;
                            var my_distance = 1000;
                            var R = 6371; // km
                            for (var i = 0; i < results.length; i++) {
                                var lat2 = results[i].geometry.location.lat();
                                var lon2 = results[i].geometry.location.lng();
                                var dLat = (lat2 - position.coords.latitude) * radian;
                                var dLon = (lon2 - position.coords.longitude) * radian;
                                var lat1 = position.coords.latitude * radian;
                                lat2 = lat2 * radian;
                                var a = Math.sin(dLat / 2) * Math.sin(dLat / 2) + Math.sin(dLon / 2) * Math.sin(dLon / 2) * Math.cos(lat1) * Math.cos(lat2);
                                var c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
                                var d = R * c;

                                if (d < my_distance) {
                                    index = i;
                                    my_distance = d;
                                }
                            }
                            document.getElementById(fieldName).value = (results[index].vicinity) ? results[index].vicinity : '';
                            if (document.getElementById(fieldName).value)
                                en4.siteevent.create.getMap(lat2, lon2);
                            document.getElementById(fieldName + '_map-wrapper').css('display', 'block');
                        }
                    })
                } else {
                    var delimiter = (position.address && position.address.street != '' && position.address.city != '') ? ', ' : '';
                    var location = (position.address) ? (position.address.street + delimiter + position.address.city) : '';
                    document.getElementById(fieldName).value = location;
                    document.getElementById(fieldName + '_map-wrapper').css('display', 'block');
                    if (document.getElementById(fieldName).value)
                        en4.siteevent.create.getMap(lat2, lon2);
                }
            });
        }
    },
    getMap: function (latitude, longitude) {

        var myLatlng = new google.maps.LatLng(latitude, longitude);
        var new_map = false;
        if (this.map == undefined) {
            new_map = true;
            this.map = new google.maps.Map(document.getElementById('location_map-element'), {
                navigationControl: false,
                mapTypeControl: false,
                scaleControl: false,
                draggable: false,
                streetViewControl: false,
                zoomControl: false,
                mapTypeId: google.maps.MapTypeId.ROADMAP,
                center: myLatlng,
                zoom: 15
            });
        }
        if (new_map) {
            this.marker = new google.maps.Marker({
                position: myLatlng,
                map: this.map
            });
            this.map.setCenter(myLatlng);
        } else {
            this.marker = (this.marker == undefined) ? new google.maps.Marker({
                position: myLatlng,
                map: this.map
            }) : this.marker;
            this.marker.setPosition(myLatlng);
            this.map.panTo(myLatlng);
        }
    },
    _resetCustomCalendar: function (type) {

        if (type == 'custom') {
            var startdatetime = new Date();
            var startday = startdatetime.getDate();
            var startmonth = parseInt(startdatetime.getMonth()) + parseInt(1);
            if (startdatetime.getDate() <= 9)
                var startday = '0' + startdatetime.getDate();
            if (startmonth <= 9)
                var startmonth = '0' + startmonth;
            if (Seaocore_CalendarFormat == 'd/m/Y')
                document.getElementById('custom_repeat_starttime-date').value = startday + '/' + startmonth + '/' + startdatetime.getFullYear();
            else if (Seaocore_CalendarFormat == 'Y/m/d')
                document.getElementById('custom_repeat_starttime-date').value = startdatetime.getFullYear() + '/' + startmonth + '/' + startday;
            else
                document.getElementById('custom_repeat_starttime-date').value = startmonth + '/' + startday + '/' + startdatetime.getFullYear();
            scriptJquery('#calendar_output_span_custom_repeat_starttime-date').html(scriptJquery('#custom_repeat_starttime-date').val());

            var enddatetime = new Date();
            var endday = enddatetime.getDate();
            var endmonth = parseInt(enddatetime.getMonth()) + parseInt(1);
            if (endday <= 9)
                var endday = '0' + endday;
            if (endmonth <= 9)
                var endmonth = '0' + endmonth;
            if (Seaocore_CalendarFormat == 'd/m/Y')
                document.getElementById('custom_repeat_endtime-date').value = endday + '/' + endmonth + '/' + enddatetime.getFullYear();
            else if (Seaocore_CalendarFormat == 'Y/m/d')
                document.getElementById('custom_repeat_endtime-date').value = enddatetime.getFullYear() + '/' + endmonth + '/' + endday;
            else
                document.getElementById('custom_repeat_endtime-date').value = endmonth + '/' + endday + '/' + enddatetime.getFullYear();

            scriptJquery('#calendar_output_span_custom_repeat_endtime-date').html(scriptJquery('#custom_repeat_endtime-date').val());
        }

    },
    _repeatEvent: function (self, offset) {
        if (typeof self != 'undefined')
            this.selectRef = self;
        var openLighbox = true;
        var calenderElements = {};
        scriptJquery('#event_repeat_date_error').css('display','none');
        switch (this.selectRef.val()) {

            case 'daily':

                calenderElements['daily_repeat_time-date'] = Seaocore_CalendarFormat;
                this.activeEventType = 'daily_repeat_event';
                break;

            case 'weekly':
                scriptJquery('#event_repeat_weekly_error').css('display','none');
                calenderElements['weekly_repeat_time-date'] = Seaocore_CalendarFormat;
                this.activeEventType = 'weekly_repeat_event';
                break;

            case 'monthly':
                scriptJquery('#event_repeat_custom_error').css('display','none');
                calenderElements['monthly_repeat_time-date'] = Seaocore_CalendarFormat;
                this.activeEventType = 'monthly_repeat_event';
                break;

            case 'custom':
                this._resetCustomCalendar('custom');
                calenderElements = {'custom_repeat_starttime-date': Seaocore_CalendarFormat, 'custom_repeat_endtime-date': Seaocore_CalendarFormat};
                this.activeEventType = 'custom_repeat_event';
                break;

            default:


                //SHOW THE DETAILED INFO ON THE MAIN EVENT CREATION PAGE
                if (scriptJquery('#starttime-wrapper').length)
                    scriptJquery('#starttime-wrapper').css('display','block');
                scriptJquery('#endtime-wrapper').css('display','block');
                if (scriptJquery('#hidedates-wrapper').length)
                    scriptJquery('#hidedates-wrapper').remove();
                if (scriptJquery('#event_details_repeat_info').length)
                    scriptJquery('#event_details_repeat_info').remove();
                openLighbox = false;
                this.activemode = 'create';
                this._resetRepeatEvent();
                break;

        }
        if (this.prev_eventtype != 'never' && this.selectRef.val() != 'never') {
            this.activemode = 'edit';
        }
        else {
            this.activemode = 'create';
        }


        if (openLighbox == true) {

            scriptJquery('#'+this.activeEventType).css('display','block');

            this.repeatEventHTML = scriptJquery('#Siteevent_repeatEvent').html();
            scriptJquery('#Siteevent_repeatEvent').html('');
            if (SmoothboxSEAO.active && scriptJquery('#siteevents_create_quick').length) {
                scriptJquery('#siteevents_create_quick').parent().css('display', 'none');
                if (!scriptJquery('#siteevent_lightbox_repeatevent').length) {
                    scriptJquery.crtEle('div', {
                        'class': 'siteevent_repeatevent_form_wrapper create_quick',
                        'id': 'siteevent_lightbox_repeatevent'
                    }).appendTo(scriptJquery('#siteevents_create_quick').parent().parent());
                }
                scriptJquery('#siteevent_lightbox_repeatevent').html(this.repeatEventHTML);
                scriptJquery('#siteevent_lightbox_repeatevent').css('display', 'block');
                SmoothboxSEAO.doAutoResize();
            } else {
                SmoothboxSEAO.open('<div id="siteevent_lightbox_repeatevent" class="siteevent_repeatevent_form_wrapper">' + this.repeatEventHTML + '</div>');
                SmoothboxSEAO.wrapper.off('click').on('click', function (event) {
                    var el = scriptJquery(event.target);
                    if (el.hasClass('seao_smoothbox_lightbox_content') || el.parent('.seao_smoothbox_lightbox_content'))
                        return;
                    scriptJquery(event).stopPropagation();
                    this._resetRepeatEvent();

                }.bind(this));
            }
            //ADDING A CALENDER ON INPUT ELEMENT.
            this._addCalendar(calenderElements, offset);



        }
    },
    _editrepeatEvent: function () {
        this.activemode = 'edit';
        this._repeatEvent();
        if (this.selectRef.val() == 'custom') {
            this.customdates = Array.clone(this.customdates_temp_another);
            for (i = 0; i < this.customdates.length; i++) {
                if (typeof this.customdates[i] != 'undefined') {
                    scriptJquery('#customdate-' + i).css('display', 'block');
                    this.counter = i;
                }
            }
            scriptJquery('#custom_repeat_dates').show();
            var custom_list_dates = scriptJquery('#custom_repeat_dates').find("ul li");
            this.counter = custom_list_dates.length;
        }
    },
    _resetRepeatEvent: function () {

        scriptJquery('#event_repeat_custom_error').css('display','none');
        scriptJquery('#event_repeat_date_error').css('display', 'none');
        if (this.activemode == 'create') {
            this.selectRef.selectedIndex = 'never';
            this.prev_eventtype = 'never';
            this.selectRef.each(function (el) {
                scriptJquery(el).remove();

            });

        }
        else if (this.activemode == 'edit') {
            this.selectRef.val(this.prev_eventtype);
            this.selectRef[0].options[this.selectRef[0].options.selectedIndex].setAttribute("selected", "selected");
        }

        if (scriptJquery('#siteevent_lightbox_repeatevent').length != 0) {
            scriptJquery('#Siteevent_repeatEvent').html(scriptJquery('#siteevent_lightbox_repeatevent').html());
        }

        scriptJquery('#'+this.activeEventType).attr('style', 'display:none;');
        this.repeatEventHTML = '';
        for (i = 0; i < this.customdates_temp.length; i++) {


            if (typeof this.customdates_temp[i] != 'undefined') {

                if (scriptJquery('#customdate-' + this.customdates_temp[i]).length) {
                    scriptJquery('#customdate-' + this.customdates_temp[i]).remove();
                    if (typeof this.customdates[this.customdates_temp[i]] != 'undefined') {
                        delete this.customdates[this.customdates_temp[i]];
                    }
                }
            }
        }

        if (scriptJquery('#custom_list_ul').first().length == 0) {
            scriptJquery('#custom_repeat_dates').hide();
        }
        this.customdates_temp = new Array();
        if (scriptJquery('#siteevent_lightbox_repeatevent').length && scriptJquery('#siteevent_lightbox_repeatevent').hasClass('create_quick')) {
            scriptJquery('#siteevents_create_quick').parent().css('display', 'block');
            scriptJquery('#siteevent_lightbox_repeatevent').css('display', 'none');
            SmoothboxSEAO.doAutoResize();
        } else {
            parent.SmoothboxSEAO.close();
            SmoothboxSEAO.attach();
        }
        //SmoothboxSEAO.wrapper.remove();
    },
    _addCalendar: function (obj, offset) {

        if (offset == 1) {
            offset = 0;
        } else if (offset == 2) {
            offset = 1;
        } else if (offset == 3) {
            offset = 6;
        }


        for (var i in obj) {
            if (scriptJquery('#'+this.activeEventType).find('button').length) {
                scriptJquery('#'+this.activeEventType).find('button').remove();
            }
        }
        //IF SITE ADMIN HAS SET SETTING TO SHOW ADVANCED CALENDAR:
        var calendarClass = 'seaocore_event_calendar';
        if (typeof siteevent_advcalender != undefined && siteevent_advcalender != 1)
            var calendarClass = 'event_calendar';
        if (scriptJquery('#eventrepeat_id').val() == 'custom') {
            var myCal = {};
            Object.each(obj, function (value, key) {
                var json = {};

                json[key] = value;
                myCal[key] = new Calendar(json, {
                    classes: [calendarClass],
                    navigation: 1,
                    pad: 0,
                    direction: 0,
                    draggable: false,
                    months: Seaocore_CalendarMonths,
                    days: Seaocore_CalendarDays,
                    day_suffixes: ['', '', '', ''],
                    offset: offset ? offset : 0,
                    onShowStart: function () {
                        if (typeof cal_custom_repeat_starttime_onShowStart == 'function')
                            cal_custom_repeat_starttime_onShowStart(myCal);
                        if (typeof cal_custom_repeat_endtime_onShowStart == 'function')
                            cal_custom_repeat_endtime_onShowStart(myCal);


                    },
                    onHideStart: function () {
                        if (typeof cal_custom_repeat_starttime_onHideStart == 'function')
                            cal_custom_repeat_starttime_onHideStart(myCal);
                    },
                });

            })

        }
        else {
            // myCal = new Calendar(obj, {
            //     classes: [calendarClass],
            //     navigation: 1,
            //     pad: 0,
            //     direction: 0,
            //     draggable: false,
            //     months: Seaocore_CalendarMonths,
            //     days: Seaocore_CalendarDays,
            //     day_suffixes: ['', '', '', ''],
            //     offset: offset ? offset : 0,
            // });
            myCal = scriptJquery('#'+Object.keys(obj)[0]).attr("type","text").attr("placeholder","<?php echo $this->translate('Select a Date'); ?>").datepicker({
                dateFormat: "dd/mm/yy",
                // minDate: sesselectedDate,
            });
            cal_event_repeat_endtime_onHideStart(myCal);
        }

    },
    //Custom Date Work
    _addCustomDate: function () {
        if (scriptJquery('#custom_repeat_starttime-date').val() == '')
            return;
        //CHECK IF BOTH DATES AND TIME ARE SAME THEN WE WILL NOT ADD THAT DATE AND SHOW THERE AN ERROR MESSAGE.
        var errorMsg = this._checkDates('custom_repeat_starttime', 'custom_repeat_endtime');
        if (errorMsg != '') {
            scriptJquery('#event_repeat_custom_error').css('display','none');
            scriptJquery('#event_repeat_date_error').css('display', 'block');
            scriptJquery('#event_repeat_date_error').find('li').html(en4.core.language.translate(errorMsg));
            return;
        }
        else
            scriptJquery('#event_repeat_date_error').css('display', 'none');
        scriptJquery('#event_repeat_custom_error').css('display','none');
        this.counter++;
        var catarea = scriptJquery('#custom_list_ul');
        var count = this.counter;

        //CHECK IF BOTH DATES ARE EQUAL:
        var cal_bound_start = seao_getstarttime(scriptJquery('#custom_repeat_starttime-date').val());
        var cal_bound_end = seao_getstarttime(scriptJquery('#custom_repeat_endtime-date').val());
        var date1 = new Date(cal_bound_start);
        if (scriptJquery('#custom_repeat_endtime-date').val() == '') {
            scriptJquery('#custom_repeat_endtime-date').val(scriptJquery('#custom_repeat_starttime-date').val());
            scriptJquery('#calendar_output_span_custom_repeat_endtime-date').html(scriptJquery('#custom_repeat_starttime-date').val());
        }
        var date2 = new Date(cal_bound_end);

        var newli = scriptJquery.crtEle('li');
        newli.id = 'customdate-' + this.counter;
        if (+date1 === +date2) {
            newli.html(scriptJquery('#custom_repeat_starttime-date').val() + ' ' + en4.core.language.translate('from') + ' ' + scriptJquery('#custom_repeat_starttime-hour').val() + ': ' + scriptJquery('#custom_repeat_starttime-minute').val() + ' ' + (scriptJquery('#custom_repeat_starttime-ampm') != null ? scriptJquery('#custom_repeat_starttime-ampm').val() : '') + ' ' + 'to' + ' ' + scriptJquery('#custom_repeat_endtime-hour').val() + ': ' + scriptJquery('#custom_repeat_endtime-minute').val() + ' ' + (scriptJquery('#custom_repeat_endtime-ampm') != null ? scriptJquery('#custom_repeat_endtime-ampm').val() : '') + ' <a href="javascript:void(0);" onclick="en4.siteevent.create._removeCustomDate(' + this.counter + ');">X</a>');

        }
        else {

            newli.html(scriptJquery('#custom_repeat_starttime-date').val() + ' ' + en4.core.language.translate('from') + ' ' + scriptJquery('#custom_repeat_starttime-hour').val() + ': ' + scriptJquery('#custom_repeat_starttime-minute').val() + ' ' + (scriptJquery('#custom_repeat_starttime-ampm') != null ? scriptJquery('#custom_repeat_starttime-ampm').val() : '') + ' ' + 'to' + ' ' + scriptJquery('#custom_repeat_endtime-date').val() + ' ' + scriptJquery('#custom_repeat_endtime-hour').val() + ': ' + scriptJquery('#custom_repeat_endtime-minute').val() + ' ' + (scriptJquery('#custom_repeat_endtime-ampm') != null ? scriptJquery('#custom_repeat_endtime-ampm').val() : '') + ' <a href="javascript:void(0);" onclick="en4.siteevent.create._removeCustomDate(' + this.counter + ');">X</a>');


        }

        newli.appendTo(catarea, 'top');
        scriptJquery('#custom_repeat_dates').show();
        this.customdates[this.counter] = {'starttime': {'date': scriptJquery('#custom_repeat_starttime-date').val(), 'hour': scriptJquery('#custom_repeat_starttime-hour').val(), 'minute': scriptJquery('#custom_repeat_starttime-minute').val(), 'ampm': (scriptJquery('#custom_repeat_starttime-ampm') != null ? scriptJquery('#custom_repeat_starttime-ampm').val() : '')}, 'endtime': {'date': scriptJquery('#custom_repeat_endtime-date').val(), 'hour': scriptJquery('#custom_repeat_endtime-hour').val(), 'minute': scriptJquery('#custom_repeat_endtime-minute').val(), 'ampm': (scriptJquery('#custom_repeat_endtime-ampm') != null ? scriptJquery('#custom_repeat_endtime-ampm').val() : '')}};
        this.customdates_temp[this.counter] = this.counter;


    },
    _removeCustomDate: function (counter) {


        scriptJquery('#customdate-' + counter).css('display', 'none');
        delete this.customdates[counter];
        var hidedatescontainer = true;
        for (i = 0; i < this.customdates.length; i++) {
            if (typeof this.customdates[i] != 'undefined') {
                hidedatescontainer = false;
            }
        }
        if (hidedatescontainer) {
            scriptJquery('#custom_repeat_dates').hide();
            this.counter = 0;
        }
    },
    _checkDates: function (dateelement_start, dateelement_end) {
        var errorMsg = '';
        var checkdate = true;
        //CHECK IF BOTH START AND END DATE ARE SAME.THEN SHOW WARNING POPUP
        var cal_bound_start = seao_getstarttime(scriptJquery('#'+dateelement_start + '-date').val());
        var cal_bound_end = seao_getstarttime(scriptJquery('#'+dateelement_end + '-date').val());
        var startdatetime = new Date(cal_bound_start);
        var enddatetime = new Date(cal_bound_end);

        var starttimefieldseconds = parseInt((scriptJquery('#'+dateelement_start + '-hour').val()) * 60 * 60) + parseInt((scriptJquery('#'+dateelement_start + '-minute').val()) * 60);
        if (scriptJquery('#'+dateelement_start + '-ampm').length && scriptJquery('#'+dateelement_start + '-ampm').val() == 'PM' && scriptJquery('#'+dateelement_start + '-hour').val() != 12)
            starttimefieldseconds = parseInt(starttimefieldseconds) + parseInt(12 * 60 * 60);

        if (scriptJquery('#'+dateelement_start + '-ampm').length && scriptJquery('#'+dateelement_start + '-ampm').val() == 'AM' && scriptJquery('#'+dateelement_start + '-hour').val() == 12)
            starttimefieldseconds = parseInt(starttimefieldseconds) - parseInt(12 * 60 * 60);

        var endtimefieldseconds = parseInt((scriptJquery('#'+dateelement_end + '-hour').val()) * 60 * 60) + parseInt((scriptJquery('#'+dateelement_end + '-minute').val()) * 60);
        if (scriptJquery('#'+dateelement_end + '-ampm').length && scriptJquery('#'+dateelement_end + '-ampm').val() == 'PM' && scriptJquery('#'+dateelement_end + '-hour').val() != 12)
            endtimefieldseconds = parseInt(endtimefieldseconds) + parseInt(12 * 60 * 60);

        if (scriptJquery('#'+dateelement_end + '-ampm').length && scriptJquery('#'+dateelement_end + '-ampm').val() == 'AM' && scriptJquery('#'+dateelement_end + '-hour').val() == 12)
            endtimefieldseconds = parseInt(endtimefieldseconds) - parseInt(12 * 60 * 60);

        if (startdatetime.getTime() == enddatetime.getTime()) {
            //check for the day start time and end time either they are equal or not.
            if (starttimefieldseconds >= endtimefieldseconds)
                checkdate = false;

        } else if (startdatetime.getTime() > enddatetime.getTime()) {
            checkdate = false;
        }

        if (checkdate == true && (typeof editFullEventDate == 'undefined' || editFullEventDate)) {
            var currentTime = new Date();
            currentTimeSeconds = parseInt(currentTime.getHours() * 60 * 60) + parseInt(currentTime.getMinutes()) * 60 + parseInt(currentTime.getSeconds());
            var currentTime = new Date((parseInt(currentTime.getMonth()) + parseInt(1)) + '/' + currentTime.getDate() + '/' + currentTime.getFullYear());

            if ((currentTime.getTime() == startdatetime.getTime() && currentTimeSeconds > starttimefieldseconds) || currentTime.getTime() > startdatetime.getTime()) {
                checkdate = false;
                errorMsg = en4.core.language.translate("Start time should be greater than the current time.");

            }
        } else if (!checkdate) {
            errorMsg = en4.core.language.translate("End time should be greater than the Start time.");

        }

        return errorMsg;
    },
    save: function () {
        if (this.selectRef.val() != 'custom') {

            //SHOW THE DETAILED INFO ON THE MAIN EVENT CREATION PAGE
            if (scriptJquery('#starttime-wrapper').length)
                scriptJquery('#starttime-wrapper').attr('style', 'display:block;');
            scriptJquery('#endtime-wrapper').attr('style', 'display:block;');
            if (scriptJquery('#hidedates-wrapper').length)
                scriptJquery('#hidedates-wrapper').remove();
        }

        this.customdates_temp = new Array();
        switch (this.selectRef.val()) {

            case 'daily':

                scriptJquery('#id_daily-repeat_interval_select')[0].options[scriptJquery('#id_daily-repeat_interval_select')[0].options.selectedIndex].setAttribute("selected", "selected");

                infoHTML = (parseInt(scriptJquery('#id_daily-repeat_interval_select').val()) > parseInt(1)) ? " " + en4.core.language.translate('Every') + " " + scriptJquery('#id_daily-repeat_interval_select').val() + " " + en4.core.language.translate('Days:') + " " : " " + en4.core.language.translate('Daily Event:') + " ";

                // infoHTML = infoHTML + scriptJquery('#starttime-hour').val() + ':' + ((scriptJquery('#starttime-minute').val() == 0) ? '00' : scriptJquery('#starttime-minute').val()) + ' ' + (scriptJquery('#starttime-ampm') != null ? scriptJquery('#starttime-ampm').val() : '') + ' ' + en4.core.language.translate('to') + ' ' + scriptJquery('#endtime-hour').val() + ':' + ((scriptJquery('#endtime-minute').val() == 0) ? '00' : scriptJquery('#endtime-minute').val()) + ' ' + (scriptJquery('#endtime-ampm') != null ? scriptJquery('#endtime-ampm').val() : '');
                infoHTML = infoHTML + ' ' + en4.core.language.translate('until') + ' ' + scriptJquery('#daily_repeat_time-date').val();

                if (scriptJquery('#event_details_repeat_info').length)
                    scriptJquery('#event_details_repeat_info').remove();
                infoHTML = '<div class="form-wrapper" id="event_details_repeat_info"><div class=form-label></div><div class=form-element>' + infoHTML + ' <a class="edit" href="javascript:void(0)" onclick="javascript:en4.siteevent.create._editrepeatEvent();">' + '[' + en4.core.language.translate('edit') + ']</a></div></div>';
                scriptJquery(infoHTML).appendTo(scriptJquery('#eventrepeat_id-wrapper'), 'after');

                break;

            case 'weekly':
                //THERE MUST BE ATLEAT ONE WEEKDAY SELECTED BY USER.

                var infoHTML = '';

                scriptJquery('#id_weekly-repeat_interval_select')[0].options[scriptJquery('#id_weekly-repeat_interval_select')[0].options.selectedIndex].setAttribute("selected", "selected");

                infoHTML = infoHTML + scriptJquery('#id_weekly-repeat_interval_select').val() > 1 ? " " + en4.core.language.translate('Every') + " " + scriptJquery('#id_weekly-repeat_interval_select').val() + " " + en4.core.language.translate('weeks') + " - " : "";
                var checkboxes = new Array();
                var count = 0;
                scriptJquery('#weekly_repeat_event').find('input').each(function (el) {
                    el = scriptJquery(el);
                    if (el.type == 'checkbox') {

                        if (el.prop('checked') == 1) {
                            el.attr("checked", "checked")
                            checkboxes[count++] = el.val();
                        }
                        else {
                            el.attr("checked",'')
                        }
                    }

                });
                if (parseInt(count) == parseInt(0)) {
                    scriptJquery('#event_repeat_weekly_error').attr('style', 'display:block;');
                    return;
                }
                else {
                    scriptJquery('#event_repeat_weekly_error').attr('style', 'display:none;');
                }
                infoHTML = infoHTML + en4.core.language.translate('Every') + ' ';
                for (i = 0; i < count; i++) {

                    if (i == 0)
                        infoHTML = infoHTML + en4.core.language.translate(checkboxes[i].capitalize());
                    else if (i > 0 && i < (count - 1))
                        infoHTML = infoHTML + ' ' + en4.core.language.translate(checkboxes[i].capitalize());
                    else if (i == (count - 1) && i > 0) {
                        infoHTML = infoHTML + ' & ' + en4.core.language.translate(checkboxes[i].capitalize());
                    }

                }
                infoHTML = infoHTML + ': ';


                //ADD TIME
                //infoHTML = infoHTML + scriptJquery('#starttime-hour').val() + ':' + ((scriptJquery('#starttime-minute').val() == 0) ? '00' : scriptJquery('#starttime-minute').val()) + ' ' + (scriptJquery('#starttime-ampm') != null ? scriptJquery('#starttime-ampm').val() : '') + ' ' + en4.core.language.translate('to') + ' ' + scriptJquery('#endtime-hour').val() + ':' + ((scriptJquery('#endtime-minute').val() == 0) ? '00' : scriptJquery('#endtime-minute').val()) + ' ' + (scriptJquery('#endtime-ampm') != null ? scriptJquery('#endtime-ampm').val() : '');
                infoHTML = infoHTML + ' ' + en4.core.language.translate('until') + ' ' + scriptJquery('#weekly_repeat_time-date').val();

                if (scriptJquery('#event_details_repeat_info').length)
                    scriptJquery('#event_details_repeat_info').remove();
                infoHTML = '<div class="form-wrapper" id="event_details_repeat_info"><div class=form-label></div><div class=form-element>' + infoHTML + ' <a class="edit" href="javascript:void(0)" onclick="javascript:en4.siteevent.create._editrepeatEvent();">' + '[' + en4.core.language.translate('edit') + ']</a></div></div>';
                scriptJquery(infoHTML).appendTo(scriptJquery('#eventrepeat_id-wrapper'), 'after');
                break;

            case 'monthly':
                var infoHTML = '';
                scriptJquery('#id_monthly-repeat_interval_select')[0].options[scriptJquery('#id_monthly-repeat_interval_select')[0].options.selectedIndex].setAttribute("selected", "selected");

                scriptJquery('#id_monthly-relative_day_select')[0].options[scriptJquery('#id_monthly-relative_day_select')[0].options.selectedIndex].setAttribute("selected", "selected");

                scriptJquery('#id_monthly-day_of_week_select')[0].options[scriptJquery('#id_monthly-day_of_week_select')[0].options.selectedIndex].setAttribute("selected", "selected");

                scriptJquery('#id_monthly-absolute_day_select')[0].options[scriptJquery('#id_monthly-absolute_day_select')[0].options.selectedIndex].setAttribute("selected", "selected");

                infoHTML = infoHTML + (scriptJquery('#id_monthly-repeat_interval_select').val() > 1 ? " " + en4.core.language.translate('In Every') + " " + scriptJquery('#id_monthly-repeat_interval_select').val() + " " + en4.core.language.translate('months') + ", " : "");

                if (scriptJquery('#monthly_day').length)
                    scriptJquery('#monthly_day').remove();

                //CHECK IF THE MODE IS WEEK DAY.
                if (scriptJquery('#relative_day_week_month').css('display')== 'block') {
                    infoHTML = infoHTML + (en4.core.language.translate(scriptJquery('#id_monthly-relative_day_select').val()) + " " + en4.core.language.translate(scriptJquery('#id_monthly-day_of_week_select').val().capitalize())) + " " + en4.core.language.translate("of every month") + ": ";
                    var hiddeninput = '<input type="hidden" value="relative_weekday" name="monthly_day" id="monthly_day">';
                }
                else {
                    infoHTML = infoHTML + (scriptJquery('#id_monthly-repeat_interval_select').val() == 1 ? en4.core.language.translate("Day") + " " + scriptJquery('#id_monthly-absolute_day_select').val() + " " + en4.core.language.translate('of every month') + ": " : en4.core.language.translate("Day") + " " + scriptJquery('#id_monthly-absolute_day_select').val() + " " + en4.core.language.translate('of the month') + ": ");
                    var hiddeninput = '<input type="hidden" value="absolute_day" name="monthly_day" id="monthly_day">';

                }
                // infoHTML = infoHTML + scriptJquery('#starttime-hour').val() + ':' + ((scriptJquery('#starttime-minute').val() == 0) ? '00' : scriptJquery('#starttime-minute').val()) + ' ' + (scriptJquery('#starttime-ampm') != null ? scriptJquery('#starttime-ampm').val() : '') + ' ' + en4.core.language.translate('to') + ' ' + scriptJquery('#endtime-hour').val() + ':' + ((scriptJquery('#endtime-minute').val() == 0) ? '00' : scriptJquery('#endtime-minute').val()) + ' ' + (scriptJquery('#endtime-ampm') != null ? scriptJquery('#endtime-ampm').val() : '')
                infoHTML = infoHTML + ' ' + en4.core.language.translate('until') + ' ' + scriptJquery('#monthly_repeat_time-date').val();

                if (scriptJquery('#event_details_repeat_info').length)
                    scriptJquery('#event_details_repeat_info').remove();
                infoHTML = '<div class="form-wrapper" id="event_details_repeat_info"><div class=form-label></div><div class=form-element>' + infoHTML + ' <a class="edit" href="javascript:void(0)" onclick="javascript:en4.siteevent.create._editrepeatEvent();">[' + en4.core.language.translate('edit') + ']</a></div></div>' + hiddeninput;
                scriptJquery(infoHTML).appendTo(scriptJquery('#eventrepeat_id-wrapper'), 'after');



                break;

            case 'custom':
                var addDate = false;
                for (i = 0; i < this.customdates.length; i++) {
                    if (typeof this.customdates[i] != 'undefined') {
                        addDate = true;
                    }
                }
                if (parseInt(this.customdates.length) == parseInt(0) || addDate == false) {
                    scriptJquery('#event_repeat_date_error').css('display', 'none');
                    scriptJquery('#event_repeat_custom_error').attr('style', 'display:block;');
                    return;
                }
                else {
                    scriptJquery('#event_repeat_custom_error').attr('style', 'display:none;');
                }
                if (scriptJquery('#event_details_repeat_info').length)
                    scriptJquery('#event_details_repeat_info').remove();
                if (this.customdates.length > 0) {
                    var infoHTML = '<div class="form-wrapper" style="display:block;" id="event_details_repeat_info"><div class=form-label></div><div class=form-element>' + en4.core.language.translate('on the following days') + ': <a class="edit" href="javascript:void(0)" onclick="javascript:en4.siteevent.create._editrepeatEvent();">[' + en4.core.language.translate('edit') + ']</a><div><ul id="custom_saved_list" class="siteevent-date-list" style="margin-top:10px;"></ul></div></div></div>';
                    scriptJquery(infoHTML).appendTo(scriptJquery('#eventrepeat_id-wrapper'), 'after');
                }


                //CREATE LI ELEMENT
                var customdates_count = 0;

                this.customdates_temp_another = Array.clone(this.customdates);
                for (i = 0; i < this.customdates.length; i++) {

                    var newli = scriptJquery.crtEle('li');
                    if (typeof this.customdates[i] != 'undefined') {
                        customdates_count++;
                        //CHECK IF BOTH DATES ARE EQUAL:
                        var cal_bound_start = seao_getstarttime(this.customdates[i].starttime.date);
                        var cal_bound_end = seao_getstarttime(this.customdates[i].endtime.date);

                        var date1 = new Date(cal_bound_start);
                        var date2 = new Date(cal_bound_end);

                        var starttime_date = this.customdates[i].starttime.hour + ':' + this.customdates[i].starttime.minute + ' ' + (this.customdates[i].starttime.ampm != null ? this.customdates[i].starttime.ampm : '');

                        var endtime_date = this.customdates[i].endtime.hour + ':' + this.customdates[i].endtime.minute + ' ' + (this.customdates[i].endtime.ampm != null ? this.customdates[i].endtime.ampm : '');

                        if (+date1 === +date2)
                            var html = this.customdates[i].starttime.date + ' ' + en4.core.language.translate('from') + ' ' + starttime_date + ' ' + 'to' + ' ' + endtime_date;
                        else
                            var html = this.customdates[i].starttime.date + ' ' + en4.core.language.translate('from') + ' ' + starttime_date + ' ' + 'to' + ' ' + this.customdates[i].endtime.date + ' ' + endtime_date;
                        var saveCustomHidden = '';

                        if (editFullSiteeventDates || (parseInt(this.default_counter) + 1) < parseInt(customdates_count)) {
                            saveCustomHidden = '<input type="hidden" name="customdate_' + i + '" value="' + this.customdates[i].starttime.date + ' ' + starttime_date + '-' + this.customdates[i].endtime.date + ' ' + endtime_date + '">';
                        }

                        newli.html('<li>' + html + saveCustomHidden + '</li>');

                        newli.appendTo(scriptJquery('#custom_saved_list'), 'bottom');
                    }


                }


                //CHECK IF THERE IS NO CUSTOM DATES
                if (scriptJquery('#custom_saved_list').length && scriptJquery('#custom_saved_list').getFirst().length == 0) {
                    scriptJquery('#event_details_repeat_info').remove();
                    this.selectRef.val('never');
                    if (scriptJquery('#starttime-wrapper').length)
                        scriptJquery('#starttime-wrapper').attr('style', 'display:block;');
                    scriptJquery('#endtime-wrapper').attr('style', 'display:block;');
                    if (scriptJquery('#hidedates-wrapper').length)
                        scriptJquery('#hidedates-wrapper').attr('style', 'display:none;');
                }

                //MAKE A HIDDEN FIELD FOR COUNT OF CUSTOM DATES:
                if (customdates_count > 0) {
                    var countcustomdates = '<input type="hidden" name="countcustom_dates" value="' + customdates_count + '">';
                    scriptJquery(countcustomdates).appendTo(scriptJquery('#custom_saved_list'), 'after');
                    //HIDE THE START TIEM AND END TIME FROM THE EVENT CREATION PAGE:
                    if (scriptJquery('#starttime-wrapper').length)
                        scriptJquery('#starttime-wrapper').attr('style', 'display:none;');
                    scriptJquery('#endtime-wrapper').attr('style', 'display:none;');
                    if (!scriptJquery('#hidedates-wrapper').length) {
                        var hidedatetime = '<div class="form-wrapper" id="hidedates-wrapper"><div class="form-label" id="hidedates-label"><label class="optional" for="hidedates">' + en4.core.language.translate('Date & Time') + '</label></div><div class="form-element" id="starttime-element">' + en4.core.language.translate('Specific dates and times are set for this event.') + '</div></div>';
                        scriptJquery(hidedatetime).appendTo(scriptJquery('#endtime-wrapper'), 'after');
                    }
                }

                break;

            default:
                this._resetRepeatEvent();
                break;


        }
        this.prev_eventtype = this.selectRef.val();
        this.activemode = 'save';
        this._resetRepeatEvent();
    },
    //ADD EITHER SITE USER AS HOST OR ANY OTHER USER WHO IS NOT SITE USER
    addHostname: function (action) {

        //IF SITE USER HAS TO BE ADDED
        if (action == false) {
            var dblock = 'display:block;';
            var dnone = 'display:none;';
        } else {
            var dblock = 'display:none;';
            var dnone = 'display:block;';
        }

        scriptJquery('#sitemember_desc').attr('style', dblock);
        scriptJquery('#custom_member').attr('style', dnone);
        scriptJquery('#host_name_custom').attr('style', dblock);
        scriptJquery('#host_name_site').attr('style', dnone);
        scriptJquery('#user_id').val(0);
        scriptJquery('#host').val('');


    }

}



en4.siteevent.member = {
    defaultPopUPHeight: 0,
    reloadAfterSelectRsvp: false,
    rsvpMembership: false,
    request: function (event_id, occurrence_id) {
        scriptJquery('#event_membership').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/load.gif" />');
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'siteevent/member-ajax-based/request',
            dataType:'json',
            data: {
                format: 'json',
                event_id: event_id,
                occurrence_id: occurrence_id
            },
            success: function (response) {
                scriptJquery('#event_membership').html('');
                scriptJquery('#event_membership').html('<a id="siteevent_member_' + event_id + '" href="javascript: void(0);" onClick="en4.siteevent.member.cancel(' + event_id + ', ' + occurrence_id + ')"><span>' + en4.core.language.translate("Cancel Invite Request") + '</span></a>');
                window.location.href = window.location.href;
            }
        }));
    },
    join: function (event_id, occurrence_id) {
        scriptJquery('#event_membership').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/load.gif" />');
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'siteevent/member-ajax-based/join',
            dataType:'json',
            data: {
                format: 'json',
                event_id: event_id,
                occurrence_id: occurrence_id
            },
            success: function (response) {
                scriptJquery('#event_membership').html('');
                scriptJquery('#event_membership').html('<a id="siteevent_member_' + event_id + '" href="javascript: void(0);" onClick="en4.siteevent.member.leave(' + event_id + ', ' + occurrence_id + ')"><span>' + en4.core.language.translate("Leave Event") + '</span></a>');
                en4.siteevent.member.selectRsvp(2, 2, event_id, occurrence_id);
                window.location.href = window.location.href;
            }
        }));
    },
    joinWithRsvp: function (event_id, occurrence_id, option_id, invite) {
        scriptJquery('#event_membership').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/load.gif" />');
        if (invite == 0) {
            en4.core.request.send(scriptJquery.ajax({
                url: en4.core.baseUrl + 'siteevent/member-ajax-based/join',
                dataType:'json',
                data: {
                    format: 'json',
                    event_id: event_id,
                    occurrence_id: occurrence_id
                },
                success: function (response) {
                    en4.siteevent.member.reloadAfterSelectRsvp = true;
                    en4.siteevent.member.selectRsvp(option_id, 2, event_id, occurrence_id);
                }
            }));
        } else {
            en4.core.request.send(scriptJquery.ajax({
                url: en4.core.baseUrl + 'siteevent/member-ajax-based/accept',
                dataType:'json',
                data: {
                    format: 'json',
                    event_id: event_id,
                    occurrence_id: occurrence_id,
                    rsvp: option_id,
                },
                success: function (response) {
                    // en4.siteevent.member.saveRSVP(option_id,event_id, occurrence_id,'rsvp','list');
                    window.location.href = window.location.href;
                }
            }));
        }
    },
    leave: function (event_id, occurrence_id) {
        scriptJquery('#event_membership').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/load.gif" />');
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'siteevent/member-ajax-based/leave',
            dataType:'json',
            data: {
                format: 'json',
                event_id: event_id,
                occurrence_id: occurrence_id
            },
            success: function (response) {
                scriptJquery('#going-rsvp').attr('style','display:none');
                scriptJquery('#not-going-rsvp').attr('style','display:none');
                scriptJquery('#maybe-going-rsvp').attr('style','display:none');
                scriptJquery('#siteevent-member-tip').attr('style','display:none');
                scriptJquery('#siteevent-member-tip-not-going').attr('style','display:none');
                scriptJquery('#siteevent-member-tip-maybe-going').attr('style','display:none');
                scriptJquery('#event_membership').html('');
                if (response.showLink == 2) {
                    scriptJquery('#event_membership').html('<a id="siteevent_member_' + event_id + '" href="javascript: void(0);" onClick="en4.siteevent.member.join(' + event_id + ', ' + occurrence_id + ')"><span>' + en4.core.language.translate("Join Event") + '</span></a>');
                } else if (response.showLink == 1) {
                    scriptJquery('#event_membership').html('<a id="siteevent_member_' + event_id + '" href="javascript: void(0);" onClick="en4.siteevent.member.request(' + event_id + ', ' + occurrence_id + ')"><span>' + en4.core.language.translate("Request Invite") + '</span></a>');
                }
                window.location.href = window.location.href;
            }
        }));
    },
    leaveWithRsvp: function (event_id, occurrence_id) {
        var loadingIconDiv = scriptJquery('#event_membership');
        if (loadingIconDiv) {
            scriptJquery('#event_membership').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/load.gif" />');
        }
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'siteevent/member-ajax-based/leave',
            dataType:'json',
            data: {
                format: 'json',
                event_id: event_id,
                occurrence_id: occurrence_id
            },
            success: function (response) {
                var goingRsvp = scriptJquery('#going-rsvp');
                var notGoingRsvp = scriptJquery('#not-going-rsvp');
                var maybeGoingRsvp = scriptJquery('#maybe-going-rsvp');
                var siteeventMemberTip = scriptJquery('#siteevent-member-tip');
                var siteeventMemberTipNotGoing = scriptJquery('#siteevent-member-tip-not-going');
                var siteeventMemberTipMaybeGoing = scriptJquery('#siteevent-member-tip-maybe-going');
                if (goingRsvp) {
                    goingRsvp.attr('style','display:none');
                }
                if (notGoingRsvp) {
                    notGoingRsvp.attr('style','display:none');
                }
                if (maybeGoingRsvp) {
                    maybeGoingRsvp.attr('style','display:none');
                }
                if (siteeventMemberTip) {
                    siteeventMemberTip.attr('style','display:none');
                }
                if (siteeventMemberTipNotGoing) {
                    siteeventMemberTipNotGoing.attr('style','display:none');
                }
                if (siteeventMemberTipMaybeGoing) {
                    siteeventMemberTipMaybeGoing.attr('style','display:none');
                }
                window.location.href = window.location.href;
            }
        }));
    },
    cancel: function (event_id, occurrence_id) {
        scriptJquery('#event_membership').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/load.gif" />');
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'siteevent/member-ajax-based/cancel',
            dataType:'json',
            data: {
                format: 'json',
                event_id: event_id,
                occurrence_id: occurrence_id
            },
            success: function (response) {
                scriptJquery('#event_membership').html('');
                scriptJquery('#event_membership').html('<a id="siteevent_member_' + event_id + '" href="javascript: void(0);" onClick="en4.siteevent.member.request(' + event_id + ', ' + occurrence_id + ')"><span>' + en4.core.language.translate("Request Invite") + '</span></a>');
                window.location.href = window.location.href;
            }
        }));
    },
    accept: function (event_id, occurrence_id) {
        scriptJquery('#event_membership').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/load.gif" />');
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'siteevent/member-ajax-based/accept',
            dataType:'json',
            data: {
                format: 'json',
                event_id: event_id,
                occurrence_id: occurrence_id
            },
            success: function (response) {
//         scriptJquery('#event_membership').innerHTML = '';
//         scriptJquery('#event_membership').innerHTML = '<a id="siteevent_member_' + event_id + '" href="javascript: void(0);" onClick="en4.siteevent.member.leave(' + event_id + ', ' + occurrence_id + ')"><span>' + en4.core.language.translate("Leave Event") + '</span></a>';
                window.location.href = window.location.href;
            }
        }));
    },
    ignore: function (event_id, occurrence_id) {
        scriptJquery('#event_membership').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/load.gif" />');
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'siteevent/member-ajax-based/reject',
            dataType:'json',
            data: {
                format: 'json',
                event_id: event_id,
                occurrence_id: occurrence_id
            },
            success: function (response) {
                scriptJquery('#event_membership').html('');
                scriptJquery('#event_membership').html('<a id="siteevent_member_' + event_id + '" href="javascript: void(0);" onClick="en4.siteevent.member.leave(' + event_id + ', ' + occurrence_id + ')"><span>' + en4.core.language.translate("Join Event") + '</span></a>');
                window.location.href = window.location.href;
            }
        }));
    },
    ignoreCustom: function (event_id, occurrence_id) {
        scriptJquery('#event_membership').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/load.gif" />');
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'siteevent/member-ajax-based/reject',
            dataType:'json',
            data: {
                format: 'json',
                event_id: event_id,
                occurrence_id: occurrence_id
            },
            success: function (response) {
                scriptJquery('#event_membership').html('');
                window.location.href = window.location.href;
            }
        }));
    },
    rsvpMembershipOnclickSwitchFunction: function (rsvp, previousRsvp, eventId, occurrence_id, functionName, params) {
        if (this.rsvpMembership && rsvp == 0) {
            en4.siteevent.member.leaveWithRsvp(eventId, occurrence_id);
        } else {
            if (functionName == "selectRsvp") {
                en4.siteevent.member.selectRsvp(rsvp, previousRsvp, eventId, occurrence_id);
            } else if (functionName == "saveRSVP") {
                en4.siteevent.member.saveRSVP(rsvp, eventId, occurrence_id, params.action, params.element_id);
            }
        }
    },
    selectRsvp: function (option_id, rsvp, event_id, occurrence_id) {
        if (option_id == 1) {

            if (!this.rsvpMembership && scriptJquery('#siteevent-member-tip-maybe-going').html() != '') {
                eventMemberTipMayBeGoingInnerHTML = scriptJquery('#siteevent-member-tip-maybe-going').html();
            }
            scriptJquery('#maybe-going-rsvp').attr('style','display:block');

            if (!this.rsvpMembership && scriptJquery('#siteevent-member-tip-maybe-going').html() != '') {
                eventMemberTipMayBeGoingInnerHTML = scriptJquery('#siteevent-member-tip-maybe-going').html();
            }

            scriptJquery('#going-rsvp').attr('style','display:none');
            scriptJquery('#not-going-rsvp').attr('style','display:none');
            if (!this.rsvpMembership) {
                scriptJquery('#siteevent-member-tip').attr('style','display:none');
                scriptJquery('#siteevent-member-tip-not-going').attr('style','display:none');
                scriptJquery('#siteevent-member-tip-maybe-going').attr('style','display:block');
                scriptJquery('#siteevent-member-tip-maybe-going').html(eventMemberTipMayBeGoingInnerHTML);

                var parent = scriptJquery('#siteevent-member-tip-maybe-going').parent('.layout_siteevent_invite_rsvp_siteevent');
                if (parent) {
                    var rightPostion = document.body.getCoordinates().width - parent.position().left - parent.position().width;
                    scriptJquery('#siteevent-member-tip-maybe-going').appendTo(document.body);
                    scriptJquery('#siteevent-member-tip-maybe-going').setStyles({
                        'position': 'absolute',
                        'top': parent.position().bottom,
                        'right': rightPostion
                    });
                }

                var divElement = scriptJquery.crtEle('div', {
                    'id': 'tip-loaded',
                    // 'styles': {
                    //     'position': 'fixed',
                    //     'left': '0px',
                    //     'right': '0px', 'top': '0px', 'bottom': '0px'
                    // },
                    // 'onclick': 'hideSiteeventMemberTipMayBeGoing()'
                }).click(hideSiteeventMemberTipMayBeGoing()).css({
                        'position': 'fixed',
                        'left': '0px',
                        'right': '0px', 'top': '0px', 'bottom': '0px'
                    });
                divElement.appendTo(document.body);
                setTimeout(function () {
                    scriptJquery('#rsvp-maybe-going').focus()
                }, '100');
            }

        } else if (option_id == 2) {

            if (option_id == 2) {
                isEventFull(occurrence_id, selectRsvpAction, {rsvpMembership: this.rsvpMembership});
            }
            else {
                selectRsvpAction({rsvp: option_id, rsvpMembership: this.rsvpMembership});
            }

        } else if (option_id == 0) {
            if (!this.rsvpMembership && scriptJquery('#siteevent-member-tip-not-going').html() != '') {
                eventMemberTipNotGoingInnerHTML = scriptJquery('#siteevent-member-tip-not-going').html();
            }
            scriptJquery('#maybe-going-rsvp').attr('style','display:none');
            scriptJquery('#going-rsvp').attr('style','display:none');
            if (!this.rsvpMembership) {
                scriptJquery('#siteevent-member-tip').attr('style','display:none');
                scriptJquery('#siteevent-member-tip-maybe-going').attr('style','display:none');
            }
            scriptJquery('#not-going-rsvp').attr('style','display:block');
            if (!this.rsvpMembership) {
                scriptJquery('#siteevent-member-tip-not-going').attr('style','display:block');
                scriptJquery('#siteevent-member-tip-not-going').html(eventMemberTipNotGoingInnerHTML);
                var parent = scriptJquery('#siteevent-member-tip-not-going').parent('.layout_siteevent_invite_rsvp_siteevent');
                if (parent) {
                    var rightPostion = document.body.getCoordinates().width - parent.position().left - parent.position().width;
                    scriptJquery('#siteevent-member-tip-not-going').appendTo(document.body);
                    scriptJquery('#siteevent-member-tip-not-going').css({
                        'position': 'absolute',
                        'top': parent.position().bottom,
                        'right': rightPostion
                    });
                }
                var divElement = scriptJquery.crtEle('div', {
                    'id': 'tip-loaded',
                    // 'styles': {
                    //     'position': 'fixed',
                    //     'left': '0px',
                    //     'right': '0px', 'top': '0px', 'bottom': '0px'
                    // },
                    // 'onclick': 'hideSiteeventMemberTipNotGoing()'
                }).click(hideSiteeventMemberTipNotGoing()).css({
                        'position': 'fixed',
                        'left': '0px',
                        'right': '0px', 'top': '0px', 'bottom': '0px'
                    });
                divElement.appendTo(document.body);
                setTimeout(function () {
                    scriptJquery('#rsvp-not-going').focus()
                }, '100');
            }
        }
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'siteevent/widget/profile-rsvp-ajax/',
            dataType:'json',
            method: 'post',
            data: {
                'event_id': event_id,
                'option_id': option_id,
                'subject': en4.core.subject.guid,
                'format': 'json',
                occurrence_id: occurrence_id
            },
            success: function (response)
            {
            }
        }));

        if (en4.siteevent.member.reloadAfterSelectRsvp) {
            en4.siteevent.member.reloadAfterSelectRsvp = false;
            window.location.href = window.location.href;
        }
    },
    sendActivityRsvpGoing: function (occurrence_id) {
        if (scriptJquery('#rsvp-going').val() == '')
            return;
        scriptJquery('#siteevent_loading_image').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/load.gif" />');
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'siteevent/widget/send-activity',
            dataType:'html',
            data: {
                format: 'json',
                'body': scriptJquery('#rsvp-going').val(),
                'subject': en4.core.subject.guid,
                'reason': 1,
                occurrence_id: occurrence_id
            },
            success: function (responseHTML) {
                scriptJquery('#siteevent-member-tip').html('');
                scriptJquery('#siteevent-member-tip').attr('style','display:none');
                if (scriptJquery('#tip-loaded').length)
                    scriptJquery('#tip-loaded').remove();
                window.location.href = window.location.href;
            }
        }));
    },
    sendActivityRsvpNotGoing: function (occurrence_id) {
        if (scriptJquery('#rsvp-not-going').val() == '')
            return;
        scriptJquery('#siteevent_not_going_loading_image').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/load.gif" />');
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'siteevent/widget/send-activity',
            dataType:'html',
            data: {
                format: 'json',
                'body': scriptJquery('#rsvp-not-going').val(),
                'subject': en4.core.subject.guid,
                'reason': 2,
                occurrence_id: occurrence_id
            },
            success: function (responseHTML) {
                scriptJquery('#siteevent-member-tip-not-going').html('');
                scriptJquery('#siteevent-member-tip-not-going').attr('style','display:none');
                if (scriptJquery('#tip-loaded').length)
                    scriptJquery('#tip-loaded').remove();
                window.location.href = window.location.href;
            }
        }));
    },
    sendActivityRsvpMayBeGoing: function (occurrence_id) {
        if (scriptJquery('#rsvp-maybe-going').val() == '')
            return;
        scriptJquery('#siteevent_maybe_going_loading_image').html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/load.gif" />');
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'siteevent/widget/send-activity',
            dataType:'json',
            data: {
                format: 'json',
                'body': scriptJquery('#rsvp-maybe-going').val(),
                'subject': en4.core.subject.guid,
                'reason': 3,
                occurrence_id: occurrence_id
            },
            success: function (responseJSON) {
                scriptJquery('#siteevent-member-tip-maybe-going').html('');
                scriptJquery('#siteevent-member-tip-maybe-going').attr('style','display:none');
                if (scriptJquery('#tip-loaded').length)
                    scriptJquery('#tip-loaded').remove();
                window.location.href = window.location.href;
            }
        }));
    },
    saveRSVP: function (rsvp, event_id, occurrence_id, action, element_id) {

        if (rsvp == 2) {
            isEventFull(occurrence_id, saveRSVPAction, {rsvp: rsvp});
        }
        else {
            saveRSVPAction({event_id: event_id, rsvp: rsvp, occurrence_id: occurrence_id, element_id: element_id, action: action});
        }
    },
    acceptInvite: function (event_id, occurrence_id, action, element_id) {

        if (element_id == 'invite') {
            scriptJquery('#manage_events_popup').css('display', 'none');
            var newdiv = scriptJquery.crtEle('div');
            newdiv.attr('id','join_form_options_popup');
            newdiv.html(scriptJquery('#join_form_options').html());
            newdiv.appendTo(scriptJquery('#manage_events_popup'), 'after');
            scriptJquery('#join_form_options_popup').find('#cancel').attr('onclick','');
            scriptJquery('#join_form_options_popup').find('#cancel').on('click', function () {
                scriptJquery('#manage_events_popup').css('display', 'block');
                scriptJquery('#join_form_options_popup').remove();
                if (scriptJquery('#TB_ajaxContent').length) {
                    scriptJquery('#TB_ajaxContent').css('height', this.defaultPopUPHeight);
                }
            }.bind(this));
            if (scriptJquery('#TB_ajaxContent').length) {
                this.defaultPopUPHeight = scriptJquery('#TB_ajaxContent').css('height');

                scriptJquery('#TB_ajaxContent').css('height', 210);
            }
        }
        else {
            Smoothbox.open('<div id="join_form_options_popup">' + scriptJquery('#join_form_options').html() + '</div>');

        }

        scriptJquery('#join_form_options_popup').find('#submit').off('click').on('click', function (event) {
            event.stopPropagation();

            scriptJquery(this).html('<img src="' + en4.core.staticBaseUrl + 'application/modules/Siteevent/externals/images/loading.gif">');
            var rsvp = scriptJquery(this).parent('form').toQueryString().parseQueryString().rsvp;
            en4.siteevent.member.saveRSVP(rsvp, event_id, occurrence_id, action, element_id);
            if (element_id == 'calendar') {
                var invitecount = invite_count - 1;
                getInvitedList('calendar', invitecount, event_id)
            }
        });
    },
    setOccurrenceMsgGuest: function (occurrence_id) {

        scriptJquery('#toValues').val('');
        scriptJquery('#toValues-element').find('.tag').each(function (el) {
            scriptJquery(this).remove();

        });
        scriptJquery('#toValues-wrapper').css('display', 'none');
        messageAutocomplete.setOptions({postData: {
                'occurrence_id': occurrence_id
            }});
        if (window.checkGuests) {
            checkGuests();
        }
    }
};


function getDayEvents(date_current, category_id) {

    var data_month = {
        'date_current': date_current,
        category_id: category_id,
        'format': 'html',
        'is_ajax': true,
        viewtype: 'list'
    };

    if (typeof calendar_params != 'undefined')
        data_month = scriptJquery.extend(calendar_params, data_month);
    en4.core.request.send(scriptJquery.ajax({
        'url': en4.core.baseUrl + 'widget/index/mod/siteevent/name/calendarview-siteevent',
        'data': data_month,
        dataType:'html',
        beforeSend: function () {
            SmoothboxSEAO.open('<div id="siteevent_dayevents" style="width:100%;min-height:70px;"><div class="seaocore_content_loader" style="margin:20px auto 0;"></div></div>');
        },
        success: function ( responseHTML) {
            if (scriptJquery('.seao_smoothbox_lightbox_overlay').css('display') == 'block') {
                parent.SmoothboxSEAO.close();
                SmoothboxSEAO.open('<div id="siteevent_dayevents" style="width:100%;">' + responseHTML + '</div>');
            }
        }
    }));
}

var seao_getstarttime = function (date) {
    if (seao_dateFormat == 'dmy')
        date = en4.seaocore.covertdateDmyToMdy(date);
    return date;
}

var seao_dateFormat = '';
en4.core.runonce.add(function () {
    if (scriptJquery('#siteevents_create').length) {
        scriptJquery('#siteevents_create').on('submit', function (e) {
            scriptJquery(this).stopPropagation();
            //EVENT TYPE IS CUSTOM EVENT THEN WE WILL NOT CHECK THE DATE ISSUE.
            if (scriptJquery('#eventrepeat_id').length && scriptJquery('#eventrepeat_id').val() == 'custom') {
                scriptJquery(this).submit();
                return;
            }


            var errorMsg = en4.siteevent.create._checkDates('starttime', 'endtime');
            if (errorMsg == '')
                scriptJquery(this).submit();
            else {
                Smoothbox.open('<div style="width:450px;margin:10px;"><div class="tip"><span>' + en4.core.language.translate(errorMsg) + '</span></div><button onclick="Smoothbox.close();" style="margin-top:10px;">Close</button></div>');
            }

        });
    }

    if (seao_dateFormat == '') {
        en4.core.request.send(scriptJquery.ajax({
            'url': en4.core.baseUrl + 'siteevent/index/get-date-format',
            dataType:'json',
            date: {
                'format': 'html',
                'subject': en4.core.subject.guid,
            },
            success: function (responseJSON, responseText) {
                if (typeof responseJSON != 'undefined') {
                    seao_dateFormat = responseJSON.dateFormat;
                    // if (scriptJquery('#siteevents_create').length) {
                        // initializeCalendar();
                    // }

                }

            }
        }));
    }

});

function saveRSVPAction(options) {
    var action = options.action;
    var element_id = options.element_id;
    var occurrence_id = options.occurrence_id;
    var event_id = options.event_id;
    var rsvp = options.rsvp;
    if (action == 'rsvp')
        scriptJquery('#selected_rsvp_' + element_id + '_' + occurrence_id).disabled = true;
    if (action == 'reject')
        var url = en4.core.baseUrl + 'siteevent/member-ajax-based/reject?occurrence_id=' + occurrence_id;
    else
        var url = en4.core.baseUrl + 'siteevent/member-ajax-based/join?occurrence_id=' + occurrence_id;

    en4.core.request.send(scriptJquery.ajax({
        url: url,
        dataType:'json',
        data: {
            format: 'json',
            'event_id': event_id,
            'option_id': rsvp,
            'occurrence_id': occurrence_id,
            ismanagepage: true
        },
        success: function (responseJSON)
        {
            if (scriptJquery('#join_form_options_popup').length) {
                scriptJquery('#join_form_options_popup').html('<div style="margin-top: 40px;" class="txt_center bold">Event invite accepted.</div>');
                if (scriptJquery('#TB_ajaxContent').length) {
                    scriptJquery('#TB_ajaxContent').css('height', 100);
                }
                if (element_id == 'invite')
                    if (scriptJquery('#TB_ajaxContent').length) {
                        setTimeout("scriptJquery('#TB_ajaxContent').css('height', en4.siteevent.member.defaultPopUPHeight);scriptJquery('#manage_events_popup').css('display', 'block');scriptJquery('#join_form_options_popup').remove();", "1000");
                    }
                    else
                        setTimeout("Smoothbox.close();", "1000");
            }

            if (element_id != 'tooltip' && element_id != 'calendar') {
                if (action == 'join') {

                    scriptJquery('#join_' + element_id + '_' + occurrence_id).css('display', 'none');
                    scriptJquery('#rsvp_' + element_id + '_' + occurrence_id).css('display', 'inline-block');
                    scriptJquery('#selected_rsvp_' + element_id + '_' + occurrence_id).val(rsvp);
                    scriptJquery('#filtered_selected_' + event_id).html(scriptJquery('#selected_rsvp_' + element_id + '_' + occurrence_id)[0].options[scriptJquery('#selected_rsvp_' + element_id + '_' + occurrence_id)[0].options.selectedIndex].text);
                }
                else if (action == 'reject') {
                    var classArray = scriptJquery('#userlist_' + element_id + '_' + occurrence_id).getPrevious().children('class').split(" ");
                    if (typeof classArray[1] != 'undefined')
                        scriptJquery('#userlist_' + element_id + '_' + occurrence_id).getPrevious().remove();
                    scriptJquery('#userlist_' + element_id + '_' + occurrence_id).remove();

                }
                else {
                    scriptJquery('#selected_rsvp_' + element_id + '_' + occurrence_id).disabled = false;
                }

                if (responseJSON.canInvite && responseJSON.canInvite == true && scriptJquery('#inviteguest_' + element_id + '_' + occurrence_id) != null)
                    scriptJquery('#inviteguest_' + element_id + '_' + occurrence_id).attr('style','display:inline-block');

                //UPDATE THE INVITE COUNT IN INVITE TAB.
                if (scriptJquery('#invite_count').length) {
                    if (responseJSON.invite_count > 0)
                        scriptJquery('#invite_count').html(responseJSON.invite_count);
                    else {

                        scriptJquery('#invite_count').parent('span').css('display', 'none');
                    }
                }
            } else if (element_id == 'tooltip')
                el_siteevent.data('tip-loaded', false)


        }
    }));
}

function selectRsvpAction(options) {

    if (!options.rsvpMembership && scriptJquery('#siteevent-member-tip').html() != '') {
        eventMemberTipInnerHTML = scriptJquery('#siteevent-member-tip').html();
    }

    scriptJquery('#maybe-going-rsvp').attr('style','display:none');
    scriptJquery('#not-going-rsvp').attr('style','display:none');
    scriptJquery('#going-rsvp').attr('style','display:block');
    if (!options.rsvpMembership) {
        scriptJquery('#siteevent-member-tip-not-going').attr('style','display:none');
        scriptJquery('#siteevent-member-tip-maybe-going').attr('style','display:none');

        scriptJquery('#siteevent-member-tip').attr('style','display:block');

        scriptJquery('#siteevent-member-tip').html(eventMemberTipInnerHTML);


        var parent = scriptJquery('#siteevent-member-tip').parent('.layout_siteevent_invite_rsvp_siteevent');
        if (parent) {
            var rightPostion = document.body.getCoordinates().width - parent.position().left - parent.position().width;
            scriptJquery('#siteevent-member-tip').appendTo(document.body);
            scriptJquery('#siteevent-member-tip').css({
                'position': 'absolute',
                'top': parent.position().bottom,
                'right': rightPostion
            });
        }

        var divElement = scriptJquery.crtEle('div', {
            'id': 'tip-loaded',
            // 'styles': {
            //     'position': 'fixed',
            //     'left': '0px',
            //     'right': '0px', 'top': '0px', 'bottom': '0px'
            // },
            // 'onclick': 'hideSiteeventMemberTip()'
        }).click(hideSiteeventMemberTip()).css({
                'position': 'fixed',
                'left': '0px',
                'right': '0px', 'top': '0px', 'bottom': '0px'
            });
        divElement.appendTo(document.body);
        setTimeout(function () {
            scriptJquery('#rsvp-going').focus()
        }, '100');
    }
}


function isEventFull(occurrence_id, callback, callbackOptions) {

    en4.core.request.send(scriptJquery.ajax({
        'url': en4.core.baseUrl + 'siteevent/widget/check-event-full',
        'dataType':'json',
        'method': 'get',
        data: {
            format: 'json',
            occurrence_id: occurrence_id
        },
        success: function (responseJSON) {

            if (responseJSON.eventCapacity != 0) {
                var popupString = '<div class="global_form_popup" style="width:500px"><div class="tip"><span>' + en4.core.language.translate("You can not join this event now because capacity is full for this event. Still you want to join this event, leave this event and register in waitlist from this event profile page.") + '</span></div><div class="buttons mtop10"><button type="button" name="cancel" onclick="javascript:parent.Smoothbox.close();">' + en4.core.language.translate("Close") + '</button></div></div>';

                Smoothbox.open(popupString);
            }
            else if (callback && typeof (callback) === "function") {
                callback(callbackOptions);
            }

            //return responseJSON.eventCapacity;
        }
    }));
}
