<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: contact.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<script type="text/javascript" >
  var submitformajax = 1;
  //var manage_admin_formsubmit = 1;
</script>

<?php if (empty($this->is_ajax)) : ?>
<div class="generic_layout_container layout_middle">
<div class="generic_layout_container layout_core_content">
	<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/payment_navigation_views.tpl'; ?>
  <div class="layout_middle">
    <?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/edit_tabs.tpl'; ?>
    <div class="sitepage_edit_content">
      <div class="sitepage_edit_header">
        <?php echo $this->htmlLink(Engine_Api::_()->sitepage()->getHref($this->sitepage->page_id, $this->sitepage->owner_id, $this->sitepage->getSlug()),$this->translate('VIEW_PAGE')) ?>
        <?php if($this->sitepage->draft == 0 && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.feature.extension', 0)) echo $this->htmlLink(array('route' => 'sitepage_publish', 'page_id' => $this->sitepage->page_id), $this->translate('Mark As Live'), array('class'=>'smoothbox')) ?>
        <h3><?php echo $this->translate('Dashboard: ') . $this->sitepage->title; ?></h3>
      </div>

      <div id="show_tab_content">
      <?php endif; ?>
			<h3> <?php echo $this->translate('Manage Notifications'); ?> </h3>
			<p class="form-description"><?php echo $this->translate("Below you can manage settings for receiving notifications for peoples various activities in your page.") ?></p>
      <?php
      echo $this->form->render($this);
      ?>
      <br />
      <div id="show_tab_content_child">
      </div>

      <?php if (empty($this->is_ajax)) : ?>
      </div>
    </div>
  </div>
    </div>
  </div>
<?php endif; ?>
<script type="text/javascript">
en4.core.runonce.add(function() {
		<?php if (!empty($this->notification)) : ?>
			notificationEmail('block');
		<?php else : ?>
			notificationEmail('none');
		<?php endif; ?>
		
		<?php if (!empty($this->email)) : ?>
			EmailAction('block');
		<?php else : ?>
			EmailAction('none');
		<?php endif; ?>
		
});
  window.addEventListener('DOMContentLoaded', function() {
		<?php if (!empty($this->notification)) : ?>
			notificationEmail('block');
		<?php else : ?>
			notificationEmail('none');
		<?php endif; ?>
		
		<?php if (!empty($this->email)) : ?>
			EmailAction('block');
		<?php else : ?>
			EmailAction('none');
		<?php endif; ?>
		//en4.core.runonce.trigger();
  });
  
  function showEmailAction() {
		if(document.getElementById('email').checked == true) {
			EmailAction('block');
			document.getElementById('action_email-posted').checked = true;
			document.getElementById('action_email-created').checked = true;
		} else {
			EmailAction('none');
			document.getElementById('action_email-posted').checked = false;
			document.getElementById('action_email-created').checked = false;
		}
  }
  
  function showNotificationAction() {
		if(document.getElementById('notification').checked == true) {
			notificationEmail('block');
			document.getElementById('action_notification-posted').checked = true;
			document.getElementById('action_notification-created').checked = true;
			document.getElementById('action_notification-follow').checked = true;
			document.getElementById('action_notification-like').checked = true;
			document.getElementById('action_notification-comment').checked = true;
			document.getElementById('action_notification-join').checked = true;
		} else {
			notificationEmail('none');
			document.getElementById('action_notification-posted').checked = false;
			document.getElementById('action_notification-created').checked = false;
			document.getElementById('action_notification-follow').checked = false;
			document.getElementById('action_notification-like').checked = false;
			document.getElementById('action_notification-comment').checked = false;
			document.getElementById('action_notification-join').checked = true;
		}
  }
  
  function notificationEmail(display) {
		if(document.getElementById('action_notification-wrapper')) {
			document.getElementById('action_notification-wrapper').style.display=display;
		} 
		
		/*else {
			//document.getElementById('action_notification-wrapper').style.display='none';
		//}*/
  }
  
  function EmailAction(display) {
		if(document.getElementById('action_email-wrapper'))
			document.getElementById('action_email-wrapper').style.display=display;
		
		
		/*else {
			//document.getElementById('action_notification-wrapper').style.display='none';
		//}*/
  }
</script>