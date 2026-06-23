<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h2 class="fleft"><?php echo $this->translate('Directory / Pages Plugin'); ?></h2>
<?php include APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/manageExtensions.tpl'; ?>

<?php if (engine_count($this->navigation)) { ?>
  <div class='seaocore_admin_tabs clr'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
  </div>
<?php } ?>

<div>
  <?php echo $this->htmlLink(array('action' => 'index', 'reset' => false), $this->translate('Back to Manage Packages'), array('class' => 'icon_sitepage_admin_back buttonlink')) ?>
</div>

<br />
<div class="sitepage_pakage_form">
	<div class="settings">
	  <?php echo $this->form->render($this) ?>
	</div>
</div>

<script type="text/javascript">
  function setRenewBefore() {
    if(document.getElementById('duration-select').value=="forever"|| document.getElementById('duration-select').value=="lifetime" || (document.getElementById('recurrence-select').value!=="forever" && document.getElementById('recurrence-select').value!=="lifetime")){
      document.getElementById('renew-wrapper').style.display = 'none';
      document.getElementById('renew_before-wrapper').style.display = 'none';
    }else{
      document.getElementById('renew-wrapper').style.display = 'block';
      if(document.getElementById('renew').checked)
        document.getElementById('renew_before-wrapper').style.display = 'block';
      else
        document.getElementById('renew_before-wrapper').style.display = 'none';
    }
  }

  document.getElementById('duration-select').addEventListener('change', function(){
    setRenewBefore();
  });

  //window.addEvent('domready', function() {
    //setRenewBefore();
  //});
</script>
<style type="text/css">
    
    #modules-sitepagemember {
        display:none;
    } 
    

    label[for="modules-sitepagemember"] { display:none; }
</style>
<script type="text/javascript">
    var supportedBillingIndex;
    var gateways;
    var row = document.getElementById('recurrence-element');
    var mySecondElement = document.createElement('div');
    mySecondElement.id = "recurrence-select-element";
    mySecondElement.innerHTML = row;

    row.appendChild(mySecondElement);
    var displayBillingGateways = function () {

        var recurrence = document.getElementById('recurrence-select').value;

        var has = [], hasNot = [];
        var supportString = '';
        mySecondElement.innerHTML = supportString;
        recurrence = recurrence.capitalize();
        Object.values(gateways).forEach(function (title) {
            if (!supportedBillingIndex.has(title)) {
                hasNot.push(title);
            } else if (!supportedBillingIndex.get(title).includes(recurrence))
            {
                hasNot.push(title);
            } else {
                has.push(title);
            }
        });
        supportString = '<br />';
        otherMPGateways = [];
        if (hasNot.includes('MangoPay')) {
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
            let index = hasNot.indexOf('MangoPay');
            if(index > -1) {
                hasNot.splice(index, 1);
            }
            supportString += '<span class="billing-gateway-supported"> <b>Supported Gateways</b> for this billing cycle: ' + hasNot.join(", ") + '</span>';
            supportString += '<br /><br /><span class="billing-gateway-unsupported"> <b>Unsupported Gateways</b> for this billing cycle: ' + otherMPGateways.join(", ") + '</span>';
        }
        supportString += '<br /><br /><span > <b>Note: </b> You can enable / disable gateways accordingly for your selected billing cycle.</span>';
        mySecondElement.innerHTML = supportString;
    }
    window.addEventListener('load', function () {
        supportedBillingIndex = new Hash(<?php echo Zend_Json::encode($this->supportedBillingIndex) ?>);
        gateways = new Hash(<?php echo Zend_Json::encode($this->gateways) ?>);
        document.getElementById('recurrence-select').addEventListener('change', displayBillingGateways);
        displayBillingGateways();
    });

    String.prototype.capitalize = function () {
        return this.charAt(0).toUpperCase() + this.slice(1);
    }
</script>
