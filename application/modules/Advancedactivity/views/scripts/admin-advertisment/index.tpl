<?php

/**
* SocialEngine
*
* @category   Application_Extensions
* @package    Advancedactivity
* @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
* @license    http://www.socialengineaddons.com/license/
* @version    $Id: index.tpl 6590 2012-26-01 00:00:00Z SocialEngineAddOns $
* @author     SocialEngineAddOns
*/
?>
<h2>
<?php echo $this->translate("ADVANCED_ACTIVITY_PLUGIN_NAME") . " " . $this->translate("Plugin") ?>
</h2>
<?php if (engine_count($this->navigation)): ?>
<div class='seaocore_admin_tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
</div>
<?php endif; ?>
<?php if (!empty($this->errorMessage)): ?>
<div class='seaocore_tip'>
    <span>
    <?php echo $this->errorMessage ?>
    </span>
</div>
<?php else: ?>
<div class="seaocore_settings_form">
    <div class='settings'>
	  <?php echo $this->form->render($this); ?>
    </div>
</div>	
<?php endif; ?>
<script type="text/javascript">
	window.addEventListener('DOMContentLoaded', function(){
       var autoSelect = <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('advancedactivity.sitead.adselect', 1) ?>;
       if(autoSelect) {
           scriptJquery('#site_adv_types-wrapper').css( 'display', 'block' );
       } else {
           scriptJquery('#site_adv_types-wrapper').css( 'display', 'none' );
       }
	});

	function changeOptions(value) { 
		scriptJquery('#site_adv_types-wrapper').css( 'display', 'none' );
		if(value == 1) {
          scriptJquery('#site_adv_types-wrapper').css( 'display', 'block' );
		}
	}
</script>
