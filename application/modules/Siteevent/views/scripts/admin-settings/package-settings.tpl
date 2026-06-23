<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() {
    showUiOption();
  });
  
  function showUiOption() 
  {
    if(scriptJquery('#siteevent_package_view-wrapper').length) {
      if(scriptJquery('#siteevent_package_setting-1').prop('checked')) { 
        scriptJquery('#siteevent_package_view-wrapper').attr('style','display:block');	
      }
      else{
        scriptJquery('#siteevent_package_view-wrapper').attr('style','display:none');
      }		
    }
    if(scriptJquery('#siteevent_package_description-wrapper').length) {
      if(scriptJquery('#siteevent_package_setting-1').prop('checked')) { 
        scriptJquery('#siteevent_package_description-wrapper').attr('style','display:block');	
      }
      else{
        scriptJquery('#siteevent_package_description-wrapper').attr('style','display:none');
      }		
    }  
    if(scriptJquery('#siteevent_package_information-wrapper').length) {
      if(scriptJquery('#siteevent_package_setting-1').prop('checked')) { 
        scriptJquery('#siteevent_package_information-wrapper').attr('style','display:block');	
      }
      else{
        scriptJquery('#siteevent_package_information-wrapper').attr('style','display:none');
      }		
    }  
  }
  </script>
<h2>
    <?php echo $this->translate('Advanced Events Plugin'); ?>
</h2>
<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>

<?php if (engine_count($this->navigationGeneral)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigationGeneral)->render() ?>
    </div>
<?php endif; ?>

<div class='seaocore_settings_form'>
    <div class='settings'>
        <?php
        echo $this->form->render($this);
        ?>
    </div>
</div>

