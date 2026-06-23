
/* $Id: composer_photo.js 9572 2011-12-27 23:41:06Z john $ */

(function () { // START NAMESPACE

  ComposerCheckin.Plugin.STCheckin = function(options){

    this.__proto__ = new Composer.Plugin.Interface({});

    this.name = 'checkin';

    this.options = {
      title: en4.core.language.translate('Share Location'),
      lang: {}
    };
    this.location = '';
    this.call_empty_suggest = false;
    this.add_location = false;
    this.navigator_location_shared = false;
    this.initialize = function (options) {
      this.elements = new Hash(this.elements);
      this.params = new Hash(this.params);
      this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
    };
    this.makeActivator = function () {
      if (!this.elements.activator) {
        this.elements.activator = scriptJquery.crtEle('span', {
          'id': 'compose-' + this.getName() + '-activator',
          'class': 'adv-post-checkin compose-activator',
          'href': 'javascript:void(0);'
        }).injectSeaoCustom(this.getComposer().getActivatorContent().find(".aaf_activaor_end"), "before").html('<span>' + this._lang(this.options.title) + '</span>').click(function () {
          this.activate();
          this.checkinToggle();
        }.bind(this));
        create_tooltip(this).injectSeaoCustom(this.elements.activator);
        this.setActivatorPositions();
        this.elements.composerTrydisplay = scriptJquery.crtEle('span', {
          'id': 'compose-' + this.getName() + '-composer-display',
          'class': 'adv_post_container_tagged_cont'
        }).click(this.checkinToggle.bind(this)).injectSeaoCustom(scriptJquery('#composer_preview_display_tray'), 'bottom');
      }
    };
    this.attach = function () {
      if (!this.elements.activator) {
        var composer = this.getComposer();
        this.makeActivator();
        var composer_tray = composer.getTray();
        
        this.elements.container = scriptJquery.crtEle('div', {
          'id': 'compose-' + this.getName() + '-container-checkin',
          'class': 'adv_post_container_checkin dnone',
          'title': this._lang('Where are you?')
        }).css('dispaly', 'none');
        this.elements.divAt = scriptJquery.crtEle('div', {
          'class': 'compose-' + this.getName() + '-at',
        }).injectSeaoCustom(this.elements.container, 'top').html(en4.core.language.translate('At'));
        this.elements.contentdisplay = scriptJquery.crtEle('div', {
          'id': 'compose-' + this.getName() + '-container-display',
          'class': '',
          'title': this._lang('Where are you?')
        }).injectSeaoCustom(this.elements.container);
        this.elements.input = scriptJquery.crtEle('input', {
          'type': 'text',
          'id': 'compose-' + this.getName(),
          'name': 'compose-' + this.getName(),
          'class': 'compose-textarea'
        }).injectSeaoCustom(this.elements.container);
        var self = this;
        this.elements.input.on('input', function () {
          if (self.elements.input.val().length == 0) {
            self.removeLocation();
          }
        });
        this.elements.container.injectSeaoCustom(scriptJquery('#'+composer_tray.selector), "before");
        

        this.elements.overText = new ComposerCheckin.OverText(this.elements.input, {
          textOverride: this._lang('Where are you?'),
          'element': 'label',
          'isPlainText': true,
          'positionOptions': {
            position: (en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft'),
            edge: (en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft'),
            offset: {
              x: (en4.orientation == 'rtl' ? -4 : 4),
              y: 2
            }
          }
        });

        // Submit
        composer.getForm().on('click', this.submit.bind(this));
            
        this.suggest = this.getSuggest();
        // After Submit

        composer.getForm().on('submit', ()=>{
          setTimeout(()=>{
            this.submitAfter();
            this.resetcontent();   
          }, 1000);
        })

        // composer.getForm().on('editorSubmitAfter', this.submitAfter.bind(this));
        // composer.getForm().on('editorReset', this.resetcontent.bind(this));
      }

      return this;
    };

    this.detach = function () {
      return this;
    };

    this.activate = function () {
    };

    this.deactivate = function () {
      if (this.elements.container.hasClass("dflex")) {
        this.elements.container.removeClass('dflex');
        this.elements.container.addClass('dnone');
      }
      if (this.elements.checkinCountContainer)
        this.elements.checkinCountContainer.destroy();
      this.elements.checkinCountContainer = null;
      this.resetMdashMdot(this.name);
    };

    this.poll = function () {

    };
    this.resetcontent = function () {
      if (this.elements.container.length && this.elements.container.hasClass("dblock")) {
        this.elements.container.removeClass("dblock").addClass("dnone");
      }
      if (this.add_location)
        this.removeLocation();
    };

    this.checkinToggle = function () {
      this.elements.container.toggleClass('dnone');
      this.elements.container.toggleClass('dflex');

      if (this.elements.container.hasClass("dflex")) {
        this.elements.input.focus();
        this.add_location = false;
        if (!this.navigator_location_shared) {
          this.getCurrentLocation();
        }
      } else if (this.elements.composerTrydisplay.closest('a')) {
        this.add_location = true;
      }
    };

    this.getCurrentLocation = function () {
      var locationTimeLimit = 12000;

      var self = this;
      var locationTimeout = window.setTimeout(function () {
        try {
          self.navigator_location_shared = false;
          if (self.watchID)
            navigator.geolocation.clearWatch(self.watchID);
        } catch (e) {
        }

      }, locationTimeLimit);

      try {

        self.watchID = navigator.geolocation.watchPosition(function (position) {
          self.navigator_location_shared = true;
          window.clearTimeout(locationTimeout);

          self.navigator_location_shared = true;
          var delimiter = (position.address && position.address.street != '' && position.address.city != '') ? ', ' : '';
          var data = {
            'accuracy': position.coords.accuracy,
            'latitude': position.coords.latitude,
            'longitude': position.coords.longitude,
            'label': (position.address) ? (position.address.street + delimiter + position.address.city) : '',
            'vicinity': (position.address) ? (position.address.street + delimiter + position.address.city) : ''
          };
          if (!position.address) {
            data.vicinity = self.getAddress(position.coords);
            self.location = data;
            scriptJquery.extend(self.suggest, {'postData': self.getLocation()});
          } else {
            if (!self.add_location)
              self.location = data;
              scriptJquery.extend(self.suggest, {'postData': self.getLocation()});
            self.getEmptySuggest();
          }

        }, function () {
          self.getEmptySuggest();
        });
      } catch (e) {
        self.getEmptySuggest();
      }
    };
    this.getAddress = function (location) {
      var self = this;
      var map = new google.maps.Map(document.createElement('div'), {
        mapTypeId: google.maps.MapTypeId.ROADMAP,
        center: new google.maps.LatLng(location.latitude, location.longitude),
        zoom: 15
      });
      var service = new google.maps.places.PlacesService(map);
      var request = {
        location: new google.maps.LatLng(location.latitude, location.longitude),
        radius: 500
      };

      service.search(request, function (results, status) {
        if (status == 'OK') {
          self.location.vicinity = results[0].vicinity;

          scriptJquery.extend(self.suggest, {'postData': self.getLocation()});

          var index = 0;
          var radian = 3.141592653589793 / 180;
          var my_distance = 1000;
          var R = 6371; // km
          for (var i = 0; i < results.length; i++) {
            var lat2 = results[i].geometry.location.lat();
            var lon2 = results[i].geometry.location.lng();
            var dLat = (lat2 - location.latitude) * radian;
            var dLon = (lon2 - location.longitude) * radian;
            var lat1 = location.latitude * radian;
            lat2 = lat2 * radian;
            var a = Math.sin(dLat / 2) * Math.sin(dLat / 2) + Math.sin(dLon / 2) * Math.sin(dLon / 2) * Math.cos(lat1) * Math.cos(lat2);
            var c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
            var d = R * c;

            if (d < my_distance) {
              index = i;
              my_distance = d;
            }
          }

          self.getEmptySuggest();
          return results[index].vicinity;
        }

      });
    };
    this.getEmptySuggest = function () {
      if (this.call_empty_suggest)
        return;
      this.elements.input.focus();
      if (this.suggest && this.suggest.element.value == '') {
        this.suggest.queryValue = ' ';
        this.suggest.prefetch();
      }

      this.call_empty_suggest = true;
    };
    this.getSuggest = function () {
      if (!this.suggest) {

        var width = (this.getComposer().elements.body.width() - 4);

        if (width < 0)
          width = 0;

        this.suggestContener = scriptJquery.crtEle('div', {
          'class': 'sitecheckin-autosuggest-contener'
        }).css({
          'width': width + 'px',
          'display': 'none'
        });

        setTimeout(()=>{
          width = (this.getComposer().elements.body.width() - 4);
          if (width < 0)
            width = 0;

          this.suggestContener.css({
            'width': width + 'px',
            'display': 'none'
          });
        }, 500);

        this.choicesSliderArea = scriptJquery.crtEle('div', {
          'class': 'sitecheckin-autosuggest'
        });

        this.choices = scriptJquery.crtEle('ul', {
          'class': 'tag-autosuggest seaocore-autosuggest sitetagcheckin-autosuggestlist-feed'
        }).css('width', width + 'px').injectSeaoCustom(this.choicesSliderArea);

        this.choicesSliderArea.injectSeaoCustom(this.suggestContener);
        scriptJquery.crtEle('div', {
          'class': 'clr'
        }).injectSeaoCustom(this.suggestContener);

        this.suggestMap = scriptJquery.crtEle('div', {
          'class': 'sitecheckin-autosuggest-map'
        }).css('position', 'relative').injectSeaoCustom(this.suggestContener);
        this.suggestContener.injectSeaoCustom(this.elements.input, 'after');

        var self = this;
      
        var contentAutocomplete = this.elements.input.selectize({
            maxItems: 1,
            valueField: 'label',
            labelField: 'label',
            searchField: 'label',
            render: {
              option: function(item, escape) {

                if (self.suggestContener.length)
                  self.suggestContener.css({'display': 'block'});

                let div = document.createElement("div");
                div.id = item.id;
                let span1 = document.createElement("span");

                if (item.label != undefined && item.photo != undefined) {
                  let span2 = document.createElement("span");
                  span1.innerHTML = item.photo;
                  span2.innerHTML = item.label;
                  div.appendChild(span1);
                  div.appendChild(span2);
                  div.addEventListener('mouseover', function(){self.setMarker(item, div)});
                  return div;
                } else if(item.label != undefined) {
                  span1.innerHTML = item.label;
                  div.appendChild(span1);
                  div.addEventListener('mouseover', function(){self.setMarker(item, div)});
                  return div;
                } else {
                  return '<div id="no_id"></div>';
                }

              }
            },     
            onItemAdd: function(value, $item) {

              if (self.suggestContener.length)
                self.suggestContener.css({'display': 'none'});
              
              let data = {}; 
              let option_id = this.options[value].id;
              Object.entries(contentAutocomplete[0].selectize.options).forEach(function([key,value]) {
                if (value.id == option_id) {
                  data = value;
                  return;
                }
              });

              if (data.type == 'place') {
                var map = new google.maps.Map(document.createElement('div'), {
                  mapTypeId: google.maps.MapTypeId.ROADMAP,
                  center: new google.maps.LatLng(0, 0),
                  zoom: 15
                });
                var service = new google.maps.places.PlacesService(map);
                service.getDetails({
                  'placeId': data.place_id
                }, function (place, status) {
                  if (status == 'OK') {
                    data.name = place.name;
                    // data.google_id = place.id;
                    data.latitude = place.geometry.location.lat();
                    data.longitude = place.geometry.location.lng();
                    data.vicinity = (place.vicinity) ? place.vicinity : place.formatted_address;
                    data.icon = place.icon;
                    data.types = place.types.join(',');
                    data.prefixadd = data.types.indexOf('establishment') > -1 ? en4.core.language.translate('at') : en4.core.language.translate('in');
                    self.location = data;
                  }
                });
              }

              self.setLocation(data);
            },
            onType: function(str) {
              if ((self.suggestContener.length && self.suggestMap.length && self.suggestMap.html() == '') || str == '') {
                self.suggestContener.css({'display': 'none'});
              }
            },
            load: function(query, callback) {
              if (!query.length) return callback();
              let param = scriptJquery.extend({ suggest : query }, self.getLocation());
              scriptJquery.ajax({
                url: self.options.suggestOptions.url,
                data: { suggest : query },
                method: 'POST',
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

      return this.suggest;
    };
    this.addJustUseLi = function () {

    };

    this.getLocation = function () {
      var location = {
        'latitude': 0,
        'longitude': 0,
        'location_detected': ''
      };

      if (this.isValidLocation(false, true)) {
        location.latitude = this.location.latitude;
        location.longitude = this.location.longitude;
        //location.location_detected = (this.location.vicinity) ? this.location.vicinity:this.location.label;
        location.location_detected = this.location.label;
      }

      return location;
    };
    this.getLocationHTML = function () {
      var location = this.location;
      //var content  = en4.core.language.translate(this.location.prefixadd)+' '+'<a href = "javascript:void(0)">'+((location.type == 'place' && location.vicinity)? ((location.name && location.name != location.vicinity) ?  location.vicinity : location.vicinity) : location.label)+'</a>';
      var content = en4.core.language.translate(this.location.prefixadd) + ' ' + '<a href = "javascript:void(0)">' + location.label + '</a>';
      return content;
    };
    this.setLocation = function (location) {
      this.location = location;
      if (this.isValidLocation(location)) {
        var checkin_hash = new Hash(location);
      }
      this.add_location = true;
      this.elements.contentdisplay.empty();
      this.elements.input.val(location.label);
      this.checkinToggle();
      this.getComposer().focus();
      var self = this;
      if (!scriptJquery(scriptJquery('#composer_preview_display_tray').find('span')[0]).hasClass('mdash')) {
        this.elements.spanMdash = scriptJquery.crtEle('span', {
          'class': 'mdash'
        }).injectSeaoCustom(scriptJquery('#composer_preview_display_tray'), 'top').html('--');
      }
      if (!scriptJquery('#composer_preview_display_tray').find('span').last().hasClass('dot')) {
        this.elements.spanDot = scriptJquery.crtEle('span', {
          'class': 'dot'
        }).injectSeaoCustom(scriptJquery('#composer_preview_display_tray'), 'bottom').html('');
      }
      this.elements.composerTrydisplay.html(this.getLocationHTML());
      scriptJquery('#composer_preview_display_tray').removeClass('dnone');

      scriptJquery.extend(this.suggest, {'postData': this.getLocation()});

    };
    this.removeLocation = function () {
      this.elements.contentdisplay.empty();
      this.elements.composerTrydisplay.empty();
      var content = this.getComposer().elements.body.parent().parent().find('div').last();
      var removeContent = true;
      content.find('span').each(function (i, el) {
        if (el.className != 'aaf_mdash' && el.className != 'aaf_dot' && el.innerHTML != '') {
          removeContent = false;
        }
      });
      this.add_location = false;
      this.navigator_location_shared = false;

      scriptJquery.extend(this.suggest, {'postData': this.getLocation()});

      this.location = "";
      this.elements.input.value = '';
      var self = this;
      setTimeout(function () {
        if (self.elements.container.hasClass("dblock"))
          self.elements.input.focus();
      }, 100);
      this.deactivate();
    };

    this.isValidLocation = function (location, checkin_params) {
      location = (location) ? location : this.location;
      return  (checkin_params)
              ? (location && location.latitude && this.location.longitude)
              : (location && location.label != undefined && location.label != '');
    };

    this.submit = function () {
      if (scriptJquery('#compose-checkin-container-checkin').find('.selectize-input').length) {
        if (scriptJquery('#compose-checkin-container-checkin').find('.selectize-input').hasClass('dropdown-active')) {
          if (this.suggestContener.length)
            this.suggestContener.css({'display': 'block'});
        } else {
          if (this.suggestContener.length) {
            if (this.suggestMap.length && this.suggestMap.html() == '') {
              this.suggestContener.css({'display': 'none'});
            } else {
              this.suggestContener.css({'display': 'block'});
            }
          } 
        }
      }

      var checkinStr = '';
      if (this.add_location) {
        // var checkinHash = new Hash(this.location);
        var checkinStr = decodeURIComponent(scriptJquery.param(this.location));
        if (this.options.allowEmpty)
          this.getComposer().options.allowEmptyWithoutAttachment = true;
      }
      this.makeFormInputs({
        checkin: checkinStr
      });
    };

    this.submitAfter = function () {
      if (this.elements.container != undefined && this.elements.container.length && this.elements.container.hasClass("dblock")) {
        this.elements.container.removeClass("dblock").addClass("dnone")
      }
      if (this.add_location)
        this.removeLocation();
      this.getComposer().options.allowEmptyWithoutAttachment = false;
    };

    this.setMarker = function (checkin, choice) {
      var self = this;

      if (checkin.latitude == undefined) {
        var map = new google.maps.Map(document.createElement('div'), {
          mapTypeId: google.maps.MapTypeId.ROADMAP,
          center: new google.maps.LatLng(0, 0),
          zoom: 15
        });
        var service = new google.maps.places.PlacesService(map);
        service.getDetails({
          'placeId': checkin.place_id
        }, function (place, status) {
          if (status == 'OK') {
            //checkin.google_id = place.id;
            checkin.name = place.name;
            checkin.vicinity = (place.vicinity) ? place.vicinity : place.formatted_address;
            checkin.latitude = place.geometry.location.lat();
            checkin.longitude = place.geometry.location.lng();
            checkin.icon = place.icon;
            checkin.types = place.types.join(',');
            checkin.prefixadd = checkin.types.indexOf('establishment') > -1 ? en4.core.language.translate('at') : en4.core.language.translate('in');
            // choice.data('autocompleteChoice', checkin);
            self.setMarker(checkin, choice);
          }
        });

        return;
      }

      var myLatlng = new google.maps.LatLng(checkin.latitude, checkin.longitude);
      var new_map = false;
      if (this.map == undefined || !this.suggestMap.first()) {
        new_map = true;
        this.map = new google.maps.Map(this.suggestMap[0], {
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

      if (self.suggestContener.length && self.suggestMap.length && self.suggestMap.html() != '') {
        self.suggestContener.css({'display': 'block'});
      }

    };

    this.makeFormInputs = function (data) {
      Object.entries(data).forEach(function([key,value]) {
        this.setFormInputValue(key, value);
      }.bind(this));
    };

    // make chekin hidden input and set value into composer form
    this.setFormInputValue = function (key, value) {
      var elName = 'aafComposerForm' + key.capitalize();
      var composerObj = this.getComposer();
      if (composerObj.elements.has(elName))
        composerObj.elements.get(elName).remove();
      composerObj.elements.set(elName, scriptJquery.crtEle('input', {
        'type': 'hidden',
        'name': 'composer[' + key + ']'
      }).val(value || '').appendTo(composerObj.getInputArea()));
      composerObj.elements.get(elName).value = value;
    };

    this.resetMdashMdot = function (name) {
      if (scriptJquery('#compose-feeling-composer-display').length && scriptJquery('#compose-feeling-composer-display').html() != "") {
        return;
      }
      if (scriptJquery('#compose-checkin-composer-display').length && scriptJquery('#compose-checkin-composer-display').html() != "") {
        return;
      }
      if (scriptJquery('#friendas_tag_body_aaf_content').length && scriptJquery('#friendas_tag_body_aaf_content').html() != "") {
        return;
      }
      if(!scriptJquery('#composer_preview_display_tray').length){
          return;
      }
      if (scriptJquery('#composer_preview_display_tray').find('span')[0] && scriptJquery(scriptJquery('#composer_preview_display_tray').find('span')).hasClass('mdash')) {
          scriptJquery('#composer_preview_display_tray').find('span')[0].remove();
      }
      if (scriptJquery('#composer_preview_display_tray').find('span').last().length && scriptJquery('#composer_preview_display_tray').find('span').last().hasClass('dot')) {
          scriptJquery('#composer_preview_display_tray').find('span').last().remove();
      }
      scriptJquery('#composer_preview_display_tray').addClass('dnone');
    }

    this.initialize(options);
  };

})(); // END NAMESPACE