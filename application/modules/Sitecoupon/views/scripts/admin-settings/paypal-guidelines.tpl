<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitecoupon
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: guidelines.tpl 2010-11-18 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h2>
  <?php echo $this->translate('Discount Coupons Plugin') ?>
</h2>
<?php if (engine_count($this->navigation)): ?>
  <div class='tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
  </div>
<?php endif; ?>

<div class='clear'>
  <a href="<?php echo $this->url(array('module' => 'sitecoupon', 'controller' => 'settings', 'action' => 'index'), 'admin_default', true) ?>" class="buttonlink" style="background-image:url(<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/back.png);padding-left:23px;"><?php echo $this->translate("Back to Global Settings"); ?></a>

  <div class='' style="margin-top:15px;">
    <h3><?php echo $this->translate("Guidelines for minor modification for coupons to work with PayPal enabled on your website.") ?></h3>
    <p><?php echo $this->translate("Please follow the steps below to do the minor modifications required to make coupons work with PayPal payment gateway enabled on your website.<br />Note: You need to do these changes, when you have created recurring Subscription Plans on your website. ");?>
    <br /><br />
		<div class='tip'>
			<span>
				<?php echo $this->translate('NOTE: Whenever you will upgrade SocialEngine Core for your site, these changes will be overwritten and they will then have to be re-applied in the respective files as mentioned below.'); ?>
			</span>
		</div>
    </p>
    <div class="admin_seaocore_guidelines_wrapper">
      <ul class="admin_seaocore_guidelines">
        <li>	
          <div class="steps">
            <a href="javascript:void(0);" onClick="guideline_show('step-1');"><?php echo $this->translate("Step 1") ?></a>
            <div id="step-1" style='display: none;'>
              <p>
                <?php echo $this->translate("a)  Open the file: '/application/modules/Payment/Plugin/Gateway/PayPal.php'."); ?><br />
                <?php echo $this->translate('b) Go to the line around line number 196 having:  <b>$package = $subscription->getPackage();</b> and find the below code:'); ?><br /><br />
                <?php echo '$subscription = $order->getSource(); <br />$package = $subscription->getPackage();'; ?>
              </p>
            </div>
          </div>
        </li>
        <li>	
          <div class="steps">
            <a href="javascript:void(0);" onClick="guideline_show('step-2');"><?php echo $this->translate("Step 2") ?></a>              
            <div id="step-2" style='display: none;'>
							<p>
								<?php echo $this->translate("a) Now, replace the above code with the new block of code below: <br /> <br />"); ?>
								<?php 
									echo '$subscription = $order->getSource();<br />
									$package = $subscription->getPackage();<br /><br />
									if (Engine_Api::_()->getDbtable( "modules" , "core" )->isModuleEnabled("sitecoupon") && !empty($params["code"])) {<br /><br />
									$result = Engine_Api::_()->getDbtable("coupons", "sitecoupon")->getCode($params["code"]);<br />
									$discount_value = 0;<br />
									if ($result->discount_type == "price") {<br />
									$discount_value = $result->discount_value;<br />
									} else if ($result->discount_type == "percentage") {<br />
									$discount_value = ($package->price ) * ($result->discount_value / 100);<br />
									}<br />
									$totalValue = $package->price - $discount_value;<br />
									$package->price = $totalValue;<br />
									}<br />'; 
								?>
								<br /><br />
							</p>
            </div>
          </div>
        </li>
      </ul>
    </div>
  </div> 

<script type="text/javascript">
  function guideline_show(id) {
    if(scriptJquery('#'+id).css('display') == 'block') {
      scriptJquery('#'+id).css('display','none');
    } else {
      scriptJquery('#'+id).css('display','block');
    }
  }
</script>
