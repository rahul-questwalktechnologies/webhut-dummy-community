<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagemember
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: notification-settings.tpl 2013-03-18 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitepagemember/externals/styles/style_sitepagemember.css'); ?>
<div class="global_form_popup sitepagemember_notification_setting">
	<?php echo $this->form->render($this); ?>
</div>
<script type="text/javascript">
  var emailSettings = '<?php echo $this->emailSettings ?>';
  var notificationSettings = '<?php echo $this->notificationSettings ?>';
  
  var email = '<?php echo $this->email ?>';
  var notification = '<?php echo $this->notification ?>';
  
  window.addEventListener('DOMContentLoaded', function() {
		showNotificationOptionsAction(notification);
		showEmailOptionsAction(email);
		if(emailSettings == 1) {
			showEmailOptionsAction(0);
			scriptJquery('#email').prop('checked', false);
		}
		if(notificationSettings == 1) {
			showNotificationOptionsAction(0);
			scriptJquery('#notification').prop('checked', false);
		}
		
  });

  function showEmailAction() {
		if(scriptJquery('#email').is(':checked') == true) { 
			scriptJquery('#emailposted-wrapper').css('display','block');
			scriptJquery('#emailcreated-wrapper').css('display','block');
		} else {
			scriptJquery('#emailposted-wrapper').css('display','none');
			scriptJquery('#emailcreated-wrapper').css('display','none');
		}
  }
  
  function showEmailOptionsAction(email) {
		if(email == 1) {
			scriptJquery('#emailposted-wrapper').css('display','block');
			scriptJquery('#emailcreated-wrapper').css('display','block');
		} else {
			scriptJquery('#emailposted-wrapper').css('display','none');
			scriptJquery('#emailcreated-wrapper').css('display','none');
		}
  }
  
  function showNotificationAction() {
		if(scriptJquery('#notification').is(':checked') == true) {
			scriptJquery('#notificationposted-wrapper').css('display','block');
			scriptJquery('#notificationcreated-wrapper').css('display','block');
			scriptJquery('#notificationfollow-wrapper').css('display','block');
			scriptJquery('#notificationlike-wrapper').css('display','block');
			scriptJquery('#notificationcomment-wrapper').css('display','block');
			scriptJquery('#notificationjoin-wrapper').css('display','block');
		} else {
			scriptJquery('#notificationposted-wrapper').css('display','none');
			scriptJquery('#notificationcreated-wrapper').css('display','none');
			scriptJquery('#notificationfollow-wrapper').css('display','none');
			scriptJquery('#notificationlike-wrapper').css('display','none');
			scriptJquery('#notificationcomment-wrapper').css('display','none');
			scriptJquery('#notificationjoin-wrapper').css('display','none');
		}
  }
  
  function showNotificationOptionsAction(notification) {
		if(notification == 1) {
			scriptJquery('#notificationposted-wrapper').css('display','block');
			scriptJquery('#notificationcreated-wrapper').css('display','block');
			scriptJquery('#notificationfollow-wrapper').css('display','block');
			scriptJquery('#notificationlike-wrapper').css('display','block');
			scriptJquery('#notificationcomment-wrapper').css('display','block');
			scriptJquery('#notificationjoin-wrapper').css('display','block');
		} else {
			scriptJquery('#notificationposted-wrapper').css('display','none');
			scriptJquery('#notificationcreated-wrapper').css('display','none');
			scriptJquery('#notificationfollow-wrapper').css('display','none');
			scriptJquery('#notificationlike-wrapper').css('display','none');
			scriptJquery('#notificationcomment-wrapper').css('display','none');
			scriptJquery('#notificationjoin-wrapper').css('display','none');
		}
  }
  
</script>
