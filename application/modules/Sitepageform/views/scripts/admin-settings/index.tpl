<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepageform
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/pluginLink.tpl'; ?>
<h2><?php echo $this->translate('Directory / Pages - Form Extension') ?></h2>

<?php if (engine_count($this->navigation)): ?>
  <div class='tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
  </div>
<?php endif; ?>
<?php include APPLICATION_PATH . '/application/modules/Seaocore/views/scripts/_upgrade_messages.tpl'; ?>

<div class='clear sitepage_settings_form'>
  <div class='settings'>
    <?php echo $this->form->render($this) ?>
  </div>
</div>

<script type="text/javascript">
  // $$('input[type=radio]:([name=sitepageform_formtabseeting])').on('click', function(e){
  //   $(this).parent('.form-wrapper').getAllNext(':([id^=sitepageform_captcha-element])').css('display', ($(this).get('value')>0?'none':'none'));
  // });
  if(scriptJquery('#sitepageform_formtabseeting-1')) {
    scriptJquery('#sitepageform_formtabseeting-1').on('click', function(){
      scriptJquery('#sitepageform_captcha-wrapper').css('display', ($(this).get('value')>0?'block':'none'));
    });
  }
  if(scriptJquery('#sitepageform_formtabseeting-0')) {	
    scriptJquery('#sitepageform_formtabseeting-0').on('click', function(){
      scriptJquery('#sitepageform_captcha-wrapper').css('display', ($(this).get('value')>0?'block':'none'));
    });
  }
	
  window.addEventListener('DOMContentLoaded', function() { 
    if(scriptJquery('#sitepageform_formtabseeting-1')) {
      var e4 = scriptJquery('#sitepageform_formtabseeting-1');
      scriptJquery('#sitepageform_captcha-wrapper').css('display', (e4.checked ?'block':'none'));
    }
    if(scriptJquery('#sitepageform_formtabseeting-0')) {
      var e5 = scriptJquery('#sitepageform_formtabseeting-0');
      scriptJquery('#sitepageform_captcha-wrapper').css('display', (e5.checked?'none':'block'));
    }
  });
</script>