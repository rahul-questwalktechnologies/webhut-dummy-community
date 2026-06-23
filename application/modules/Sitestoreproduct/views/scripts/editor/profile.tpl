<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: profile.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<script type="text/javascript">
  var srtabContainerSwitch = window.srtabContainerSwitch= function(element) {
    if( element.prop('tagName').toLowerCase() == 'a' ) {
      element = element.parents('li');
    }
    var myContainer = element.parents('.tabs_parent').parent();
    myContainer.find('ul > li').removeClass('active');
    element.attr('class').split(' ').forEach(function(className){
      className = className.trim();
      if( className.match(/^tab_[0-9]+$/) ) {
        element.addClass('active');
        window.location.hash='sr_sitestoreproduct_'+className;
      }
    });
  }
  en4.core.runonce.add(function() {
    var myContainer = scriptJquery('#main_tabs').parents('.tabs_parent').parent();
    myContainer.children('div:not(.tabs_alt)').css('display', null);
    myContainer.children('div:not(.tabs_alt)').each(function(){
      const el = this;
      el.attr('class').split(' ').forEach(function(className){
        className = className.trim();
        if( className.match(/^tab_[0-9]+$/) ) {
          var liContent=scriptJquery('#main_tabs').find('li.' + className);
          var link=liContent.find('a');
            if(link==null)
              link=liContent;
          var onClick=link.attr('onclick');
          if(onClick){
            link.attr('onclick','sr'+onClick);
          }
          var html= link.html();
          scriptJquery.crtEle('h3',{
            'id':'sr_sitestoreproduct_'+className,
            'class':'sr_sitestoreproduct_tab_heading',
            'html':link.html()
          }).top(el);
         
        }
      });
    });
  });
</script>
