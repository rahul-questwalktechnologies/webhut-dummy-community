<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: gettotal.tpl 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
  <?php if ($this->status == true) : ?>
    <ul style="margin:0px 0px 5px;" class="form-notices">
      <li style="margin:0px;">
        <?php echo $this->translate('This coupon code is valid.'); ?>
      </li>  
    </ul>
  <?php endif; ?>
  <p>
    <?php echo $this->translate('Discount Price:') ?>
    <b><?php echo Engine_Api::_()->sitecoupon()->getPriceWithCurrency($this->discount_value);  ?></b>
  </p>
  <?php
    // Plan is free
    $package = $this->package;
    $totalValue = $this->totalValue;
    
    if($package->getType() != 'communityad_package') {
    
    if( $package->price == 0 ) {
      $str = $this->translate('Free');
    }

    // Plan is recurring
    else if( $package->recurrence > 0 && $package->recurrence_type != 'forever' ) {

      // Make full string
      if( $package->recurrence == 1 ) { // (Week|Month|Year)ly
        if( $package->recurrence_type == 'day' ) {
          $typeStr = $this->translate('daily');
        } else {
          $typeStr = $this->translate($package->recurrence_type . 'ly');
        }
        $str = sprintf($this->translate('%1$s %2$s'), $totalValue, $typeStr);
      } else { // per x (Week|Month|Year)s
        $typeStr = $this->translate(array($package->recurrence_type, $package->recurrence_type . 's', $package->recurrence));
        $str = sprintf($this->translate('%1$s per %2$s %3$s'), $totalValue,
        $package->recurrence, $typeStr); // @todo currency
      }
    }

    // Plan is one-time
    else {
      $str = sprintf($this->translate('One-time fee of %1$s'), $totalValue);
    }

    // Add duration, if not forever
    if( $package->duration > 0 && $package->duration_type != 'forever' ) {
      $typeStr = $this->translate(array($package->duration_type, $package->duration_type . 's', $package->duration));
      $str = sprintf($this->translate('%1$s for %2$s %3$s'), $str, $package->duration, $typeStr);
    }
  ?>
  <p>
    <?php if( $this->package->recurrence ): ?>
      <?php echo $this->translate('Please setup your subscription to continue after discount:') ?>
    <?php else: ?>
      <?php echo $this->translate('Please pay a one time fee to continue after discount:') ?>
    <?php endif; ?>
    <b><?php echo $str; ?></b>
  </p>
<?php } else {
    switch ($package->price_model) {
      case 'Pay/click':
        if ($package->price == 0 && $package->model_detail != -1) { 
          $str = $this->translate('This package is free. Advertisers will not have to pay for Ads created in this package. Ads of this package will have a life of %1$s clicks.', $package->model_detail);
        } elseif ($package->price == 0 && $package->model_detail == -1) { 
          $str = $this->translate('This package is free. Advertisers will not have to pay for Ads created in this package. Ads of this package will be able to get unlimited clicks.');
        } elseif ($package->price != 0 && $package->model_detail != -1) { 
          $str = $this->translate('The price of this package is %1$s after discount. Advertisers will have to pay this amount to receive %2$s clicks on their ads of this package.', $totalValue, $package->model_detail);
        } elseif ($package->price != 0 && $package->model_detail == -1) { 
          $str = $this->translate('The price of this package is %1$s after discount. Advertisers will have to pay this amount to create ads of this package. Ads of this package will be able to get unlimited clicks.', $totalValue);
        }
        break;

      case 'Pay/view':
        if ($package->price == 0 && $package->model_detail != -1) {
          $str = $this->translate('This package is free. Advertisers will not have to pay for Ads created in this package. Ads of this package will have a life of %1$s views.', $package->model_detail);
        } elseif ($package->price == 0 && $package->model_detail == -1) {
          $str = $this->translate('This package is free. Advertisers will not have to pay for Ads created in this package. Ads of this package will be able to get unlimited views.');
        } elseif ($package->price != 0 && $package->model_detail != -1) {
          $str = $this->translate('The price of this package is %1$s after discount. Advertisers will have to pay this amount to receive %2$s views on their ads of this package.', $totalValue, $package->model_detail);
        } elseif ($package->price != 0 && $package->model_detail == -1) {
          $str = $this->translate('The price of this package is %1$s after discount. Advertisers will have to pay this amount to create ads of this package. Ads of this package will be able to get unlimited views.', $totalValue);
        }
        break;

      case 'Pay/period':
        if ($package->price == 0 && $package->model_detail != -1) {
          $str = $this->translate('This package is free. Advertisers will not have to pay for Ads created in this package. Ads of this package will be able to run for %1$s days.', $package->model_detail);
        } elseif ($package->price == 0 && $package->model_detail == -1) {
          $str = $this->translate('This package is free. Advertisers will not have to pay for Ads created in this package. Ads of this package will be able to run for unlimited days.');
        } elseif ($package->price != 0 && $package->model_detail != -1) {
          $str = $this->translate('The price of this package is %1$s after discount. Advertisers will have to pay this amount to make this ad run for %2$s days.', $totalValue, $package->model_detail);
        } elseif ($package->price != 0 && $package->model_detail == -1) {
          $str = $this->translate('The price of this package is %1$s after discount. Advertisers will have to pay this amount to create ads of this package. Ads of this package will be able to run for unlimited days.', $totalValue);
        }
        break;
    } ?>
		<p>
			<?php echo $str;  ?>
		</p>
<?php } ?>