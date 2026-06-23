<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php include APPLICATION_PATH . '/application/modules/Sitestoreproduct/views/scripts/admin-review/_navigationAdmin.tpl'; ?>

<div class='seaocore_settings_form'>
	<div class='settings'>
    <?php echo $this->form->render($this); ?>
  </div>
</div>

<script type="text/javascript">

	window.addEventListener('DOMContentLoaded', function(){
		prosconsInReviews('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.proscons', 1); ?>');
	});

	function prosconsInReviews(option) {

		if(scriptJquery('#sitestoreproduct_proncons-wrapper').length) {
			if(option == 1) {
			scriptJquery('#sitestoreproduct_proncons-wrapper').css( 'display', 'block' );
			scriptJquery('#sitestoreproduct_limit_proscons-wrapper').css( 'display', 'block' );
			} else {
				scriptJquery('#sitestoreproduct_proncons-wrapper').css( 'display', 'none' );
				scriptJquery('#sitestoreproduct_limit_proscons-wrapper').css( 'display', 'none' );
			}
		}

	}

</script>
