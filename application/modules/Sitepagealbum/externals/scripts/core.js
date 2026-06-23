/* $Id: core.js 2011-05-05 9:40:21Z SocialEngineAddOns $ */

en4.sitepagealbum = {

  composer : false,

  getComposer : function(){ 
    if( !this.composer ){
      this.composer = new en4.sitepagealbum.compose();
    }

    return this.composer;
  }

};



en4.sitepagealbum.compose = function(element, options){

  this.__proto__ = new Composer.Plugin.Interface({});

  this.name = 'sitepagephoto';

  this.active = false;

  this.options = {};

  this.frame = false;

  this.photo_id = false;

  this.initialize = function(element, options){ 
    if( !element ) element = scriptJquery('#activity-compose-sitepagephoto');
    this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
  }
  
  this.activate = function(){
    this.__proto__.activate.call(this);
    this.element.css('display','');
    scriptJquery('#activity-compose-sitepagephoto-input').css('display','');
    scriptJquery('#activity-compose-sitepagephoto-loading').css('display','none');
    scriptJquery('#activity-compose-sitepagephoto-preview').css('display','none')
    scriptJquery('#activity-form').on('beforesubmit', this.checkSubmit.bind(this));
    this.active = true;

    // @todo this is a hack
    scriptJquery('#activity-post-submit').css('display','none');
  }

  this.deactivate = function(){
    if( !this.active ) return;
    this.active = false
    this.photo_id = false;
    if( this.frame ) this.frame.destroy();
    this.frame = false;
    scriptJquery('#activity-compose-sitepagephoto-preview').empty();
    scriptJquery('#activity-compose-sitepagephoto-input').css('display','');
    this.element.css('display','none');;
    scriptJquery('#activity-form').removeEvent('submit', this.checkSubmit.bind(this));;

    // @todo this is a hack
    scriptJquery('#activity-post-submit').css('display','block');
    scriptJquery('#activity-compose-sitepagephoto-activate').css('display','');
    scriptJquery('#activity-compose-link-activate').css('display','');
  }

  this.process = function(){
    if( this.photo_id ) return;
    
    if( !this.frame ){
      this.frame = new IFrame({
        src : 'about:blank',
        name : 'albumSitepageComposeFrame',
        styles : {
          display : 'none'
        }
      });
      this.frame.inject(this.element);
    }

    scriptJquery('#activity-compose-sitepagephoto-input').css('display','none');
    scriptJquery('#activity-compose-sitepagephoto-loading').css('display','');
    scriptJquery('#activity-compose-sitepagephoto-form').target = 'albumSitepageComposeFrame';
    scriptJquery('#activity-compose-sitepagephoto-form').submit();
  }

  this.processResponse = function(responseObject){
    if( this.photo_id ) return;
    
    (scriptJquery.crtEle('img', {
      src : responseObject.src,
      styles : {
        //'max-width' : '100px'
      }
    })).inject(scriptJquery('#activity-compose-sitepagephoto-preview'));
    scriptJquery('#activity-compose-sitepagephoto-loading').css('display','none');
    scriptJquery('#activity-compose-sitepagephoto-preview').css('display','');
    this.photo_id = responseObject.photo_id;

    // @todo this is a hack
    scriptJquery('#activity-post-submit').css('display','block');
    scriptJquery('#activity-compose-sitepagephoto-activate').css('display','none');
    scriptJquery('#activity-compose-link-activate').css('display','none');
  }

  this.checkSubmit = function(event)
  {
    if( this.active && this.photo_id )
    {
      //event.stop();
      scriptJquery('#activity-form').attachment_type.val('sitepage_photo');
      scriptJquery('#activity-form').attachment_id.val(this.photo_id);
    }
  }
  this.initialize(options);
  
};