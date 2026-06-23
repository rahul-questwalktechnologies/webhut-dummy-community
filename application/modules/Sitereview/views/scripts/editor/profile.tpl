<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: profile.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<script type="text/javascript">
  var srtabContainerSwitch = window.srtabContainerSwitch= function(element) {
    // if( element.tagName.toLowerCase() == 'a' ) {
    //   element = element.closest('li');
    // }
    var myContainer = element.closest('.tabs_parent').parent();
    myContainer.find('ul > li').removeClass('active');
    element.attr('class').split(' ').forEach(function(className){
      className = className.trim();
      if( className.match(/^tab_[0-9]+$/) ) {
        element.addClass('active');
        window.location.hash='sr_'+className;
      }
    });
  }
  en4.core.runonce.add(function() {
    var myContainer = scriptJquery('#main_tabs').closest('.tabs_parent').parent();
    myContainer.children('div:not(.tabs_alt)').css('display', 'block');
    myContainer.children('div:not(.tabs_alt)').each(function(i,el){
      el = scriptJquery(el);
      el.attr('class').split(' ').each(function(i,className){
        className = className.trim();
        if( className.match(/^tab_[0-9]+$/) ) {
          var liContent=scriptJquery('#main_tabs').find('li.' + className);
          var link=liContent.find('a');
            if(link==null)
              link=liContent;
          var onClick=link.attr('onclick');
          if(onClick){
            link.set('onclick','sr'+onClick);
          }
          var html= link.html();
          scriptJquery.crtEle('h3',{
            'id':'sr_'+className,
            'class':'sr_tab_heading',
            'html':link.html()
          }).injectSeaoCustom(el, 'top');
         
        }
      });
    });
  });
</script>
