<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitetagcheckin
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2012-08-20 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<!-- UPGRADE_MODIFICATIONS_START -->
<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<!-- UPGRADE_MODIFICATIONS_ENDS -->

<?php $active = 'advancedactivity_admin_main_tagcheckin';
  include APPLICATION_PATH . '/application/modules/Advancedactivity/views/scripts/_adminAAFNav.tpl'; ?> 

<?php if (engine_count($this->navigation)): ?>
  <div class='tabs'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
  </div>
<?php endif; ?>

<?php if (!Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.google.map.key')):  ?>
		<?php 
		 $URL_MAP = $this->url(array('module' => 'seaocore', 'controller' => 'settings', 'action' => 'map'), 'admin_default', true);
		echo $this->translate('<div class="tip"><span>Note: You have not entered Google Places API Key for your website. Please <a href="%s" target="_blank"> Click here </a></span></div>', $URL_MAP); ?>
<?php endif;  ?>

<div class='seaocore_settings_form'>
  <div class='settings' style="margin-top:15px;">
    <?php echo $this->form->render($this); ?>
  </div>
</div>
<script type="text/javascript">
	//UPGRADE_MODIFICATIONS_START
	window.addEventListener('DOMContentLoaded', function(){
		<?php
     $userSettings = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitetagcheckin.usersettings');
		?>
		showUserSettingsOption('<?php echo $userSettings ?>');
	});

  function showUserSettingsOption(options) {
    if(options == 0) {
			if (scriptJquery('#sitetagcheckin_levelsettings-wrapper').length)
				scriptJquery('#sitetagcheckin_levelsettings-wrapper').css( 'display', 'none' );
			if (scriptJquery('#sitetagcheckin_networksettings-wrapper').length)
					scriptJquery('#sitetagcheckin_networksettings-wrapper').css( 'display', 'none' );
			if (scriptJquery('#sitetagcheckinprofile_mapping-wrapper').length)
					scriptJquery('#sitetagcheckinprofile_mapping-wrapper').css( 'display', 'none' );
			if (scriptJquery('#sitetagcheckin_userstatus-wrapper').length)
					scriptJquery('#sitetagcheckin_userstatus-wrapper').css( 'display', 'none' );
			if (scriptJquery('#sitetagcheckin_mapshow-wrapper').length)
				scriptJquery('#sitetagcheckin_mapshow-wrapper').css( 'display', 'none' );
			if (scriptJquery('#sitetagcheckin_layouts_oder-wrapper').length)
				scriptJquery('#sitetagcheckin_layouts_oder-wrapper').css( 'display', 'none' );
		  if (scriptJquery('#sitetagcheckin_memberlimit-wrapper').length)
				scriptJquery('#sitetagcheckin_memberlimit-wrapper').css( 'display', 'none' );
		}
		else {
			if (scriptJquery('#sitetagcheckin_levelsettings-wrapper').length)
				scriptJquery('#sitetagcheckin_levelsettings-wrapper').css( 'display', 'block' );
			if (scriptJquery('#sitetagcheckin_networksettings-wrapper').length)
				scriptJquery('#sitetagcheckin_networksettings-wrapper').css( 'display', 'block' );
			if (scriptJquery('#sitetagcheckinprofile_mapping-wrapper').length)
				scriptJquery('#sitetagcheckinprofile_mapping-wrapper').css( 'display', 'block' );
			if (scriptJquery('#sitetagcheckin_userstatus-wrapper').length)
				scriptJquery('#sitetagcheckin_userstatus-wrapper').css( 'display', 'block' );
			if (scriptJquery('#sitetagcheckin_mapshow-wrapper').length)
				scriptJquery('#sitetagcheckin_mapshow-wrapper').css( 'display', 'block' );
			if (scriptJquery('#sitetagcheckin_layouts_oder-wrapper').length)
				scriptJquery('#sitetagcheckin_layouts_oder-wrapper').css( 'display', 'block' );
			if (scriptJquery('#sitetagcheckin_memberlimit-wrapper').length)
				scriptJquery('#sitetagcheckin_memberlimit-wrapper').css( 'display', 'block' );
		}
		//UPGRADE_MODIFICATIONS_ENDS
  }
  
</script>