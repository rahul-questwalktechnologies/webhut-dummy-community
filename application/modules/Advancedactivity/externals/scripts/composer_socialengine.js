/* $Id: composer_socialengine.js 2012-26-01 00:00:00Z SocialEngineAddOns Copyright 2011-2012 BigStep
Technologies Pvt. Ltd. $ */


Composer.Plugin.Socialengine = function(options){

  this.__proto__ = new Composer.Plugin.Interface(options);

  this.name = 'advanced_socialengine';

  this.options = {
    title : 'Publish this on Socialengine',
    lang : {
        'Publish this on Socialengine': 'Publish this on Socialengine'
    },
    requestOptions : false,
    fancyUploadEnabled : false,
    fancyUploadOptions : {}
  }

  this.initialize = function(options) {
    this.elements = new Hash(this.elements);
    this.params = new Hash(this.params);
    this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
  }

  this.attach  = function() {
    this.elements.spanToggle = scriptJquery.crtEle('span', { 
      'id' : 'composer_socialengine_toggle',
      'class' : 'composer_socialengine_toggle',
      'href'  : 'javascript:void(0);',
      // 'events' : {
      //   'click' : this.toggle.bind(this)
      // },
      'css': 'background-position:right !important;padding-right:15px;'
    }).click(this.toggle.bind(this));

    this.elements.formCheckbox = scriptJquery.crtEle('input', {
      'id'    : 'compose-socialengine-form-input',
      'class' : 'compose-form-input',
      'type'  : 'checkbox',
      'name'  : 'post_to_socialengine',
      // 'style' : 'display:block;',
      // 'events' : {
      //   'click' : this.toggle_checkbox.bind(this)
      // }
    }).click(this.toggle_checkbox.bind(this)).css('display','block');
    
    this.elements.spanTooltip = scriptJquery.crtEle('span', {
      'for' : 'compose-socialengine-form-input',
      'class' : 'composer_socialengine_tooltip',
      // 'html' : this.options.lang['Publish this on Socialengine']
      
    }).html(this.options.lang['Publish this on Socialengine']);

    this.elements.formCheckbox.injectSeaoCustom(this.elements.spanToggle);
    this.elements.spanTooltip.injectSeaoCustom(this.elements.spanToggle);
    this.elements.spanToggle.injectSeaoCustom(scriptJquery('#advanced_compose-menu'));

    //this.parent();
    //this.makeActivator();
    return this;
  }

  this.detach = function() {
    this.__proto__.detach.call(this);
    return this;
  }

  this.toggle = function(event) { 
    scriptJquery('#compose-socialengine-form-input').attr('checked', !scriptJquery('#compose-socialengine-form-input').attr('checked'));
    
    event.target.toggleClass('composer_socialengine_toggle_active');
    composeInstance.plugins['advanced_socialengine'].active=true;
    setTimeout(function(){
      composeInstance.plugins['advanced_socialengine'].active=false;
    }, 300);
  }
  
  this.toggle_checkbox = function(event) { 
   
    scriptJquery('#compose-socialengine-form-input').attr('checked', !scriptJquery('#compose-socialengine-form-input').attr('checked'));
    scriptJquery('#compose-socialengine-form-input').parentNode.toggleClass('composer_socialengine_toggle_active');
    composeInstance.plugins['advanced_socialengine'].active=true;
    setTimeout(function(){
      composeInstance.plugins['advanced_socialengine'].active=false;
    }, 300);
  }
  
  
};