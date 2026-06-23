
/* $Id: composer_photo.js 9572 2011-12-27 23:41:06Z john $ */

(function() { // START NAMESPACE
  var $ = 'id' in document ? document.id : window.$;



  Composer.Plugin.AddFriendTag = function(options){

  this.__proto__ = new Composer.Plugin.Interface(options);

    this.name = 'addfriendtag';

    this.options = {
      title : 'Add People',
      lang : {}
    };
    this.add_friend_suggest = false;
    this.add_friend = false;
    this.tag_ids = '';
    this.initialize = function(options) {
      this.elements = new Hash(this.elements);
      this.params = new Hash(this.params);
      this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));

    }
    
    this.attach = function() {
      var self = this;
      if(!this.elements.link){
        var composer=this.getComposer(); 
        var addLinkBefore=composer.getMenu().find(".aaf_cm_sep");
        this.elements.link = scriptJquery.crtEle('a', {
          'id' : 'compose-' + this.getName() + '-activator',
          'class' : 'compose-activator buttonlink aaf_st_enable',
          'href' : 'javascript:void(0);',
        }).injectSeaoCustom(addLinkBefore,'before').click(this.toggleEvent.bind(this)).html(this._lang(this.options.title));   
        
        var width = composer.elements.body.getSize().x;
        this.elements.suggestContainer= scriptJquery.crtEle('div', {
          'class' :'add_friend_suggest_container aaf_disable',
        }).injectSeaoCustom(this.elements.link,'after').css('width' , (width-10 )+ 'px');  
        this.elements.suggestContainerSearchDiv= scriptJquery.crtEle('div', {          
          }).injectSeaoCustom(this.elements.suggestContainer);  
        scriptJquery.crtEle('p', {
          'class':'label',
        }).injectSeaoCustom(this.elements.suggestContainerSearchDiv).html(this._lang('Enter the user name'));
        this.elements.searchText= scriptJquery.crtEle('input', {
          'type':'text',
          'id' :'aff_mobile_aft_search',
          'autocomplete' : 'off'
        }).injectSeaoCustom(this.elements.suggestContainerSearchDiv);
        
        scriptJquery.crtEle('button', {
          'class' :'',
          'type': 'button',
        }).injectSeaoCustom(this.elements.suggestContainerSearchDiv).html(this._lang('Search')).click(this.search.bind(this));
        
        scriptJquery.crtEle('a', {        
          'class':'aaf-add-friend-close',
          'href' : 'javascript:void(0);',
        }).injectSeaoCustom(this.elements.suggestContainerSearchDiv).click(this.toggleEvent.bind(this)).html(this._lang('Close'));
        
        this.elements.suggestContainerSearchListDiv= scriptJquery.crtEle('div', {          
          }).injectSeaoCustom(this.elements.suggestContainer); 
        
        this.elements.loading = scriptJquery.crtEle('div', {
          'class' :'add_friend_suggest_container_loading',
        }).html('<img src="application/modules/Seaocore/externals/images/core/loading.gif" alt="Loading" style="margin-top:10px;" />');
        // Submit
        composer.on('editorSubmit', this.submit.bind(this));       
       
      }
         
      
      return this;
    }

    this.detach = function() {
      return this;
    }
    this.toggleEvent = function(){
      scriptJquery(".stchekin_suggest_container").each(function(el){
        if(el.hasClass("dblock")){
          el.toggleClass('dnone');
          el.toggleClass('dblock'); 
        }
      });
      
      this.elements.suggestContainer.toggleClass('aaf_disable');
      this.elements.suggestContainer.toggleClass('aaf_enable');
      
      if(this.elements.suggestContainer.hasClass("aaf_enable")){
        if(this.elements.searchText)
          this.elements.searchText.val('');       
        this.getFriends();
      }
    }
    this.loading =function(){
      this.elements.suggestContainerSearchListDiv.empty();     
      this.elements.loading.injectSeaoCustom(this.elements.suggestContainerSearchListDiv); 
    }
    this.getFriends =function(params) {
      var self=this;      
      this.loading();
      var req = scriptJquery.ajax({
        url : en4.core.baseUrl + 'advancedactivity/friends/suggest-mobile',
        data :scriptJquery.extend(params, {
          'format' : 'html',
           'subject' : en4.core.subject.guid
         
        }),
        success : function(responseTree, responseElements, responseHTML, responseJavaScript) {
          self.elements.suggestContainerSearchListDiv.innerHTML =responseHTML;
          scriptJquery(".aaf_mobile_add_tag").each(function(el){
            el.on('click', self.addTag.bind(self));
          }); 
          scriptJquery(".aff_list_pagination").each(function(el){
            el.on('click', self.searchLink.bind(self));
          });
          scriptJquery(".aff_list_pagination_select").each(function(el){
            el.on('change', self.searchSelect.bind(self));
          });
          
        }

      });
      en4.core.request.send(req);
      
    }
    this.search = function(){    
      this.getFriends({
        'page' : 1,
        'search': this.elements.searchText.value
      });
    }
    this.searchLink = function(event){
      var el = scriptJquery(event.target);     
      this.getFriends({
        'page': el.attr("rev"),
        'search': this.elements.searchText.value
      });
    }
    this.searchSelect = function(event){
      var el = scriptJquery(event.target);
      this.getFriends({
        'page': el.val(),
        'search': this.elements.searchText.val()
      });      
    }
    
    this.addTag = function(event){
      var el = scriptJquery(event.target);
      var id = el.attr("rel");
      var label = el.get("rev");
      var self = this;
      
      if(this.tag_ids ==""){
        this.elements.tagcontainer = scriptJquery.crtEle('div', {
          'class':'aaf-add-friend-tagcontainer'
        });
        var tagspan = scriptJquery.crtEle('span', {        
          'class' : 'aff-tag-with',
          // 'html':this._lang('with:')
        }).injectSeaoCustom(this.elements.tagcontainer).html(this._lang('with:'));      
        this.elements.tagcontainer.injectSeaoCustom(this.getComposer().getMenu(),'before');
        this.tag_ids = id;
      }else {
        if(this.hasTagged(id))
          return;
        this.tag_ids = this.tag_ids+','+id;
      }
      
      var tagspan = scriptJquery.crtEle('span', {        
        'class' : 'tag',
        'html':label
      });
     
      scriptJquery.crtEle('a', {
        'html':'X',
        'rel':id,
        'href' : 'javascript:void(0);',         
        // 'events' : {
        //   'click' : self.removeTag.bind(this)
        // }
      }).injectSeaoCustom(tagspan).click(self.removeTag.bind(this));
      
      tagspan.injectSeaoCustom(this.elements.tagcontainer);      
    }
    this.removeTag = function(event){
      var el = scriptJquery(event.target);
      var id = el.attr("rel");
      if(this.hasTagged(id)){
        el.parent().remove();
        var toValueArray = this.tag_ids.split(",");
        var toValueIndex=0;
        for (var i = 0; i < toValueArray.length; i++){
          if (toValueArray[i]==id) toValueIndex =i;
        }
   
        toValueArray.splice(toValueIndex, 1);
        
        if(toValueArray.length >0){
          this.tag_ids = toValueArray.join();
        }else{
          this.tag_ids='';
          this.elements.tagcontainer.remove();
        }
      }
    }
    this.hasTagged = function(id){
      
      var toValueArray = this.tag_ids.split(",");
      var hasTagged=false;
      for (var i = 0; i < toValueArray.length; i++){
        if (toValueArray[i]==id) {
          hasTagged = true;
          break;          
        }
      }
      return hasTagged;
    }
    this.submit =function(){
     
      this.makeFormInputs({
        toValues: this.tag_ids

      });           
    }
 
    this.makeFormInputs = function(data) {    
      $H(data).each(function(value, key) {
        this.setFormInputValue(key, value);
      }.bind(this));
    }
    // make tag hidden input and set value into composer form
    this.setFormInputValue = function(key, value) {
     
      var elName = 'aafComposerForm' + key.capitalize();
      var composerObj=this.getComposer();
      if( !composerObj.elements.has(elName) ) {     
        composerObj.elements.attr(elName, scriptJquery.crtEle('input', {
          'type' : 'hidden',
          'name' :  key,
          'value' : value || ''
        }).injectSeaoCustom(composerObj.getInputArea()));
      }
      composerObj.elements.get(elName).val(value);
    }
  };

  
})(); // END NAMESPACE
