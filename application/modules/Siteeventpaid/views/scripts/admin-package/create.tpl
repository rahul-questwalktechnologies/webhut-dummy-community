<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventpaid
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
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

  <?php if (engine_count($this->navigation)): ?>
  <div class='seaocore_admin_tabs'>
  <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
  </div>
<?php endif; ?>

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
  scriptJquery('#recurrence-select').on('change', function () {
    setRenewBefore();
  });
   window.addEventListener('DOMContentLoaded', function(){
    setRenewBefore();
  });
</script>
<script type="text/javascript">
    var supportedBillingIndex;
    var gateways;
    var row = scriptJquery('#recurrence-element');
    var mySecondElement = scriptJquery.crtEle('div#recurrence-select-element');
    mySecondElement.inject(row);

    var displayBillingGateways = function () {

        var recurrence = scriptJquery('#recurrence-select').val();

        var has = [], hasNot = [];
        var supportString = '';
        mySecondElement.html(supportString);
        recurrence = recurrence.capitalize();
        gateways.each(function (title, id) {
            if (!supportedBillingIndex.has(title)) {
                hasNot.push(title);
            } else if (!supportedBillingIndex.get(title).contains(recurrence))
            {
                hasNot.push(title);
            } else {
                has.push(title);
            }
        });
        supportString = '<br />';
        otherMPGateways = [];
        if (hasNot.contains('MangoPay')) {
            otherMPGateways.push('MangoPay');
        }
        if (recurrence != 'Forever') {
            if (has.length > 0) {
                supportString += '<span class="billing-gateway-supported"><b>Supported Gateways</b> for this billing cycle: ' + has.join(", ") + '</span>';
            }
            if (has.length > 0 && hasNot.length > 0) {
                supportString += '<br /><br />';
            }
            if (hasNot.length > 0) {
                supportString += '<span class="billing-gateway-unsupported"><b>Unsupported Gateways</b> for this billing cycle: ' + hasNot.join(", ") + '</span>';
            }
        } else {
            hasNot.erase('MangoPay');
            supportString += '<span class="billing-gateway-supported"> <b>Supported Gateways</b> for this billing cycle: ' + hasNot.join(", ") + '</span>';
            supportString += '<br /><br /><span class="billing-gateway-unsupported"> <b>Unsupported Gateways</b> for this billing cycle: ' + otherMPGateways.join(", ") + '</span>';
        }
        supportString += '<br /><br /><span > <b>Note: </b> You can enable / disable gateways accordingly for your selected billing cycle.</span>';
        mySecondElement.set('html', supportString);
    }
    window.addEventListener('load', function () {
        supportedBillingIndex = new Hash(<?php echo Zend_Json::encode($this->supportedBillingIndex) ?>);
        gateways = new Hash(<?php echo Zend_Json::encode($this->gateways) ?>);
        scriptJquery('#recurrence-select').on('change', displayBillingGateways);
        displayBillingGateways();
    });

    String.prototype.capitalize = function () {
        return this.charAt(0).toUpperCase() + this.slice(1);
    }
</script>