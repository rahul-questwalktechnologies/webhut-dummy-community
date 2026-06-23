<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventpaid
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
//ADDING SETTINGS IF SITEEVENTTICKET MODULE IS ENABLED.
if (Engine_Api::_()->siteevent()->hasTicketEnable()):
  ?>
  <script type="text/javascript">
     window.addEventListener('DOMContentLoaded', function(){
      showcommissionType();
    });

    function showcommissionType() {
      if (scriptJquery('#commission_handling').length) {
        if (scriptJquery('#commission_handling').val() == 1) {
          scriptJquery('#commission_fee-wrapper').css('display', 'none');
          scriptJquery('#commission_rate-wrapper').css('display', 'block');
        } else {
          scriptJquery('#commission_fee-wrapper').css('display', 'block');
          scriptJquery('#commission_rate-wrapper').css('display', 'none');
        }
      }
    }
  </script>
  <?php endif; ?>
<h2>
<?php echo 'Advanced Events Plugin'; ?>
</h2>

  <?php if (engine_count($this->navigation)) { ?>
  <div class='seaocore_admin_tabs clr'>
    <?php
    // Render the menu
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
  </div>
<?php } ?>

<div>
<?php echo $this->htmlLink(array('action' => 'index', 'reset' => false), 'Back to Manage Packages', array('class' => 'icon_siteeventpaid_admin_back buttonlink')) ?>
</div>

<br />
<div class="siteeventpaid_pakage_form">
  <div class="settings">
<?php echo $this->form->render($this) ?>
  </div>
</div>	

<script type="text/javascript">
  function setRenewBefore() {

    if (scriptJquery('#duration-select').val() == "forever" || scriptJquery('#duration-select').val() == "lifetime" || (scriptJquery('#recurrence-select').val() !== "forever" && scriptJquery('#recurrence-select').val() !== "lifetime")) {
      scriptJquery('#renew-wrapper').css('display', 'none');
      scriptJquery('#renew_before-wrapper').css('display', 'none');
    } else {
      scriptJquery('#renew-wrapper').css('display', 'block');
      if (scriptJquery('#renew').is(':checked'))
        scriptJquery('#renew_before-wrapper').css('display', 'block');
      else
        scriptJquery('#renew_before-wrapper').css('display', 'none');
    }
  }
  scriptJquery('#duration-select').on('change', function () {
    setRenewBefore();
  });
   window.addEventListener('DOMContentLoaded', function(){
    setRenewBefore();

    if ('<?php echo $this->package->video ?>' != 0) {
      scriptJquery('#video_count-wrapper').css('display', 'block');
    }
    else {
      scriptJquery('#video_count-wrapper').css('display', 'none');
    }

    if ('<?php echo $this->package->photo; ?>' != 0) {
      scriptJquery('#photo_count-wrapper').css('display', 'block');
    }
    else {
      scriptJquery('#photo_count-wrapper').css('display', 'none');
    }
  });
</script>