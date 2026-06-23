<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Advancedactivity
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: profile-content-tabs.tpl 6590 2012-26-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php

    $allowedModules = Engine_Api::_()->getApi('settings','core')->getSetting('aaf.allowed.buysell.content', array('user'));
    $coreApi = Engine_Api::_()->core();
    if($coreApi->hasSubject()){
        $type = ($coreApi->getSubject()->getType() == 'sitereview_listing') ? 'sitereview_listingtype_' . $coreApi->getSubject()->listingtype_id : $coreApi->getSubject()->getType();
    }else{
        $type = 'user';
    }
    if(!engine_in_array($type,$allowedModules)){
      return;
    }
?>
<script type="text/javascript">
  var tabProfileContainerSwitch = function(element, force) {
    element = scriptJquery(element);
    console.log(element)
    if (en4.core.request.isRequestActive() && !force)
      return;
    if (element.prop("tagName").toLowerCase() == 'a') {
      element = element.closest('li');
    }
    var myContainer = element.closest('.aaf_tabs_feed').parent();
    myContainer.find('ul > li').removeClass('aaf_tab_active');
    element.parent('li').parent('ul').children().removeClass();
    element.parent('li').addClass("aaf_tab_active");   

     element.attr('class').split(' ').forEach(function(className) {
      className = className.trim();
      if (className.match(/^tab_[0-9]+$/)) {
        element.addClass('aaf_tab_active');

      }
    });
  }
  var activeAAFAllTAb = function() {
    if (scriptJquery('#update_advfeed_blink').length)
      scriptJquery('#update_advfeed_blink').css( 'display', 'none' );
    var element = scriptJquery('#tab_advFeed_everyone');
    // if (element.tagName.toLowerCase() == 'a') {
    //   element = element.closest('li');
    // }

    var myContainer = element.closest('.aaf_tabs_feed').parent();

    //  myContainer.getChildren('div:not(.tabs_alt)').css('display', 'none');
    myContainer.find('ul > li').removeClass('aaf_tab_active');
    scriptJquery(element).parent('li').parent('ul').children().removeClass();
    scriptJquery(element).parent('li').addClass("aaf_tab_active"); 
    // element.attr('class').split(' ').each(function(className) {
    //   className = className.trim();
    //   if (className.match(/^tab_[0-9]+$/)) {
    //     //    myContainer.getChildren('div.' + className).css('display', null);
    //     element.addClass('aaf_tab_active');
    //   }
    // });
  }
</script>
<?php $authorizationApi = Engine_Api::_()->authorization(); ?>
<div class="aaf_tabs_feed">
  <div class="aaf_tabs_loader" style="display: none;" id="aaf_tabs_loader">
    <img alt="Loading" src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif" align="left" />
  </div>
  <ul class="aaf_tabs_apps_feed">
    <li class="tab_1"> 	
      <a href="javascript:void(0);"   onclick="javascript: tabProfileContainerSwitch(this);
    getTabBaseContentFeed('owner', '0');
    scriptJquery('#feed-update').empty();
    scriptJquery('#feed-update').css( 'display', 'none' );" title="<?php //echo $this->subject()->getTitle() ?>">
        <?php
        if (($this->subject()->getType() === 'user') || ($this->subject()->getType() === 'sitepage_page' && Engine_Api::_()->sitepage()->isFeedTypePageEnable()) || ($this->subject()->getType() === 'sitebusiness_business' && Engine_Api::_()->sitebusiness()->isFeedTypeBusinessEnable() || ($this->subject()->getType() === 'sitegroup_group' && Engine_Api::_()->sitegroup()->isFeedTypeGroupEnable()) || ($this->subject()->getType() === 'sitestore_store' && Engine_Api::_()->sitestore()->isFeedTypeStoreEnable()))
        ):
          echo $this->subject()->getTitle();
        else:
//           echo ($this->subject()->getType() === 'siteevent_event' ? $this->translate("Leaders") : $this->translate("Owner")) . " (" . $this->string()->truncate($this->subject()->getTitle(), 15) . ")";



          echo ($this->subject()->getType() === 'siteevent_event' ? $this->translate("Leaders %s", " (" . $this->string()->truncate($this->subject()->getTitle(), 15) . ")") : $this->translate("Owner %s", " (" . $this->string()->truncate($this->subject()->getTitle(), 15) . ")")) ;


        endif;
        ?>  
      </a>
    </li>
    <?php if ($this->subject()->getType() === 'siteevent_event' ): ?>
      <li class="tab_2">
        <a href="javascript:void(0);"   onclick="javascript: tabProfileContainerSwitch(this);
      getTabBaseContentFeed('membership', '0');
      scriptJquery('#feed-update').empty();"  title="<?php echo  $this->translate("Guests")  ?>"><?php echo  $this->translate("Guests")  ?></a>
      </li>   
    <?php elseif ($this->viewer()->getIdentity() && ($this->subject()->getType() != 'user')): ?>	
      <li class="tab_2">
        <a href="javascript:void(0);"   onclick="javascript: tabProfileContainerSwitch(this);
      getTabBaseContentFeed('membership', '0');
      scriptJquery('#feed-update').empty();" <?php echo  $this->translate("Friends") ?> ><?php echo  $this->translate("Friends") ?></a>
      </li>   
<?php endif; ?>
<?php if (engine_in_array($type,$allowedModules) && $authorizationApi->isAllowed('advancedactivity_feed', $this->viewer, 'aaf_advertise_enable')) : ?> 
        <li class="tab_3">        
          <a href="javascript:void(0);"   onclick="javascript: tabProfileContainerSwitch(this);
        getTabBaseContentFeed('advertise', '0');
        scriptJquery('#feed-update').empty();" title="<?php echo $this->translate("BuySell") ?>"><?php echo $this->translate("BuySell") ?></span></a>
        </li>
<?php endif; ?>
<?php if ($this->subject()->getType() === 'user' && ($this->viewer()->getIdentity() == $this->subject()->getIdentity())) : ?>
   
    <?php $statusBoxOptions = $this->settings('advancedactivity.composer.options', array("withtags", "emotions", "userprivacy", "webcam", "postTarget","schedulePost")); ?>
    <?php if ($authorizationApi->isAllowed('advancedactivity_feed', $this->viewer, 'aaf_schedule_post_enable') && engine_in_array('schedulePost',$statusBoxOptions)) : ?>
    
        <li class="tab_4">        
          <a href="javascript:void(0);"   onclick="javascript: tabProfileContainerSwitch(this);
        getTabBaseContentFeed('schedule_post', '0');
        scriptJquery('#feed-update').empty();" title="<?php echo $this->translate("Scheduled Posts") ?>"><?php echo $this->translate("Scheduled Post") ?></a>
        </li>
    <?php endif; ?>
    <li class="tab_5">        
      <a href="javascript:void(0);"   onclick="javascript: tabProfileContainerSwitch(this);
    getTabBaseContentFeed('hidden_post', '0');
    scriptJquery('#feed-update').empty();" title="<?php echo $this->translate("Hidden Post") ?>"><?php echo $this->translate("Hidden Post") ?></a>
    </li>
    <?php if ($authorizationApi->isAllowed('advancedactivity_feed', $this->viewer, 'aaf_memories_enable')) : ?>
    <li class="tab_6" id="tab_memories">        
          <a href="javascript:void(0);"   onclick="javascript: tabProfileContainerSwitch(this);
        getTabBaseContentFeed('memories', '0');
        scriptJquery('#feed-update').empty();" title="<?php echo $this->translate("On this day") ?>"><?php echo $this->translate("On this day") ?></a>
        </li>
    <?php endif; ?>
<?php endif; ?>
    <?php $allowPin = Engine_Api::_()->authorization()->isAllowed('advancedactivity_feed', $this->viewer(), 'aaf_pinunpin_enable');
    if (0 && $allowPin) : ?>
    <li class="tab_6" id="tab_pinfeed">        
          <a href="javascript:void(0);"   onclick="javascript: tabProfileContainerSwitch(this);
        getTabBaseContentFeed('pinfeed', '0');
        scriptJquery('#feed-update').empty();" title="<?php echo $this->translate("Pin Feed") ?>"><?php echo $this->translate("Pin Feed") ?></a>
        </li>
    <?php endif; ?>    
    <li class="tab_7 aaf_tab_active" id="tab_advFeed_everyone">        
      <a href="javascript:void(0);"   onclick="javascript: tabProfileContainerSwitch(this);
    getTabBaseContentFeed('all', '0');
    scriptJquery('#feed-update').empty();" title="<?php echo $this->translate("Everyone") ?>"><?php echo $this->translate("Everyone") ?><span id="update_advfeed_blink" class="notification_star"></span></a>
    </li>
  </ul> 	
</div>
<?php if(!empty($this->onthisday)): ?>
  <script type="text/javascript">
    en4.core.runonce.add(function(){
        (function(){
         tabProfileContainerSwitch(scriptJquery('#tab_memories'));   
        getTabBaseContentFeed('memories', '0');    
         }).delay(5000);  
    });
  </script>
<?php endif; ?>