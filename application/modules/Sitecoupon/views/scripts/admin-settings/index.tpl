<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h2>
  <?php echo $this->translate('Discount Coupons Plugin') ?>
</h2>

<?php if( engine_count($this->navigation) ): ?>
<div class='tabs'>
  <?php
    // Render the menu
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
  ?>
</div>
<?php endif; ?>

<?php if (empty($this->enabledGetway) && !empty($this->isActivate) ):  ?>
	<div class="seaocore_tip" >
		<span><?php $view = Zend_Registry::isRegistered('Zend_View') ? Zend_Registry::get('Zend_View') : null;
		echo $this->translate("There are currently no enabled payment gateways on your site. You must <a href='" . $view->url(array('module' => 'payment', 'controller' => 'gateway'), 'admin_default', true) . "' target='_blank'>enable payment gateways</a> from the \"Billing\" > \"Gateways\" section before creating a coupon.") ?></span>
	</div>
<?php endif;  ?>

<?php 
if( !empty($this->isModsSupport) ):
	foreach( $this->isModsSupport as $modName ) {
		echo $this->translate('<div class="tip"><span>Note: Your website does not have the latest version of "%s". Please upgrade "%s" on your website to the latest version available in your SocialEngineAddOns Client Area to enable its integration with "Discount Coupons Plugin".</span></div>', ucfirst($modName), ucfirst($modName));
	}
endif;
?>

<?php if (!empty($this->client_filecheck)):  ?>
	<div class="tip">
		<span><?php echo $this->translate('You have enabled 2Checkout payment gateway on your site after creating packages / plans for different product types. Please edit such packages / plans and click on "Save Changes" button to send their entries to 2Checkout. (Note: If you are not aware of such packages / plans, then edit all the packages / plans created on your site for the product types enabled from Global Settings.)') ?></span>
	</div>
<?php endif;  ?>

<div class='seaocore_settings_form'>
	<?php if( !empty($this->isActivate) ): ?>
			
		<a href="<?php echo $this->url(array('module' => 'sitecoupon', 'controller' => 'settings', 'action' => 'paypal-guidelines'), 'admin_default', true) ?>" class="buttonlink" style="background-image:url(<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/admin/help.gif);padding-left:23px;"><?php echo $this->translate("Guidelines for minor modification for coupons to work with PayPal enabled on your website."); ?></a>
		<br />  <br />
		
		<a href="<?php echo $this->url(array('module' => 'sitecoupon', 'controller' => 'settings', 'action' => 'guidelines'), 'admin_default', true) ?>" class="buttonlink" style="background-image:url(<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/admin/help.gif);padding-left:23px;"><?php echo $this->translate("Guidelines for minor modification for coupons to work with 2Checkout enabled on your website."); ?></a>
		<br />  <br />

		
	<?php endif; ?>
  <div class='settings'>
    <?php
      //RENDEDR THE FORM		
      echo $this->form->render($this);
    ?>
  </div>
</div>