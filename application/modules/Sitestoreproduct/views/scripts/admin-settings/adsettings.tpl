<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: adsettings.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<h2 class="fleft">
  <?php echo $this->translate('Stores / Marketplace - Ecommerce Plugin');?>
</h2>

<?php if (engine_count($this->navigation)): ?>
	<div class='seaocore_admin_tabs'>
		<?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
	</div>
<?php endif; ?>

<div class='tabs'>
  <ul class="navigation">
    <li>
    <?php echo $this->htmlLink(array('route'=>'admin_default','module'=>'sitestore','controller'=>'settings','action'=>'adsettings'), $this->translate('Store Ad Settings'), array())
    ?>
    </li>
    <li class="active">
    <?php
      echo $this->htmlLink(array('route'=>'admin_default','module'=>'sitestoreproduct','controller'=>'settings','action'=>'adsettings'), $this->translate('Product Ad Settings'), array())
    ?>
    </li>			
  </ul>
</div>

<div class='seaocore_settings_form'>
	<div class='settings'>
    <?php echo $this->form->render($this); ?>
  </div>
</div>
<script type="text/javascript">

  window.addEventListener('DOMContentLoaded', function() {
    showads('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.communityads', 1); ?>');
  });

  function showads(option) {	 	
    if(option == 1) {
      if(scriptJquery('#sitestoreproduct_adalbumcreate-wrapper').length)
			scriptJquery('#sitestoreproduct_adalbumcreate-wrapper').css( 'display', 'block' );
      if(scriptJquery('#sitestoreproduct_addiscussionview-wrapper').length)
			scriptJquery('#sitestoreproduct_addiscussionview-wrapper').css( 'display', 'block' );
      if(scriptJquery('#sitestoreproduct_addiscussioncreate-wrapper').length)
			scriptJquery('#sitestoreproduct_addiscussioncreate-wrapper').css( 'display', 'block' );
      if(scriptJquery('#sitestoreproduct_addiscussionreply-wrapper').length)
			scriptJquery('#sitestoreproduct_addiscussionreply-wrapper').css( 'display', 'block' );		
      if(scriptJquery('#sitestoreproduct_adtopicview-wrapper').length)
      scriptJquery('#sitestoreproduct_adtopicview-wrapper').css( 'display', 'block' );			
      if(scriptJquery('#sitestoreproduct_advideocreate-wrapper').length)
			scriptJquery('#sitestoreproduct_advideocreate-wrapper').css( 'display', 'block' );
      if(scriptJquery('#sitestoreproduct_advideoedit-wrapper').length)
			scriptJquery('#sitestoreproduct_advideoedit-wrapper').css( 'display', 'block' );
      if(scriptJquery('#sitestoreproduct_advideodelete-wrapper').length)
			scriptJquery('#sitestoreproduct_advideodelete-wrapper').css( 'display', 'block' );			
      if(scriptJquery('#sitestoreproduct_adtagview-wrapper').length) 		
			scriptJquery('#sitestoreproduct_adtagview-wrapper').css( 'display', 'block' );
    } 
    else {
      if(scriptJquery('#sitestoreproduct_adalbumcreate-wrapper').length)
			scriptJquery('#sitestoreproduct_adalbumcreate-wrapper').css( 'display', 'none' );
      if(scriptJquery('#sitestoreproduct_addiscussionview-wrapper').length)
			scriptJquery('#sitestoreproduct_addiscussionview-wrapper').css( 'display', 'none' );
      if(scriptJquery('#sitestoreproduct_addiscussioncreate-wrapper').length)
			scriptJquery('#sitestoreproduct_addiscussioncreate-wrapper').css( 'display', 'none' );
      if(scriptJquery('#sitestoreproduct_addiscussionreply-wrapper').length)
			scriptJquery('#sitestoreproduct_addiscussionreply-wrapper').css( 'display', 'none' );		
      if(scriptJquery('#sitestoreproduct_adtopicview-wrapper').length)
      scriptJquery('#sitestoreproduct_adtopicview-wrapper').css( 'display', 'none' );			
      if(scriptJquery('#sitestoreproduct_advideocreate-wrapper').length)
			scriptJquery('#sitestoreproduct_advideocreate-wrapper').css( 'display', 'none' );
      if(scriptJquery('#sitestoreproduct_advideoedit-wrapper').length)
			scriptJquery('#sitestoreproduct_advideoedit-wrapper').css( 'display', 'none' );
      if(scriptJquery('#sitestoreproduct_advideodelete-wrapper').length)
			scriptJquery('#sitestoreproduct_advideodelete-wrapper').css( 'display', 'none' );			
      if(scriptJquery('#sitestoreproduct_adtagview-wrapper').length) 		
			scriptJquery('#sitestoreproduct_adtagview-wrapper').css( 'display', 'none' );
    } 	
  } 
</script>
