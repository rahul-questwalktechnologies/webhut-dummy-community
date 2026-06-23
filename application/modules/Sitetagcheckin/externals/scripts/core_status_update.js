
/* $Id: core.js 9572 2011-12-27 23:41:06Z john $ */

var TagAutoSuggestionMap = function(options) {

	  options = {
      tagsuggestOptions : {
        'url' : en4.core.baseUrl+'sitetagcheckin/checkin/suggest',
        'data' : {
          'format' : 'json'
        }
			},
    };
    location = '';
		call_empty_suggest = false;
    add_location = false;
    navigator_location_shared = false;
	
    this.initialize = function(options) {
      this.elements = new Hash(this.elements);
      this.params = new Hash(this.params);
      scriptJquery.extend(this.options, options);

			if(document.getElement('autosuggest_location_'+this.options.checkInOptions.locationDiv))
			document.getElement('autosuggest_location_'+this.options.checkInOptions.locationDiv).remove();		
			
			this.elements.locationdiv = scriptJquery.crtEle('div', {
			'id' : 'autosuggest_location_'+this.options.checkInOptions.locationDiv,
			'class' : 'seaocheckinshowlocation'
	    }).css('display', 'block').injectSeaoCustom(document.getElement("." + this.options.checkInOptions.locationDiv));
			
			this.elements.input= scriptJquery.crtEle('input', {
				'type':'text',          
				'id' : 'location_'+this.options.checkInOptions.locationDiv,
				'name':'location',
				'class' : 'seaotagcheckinlocationfeild sitetagcheckin_icon_add',
				'autocomplete' : 'off'
				'title': en4.core.language.translate('Where have you been?')																 
			})
      .css('display', 'block').css('width', '508px')
      .val('')
      .on('click', function() {this.checkinToggle.bind(this)})
      .injectSeaoCustom(this.elements.locationdiv);
			
		  if(this.elements.input.length) {
				this.elements.overText = new OverText(this.elements.input, {
					textOverride : en4.core.language.translate('Where have you been?'),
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
    };

		this.checkinToggle = function() {
		 this.elements.input[0].style.display = 'block';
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
      //}
      } catch (e) {
        self.getEmptySuggest();
      }
    };

		this.getEmptySuggest = function(){
      if(this.call_empty_suggest)
        return;
      this.elements.input.focus();         
      if(this.suggest && this.suggest.element.value =='' ){        
        this.suggest.queryValue =' ';
        this.suggest.prefetch();
      }
     
      this.call_empty_suggest = true;     
    };

		this.getAddress = function(location){
      var self=this;
      var map = new google.maps.Map(document.createElement('div'), {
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
          self.suggest.setOptions({
            'postData': self.getLocation()
          });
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
        }).css({
            'width' : width+ 'px',
            'display':'none'
          });
                
        this.choicesSliderArea = scriptJquery.crtEle('div', {
          'class':'sitecheckin-autosuggest'          
        });
      
        this.choices = scriptJquery.crtEle('ul', {
          'class':'tag-autosuggest seaocore-autosuggest sitetagcheckin-autosuggestlist-feed'
        }).css({
          'width' : width+ 'px' 
        }).injectSeaoCustom(this.choicesSliderArea);
        
        this.choicesSliderArea.injectSeaoCustom(this.suggestContener);
        scriptJquery.crtEle('div', {
          'class':'clr'
        }).injectSeaoCustom(this.suggestContener);
        this.suggestMap = scriptJquery.crtEle('div', {
          'class':'sitecheckin-autosuggest-map'
        }).css({
            'position':'relative'
          }).injectSeaoCustom(this.suggestContener);
        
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
			var checkinStr='';
      this.location = location;
      if (this.isValidLocation(location)) {
        checkinStr = decodeURIComponent(scriptJquery.param(location));
      }
      this.add_location=true;
			if(location.label != false) {
        this.elements.input.val(location.label);
			}
      var self=this;

      scriptJquery.extend(this.suggest, {'postData': this.getLocation()});
			
      this.elements.crosslocation = scriptJquery.crtEle('span', {        
				'id' : 'cross_tag_location',
				'class': 'tag'
      })
      .css('display', 'block')
      .html((this.location.type == 'place' && this.location.vicinity)?  ((this.location.name && this.location.name != this.location.vicinity) ?  this.location.vicinity : this.location.vicinity) : this.location.label);
      
      this.elements.crosslink = scriptJquery.crtEle('a', {
        'href' : 'javascript:void(0);'
      }).on('click', function(){this.removeLocation.bind(this)}).html('X').injectSeaoCustom(this.elements.crosslocation);					
			
		 this.elements.crosslocation.injectSeaoCustom(this.elements.input, "before");	 			
		 this.elements.input[0].style.display="none";	

		 document.getElementById('checkinstr_status').value = checkinStr;
		 // checkinelement.injectSeaoCustom($('seaocheckinform'));	
		 this.suggestContener[0].style.display= 'none';
    };
    
    this.removeLocation = function(){
      this.elements.crosslocation.remove();
      delete this.elements.crosslocation;			

      this.add_location=false;
      this.elements.input[0].style.display='block';

      scriptJquery.extend(this.suggest, {'postData': this.getLocation()});

      this.location="";
      this.elements.input.value='';
			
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
    },
    
    this.setMarker = function(checkin, choice) {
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
    }
};
