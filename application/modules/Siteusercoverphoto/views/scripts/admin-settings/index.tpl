<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteusercoverphoto
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2013-06-03 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2><?php echo $this->translate('User Profiles - Cover Photo, Banner & Site Branding Plugin'); ?></h2>

<?php if (engine_count($this->navigation)): ?>
  <div class='tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
  </div>
<?php endif; ?>

<?php if( !empty($this->getHostTypeArray) && is_array($this->getHostTypeArray) && COUNT($this->getHostTypeArray) ): ?>
<div id="dismiss_modules">
  <div class="seaocore-notice">
		<div class="seaocore-notice-icon">
			<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/notice.png" alt="Notice" />
		</div>
    <div style="float:right;">
      <button onclick="dismissNote();"><?php echo $this->translate('Dismiss'); ?></button>
    </div>
    <div class="seaocore-notice-text">
      <?php echo $this->translate("Note: It seems that this plugin has been used at multiple domains, because of which this plugin may not work properly on domain configures to use this plugin. Please find the list of other domains below :"); ?></br>
      <ul>
      <?php foreach( $this->getHostTypeArray as $getHostName ):
              if( $this->viewAttapt != $getHostName && !empty($getHostName)):
                echo '<li><b>' . $getHostName . '</b></li>';
              endif;      
             endforeach;
      ?>
      </ul>
      <?php echo $this->translate("1) If you do not want to use this plugin on Multiple Domains, then please click on 'Dismiss' button.<br/> 2) If above is not the case and you want to use this plugin on multiple domains, then please file a support ticket from your SocialEngineAddOns <a href='http://www.socialengineaddons.com/user/login' target='_blank'>client area</a>."); ?>
    </div>
  </div>
</div>
<?php
  endif;
  include APPLICATION_PATH . '/application/modules/Seaocore/views/scripts/_upgrade_messages.tpl'; 
?>

<div class='seaocore_settings_form'>
  <div class='settings'>
    <?php echo $this->form->render($this); ?>
  </div>
</div>

<?php
  $count = Engine_Api::_()->siteusercoverphoto()->getCount();
?>

<script type="text/javascript">

   function dismissNote() {
    scriptJquery('#is_remove_note').val(1);
    document.getElementById("siteusercoverphoto_global_settings").submit();
  }

	<?php if($count == 2) :?>
	  window.addEventListener('DOMContentLoaded', function(){
			showLayoutOptions('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('siteusercoverphoto.setlayout', 1);?>');
		});
    if( scriptJquery("#siteusercoverphoto_setlayout-wrapper").length )
		scriptJquery("#siteusercoverphoto_setlayout-wrapper").css("display","block");
    if( scriptJquery("#siteusercoverphoto_layout-wrapper").length )
		scriptJquery("#siteusercoverphoto_layout-wrapper").css("display","none");
	<?php else:?>
    if( scriptJquery("#siteusercoverphoto_setlayout-wrapper").length )
		scriptJquery("#siteusercoverphoto_setlayout-wrapper").css("display","none");
    if( scriptJquery("#siteusercoverphoto_layout-wrapper").length )
		scriptJquery("#siteusercoverphoto_layout-wrapper").css("display","block");
    if( scriptJquery("#siteusercoverphoto_setlayout-1").length )
    scriptJquery("#siteusercoverphoto_setlayout-1").val(0);
	<?php endif;?>

  function showLayoutOptions(option) {
    if( scriptJquery("#siteusercoverphoto_layout-wrapper").length ) {
			if(option == 1) {
				scriptJquery("#siteusercoverphoto_layout-wrapper").css("display","block");
			} else {
				scriptJquery("#siteusercoverphoto_layout-wrapper").css("display","none");
			}
    }
  }
  var form = document.getElementById("form-upload");
  window.addEventListener('DOMContentLoaded', function(){
});

</script>