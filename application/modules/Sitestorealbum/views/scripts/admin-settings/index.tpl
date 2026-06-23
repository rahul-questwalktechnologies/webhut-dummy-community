<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestorealbum
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
	window.addEventListener('DOMContentLoaded', function() { 
		lightbox_activityfeed_edit("<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestorealbum.photolightbox.show', 1) ?>");
	});
	function show_activitymanual(option) {
		if(scriptJquery('#sitestorealbum_photolightbox_activityedit-0').checked) {
			if(option == 1) {
				scriptJquery('#sitestorealbum_show_activitymanual-wrapper').css( 'display', 'none' );
			}
			else {
				scriptJquery('#sitestorealbum_show_activitymanual-wrapper').css( 'display', 'block' );
			}
		}
		else {
			scriptJquery('#sitestorealbum_show_activitymanual-wrapper').css( 'display', 'none' );
		}
	}

	function lightbox_activityfeed_edit(option) {
		if(scriptJquery('#sitestorealbum_photolightbox_activityedit-wrapper').length) {
			if(option == 1) {
				scriptJquery('#sitestorealbum_photolightbox_activityedit-wrapper').css( 'display', 'block' );
				show_activitymanual(0);
			}
			else {
				scriptJquery('#sitestorealbum_photolightbox_activityedit-wrapper').css( 'display', 'none' );
				show_activitymanual(1);
			}
		}
	}
</script>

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
<?php if (engine_count($this->navigation)): ?>
  <div class='tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
  </div>
<?php endif; ?>

<div class='clear sitestore_settings_form'>
  <div class='settings'>
    <?php echo $this->form->render($this) ?>
  </div>
</div>
