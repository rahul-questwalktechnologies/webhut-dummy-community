
/* $Id: composer_photo.js 9572 2011-12-27 23:41:06Z john $ */

(function() { // START NAMESPACE

  ComposerCheckin.Plugin.STCheckin = function(options) {

    this.__proto__ = new Composer.Plugin.Interface({});

    name = 'checkin';

    options = {
      title : en4.core.language.translate('Share Location'),
      lang : {}
    };
    location = '';
    add_location = false;
    
    this.initialize = function(options) {
      this.elements = new Hash(this.elements);
      this.params = new Hash(this.params);
      this.__proto__.initialize.call(this, scriptJquery.extend(options, this.__proto__.options));
    };
    
    this.attach = function() {
      var self = this;
      if(!this.elements.stchekinlink){
        var composer=this.getComposer(); 
        var addLinkBefore=composer.getMenu().find(".aaf_cm_sep");
        this.elements.stchekinlink = scriptJquery.crtEle('a', {
          'id' : 'compose-' + this.getName() + '-activator',
          'class' : 'compose-activator buttonlink aaf_st_enable',
          'href' : 'javascript:void(0);'
        })
        .html(this._lang(this.options.title))
        .on('click', function() {this.toggleEvent.bind(this)})
        .injectSeaoCustom(addLinkBefore,'before');         
        
        //        if(this.options.post_chekin !=0 ){        
        //          this.setLocation(this.options.post_chekin);
        //        }
        
        var width = composer.elements.body.width();
        this.elements.stchekinsuggestContainer= scriptJquery.crtEle('div', {
          'class' :'stchekin_suggest_container dnone'
        }).css('width', (width-10 )+ 'px').injectSeaoCustom(this.elements.stchekinlink,'after');  
        this.elements.stchekinsuggestContainerSearchDiv= scriptJquery.crtEle('div', {          
          }).injectSeaoCustom(this.elements.stchekinsuggestContainer);  
        
        scriptJquery.crtEle('p', {
          'class':'label'
        }).html(this._lang('Enter the location:')).injectSeaoCustom(this.elements.stchekinsuggestContainerSearchDiv);
        
        this.elements.stchekinsearchText= scriptJquery.crtEle('input', {
          'type':'text',
          'id' :'aff_mobile_aft_search_stch',
          'autocomplete' : 'off'
        }).injectSeaoCustom(this.elements.stchekinsuggestContainerSearchDiv);
        
        scriptJquery.crtEle('button', {
          'class' :'',
          'type': 'button'
        }).html(this._lang('Search')).on('click', function(){this.search.bind(this)}).injectSeaoCustom(this.elements.stchekinsuggestContainerSearchDiv);
        
        scriptJquery.crtEle('a', {        
          'class':'aaf-add-friend-close',
          'href' : 'javascript:void(0);'
        }).html(this._lang('Close')).on('click', function(){this.toggleEvent.bind(this)}).injectSeaoCustom(this.elements.stchekinsuggestContainerSearchDiv);
        
        this.elements.stchekinsuggestContainerSearchListDiv= scriptJquery.crtEle('div', {          
          }).injectSeaoCustom(this.elements.stchekinsuggestContainer); 
        
        this.elements.stchekinloading = scriptJquery.crtEle('div', {
          'class' :'add_friend_suggest_container_loading'   
        }).html('<img src="application/modules/Seaocore/externals/images/core/loading.gif" alt="Loading" style="margin-top:10px;" />');
        
        // Submit
        composer.getForm().on('click', this.submit.bind(this))
       
      }
         
      
      return this;
    };

    this.detach = function() {
      //   this.parent();
      return this;
    };

    this.toggleEvent = function() {
      scriptJquery(".add_friend_suggest_container").each(function(i, el) {
        el = scriptJquery(el);
        if(el.hasClass("aaf_enable")){
          el.toggleClass('aaf_disable');
          el.toggleClass('aaf_enable'); 
        }
      });
      this.elements.stchekinsuggestContainer.toggleClass('dnone');
      this.elements.stchekinsuggestContainer.toggleClass('dblock');
      
      if(this.elements.stchekinsuggestContainer.hasClass("dblock")){
       
        if(this.elements.stchekinsearchText)
          this.elements.stchekinsearchText.val(''); 
      }
    };

    this.loading = function(){
      this.elements.stchekinsuggestContainerSearchListDiv.empty();     
      this.elements.stchekinloading.injectSeaoCustom(this.elements.stchekinsuggestContainerSearchListDiv); 
    };

    this.search = function(){   
      if(this.elements.stchekinsearchText.val() =='')
        return;
      this.getLocation({      
        'suggest': this.elements.stchekinsearchText.val()
      });
    };

    this.getLocation = function(params){
      var self=this;      
      this.loading();
     
      var req = scriptJquery.ajax({
        url : self.options.suggestOptions.url,
        data : scriptJquery.extend(params, {
          'format' : 'json'         
        }),
        complete: function (token) {
          self.queryResponse.bind(self);
        },
      });
      en4.core.request.send(req);
    };

    this.queryResponse = function(response) {
     
      this.elements.stchekinsuggestContainerSearchListDiv.empty();     
      this.choices = scriptJquery.crtEle('ul', {
        'class':'aaf-mobile-aad-tag-autosuggest'
      }).injectSeaoCustom(this.elements.stchekinsuggestContainerSearchListDiv);
      response.each(this.injectChoice ,this);
    };

    this.injectChoice = function(token) {
      
      //  if(token.type != "just_use"){
      var choice = scriptJquery.crtEle('li', {
        'class': 'autocompleter-choices',         
        'id': token.id
      }).val(this.markQueryValue(token.label));
      if(token.type != "just_use"){
        var divEl =  scriptJquery.crtEle('div', {
          'class' : 'autocompleter-choice'
        }).html(this.markQueryValue(token.label)); 
      } else {
        var divEl =  scriptJquery.crtEle('div', {
          'class' : 'autocompleter-choice chekin_autosuggest_just_use'
        }).html(this.markQueryValue(token.li_html));         
      }        
      if(token.type != 'place' && token.type != "just_use"){
        scriptJquery.crtEle('div', {
        }).html(this.markQueryValue(token.category) +' &#8226; '+this.markQueryValue(token.vicinity)).injectSeaoCustom(divEl);           
      }
      divEl.injectSeaoCustom(choice);
      this.addChoiceEvents(choice).injectSeaoCustom(this.choices); 
      choice.data('autocompleteChoice', token); 
    //  }      
    };
    /**
     * markQueryValue
     *
     * Marks the queried word in the given string with <span class="autocompleter-queried">*</span>
     * Call this i.e. from your custom parseChoices, same for addChoiceEvents
     *
     * @param		{String} Text
     * @return		{String} Text
     */
    this.markQueryValue = function(str) {
      return (!this.options.markQuery || !this.queryValue) ? str
      : str.replace(new RegExp('(' + ((this.options.filterSubset) ? '' : '^') + this.queryValue.escapeRegExp() + ')', (this.options.filterCase) ? '' : 'i'), '<span class="autocompleter-queried">$1</span>');
    };
    /**
     * addChoiceEvents
     *
     * Appends the needed event handlers for a choice-entry to the given element.
     *
     * @param		{Element} Choice entry
     * @return		{Element} Choice entry
     */
    this.addChoiceEvents = function(el) {
      return el.on({
        // 'mouseover': this.choiceOver.bind(this, el),
        'click': this.choiceSelect.bind(this, el)
      });
    };

    this.choiceSelect = function(choice) {
      var data = choice.retrieve('autocompleteChoice'); 
      this.setLocation(data);
      this.elements.stchekinsuggestContainerSearchListDiv.empty();
      this.toggleEvent();
    };

    this.setLocation = function(location){
      this.add_location=true;
      this.location=location;
      var self=this;  
      this.elements.stchekinlocationdiv = scriptJquery.crtEle('div', {
        'class':'aaf-add-friend-tagcontainer'
      });
      scriptJquery.crtEle('span', {        
        'class' : 'aff-tag-with'
      }).html(this._lang('at')+':').injectSeaoCustom(this.elements.stchekinlocationdiv);
      this.elements.stchekinlocationspan = scriptJquery.crtEle('span', {        
        'class' : 'tag'
      }).html((location.type == 'place' && location.vicinity)?  ((location.name && location.name != location.vicinity) ?  location.vicinity : location.vicinity) : location.label);
        
      this.elements.stchekinremovelink = scriptJquery.crtEle('a', {
        'href' : 'javascript:void(0);'
      }).html('X').on('click', function(){self.removeLocation.bind(this)}).injectSeaoCustom(this.elements.stchekinlocationspan);
      
      this.elements.stchekinlocationspan.injectSeaoCustom(this.elements.stchekinlocationdiv);
      this.elements.stchekinlocationdiv.injectSeaoCustom(this.getComposer().getMenu(),'before');
      
      if(this.elements.stchekinlink.hasClass("aaf_st_enable")){
        this.elements.stchekinlink.removeClass("aaf_st_enable").addClass("aaf_st_disable"); 
      }
      
      
      //
      if (location.type == 'place') {
        setTimeout(function(){    
          var map = new google.maps.Map(document.createElement('div'), {
            mapTypeId: google.maps.MapTypeId.ROADMAP, 
            center: new google.maps.LatLng(0, 0), 
            zoom: 15
          });
          var service = new google.maps.places.PlacesService(map);
        
          service.getDetails({
            'placeId': location.place_id
          }, function(place, status) {
            if (status == 'OK') {           
            //  location.google_id = place.id;
              location.name = place.name;
              location.vicinity = (place.vicinity) ? place.vicinity : place.formatted_address;
              location.latitude = place.geometry.location.lat();
              location.longitude = place.geometry.location.lng();
              location.icon = place.icon;
              location.types = place.types.join(',');
              location.prefixadd=location.types.indexOf('establishment') > -1 ? en4.core.language.translate('at'):en4.core.language.translate('in');
              self.location=location;
            }
          });
        }, 2000); 
      }
    //
    };

    this.removeLocation = function(){
      this.elements.stchekinlocationdiv.remove();
      this.add_location=false;
      this.location="";
      if(this.elements.stchekinlink.hasClass("aaf_st_disable")){
        this.elements.stchekinlink.removeClass("aaf_st_disable").addClass("aaf_st_enable"); 
      }
    };

    this.submit = function(){
      var checkinStr='';
      if (this.add_location) {
        checkinStr = decodeURIComponent(scriptJquery.param(this.location));
        if(this.options.allowEmpty)
          this.getComposer().options.allowEmptyWithoutAttachment = true;
      } 
      this.makeFormInputs({
        checkin: checkinStr
      });           
    };
 
    this.makeFormInputs = function(data) {
      Object.entries(data).forEach(function([key,value]) {
        this.setFormInputValue(key, value);
      }.bind(this));
    };

    // make tag hidden input and set value into composer form
    this.setFormInputValue = function(key, value) {
      var elName = 'aafComposerForm' + key.capitalize();
      var composerObj=this.getComposer();
      if( !composerObj.elements.has(elName) ) {     
        composerObj.elements.set(elName, scriptJquery.crtEle('input', {
          'type' : 'hidden',
          'name' : 'composer[' + key + ']'
        }).val(value || '').injectSeaoCustom(composerObj.getInputArea()));
      }
      composerObj.elements.get(elName).value = value;
    }    

  };



})(); // END NAMESPACE
