<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreform
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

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

<script type="text/javascript">
  scriptJquery('input[type=radio]:([name=sitestoreform_formtabseeting])').on('click', function(e){
    scriptJquery(this).parents('.form-wrapper').getAllNext(':([id^=sitestoreform_captcha-element])').css('display', (scriptJquery(this).attr('value')>0?'none':'none'));
  });
  if(scriptJquery('#sitestoreform_formtabseeting-1').length) {
    scriptJquery('#sitestoreform_formtabseeting-1').on('click', function(){
      scriptJquery('#sitestoreform_captcha-wrapper').css('display', (scriptJquery(this).attr('value')>0?'block':'none'));
    });
  }
  if(scriptJquery('#sitestoreform_formtabseeting-0').length) {	
    scriptJquery('#sitestoreform_formtabseeting-0').on('click', function(){
      scriptJquery('#sitestoreform_captcha-wrapper').css('display', (scriptJquery(this).attr('value')>0?'block':'none'));
    });
  }
	
  window.addEventListener('DOMContentLoaded', function() { 
    if(scriptJquery('#sitestoreform_formtabseeting-1').length) {
      var e4 = scriptJquery('#sitestoreform_formtabseeting-1');
      scriptJquery('#sitestoreform_captcha-wrapper').css('display', (e4.checked ?'block':'none'));
    }
    if(scriptJquery('#sitestoreform_formtabseeting-0').length) {
      var e5 = scriptJquery('#sitestoreform_formtabseeting-0');
      scriptJquery('#sitestoreform_captcha-wrapper').css('display', (e5.checked?'none':'block'));
    }
  });
</script>
