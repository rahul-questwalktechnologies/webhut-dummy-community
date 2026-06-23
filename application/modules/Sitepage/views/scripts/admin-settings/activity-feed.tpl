<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: activity-feed.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2 class="fleft"><?php echo $this->translate('Directory / Pages Plugin'); ?></h2>
<?php include APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/manageExtensions.tpl'; ?>
<?php if (engine_count($this->navigation)): ?>
  <div class='seaocore_admin_tabs clr'>
  <?php
  // Render the menu
  //->setUlClass()
  echo $this->navigation()->menu()->setContainer($this->navigation)->render()
  ?>
</div>
<?php endif; ?>

<?php if(!$this->isAAFModule):?>
<div class="tip">
  <span>
    <?php echo $this->translate('If you have the Advanced Activity Feeds installed on your website, then you are saved from many of the configuration options below as that plugin automatically takes care of them. That plugin also provides many more advanced and useful features for activity feeds.',"<a href='http://www.socialengineaddons.com/socialengine-advanced-activity-feeds-wall-plugin' target='_blank' >Advanced Activity Feeds / Wall Plugin</a>");?>
  </span>
</div>
<?php endif;?>


  <div class='clear sitepage_settings_form'>
    <div class='settings'>
    <?php echo $this->form->render($this); ?>
  </div>
</div>
<script type="text/javascript">
  function faq_show(id) {
    if(document.getElementById(id).style.display == 'block') {
      document.getElementById(id).style.display = 'none';
    } else {
      document.getElementById(id).style.display = 'block';
    }
  }
  window.addEventListener('DOMContentLoaded', function() {

    showEditingOptions("sitepagefeed_likepage_dummy-wrapper",'<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.feed.type', 0); ?>');
    var feedTypeVale='<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagefeed.likepage.dummy', 'c') ?>';
    if(feedTypeVale=='a'){
      showTips('tip_like_widget','like');
    }else if(feedTypeVale=='b' || feedTypeVale=='c'){
      showTips('tip_like_faq','like');
        if(feedTypeVale=='c' && document.getElementById('faq_37'))
         document.getElementById('faq_37').style.display = 'block';
    }

  });
  function showEditingOptions(id,value) {
    if(document.getElementById(id)) {
      if(value==0)
        document.getElementById(id).style.display = 'none';
      else
        document.getElementById(id).style.display = 'block';
    }
  }

  function showTips(id,type){
    if(document.getElementById(id)) {     
        document.getElementById('faq_37').style.display = 'none';
        document.getElementById('tip_like_widget').style.display = 'none';
        document.getElementById('tip_like_faq').style.display = 'none';
        document.getElementById(id).style.display = 'block';
    }
  }

  function openSmoothboxFeed(url){    
    Smoothbox.open( url);
  }
</script>