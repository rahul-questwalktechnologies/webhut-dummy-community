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
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
  	              . 'application/modules/Sitecoupon/externals/styles/style_sitecoupon.css');
?>
<?php if (!empty($this->coupon_id)) : ?>
<div id="global_header">
	<div class="layout_page_header">
		<div class="generic_layout_container layout_main">
			<div class="generic_layout_container layout_coupon_view_logo layout_core_menu_logo">
				<?php 
					$title = Engine_Api::_()->getApi('settings', 'core')->getSetting('core_general_site_title', $this->translate('_SITE_TITLE'));
					
					$logo  = $this->logo;
					$route = $this->viewer()->getIdentity()
					? array('route'=>'user_general', 'action'=>'home')
					: array('route'=>'default');
			
					echo ($logo)
					? $this->htmlLink($route, $this->htmlImage($logo, array('alt'=>$title)))
					: $this->htmlLink($route, $title)
			  ?>
			</div>
		</div>
	</div>
</div>
<div class="sitecoupon_view">
	<ul class="sitecoupon_listing">
		<li>
			<div class="sitecoupon_img">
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
				<div class="sitecoupon_det clr">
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
					<?php echo $this->translate('For'); ?>
					<?php echo $this->translate($moduleName); ?>
				</div>
			</div>
			<div class='sitecoupon_info'>
				<div class='sitecoupon_title'>
					<h3><?php echo $this->translate($this->coupon->name) ?></h3>
				</div>	
				<div class="sitecoupon_date">
			    <?php echo $this->translate('Valid Till:');?>
					<?php if ($this->coupon->expirydate == '2250-01-01'): ?>
						<?php echo $this->translate('Never Expires'); ?>
					<?php else: ?>
						<span title="<?php echo date("D, j M Y", strtotime($this->coupon->expirydate)); ?>"><?php echo date("m-d-Y", strtotime($this->coupon->expirydate)); ?></span>
					<?php endif; ?>
				</div>
				<div class="sitecoupon_stats">
					<span class="sitecoupon_stat sitecoupon_code sitecoupon_tip_wrapper">
						<span class="sitecoupon_tip">
							<span><?php echo $this->translate('Select and Copy Code to use');?></span>
							<i></i>
						</span>
						<input type="text" value="<?php echo $this->coupon->code ?>" class="sitecoupon_code_num" onclick="this.select()" readonly="">
						<!--<span class="sitecoupon_code_num"><?php //echo $this->translate( $this->coupon->code) ?></span>-->
					</span>
					
					<span class="sitecoupon_stat sitecoupon_discount sitecoupon_tip_wrapper">
						<span class="sitecoupon_tip">
							<span><?php echo $this->translate('Coupon Discount Value');?></span>
							<i></i>
						</span>
						<?php if ($this->coupon->discount_type == 'percentage'): ?>
							<span class="discount_value"><?php echo $this->coupon->discount_value ?>%</span>
						<?php else: ?>
							<span class="discount_value"><?php echo Engine_Api::_()->sitecoupon()->getPriceWithCurrency($this->coupon->discount_value);  ?></span>
						<?php endif; ?>
					</span>
					<?php $countResults = Engine_Api::_()->getDbtable('usages', 'sitecoupon')->getOneTimeUsages($this->coupon->coupon_id);
						if ($this->coupon->maximum_per_code != 0) {
							$maximum_per_code = $this->coupon->maximum_per_code;
							$countResult = $maximum_per_code - $countResults;
							if (!empty($countResult) && $countResult > 1) {
								echo '<span class="sitecoupon_stat sitecoupon_left fright">';
								echo $countResult;
								echo $this->translate(' coupons left.');
								echo '</span>';
							} 
							else {
								echo '<span class="sitecoupon_stat sitecoupon_left fright">';
								echo $countResult;
								echo $this->translate(' coupon left.');
								echo '</span>';
							}
						}
					?>
				</div>
				<div class='sitecoupon_des'>
					<?php echo $this->translate(''); ?> <?php echo $this->coupon->description ?>
				</div>
			</div>
		</li>
	</ul>
</div>
<?php endif; ?>


<div class="sitecoupon_use_tip">
	<div>
		<h3><?php echo $this->translate("Tip: How to Use Coupon Codes?"); ?></h3>

	</div>
	<div class="sitecoupon_use_tips">
		<p><?php echo $this->translate('1. Select and copy the "Coupon Code".'); ?></p>
		<p><?php echo $this->translate('2. While making payment, paste or type the coupon code in the "Coupon Code" box.'); ?></p>
		<p><?php echo $this->translate('3. Click on "Apply Code" button.'); ?></p>
		<p><?php echo $this->translate("4. Complete your order."); ?></p>
	</div>
</div>




<?php if($this->result->getTotalItemCount()):?>
<div class="view_more_coupon_listing">
	<div class="view_more_coupon_listing_header">
		<div class="fleft">
			<?php if (!empty($this->coupon_id)) : ?>
				<h3><?php echo $this->translate("More Coupons"); ?></h3>
			<?php else: ?>
				<h3><?php echo $this->translate("Coupons"); ?></h3>
			<?php endif; ?>
		</div>
		<div class="fright">
			<a href='javascript:void(0);' onclick="showSmoothBox('<?php echo $this->url(array(), 'sitecoupon_browse', true) ?>')" id="coupon_popup"><?php echo $this->translate('See All');?> &raquo;</a>
		</div>
	</div>		
	<ul class="sitecoupon_listing">
		<?php foreach ($this->result as $result): ?>
			<li>
				<div class="sitecoupon_img"> 
					<span>
						<table width="100%" height="100%">
							<tr>
								<td valign="middle" align="center" style="text-align:center;">
									<?php if(!empty($result->photo_id)):?>
										<?php  echo $this->itemPhoto($result, 'thumb.profile'); ?>
									<?php else: ?>
										<?php if ($result->package_type == 'payment_package'): ?>
											<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_sub.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
										<?php elseif ($result->package_type == 'package'): ?>
											<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_ads.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
										<?php elseif ($result->package_type == 'sitepage_package' || $result->package_type == 'sitebusiness_package' || $result->package_type == 'sitegroup_package' || $result->package_type == 'sitestore_package'): ?>
											<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_page.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
										<?php else: ?>
											<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_thumb_icon.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
										<?php endif;?>
									<?php endif;?>
								</td>
							</tr>
						</table>
					</span>
					<div class="sitecoupon_det clr">
						<?php
							if($result->package_type == 'sitepage_package') {
								$moduleName = 'Pages';
							} elseif($result->package_type == 'package') {
								$moduleName = 'Advertising';
							} elseif($result->package_type == 'payment_package') {
								$moduleName = 'Subscription';
							} elseif($result->package_type == 'sitebusiness_package') {
								$moduleName = 'Businesses';
							}	elseif($result->package_type == 'sitegroup_package') {
								$moduleName = 'Groups';
							}	elseif($result->package_type == 'sitestore_package') {
								$moduleName = 'Stores';
							}	elseif ($result->package_type == 0) {
								$moduleName = 'All Items';
							}
						?>
						<?php echo $this->translate('For ' .$moduleName); ?>
					</div>
				</div>
				<div class='sitecoupon_info'>
					<div class='sitecoupon_title'>
						<?php echo $result->name ?></h3>
					</div>
					<div class="sitecoupon_date">
						<?php echo $this->translate('Valid Till:');?>
						<?php if ($result->expirydate == '2250-01-01'): ?>
							<?php echo $this->translate('Never Expires'); ?>
						<?php else: ?>
							<span title="<?php echo date("D, j M Y", strtotime($result->expirydate)); ?>"><?php echo date("m-d-Y", strtotime($result->expirydate)); ?></span>
						<?php endif; ?>
					</div>
					<div class="sitecoupon_stats">
						<span class="sitecoupon_stat sitecoupon_code sitecoupon_tip_wrapper">
							<span class="sitecoupon_tip">
								<span><?php echo $this->translate('Select & Copy to Use');?></span>
								<i></i>
							</span>
							<input type="text" value="<?php echo $result->code ?>" class="sitecoupon_code_num" onclick="this.select()" readonly="">
							<!--<span class="sitecoupon_code_num"><?php //echo $result->code ?></span>-->
						</span>
						
						<span class="sitecoupon_stat sitecoupon_discount sitecoupon_tip_wrapper">
							<span class="sitecoupon_tip">
								<span><?php echo $this->translate('Coupon Discount Value');?></span>
								<i></i>
							</span>
							<?php if ($result->discount_type == 'percentage'): ?>
								<span class="discount_value"><?php echo $result->discount_value ?>%</span>
							<?php else: ?>
								<span class="discount_value"><?php echo Engine_Api::_()->sitecoupon()->getPriceWithCurrency($result->discount_value);  ?></span>
							<?php endif; ?>
						</span>
						<?php $countResults = Engine_Api::_()->getDbtable('usages', 'sitecoupon')->getOneTimeUsages($result->coupon_id);
							if ($result->maximum_per_code != 0) {
								$maximum_per_code = $result->maximum_per_code;
								$countResult = $maximum_per_code - $countResults;
								if (!empty($countResult) && $countResult > 1) {
									echo '<span class="sitecoupon_stat sitecoupon_left fright">';
									echo $countResult;
									echo $this->translate(' coupons left.');
									echo '</span>';
								} 
								else {
									echo '<span class="sitecoupon_stat sitecoupon_left fright">';
									echo $countResult;
									echo $this->translate(' coupon left.');
									echo '</span>';
								}
							}
						?>
					</div> 
					<div class='sitecoupon_des'>
						<?php echo $this->viewMore($result->description); ?><br />
					</div>
				</div>
			</li>
		<?php endforeach; ?>
	</ul>
	<?php //echo $this->paginationControl($this->paginator, null, array("pagination/pagination.tpl", "sitepageoffer"), array("orderby" => $this->orderby)); ?>
</div>	
<?php else: ?>
	<div class="tip" style="margin:20px;">
		<span>
			<?php echo $this->translate('There are no coupons.');?>
		</span>
	</div>
<?php endif;?>
<?php echo $this->paginationControl($this->result, null, null, array(
  'pageAsQuery' => true,
)); ?>

<script type="text/javascript">
	function showSmoothBox(url) {
		scriptJquery('#coupon_popup').attr('href', url);
		scriptJquery('#coupon_popup').attr('target', '_blank');
		setTimeout('close();', 100);
	}
</script>