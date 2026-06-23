<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestorelikebox
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<style type="text/css">
	.settings .form-element
	{
		max-width:400px;
	}
</style>

<h2 class="fleft"><?php echo $this->translate('Stores / Marketplace - Ecommerce Plugin'); ?></h2>
<?php if (engine_count($this->navigationStore)): ?>
  <div class='seaocore_admin_tabs clr'>
  <?php
  // Render the menu
  //->setUlClass()
  echo $this->navigation()->menu()->setContainer($this->navigationStore)->render()
  ?>
  </div>
<?php endif; ?>
<div class='tabs'>
  <?php
  // Render the menu
  //->setUlClass()
  echo $this->navigation()->menu()->setContainer( $this->navigation )->render()
  ?>
</div>
<div class='clear sitestore_settings_form'>
  <div class='settings'>
    <?php echo $this->form->render( $this ) ?>
  </div>
</div>

<script type="text/javascript">
window.addEventListener('DOMContentLoaded', function() {
showfileOptions('<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.powred' , 1 ) ?>');

showheightOptions('<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.hight' , 1 ) ?>');
showwidthOptions('<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.width' , 1 ) ?>');
showcolorOptions('<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.colorschme' , 1 ) ?>');

showfacesOptions('<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.faces' , 1 ) ?>');
showheaderOptions('<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.header' , 1 ) ?>');

if ('<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.powred' , 1 ) ?>' == 1) { 
	showlogotitleOptions('<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'logo.title' , 1 ) ?>');
}

var optionpowered = '<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'likebox.powred' , 1 ) ?>';
	if(optionpowered == 1) {
		scriptJquery('#logo_photo-wrapper').css( 'display', 'block' );
		scriptJquery('#logo_photo_preview-wrapper').css( 'display', 'block' );
	}	else {
		scriptJquery('#logo_photo-wrapper').css( 'display', 'none' );
		scriptJquery('#logo_photo_preview-wrapper').css( 'display', 'none' );

	}

var optionlogo = '<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'logo.title' , 1 ) ?>';
	if(optionlogo == 1 && optionpowered ==1 ) { 
		scriptJquery('#logo_photo-wrapper').css( 'display', 'block' );
		scriptJquery('#logo_photo_preview-wrapper').css( 'display', 'block' );
	}	else { 
		scriptJquery('#logo_photo-wrapper').css( 'display', 'none' );
		scriptJquery('#logo_photo_preview-wrapper').css( 'display', 'none' );
	}

});

function showfileOptions(option) {
	if(scriptJquery('#likebox_powred-wrapper').length) {
		if(option == 1) {
					scriptJquery('#logo_title-wrapper').css( 'display', 'block' );
					if ('<?php echo Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'logo.title' , 1 ) ?>' == 1) {
					scriptJquery('#logo_photo-wrapper').css( 'display', 'block' );
          scriptJquery('#logo_photo_preview-wrapper').css( 'display', 'block' );
					 }
		}	else { 
				scriptJquery('#logo_photo-wrapper').css( 'display', 'none' );
        scriptJquery('#logo_photo_preview-wrapper').css( 'display', 'none' );
				scriptJquery('#logo_title-wrapper').css( 'display', 'none' );
		}
	}
}



function showlogotitleOptions(option) { 
	if(scriptJquery('#logo_title-wrapper').length) {
		if(option == 1) {
					scriptJquery('#logo_photo-wrapper').css( 'display', 'block' );
          scriptJquery('#logo_photo_preview-wrapper').css( 'display', 'block' );
		}else{
				scriptJquery('#logo_photo-wrapper').css( 'display', 'none' );
        scriptJquery('#logo_photo_preview-wrapper').css( 'display', 'none' );
		}
	}
}


function showwidthOptions(option) {
	if(scriptJquery('#likebox_width-wrapper').length) {
		if(option == 0) {
					scriptJquery('#likebox_default_width-wrapper').css( 'display', 'block' );
         
		}else{
				scriptJquery('#likebox_default_width-wrapper').css( 'display', 'none' );
       
		}
	}
}


function showheightOptions(option) {
	if(scriptJquery('#likebox_hight-wrapper').length) {
		if(option == 0) {
					scriptJquery('#likebox_default_hight-wrapper').css( 'display', 'block' );
		}else{
				scriptJquery('#likebox_default_hight-wrapper').css( 'display', 'none' );
		}
	}
}

function showcolorOptions(option) {
	if(scriptJquery('#likebox_colorschme-wrapper').length) {
		if(option == 0) {
					scriptJquery('#likebox_default_colorschme-wrapper').css( 'display', 'block' );
		}else{
				scriptJquery('#likebox_default_colorschme-wrapper').css( 'display', 'none' );
		}
	}
}

function showfacesOptions(option) {
	if(scriptJquery('#likebox_faces-wrapper').length) {
		if(option == 0) {
					scriptJquery('#likebox_default_faces-wrapper').css( 'display', 'block' );
		}else{
				scriptJquery('#likebox_default_faces-wrapper').css( 'display', 'none' );
		}
	}
}

function showheaderOptions(option) {
	if(scriptJquery('#likebox_header-wrapper').length) {
		if(option == 0) {
					scriptJquery('#likebox_default_header-wrapper').css( 'display', 'block' );
		}else{
				scriptJquery('#likebox_default_header-wrapper').css( 'display', 'none' );
		}
	}
}
</script>
