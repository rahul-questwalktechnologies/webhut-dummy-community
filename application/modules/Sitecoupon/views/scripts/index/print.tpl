<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: print.tpl 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php 
	$baseUrl = $this->layout()->staticBaseUrl;
	$this->headLink()
			->prependStylesheet($baseUrl.'application/modules/Sitecoupon/externals/styles/style_print.css');
?>
<link href="<?php echo $baseUrl.'application/modules/Sitecoupon/externals/styles/style_print.css'?>" type="text/css" rel="stylesheet" media="print">

<div class="sitecoupon_view_wrapper">
	<div class="sitecoupon_view_title"><?php echo $this->translate(Engine_Api::_()->getApi('settings', 'core')->getSetting('core.general.site.title'));?></div>
	<ul class="view_coupon_listing">
		<li>
			<div class="view_coupon_img">
				<span>
					<table width="100%" height="100%">
						<tr>
							<td valign="middle" align="center" style="text-align:center;">
								<?php if(!empty($this->coupon->photo_id)):?>
									<?php  echo $this->itemPhoto($this->coupon, 'thumb.profile'); ?>
								<?php else: ?>
									<?php if ($this->coupon->package_type == 'payment_package'): ?>
										<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_sub.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
									<?php elseif ($this->coupon->package_type == 'package'): ?>
										<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_ads.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
									<?php elseif ($this->coupon->package_type == 'sitepage_package' || $this->coupon->package_type == 'sitebusiness_package'  || $this->coupon->package_type == 'sitegroup_package'  || $this->coupon->package_type == 'sitestore_package'): ?>
										<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_page.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
									<?php else: ?>
										<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_thumb_icon.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
									<?php endif;?>
								<?php endif;?>
							</td>
						</tr>
					</table>
				</span>
				<?php
					if($this->coupon->package_type == 'sitepage_package') {
						$moduleName = 'Pages';
					} elseif($this->coupon->package_type == 'package') {
						$moduleName = 'Advertising';
					} elseif($this->coupon->package_type == 'payment_package') {
						$moduleName = 'Subscription';
					} elseif($this->coupon->package_type == 'sitebusiness_package') {
						$moduleName = 'Businesses';
					}	elseif($this->coupon->package_type == 'sitegroup_package') {
						$moduleName = 'Groups';
					}	elseif($this->coupon->package_type == 'sitestore_package') {
						$moduleName = 'Stores';
					}	elseif ($this->coupon->package_type == 0) {
						$moduleName = 'All Items';
					}
				?>
				<div class="view_coupon_det clr">
					<?php echo $this->translate('For ');?>
					<?php echo $moduleName; ?>
				</div>
			</div>
			<div class='view_coupon_info'>
				<div class='view_coupon_title'>
					<?php echo $this->translate($this->coupon->name) ?>
				</div>	
				<div class="view_coupon_date">
				    <?php echo $this->translate('Valid Till:');?>
						<?php if ($this->coupon->expirydate == '2250-01-01'): ?>
							<?php echo $this->translate('Never Expire'); ?>
						<?php else: ?>
						<?php echo date("m-d-Y", strtotime($this->coupon->expirydate)); ?>
						<?php endif; ?>
				</div>
				<div class="view_coupon_stats">
					<?php echo $this->translate('Coupon Code: ');?>	
					<?php echo $this->translate( $this->coupon->code) ?>
				</div>
					
				<div class="view_coupon_stats">
					<?php echo $this->translate('Discount Value: ');?>
					<?php if ($this->coupon->discount_type == 'percentage'): ?>
						<?php echo $this->coupon->discount_value ?>%
					<?php else: ?>
						<?php echo Engine_Api::_()->sitecoupon()->getPriceWithCurrency($this->coupon->discount_value);?>
					<?php endif; ?>
				</div>
				<div class='view_coupon_des'>
					<?php echo $this->translate(''); ?> <?php echo $this->coupon->description ?>
				</div>
			</div>
		</li>
	</ul>				
	
	<div id="printdiv" class="seaocore_print_button">
		<a href="javascript:void(0);" class="buttonlink sitecoupon_icon_print" onclick="printData()" align="right"><?php echo $this->translate('Take Print') ?></a>
	</div>
</div>
<script type="text/javascript">
 function printData() {
        document.getElementById('printdiv').css('display','none');
        window.print();
        setTimeout(function() {
             document.getElementById('printdiv').css('display','block');
        }, 500);
      }
</script>