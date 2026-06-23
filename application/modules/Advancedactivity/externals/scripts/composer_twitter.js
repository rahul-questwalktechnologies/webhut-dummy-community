/* $Id: composer_twitter.js 2012-26-01 00:00:00Z SocialEngineAddOns Copyright 2011-2012 BigStep Technologies
Pvt. Ltd. $
 */


Composer.Plugin.AdvTwitter = function(options){

  this.__proto__ = new Composer.Plugin.Interface(options);


  this.name = 'advanced_twitter';

  this.options = {
    title : 'Publish this on Twitter',
    lang : {
        'Publish this on Twitter': 'Publish this on Twitter',
				'Do not publish this on Twitter': 'Do not publish this on Twitter'
    },
    requestOptions : false,
    fancyUploadEnabled : false,
    fancyUploadOptions : {}
  };

  this.initialize = function(options) {
    this.elements = new Hash(this.elements);
    this.params = new Hash(this.params);
    // this.parent(options);
    this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
  },

  this.attach = function() {
    this.elements.spanToggle = scriptJquery.crtEle('span', { 
      'id' : 'composer_twitter_toggle',
      'class' : 'composer_twitter_toggle',
      'href'  : 'javascript:void(0);',
      // 'events' : {
      //   'click' : this.toggle.bind(this)
      // }
    }).click(this.toggle.bind(this));

    this.elements.formCheckbox = scriptJquery.crtEle('input', {
      'id'    : 'compose-twitter-form-input',
      'class' : 'compose-form-input',
      'type'  : 'checkbox',
      'name'  : 'post_to_twitter',
      // 'style' : 'display:none;',
      // 'events' : {
      //   'click' : this.toggle_checkbox.bind(this)
      // }
      
    }).css('display','none').click(this.toggle_checkbox.bind(this));
    
    this.elements.spanTooltip = scriptJquery.crtEle('span', {
      'for' : 'compose-twitter-form-input',
      'class' : 'aaf_composer_tooltip',
      // 'html' : this.options.lang['Publish this on Twitter'] + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />'
    }).html(this.options.lang['Publish this on Twitter'] + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />');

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
    if (tweet_loginURL == '') {
      scriptJquery('#compose-twitter-form-input').attr('checked', !scriptJquery('#compose-twitter-form-input').attr('checked'));
      scriptJquery(event.target).toggleClass('composer_twitter_toggle_active');
      composeInstance.plugins['advanced_twitter'].active = true;
      setTimeout(function(){
        composeInstance.plugins['advanced_twitter'].active = false;
      }, 300);
			if (!scriptJquery(event.target).hasClass('composer_twitter_toggle_active')) { 
				this.elements.spanTooltip.html(this.options.lang['Publish this on Twitter'] + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />');
		 }
		 else {
			 this.elements.spanTooltip.html(this.options.lang['Do not publish this on Twitter'] + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />');
		 }
    }
  },
  
  this.toggle_checkbox = function(event) { 
    
    scriptJquery('#compose-twitter-form-input').set('checked', !scriptJquery('#compose-twitter-form-input').attr('checked'));
    scriptJquery('#compose-twitter-form-input').parentNode.toggleClass('composer_twitter_toggle_active');
    composeInstance.plugins['advanced_twitter'].active = true;
    setTimeout(function(){
      composeInstance.plugins['advanced_twitter'].active = false;
    }, 300);
    
  }
  this.initialize(options);
};
