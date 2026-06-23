<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: adsettings.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<h2>
  <?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitereviewlistingtype')) { echo $this->translate('Reviews & Ratings - Multiple Listing Types Plugin'); } else { echo $this->translate('Reviews & Ratings Plugin'); }?>
</h2>
<?php if (engine_count($this->navigation)): ?>
	<div class='seaocore_admin_tabs'>
		<?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
	</div>
<?php endif; ?>

<div class='seaocore_settings_form'>
	<div class='settings'>
    <?php echo $this->form->render($this); ?>
  </div>
</div>
<script type="text/javascript">

  window.addEventListener('DOMContentLoaded', function() {
    showads('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereview.communityads', 1); ?>');
  });

  function showads(option) {	 	
    if(option == 1) {
      if(scriptJquery('#sitereview_adalbumcreate-wrapper').length)
			scriptJquery('#sitereview_adalbumcreate-wrapper').css( 'display', 'block' );
      if(scriptJquery('#sitereview_addiscussionview-wrapper').length)
			scriptJquery('#sitereview_addiscussionview-wrapper').css( 'display', 'block' );
      if(scriptJquery('#sitereview_addiscussioncreate-wrapper').length)
			scriptJquery('#sitereview_addiscussioncreate-wrapper').css( 'display', 'block' );
      if(scriptJquery('#sitereview_addiscussionreply-wrapper').length)
			scriptJquery('#sitereview_addiscussionreply-wrapper').css( 'display', 'block' );		
      if(scriptJquery('#sitereview_adtopicview-wrapper').length)
      scriptJquery('#sitereview_adtopicview-wrapper').css( 'display', 'block' );			
      if(scriptJquery('#sitereview_advideocreate-wrapper').length)
			scriptJquery('#sitereview_advideocreate-wrapper').css( 'display', 'block' );
      if(scriptJquery('#sitereview_advideoedit-wrapper').length)
			scriptJquery('#sitereview_advideoedit-wrapper').css( 'display', 'block' );
      if(scriptJquery('#sitereview_advideodelete-wrapper').length)
			scriptJquery('#sitereview_advideodelete-wrapper').css( 'display', 'block' );			
      if(scriptJquery('#sitereview_adtagview-wrapper').length) 		
			scriptJquery('#sitereview_adtagview-wrapper').css( 'display', 'block' );
    } 
    else {
      if(scriptJquery('#sitereview_adalbumcreate-wrapper').length)
			scriptJquery('#sitereview_adalbumcreate-wrapper').css( 'display', 'none' );
      if(scriptJquery('#sitereview_addiscussionview-wrapper').length)
			scriptJquery('#sitereview_addiscussionview-wrapper').css( 'display', 'none' );
      if(scriptJquery('#sitereview_addiscussioncreate-wrapper').length)
			scriptJquery('#sitereview_addiscussioncreate-wrapper').css( 'display', 'none' );
      if(scriptJquery('#sitereview_addiscussionreply-wrapper').length)
			scriptJquery('#sitereview_addiscussionreply-wrapper').css( 'display', 'none' );		
      if(scriptJquery('#sitereview_adtopicview-wrapper').length)
      scriptJquery('#sitereview_adtopicview-wrapper').css( 'display', 'none' );			
      if(scriptJquery('#sitereview_advideocreate-wrapper').length)
			scriptJquery('#sitereview_advideocreate-wrapper').css( 'display', 'none' );
      if(scriptJquery('#sitereview_advideoedit-wrapper').length)
			scriptJquery('#sitereview_advideoedit-wrapper').css( 'display', 'none' );
      if(scriptJquery('#sitereview_advideodelete-wrapper').length)
			scriptJquery('#sitereview_advideodelete-wrapper').css( 'display', 'none' );			
      if(scriptJquery('#sitereview_adtagview-wrapper').length) 		
			scriptJquery('#sitereview_adtagview-wrapper').css( 'display', 'none' );
    } 	
  } 
</script>