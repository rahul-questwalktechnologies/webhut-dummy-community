<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventticket
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: tax.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function(){
    showOtherElements();
  });

  function showOtherElements()
  {
    if (scriptJquery('#siteeventticket_tax_mandatory-wrapper').length) {
      if (scriptJquery('#siteeventticket_tax_enabled-1').is(':checked')) {
        scriptJquery('#siteeventticket_tax_mandatory-wrapper').css('display','block');
      }
      else {
        scriptJquery('#siteeventticket_tax_mandatory-wrapper').css('display','none');
      }
    }
  }
</script>
<h2>
  <?php echo 'Advanced Events Plugin'; ?>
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
