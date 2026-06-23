/* $Id: composer_linkedin.js 2012-26-01 00:00:00Z SocialEngineAddOns Copyright 2011-2012 BigStep
Technologies Pvt. Ltd. $
 */


Composer.Plugin.AdvLinkedin = function(options){

  this.__proto__ = new Composer.Plugin.Interface(options);


  this.name = 'advanced_linkedin';

  this.options = {
    title : 'Publish this on LinkedIn',
    lang : {
        'Publish this on LinkedIn': 'Publish this on LinkedIn',
				'Do not publish this on LinkedIn': 'Do not publish this on LinkedIn'
    },
    requestOptions : false,
    fancyUploadEnabled : false,
    fancyUploadOptions : {}
  }

  this.initialize = function(options) {
    this.elements = new Hash(this.elements);
    this.params = new Hash(this.params);
    // this.parent(options);
    this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));

  }

  this.attach = function() {
    this.elements.spanToggle = scriptJquery.crtEle('span', {
      'id'    : 'composer_linkedin_toggle',
      'class' : 'composer_linkedin_toggle',
      'href'  : 'javascript:void(0);',
      // 'events' : {
      //   'click' : this.toggle.bind(this)
      // },
      // 'css': 'background-position:right !important;padding-right:15px;'
    }).css('background-position','right !important;padding-right:15px;').click(this.toggle.bind(this));

    this.elements.formCheckbox = scriptJquery.crtEle('input', {
      'id'    : 'compose-linkedin-form-input',
      'class' : 'compose-form-input',
      'type'  : 'checkbox',
      'name'  : 'post_to_linkedin',
      // 'style' : 'display:none;',
      // 'events' : {
      //   'click' : this.toggle_checkbox.bind(this)
      // }
    }).css('display','none;').click(this.toggle_checkbox.bind(this));
    
    this.elements.spanTooltip = scriptJquery.crtEle('span', {
      'for' : 'compose-linkedin-form-input',
      'class' : 'aaf_composer_tooltip',
      // 'html' : this.options.lang['Publish this on LinkedIn'] + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />'
			
      
    }).html(this.options.lang['Publish this on LinkedIn'] + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />');

    this.elements.formCheckbox.injectSeaoCustom(this.elements.spanToggle);
    this.elements.spanTooltip.injectSeaoCustom(this.elements.spanToggle);
    this.elements.spanToggle.injectSeaoCustom(scriptJquery('#advanced_compose-menu'));

    //this.parent();
    //this.makeActivator();
    return this;
  }

  this.detach = function() {
    // this.parent();
    this.__proto__.detach.call(this);
    return this;
  }

  this.toggle = function(event) { 
    if (linkedin_loginURL == '') {
    scriptJquery('#compose-linkedin-form-input').set('checked', !scriptJquery('#compose-linkedin-form-input').attr('checked'));
    
    event.target.toggleClass('composer_linkedin_toggle_active');
    composeInstance.plugins['advanced_linkedin'].active=true;
    setTimeout(function(){
      composeInstance.plugins['advanced_linkedin'].active=false;
    }, 300);
		
		if (!event.target.hasClass('composer_linkedin_toggle_active')) { 
				this.elements.spanTooltip.html(this.options.lang['Publish this on LinkedIn'] + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />');
		 }
		 else {
			 this.elements.spanTooltip.html(this.options.lang['Do not publish this on LinkedIn'] + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />');
		 }
    } 
  },
  
  this.toggle_checkbox = function(event) { 
   
    scriptJquery('#compose-linkedin-form-input').set('checked', !scriptJquery('#compose-linkedin-form-input').attr('checked'));
    scriptJquery('#compose-linkedin-form-input').parentNode.toggleClass('composer_linkedin_toggle_active');
    composeInstance.plugins['advanced_linkedin'].active=true;
    setTimeout(function(){
      composeInstance.plugins['advanced_linkedin'].active=false;
    }, 300);
  }

  this.initialize(options);

};
