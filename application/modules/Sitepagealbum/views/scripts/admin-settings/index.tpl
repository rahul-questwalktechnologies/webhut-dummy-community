<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagealbum
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
	window.addEventListener('DOMContentLoaded', function() { 
		lightbox_activityfeed_edit("<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagealbum.photolightbox.show', 1) ?>");
	});
	function show_activitymanual(option) {
		if(scriptJquery('#sitepagealbum_photolightbox_activityedit-0').is(':checked')) {
			if(option == 1) {
				scriptJquery('#sitepagealbum_show_activitymanual-wrapper').css('display','none');
			}
			else {
				scriptJquery('#sitepagealbum_show_activitymanual-wrapper').css('display','block');
			}
		}
		else {
			scriptJquery('#sitepagealbum_show_activitymanual-wrapper').css('display','none');
		}
	}

	function lightbox_activityfeed_edit(option) {
		if(scriptJquery('#sitepagealbum_photolightbox_activityedit-wrapper').length) {
			if(option == 1) {
				scriptJquery('#sitepagealbum_photolightbox_activityedit-wrapper').css('display','block');
				show_activitymanual(0);
			}
			else {
				scriptJquery('#sitepagealbum_photolightbox_activityedit-wrapper').css('display','none');
				show_activitymanual(1);
			}
		}
	}
</script>
<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/pluginLink.tpl'; ?>
<h2><?php echo $this->translate('Directory / Pages - Albums Extension') ?></h2>

<?php if (engine_count($this->navigation)): ?>
  <div class='tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
  </div>
<?php endif; ?>
<?php include APPLICATION_PATH . '/application/modules/Seaocore/views/scripts/_upgrade_messages.tpl'; ?>

<div class='clr sitepage_settings_form'>
  <div class='settings'>
    <?php echo $this->form->render($this) ?>
  </div>
</div>
