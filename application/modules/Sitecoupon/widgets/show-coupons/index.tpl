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

<?php 
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitecoupon/externals/styles/style_sitecoupon.css');
?>
<script type="text/javascript">

	function preview(coupon_id, height, width, package_type) {
		 var height_width = "width="+width+",height="+height;
		 var child_window = window.open (en4.core.baseUrl + 'sitecoupon/index/previewcoupon/coupon_id/'+ coupon_id + '/package_type/' + package_type,'mywindow','scrollbars=yes,width=600,height=600');
	}
</script>

<?php if (engine_count($this->result)): ?>
	<ul class="sitecoupon_sidebar_listing">
		<?php foreach ($this->result as $result): ?>
			<li class="sitecoupon_des_tip_wrapper">
				<div class='sitecoupon_title'>
					<a href="javascript:void(0);" onclick="javascript:preview('<?php echo $result->coupon_id ?>', '<?php echo '500' ?>', '<?php echo '500' ?>', '<?php echo $result->package_type ?>');"><?php echo $result->name ?></a>
						<?php //echo $result->name ?>
				</div>
				<div class="sitecoupon_sidebar_small_img">
					<?php if(!empty($result->photo_id)):?>
						<?php  echo $this->itemPhoto($result, 'thumb.profile'); ?>
					<?php else: ?>
						<?php if ($result->package_type == 'payment_package'): ?>
							<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_sub.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
						<?php elseif ($result->package_type == 'package'): ?>
							<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_ads.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
						<?php elseif ($result->package_type == 'sitepage_package' || $result->package_type == 'sitebusiness_package'  || $result->package_type == 'sitegroup_package'  || $result->package_type == 'sitestore_package'): ?>
							<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_page.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
						<?php else: ?>
							<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_thumb_icon.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
						<?php endif;?>
					<?php endif;?>
				</div>	
				<div class='sitecoupon_sidebar_info'>
					<?php if (!empty($this->usagesshow)) : ?>
						<?php $countResults = Engine_Api::_()->getDbtable('usages', 'sitecoupon')->getOneTimeUsages($result->coupon_id);
							if ($result->maximum_per_code != 0) {
								$maximum_per_code = $result->maximum_per_code;
								$countResult = $maximum_per_code - $countResults;
								if (!empty($countResult) && $countResult > 1) {
									echo '<div class="sitecoupon_sidebar_date">';
									echo '<b>' .$countResult .'</b>';
									echo $this->translate(' coupons left.');
									echo '</div>';
								}
								else {
									echo '<div class="sitecoupon_sidebar_date">';
									echo '<b>' .$countResult .'</b>';
									echo $this->translate(' coupon left.');
									echo '</div>';
								}
							}
						?>
					<?php endif; ?>
					<div class="sitecoupon_sidebar_date">
						<?php echo $this->translate('Valid Till:');?>
						<?php if ($result->expirydate == '2250-01-01'): ?>
							<?php echo $this->translate('Never Expires'); ?>
						<?php else: ?>
						  <span title="<?php echo date("D, j M Y", strtotime($result->expirydate)); ?>"><?php echo date("m-d-Y", strtotime($result->expirydate)); ?></span>
						<?php endif; ?>
					</div>
					<div class="sitecoupon_sidebar_date">
						<?php
						  if($result->package_type == 'sitepage_package') {
								$moduleName = 'For Pages';
							} elseif($result->package_type == 'package') {
								$moduleName = 'For Advertising';
							} elseif($result->package_type == 'payment_package') {
								$moduleName = 'For Subscription';
							} elseif($result->package_type == 'sitebusiness_package') {
								$moduleName = 'For Businesses';
							}	elseif($result->package_type == 'sitegroup_package') {
								$moduleName = 'For Groups';
							}	elseif($result->package_type == 'sitestore_package') {
								$moduleName = 'For Stores';
							}	elseif ($result->package_type == 0) {
								$moduleName = 'For All Items';
							}
						?>
						<?php echo $moduleName; ?>
					</div>
				</div>
					<div class='sitecoupon_sidebar_stats sitecoupon_code sitecoupon_tip_wrapper clr fleft'>
						<span class="sitecoupon_tip">
							<span><?php echo $this->translate('Select and Copy Code to use');?></span>
							<i></i>
						</span>
						<input type="text" value="<?php echo $result->code ?>" class="sitecoupon_code_num" onclick="this.select()" readonly="">
						<!--<span class="sitecoupon_code_num"><?php //echo $result->code ?></span>-->
					</div>
					<div class='sitecoupon_sidebar_stats sitecoupon_discount sitecoupon_tip_wrapper clr fleft' style="margin-bottom:0px;">
						<span class="sitecoupon_tip">
							<span><?php echo $this->translate('Coupon Discount Value');?></span>
							<i></i>
						</span>
						<span class="discount_value">
							<?php if ($result->discount_type == 'percentage'): ?>
								<?php echo $result->discount_value ?>%
							<?php else: ?>
								<?php echo Engine_Api::_()->sitecoupon()->getPriceWithCurrency($result->discount_value);?>
							<?php endif; ?>
						</span>	
					</div>
					<?php if (!empty($this->print)) : ?>
					<div class="sitecoupon_action clr">
			  	  <a href="<?php echo $this->escape($this->url(array('action'=>'print', 'coupon_id' => $result->coupon_id), 'sitecoupon_print' , true)); ?>" target="_blank" class="buttonlink sitecoupon_icon_print"><?php echo $this->translate("Print Coupon");?> </a>
			  	</div>	
			  	<?php endif; ?>
			  <div class="clr" style="height:0px;"></div>	
				<div class="sitecoupon_des_tip">
					<i></i>
					<span>
						<?php $coupon_description = strip_tags($result->description);
						$coupon_description = Engine_String::strlen($coupon_description) > 90 ? Engine_String::substr($coupon_description, 0, 90) . '...' : $coupon_description;
						?>
						<?php  echo $coupon_description ?>
					</span>
				</div>
			</li>
		<?php endforeach; ?>
		<li class="sitecoupon_more">
			<a href='<?php echo $this->url(array(), 'sitecoupon_browse', true) ?>'><?php echo $this->translate('See All');?> &raquo;</a>
		</li>
	</ul>
<?php endif; ?>