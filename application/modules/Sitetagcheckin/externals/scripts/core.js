
/* $Id: core.js 9572 2011-12-27 23:41:06Z john $ */

var TagAutoSuggestion = function(options) {
	  this.options = {
      tagsuggestOptions : {
        'url' : en4.core.baseUrl+'sitetagcheckin/checkin/suggest',
        'data' : {
          'format' : 'json'
        }
			},
    };

    this.location='';
		this.call_empty_suggest = false;
    this.add_location=false;
    this.navigator_location_shared = false;
	
    this.initialize = function(options) {
      this.elements = new Hash(this.elements);
      this.params = new Hash(this.params);

      scriptJquery.extend(this.options, options);
                        
			if(scriptJquery('#autosuggest_location_'+this.options.checkInOptions.locationDiv).length > 0)
			 scriptJquery('#autosuggest_location_'+this.options.checkInOptions.locationDiv).remove();		
			this.elements.locationdiv = scriptJquery.crtEle('div', {
  			'id' : 'autosuggest_location_'+this.options.checkInOptions.locationDiv,
  			'class' : 'seaocheckinshowlocation'
	    }).css('display', 'block').appendTo(scriptJquery.find("." + this.options.checkInOptions.locationDiv));

			this.elements.form=scriptJquery.crtEle('form', {
				'id' : 'filter_form_sitetagcheckin_location',
				'action' : en4.core.baseUrl+'sitetagcheckin/save-location',
				'method' : 'get'
			});			
			this.elements.form.css('display', 'block').appendTo(scriptJquery.find("." + this.options.checkInOptions.locationDiv));

			this.elements.form.appendTo(this.elements.locationdiv);
			
			this.elements.displaylocation = scriptJquery.crtEle('span', {
			'id' : 'display_current_location'      
			});
      this.elements.displaylocation.css('display', 'block').insertAfter(this.elements.form);		
			
			this.elements.displaylocation.appendTo(this.elements.locationdiv);

			if(this.options.checkInOptions.displayLocation != 'undefined')
			  this.elements.displaylocation.html(this.options.checkInOptions.displayLocation);
      
      this.elements.sitetagcheckinaddlocation = scriptJquery.crtEle('span', {        
			  'id' : 'sitetagcheckin_add_location_link'
      }).css('display', 'none');
      
      this.elements.addlink = scriptJquery.crtEle('a', {
        'class': 'sitetagcheckin_icon_map_add buttonlink',
        'href' : 'javascript:void(0);'
      }).html(en4.core.language.translate(ADD_LOCATION_TRANSLATE)).appendTo(this.elements.sitetagcheckinaddlocation).click(this.checkinToggle.bind(this));			
			this.elements.sitetagcheckinaddlocation.appendTo(scriptJquery.find("." + this.options.checkInOptions.locationDiv));
			
			this.elements.sitetagcheckinaddlocation.appendTo(this.elements.locationdiv);
      this.elements.sitetagcheckineditlocation = scriptJquery.crtEle('span', {        
				'id' : 'sitetagcheckin_edit_location_link'
      }).css('display', 'none');
      
      this.elements.editlink = scriptJquery.crtEle('a', {
        'title':en4.core.language.translate(EDIT_LOCATION_TRANSLATE),
        'href' : 'javascript:void(0);'
      }).appendTo(this.elements.sitetagcheckineditlocation).click(this.checkinToggle.bind(this));					
			
		 this.elements.sitetagcheckineditlocation.appendTo(scriptJquery.find("." + this.options.checkInOptions.locationDiv));
		 
		 this.elements.sitetagcheckineditlocation.appendTo(this.elements.locationdiv);
		 this.elements.sitetaglocation_link=scriptJquery.crtEle('div', {
				'id' : 'sitetaglocation_link'
 			}).css('display', 'block');
		 	
		  this.elements.sitetaglocation_link.appendTo(this.elements.form);
			
			this.elements.input = scriptJquery.crtEle('input', {
				// 'type':'text',          
				'id' : 'location_'+this.options.checkInOptions.locationDiv,
				'name':'location',
				'class' : 'seaotagcheckinlocationfeild',
				'autocomplete' : 'on',
				'title': en4.core.language.translate(WHERE_WAS_THIS_PHOTO_TAKEN)
			}).val(this.options.checkInOptions.previousLocation).css('display', 'none').appendTo(this.elements.sitetaglocation_link);

		 this.elements.sitetaglocation_link.appendTo(this.elements.form);
		 if(this.elements.input) {
				this.elements.overText = new OverText(this.elements.input, {
					textOverride : en4.core.language.translate(WHERE_WAS_THIS_PHOTO_TAKEN),
					'element' : 'label',
					'isPlainText' : true,
					 poll: true,
           pollInterval: 500,
					 positionOptions: {
						position: ( en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft' ),
						edge: ( en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft' ),
						offset: {
							x: ( en4.orientation == 'rtl' ? -22 : 22 ),
							y: 4
						}
					}
				});
			}
			
      this.elements.crosslocation = scriptJquery.crtEle('span', {        
			  'id' : 'cross_location'
      }).css('display', 'none');
      
      this.elements.crosslink = scriptJquery.crtEle('a', {
        'href' : 'javascript:void(0);'
      }).appendTo(this.elements.crosslocation).click(this.removeLocation.bind(this));					
			
  		this.elements.crosslocation.insertBefore(this.elements.input);
  		this.elements.saveCancelDiv = scriptJquery.crtEle('div', {
				'id' : 'autosuggest_save_cancel_button'
  		}).css('display', 'none').appendTo(this.elements.form);	 
  		 
  		this.elements.sitetagcheckin_save=scriptJquery.crtEle('button', {
  		  'id' : 'tag_save',
  		  'type' : 'submit',
  		  'name' : 'submit'
  		}).html(en4.core.language.translate(SAVE));	

  		this.elements.sitetagcheckin_save.appendTo(this.elements.saveCancelDiv).click(this.submit.bind(this));
  		
      this.elements.sitetagcheckin_cancel=scriptJquery.crtEle('button', {
  			'id' : 'tag_cancel',
  			'type' : 'submit',
  			'name' : 'cancel'
  		}).html(en4.core.language.translate(CANCEL));
  			
  		this.elements.sitetagcheckin_cancel.appendTo(this.elements.saveCancelDiv).click(this.cancelLocation.bind(this));				 

      // this.elements.spinner = scriptJquery.crtEle('div', {
      //   'id': 'tag_spinner',
      //   'class' : 'checkin-loading'
      // }).css('background-image', "~/application/modules/Sitetagcheckin/externals/images/spinner.gif").css('display', 'block').appendTo(this.elements.saveCancelDiv);
      
      if(this.options.checkInOptions.linkDisplay == 1) {
  			if(this.options.checkInOptions.previousLocation =='') {
  				this.elements.sitetagcheckinaddlocation.css('display', 'block');
  				this.elements.sitetagcheckineditlocation.css('display', 'none');
  			} else {
  				this.elements.sitetagcheckineditlocation.css('display', 'block');
  				this.elements.sitetagcheckinaddlocation.css('display', 'none');
  			}
  		} 
    };

		this.checkinToggle = function() {
		  // if(typeof this.options.checkInOptions.previousLocation != 'undefined' && this.options.checkInOptions.previousLocation != '') {
			 //  this.elements.crosslocation.css('display', "block"); 
		  // }
		 
		  this.elements.sitetagcheckinaddlocation.css('display', 'none');
		  this.elements.sitetagcheckineditlocation.css('display', 'none');
		  this.elements.input.val(this.options.checkInOptions.previousLocation);
  		// this.elements.input.css('display', 'block');
  		this.elements.sitetaglocation_link.css('display', 'block');
  		this.elements.saveCancelDiv.css('display', 'block');
  		this.elements.displaylocation.css('display', 'none');
  		this.suggest=this.getSuggest();
      this.elements.input.focus();
			
      if(!this.navigator_location_shared && this.options.checkInOptions.tagParams == 0)
			  this.getCurrentLocation();
			
      if(this.options.checkInOptions.tagParams != 0) {
				this.setLocation(this.options.checkInOptions.tagParams);
			}
    };

    this.getCurrentLocation = function() {
      var locationTimeLimit = 12000;
      var self = this;
      var locationTimeout = window.setTimeout(function() {
        try {
          self.navigator_location_shared=false;
          if(self.watchID)
            navigator.geolocation.clearWatch(self.watchID);
        } catch (e) {}
     
        var data = {
          'accuracy': 0,
          'latitude': 0,
          'longitude': 0,
          'label': '',
          'vicinity': ''
        };

        self.location=data;
      }, locationTimeLimit);

      try {
     
        self.watchID = navigator.geolocation.watchPosition(function(position) {
          self.navigator_location_shared = true;
          window.clearTimeout(locationTimeout);
          self.navigator_location_shared=true;
          var delimiter = (position.address && position.address.street != '' && position.address.city != '') ? ', ' : '';            
          var data = {
            'accuracy': position.coords.accuracy,
            'latitude': position.coords.latitude,
            'longitude': position.coords.longitude,
            'label': (position.address) ? (position.address.street + delimiter + position.address.city) : '',
            'vicinity': (position.address) ? (position.address.street + delimiter + position.address.city) : ''
          };        
          if(!position.address){
            data.vicinity=self.getAddress(position.coords);           
            self.location=data;
            scriptJquery.extend(self.suggest, {'postData': self.getLocation()});
          } else {
            if(!self.add_location)
              self.location=data;
            scriptJquery.extend(self.suggest, {'postData': self.getLocation()});
          }
        }, function(){
          self.getEmptySuggest();
        });
      } catch (e) {
        self.getEmptySuggest();
      }
    };

		this.getEmptySuggest = function(){
      if(this.call_empty_suggest)
        return;
      this.elements.input.focus();
      if(this.suggest && this.suggest.val() =='' ){        
        this.suggest.queryValue =' ';
        this.suggest.prefetch();
      }
     
      this.call_empty_suggest = true;     
    };

		this.getAddress = function(location){
      var self=this;
      var map = new google.maps.Map(scriptJquery.crtEle('div'), {
        mapTypeId: google.maps.MapTypeId.ROADMAP, 
        center: new google.maps.LatLng(location.latitude, location.longitude), 
        zoom: 15
      });
      var service = new google.maps.places.PlacesService(map);
      var request = {
        location: new google.maps.LatLng(location.latitude,location.longitude), 
        radius: 500
      };
      
      service.search(request, function(results, status) {
        if (status == 'OK') {
          self.location.vicinity=results[0].vicinity;
          scriptJquery.extend(self.suggest, {'postData': self.getLocation()});

          var index = 0;
          var radian = 3.141592653589793/180;
          var my_distance = 1000; 
          var R = 6371; // km
          for (var i = 0; i < results.length; i++){
            var lat2 = results[i].geometry.location.lat();
            var lon2 = results[i].geometry.location.lng(); 
            var dLat = (lat2-location.latitude) * radian;
            var dLon = (lon2-location.longitude) * radian;
            var lat1 = location.latitude * radian;
            lat2 = lat2 * radian;
            var a = Math.sin(dLat/2) * Math.sin(dLat/2) + Math.sin(dLon/2) * Math.sin(dLon/2) * Math.cos(lat1) * Math.cos(lat2); 
            var c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a)); 
            var d = R * c;
          
            if(d < my_distance) {
              index = i;
              my_distance = d;
            }
          } 
					self.getEmptySuggest();
          return results[index].vicinity;
        }
      });
    };

	  this.getSuggest = function() {

      if( !this.suggest ) { 
        var width = this.elements.input.width();

        this.suggestContener = scriptJquery.crtEle('div', {
          'class':'sitecheckin-autosuggest-contener'
        }).css("width", width+ 'px').css('display', 'none');
                
        this.choicesSliderArea = scriptJquery.crtEle('div', {
          'class':'sitecheckin-autosuggest'          
        });
      
        this.choices = scriptJquery.crtEle('ul', {
          'class':'tag-autosuggest seaocore-autosuggest sitetagcheckin-autosuggestlist-feed'
        }).css('width', width+ 'px').appendTo(this.choicesSliderArea);
        
        this.choicesSliderArea.appendTo(this.suggestContener);  

        scriptJquery.crtEle('div', {
          'class':'clr'
        }).appendTo(this.suggestContener);

        this.suggestMap = scriptJquery.crtEle('div', {
          'class':'sitecheckin-autosuggest-map'
        }).css('position', 'relative').appendTo(this.suggestContener);
        
        if (!scriptJquery('.sitecheckin-autosuggest-contener').length) {
          this.suggestContener.insertAfter(this.elements.input);
        }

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

            if (scriptJquery('#filter_form_sitetagcheckin_location').length && scriptJquery('#filter_form_sitetagcheckin_location').find('.sitecheckin-autosuggest-contener').length) {
              scriptJquery('#filter_form_sitetagcheckin_location').find('.sitecheckin-autosuggest-contener').css({'display': 'none'})
            }
            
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
          load: function(query, callback) {
            if (!query.length) return callback();
            let param = scriptJquery.extend({ suggest : query }, self.getLocation());
            scriptJquery.ajax({
              url: self.options.tagsuggestOptions.url,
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

    this.getLocation = function(){
      var location = {
        'latitude': 0, 
        'longitude': 0,
        'location_detected':''
      };

      if (this.isValidLocation(false, true)) {
        location.latitude = this.location.latitude;
        location.longitude = this.location.longitude;   
        location.location_detected=this.location.vicinity;
      }

      return location;
    };

    this.getLocationHTML = function(){     
			label = (this.location.type == 'place' && this.location.vicinity)?  ((this.location.name && this.location.name != location.vicinity) ?  this.location.vicinity : this.location.vicinity) : this.location.label;
      var content = en4.core.language.translate(this.location.prefixadd)+' '+'<a href="javascript:void(0)">'+label+'</a>';
      return content;
    };

    this.setLocation = function(location){
      this.location = location;
      if (this.isValidLocation(location)) {
        var checkin_hash = new Hash(location); 
      }
      this.add_location=true;
			if(location.label != false) {
        this.elements.input.val(location.label);
			}
      var self=this;
      scriptJquery.extend(this.suggest, {'postData': this.getLocation()});

      this.elements.displaylocation.html(this.getLocationHTML());
    };

    this.removeLocation = function(){
			this.elements.crosslocation.css('display', "none");
      this.add_location=false;
      this.elements.input.css('display', 'block');
      scriptJquery.extend(this.suggest, {'postData': this.getLocation()});

      this.location="";
      this.elements.input.val('');
			
      var self=this;       
      setTimeout( function(){
        self.elements.input.focus();
      }, 100);
        
    };
    
    this.isValidLocation = function(location, checkin_params) {
      var location = (location) ? location : this.location;  
      return  (checkin_params)
      ? (location && location.latitude && this.location.longitude)
      : (location && location.label != undefined && location.label != '');
    };

    this.submit = function(){
			var self=this;
      var checkinStr='';
      if (this.add_location) {
        var checkinHash = this.location;
        checkinStr = decodeURIComponent(scriptJquery.param(checkinHash));
      } 

      this.makeFormInputs({
        checkin: checkinStr,
				subject: this.options.checkInOptions.subject,
				content_page_id: this.options.checkInOptions.content_page_id,
				content_business_id: this.options.checkInOptions.content_business_id,
				content_group_id: this.options.checkInOptions.content_group_id,
				content_store_id: this.options.checkInOptions.content_store_id,
				content_event_id: this.options.checkInOptions.content_event_id
      });   
			var form = this.elements.form;
			var formValues = form.serialize();
			var formelements = this.elements;		
			formelements.overText.hide();
			document.getElementById('location_'+self.options.checkInOptions.locationDiv).className="checkin-loading seaotagcheckinlocationfeild";
			formelements.crosslocation.css('display', 'block');														 
			formelements.saveCancelDiv.css('display', 'none');															
		  var param = (formValues ? formValues + '&' : '') + 'format=html&method=get';
		  var request = scriptJquery.ajax({
				url: form.attr('action'),
        data: param,
        dataType: 'json',
        method: 'POST',
				success :  function(responseJSON)  {
					self.add_location=false;
					formelements.overText.hide();
					document.getElementById('location_'+self.options.checkInOptions.locationDiv).className="seaotagcheckinlocationfeild sitetagcheckin_icon_add";
					formelements.sitetaglocation_link.css('display', 'none');										   
					formelements.crosslocation.css('display', 'none');
					formelements.input.css('display', 'none');
					formelements.saveCancelDiv.css('display', 'none');			
					formelements.displaylocation.css('display', 'block');		
					formelements.displaylocation.html(responseJSON.displayLocationWithUrl);														   
					if(formelements.input.value == '') {
						formelements.sitetagcheckineditlocation.css('display', 'none');
						formelements.sitetagcheckinaddlocation.css('display', 'block');
						formelements.displaylocation.html('');
						self.options.checkInOptions.previousLocation='';
						self.options.checkInOptions.tagParams=0;
					} else {
						self.options.checkInOptions.previousLocation = responseJSON.getSaveLocation;
						self.options.checkInOptions.displayLocation = responseJSON.displayLocationWithUrl;
 						formelements.displaylocation.html(self.options.checkInOptions.displayLocation);
						formelements.sitetagcheckineditlocation.css('display', 'block');
						formelements.sitetagcheckinaddlocation.css('display', 'none');		
						self.options.checkInOptions.tagParams=self.location;
					}
					self.suggestContener.css('display', 'none');
					
					Smoothbox.bind(scriptJquery('#autosuggest_location_'+self.options.checkInOptions.locationDiv));
					en4.core.runonce.trigger();
				}
			});
		en4.core.request.send(request);

		return false;
    };
    this.setMarker = function(checkin, choice) {
      var self = this;

      if (scriptJquery('#filter_form_sitetagcheckin_location').length && scriptJquery('#filter_form_sitetagcheckin_location').find('.sitecheckin-autosuggest-contener').length) {
        scriptJquery('#filter_form_sitetagcheckin_location').find('.sitecheckin-autosuggest-contener').css({'display': 'block'})
      }

      if (checkin.latitude == undefined) {
        var map = new google.maps.Map(document.createElement('div'), {
          mapTypeId: google.maps.MapTypeId.ROADMAP,
          center: new google.maps.LatLng(0, 0), 
          zoom: 15
        });
        var service = new google.maps.places.PlacesService(map);
        service.getDetails({
          'placeId': checkin.place_id
        }, function(place, status) {
          if (status == 'OK') {
           // checkin.google_id = place.id;
            checkin.name = place.name;
            checkin.vicinity = (place.vicinity) ? place.vicinity : place.formatted_address;
            checkin.latitude = place.geometry.location.lat();
            checkin.longitude = place.geometry.location.lng();
            checkin.icon = place.icon;
            checkin.types = place.types.join(',');
            checkin.prefixadd=checkin.types.indexOf('establishment') > -1 ? en4.core.language.translate('at'):en4.core.language.translate('in');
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
          streetViewControl:false,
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
    };
    this.cancelLocation = function() {
			if(this.options.checkInOptions.previousLocation =='') {
				this.elements.sitetagcheckinaddlocation.css('display', 'block');
			} else {
				this.elements.sitetagcheckineditlocation.css('display', 'block');
				this.elements.displaylocation.html(this.options.checkInOptions.displayLocation); 
				this.elements.displaylocation.css('display', 'block');
			}
			this.elements.sitetaglocation_link.css('display', 'none');
			this.elements.crosslocation.css('display', 'none');
			this.elements.input.css('display', 'none');
			this.elements.saveCancelDiv.css('display', 'none');
			this.elements.overText.hide();
			if(document.getElementById("display_current_location")) {
				Smoothbox.bind(scriptJquery("#display_current_location"));
				en4.core.runonce.trigger();
			}
			return false;
		};
	  
    this.makeFormInputs = function(data) { 
      Object.entries(data).forEach(function([key,value]) {
        this.setFormInputValue(key, value);
      }.bind(this)); 
    };

    //MAKE CHEKIN HIDDEN INPUT AND SET VALUE INTO COMPOSER FORM
    this.setFormInputValue = function(key, value) {
      if(document.getElementById(key)) 
        document.getElementById(key).remove();						
			this.elements.sitetaglocation_hidden_link=scriptJquery.crtEle('input', {
				'type' : 'hidden',
				'id': key,
				'name' : key
			});
			this.elements.sitetaglocation_hidden_link.val(value || '').appendTo(this.elements.form);			
    }
    this.initialize(options);
};
