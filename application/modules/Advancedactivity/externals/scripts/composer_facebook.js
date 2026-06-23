/* $Id: composer_facebook.js 2012-26-01 00:00:00Z SocialEngineAddOns Copyright 2011-2012 BigStep
Technologies Pvt. Ltd. $
 */


Composer.Plugin.AdvFacebook = function(options){

    this.__proto__ = new Composer.Plugin.Interface(options);

  this.name = 'advanced_facebook';

  this.options = {
    title : 'Publish this on Facebook',
    lang : {
        'Publish this on Facebook': 'Publish this on Facebook',
				'Do not publish this on Facebook': 'Do not publish this on Facebook'
    },
    requestOptions : false,
    fancyUploadEnabled : false,
    fancyUploadOptions : {}
  };

  this.initialize = function(options) { 
    this.elements = new Hash(this.elements);
    this.params = new Hash(this.params);
    this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
    // this.parent(options);
		
  }

  this.attach = function() {
    console.log('Composer.Plugin.AdvFacebook')

    this.elements.spanToggle = scriptJquery.crtEle('span', {
      'id'    : 'composer_facebook_toggle',
      'class' : 'composer_facebook_toggle',
      'href'  : 'javascript:void(0);',
      // 'events' : {
      //   'click' : this.toggle.bind(this)
      // },
      // 'css': 'background-position:right !important;padding-right:15px;'
    }).css('background-position','right !important;padding-right:15px;').click(this.toggle.bind(this));

    this.elements.formCheckbox = scriptJquery.crtEle('input', {
      'id'    : 'compose-facebook-form-input',
      'class' : 'compose-form-input',
      'type'  : 'checkbox',
      'name'  : 'post_to_facebook',
      // 'style' : 'display:none;',
      // 'events' : {
      //   'click' : this.toggle_checkbox.bind(this)
      // }
    }).css('display','none').click(this.toggle_checkbox.bind(this));
    this.elements.formCheckbox_fbprofile = scriptJquery.crtEle('input', {
      'id'    : 'post-facebook-profile',      
      'type'  : 'hidden',
      'name'  : 'post_to_facebook_profile',
      'value' :  true
    });
    this.elements.formCheckbox_fbpage = scriptJquery.crtEle('input', {
      'id'    : 'post-facebook-page',      
      'type'  : 'hidden',
      'name'  : 'post_to_facebook_page',
      'value' : true
    });
    
    this.elements.spanTooltip = scriptJquery.crtEle('span', {
      'for' : 'compose-facebook-form-input',
      'class' : 'aaf_composer_tooltip',
      // 'html' : this.options.lang['Publish this on Facebook'] + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />'
			
      
    }).html(this.options.lang['Publish this on Facebook'] + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />');

    this.elements.formCheckbox.injectSeaoCustom(this.elements.spanToggle);
    this.elements.formCheckbox_fbpage.injectSeaoCustom(this.elements.spanToggle);
    this.elements.formCheckbox_fbprofile.injectSeaoCustom(this.elements.spanToggle);
    this.elements.spanTooltip.injectSeaoCustom(this.elements.spanToggle);
    this.elements.spanToggle.injectSeaoCustom(scriptJquery('#advanced_compose-menu'));

    //this.parent();
    //this.makeActivator();
    return this;
  }

  this.detach = function() {
    this.__proto__.detach.call(this);
    // this.parent();
    return this;
  }

  this.toggle = function(event) { 
    if (fb_loginURL == '') {
    scriptJquery('#compose-facebook-form-input').attr('checked', !scriptJquery('#compose-facebook-form-input').attr('checked'));
    
    scriptJquery(event.target).toggleClass('composer_facebook_toggle_active');
    composeInstance.plugins['advanced_facebook'].active=true;
    setTimeout(function(){
      composeInstance.plugins['advanced_facebook'].active=false;
    }, 300);
		 
		 if (!scriptJquery(event.target).hasClass('composer_facebook_toggle_active')) { 
				this.elements.spanTooltip.html(this.options.lang['Publish this on Facebook'] + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />');
		 }
		 else {  
       var subjectPostFBArray = ['sitepage_page', 'sitebusiness_business', 'sitegroup_group', 'sitestore_store'];
       if(en4.core.subject && subjectPostFBArray.indexOf(en4.core.subject.type) != -1) {  
          var subjectName = en4.core.subject.type.split('_');
          if(subjectName[1] == 'group')
             var contenttype = '<a href="'+ fblinkedpage +'" target="_blank">' + en4.core.language.translate('Group') + '</a>';
           else
             var contenttype = '<a href="'+ fblinkedpage +'" target="_blank">' + en4.core.language.translate('Page') + '</a>';;
          //CHECK IF THE ADMIN IS ALLOWED TO PUBLISH ON FACEBOOK OR NOT.
          if(fbpublishconfirmbox != null && fbpublishconfirmbox != 'undefined') 
            //fbpublishconfirmbox = fbpublishconfirmbox.split('-');
          if(fbpublishconfirmbox == '1-1-2' ) {
            scriptJquery('#post-facebook-page').val(true);
            scriptJquery('#post-facebook-profile').val(true);
            responseHTML = '<div><h3 class="mbot10">' + en4.core.language.translate('Choose places to publish on Facebook') +'</h3></div> <div><input type="checkbox" id="post-facebook-page-temp" class="compose-form-input " name="post_to_facebook_page_temp" onclick="scriptJquery(\'post-facebook-page\').value= scriptJquery(\'post-facebook-page-temp\').get(\'checked\')" checked="checked"><span>' + en4.core.language.translate('Publish this post on Facebook %1s linked with this %2s.', contenttype, subjectName[1].capitalize()) + '</span><br /><input type="checkbox" id="post-facebook-profile-temp" class="compose-form-input " name="post_to_facebook_profile_temp" onclick="scriptJquery(\'post-facebook-profile\').value= scriptJquery(\'post-facebook-profile-temp\').get(\'checked\')" checked="checked"><span>'+ en4.core.language.translate('Publish this post on my Facebook Timeline.') + '</span></div><br /><div class="form-wrapper buttons-wrapper"><button onclick="SmoothboxSEAO.close();">' + en4.core.language.translate('Done') + '</button></div>'
            SmoothboxSEAO.open('<div id="siteevent_dayevents" style="width:550px;">'+ responseHTML + '</div>');
          }
          else {
            this.elements.formCheckbox_fbpage.remove();
            this.elements.formCheckbox_fbprofile.remove();
          }
       }
			 this.elements.spanTooltip.html(this.options.lang['Do not publish this on Facebook'] + '<img alt="" src="application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />');
		 }
    } 
  },
  
  this.toggle_checkbox = function(event) {    
    scriptJquery('#compose-facebook-form-input').attr('checked', !scriptJquery('#compose-facebook-form-input').attr('checked'));
    scriptJquery('#compose-facebook-form-input').parentNode.toggleClass('composer_facebook_toggle_active');
    composeInstance.plugins['advanced_facebook'].active=true;
    setTimeout(function(){
      composeInstance.plugins['advanced_facebook'].active=false;
    }, 300);
  }

  this.initialize(options);
};