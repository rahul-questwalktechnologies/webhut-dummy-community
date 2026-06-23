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


<ul class="sitecoupon_sidebar_listing">
	<li>
		<div class="sitecoupon_sidebar_img"> 
			<span>
				<table width="100%" height="100%">
					<tr>
						<td valign="middle" align="center" style="text-align:center;">
							<?php if(!empty($this->result->photo_id)):?>
								<?php  echo $this->itemPhoto($this->result, 'thumb.profile'); ?>
							<?php else: ?>
								<?php if ($this->result->package_type == 'payment_package'): ?>
									<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_sub.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
								<?php elseif ($this->result->package_type == 'package'): ?>
									<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_ads.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
								<?php elseif ($this->result->package_type == 'sitepage_package' || $this->result->package_type == 'sitebusiness_package'  || $this->result->package_type == 'sitegroup_package'  || $this->result->package_type == 'sitestore_package'): ?>
									<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_page.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
								<?php else: ?>
									<?php echo  "<img src='". $this->layout()->staticBaseUrl . "application/modules/Sitecoupon/externals/images/nophoto_coupon_thumb_icon.png' alt='' class='item_photo_sitecoupon_coupon  thumb_normal' />"; ?>
								<?php endif;?>
							<?php endif;?>
						</td>
					</tr>
				</table>
			</span>				
		</div>	
	  <div class='sitecoupon_sidebar_info'>
			<div class='sitecoupon_title'>
			<a href="javascript:void(0);" onclick="javascript:preview('<?php echo $this->result->coupon_id ?>', '<?php echo '500' ?>', '<?php echo '500' ?>', '<?php echo $this->result->package_type ?>');"><?php echo $this->result->name ?></a>
				<?php //echo $this->result->name ?>
			</div>
			
			<?php if (!empty($this->usagesshow)) : ?>
				<?php $countResults = Engine_Api::_()->getDbtable('usages', 'sitecoupon')->getOneTimeUsages($this->result->coupon_id);
					if ($this->result->maximum_per_code != 0) {
						$maximum_per_code = $this->result->maximum_per_code;
						$countResult = $maximum_per_code - $countResults;
						if (!empty($countResult) && $countResult > 1) {
							echo '<div class="sitecoupon_sidebar_date">';
							echo '<b>'. $countResult .'</b>';
							echo $this->translate(' coupons left.');
							echo '</div>';
						}
						else {
							echo '<div class="sitecoupon_sidebar_date">';
							echo '<b>'. $countResult .'</b>';
							echo $this->translate(' coupon left.');
							echo '</div>';
						}
					}
				?>
			<?php endif; ?>
			
			<div class="sitecoupon_sidebar_date">
				<?php echo $this->translate('Valid Till:');?>
				<?php if ($this->result->expirydate == '2250-01-01'): ?>
					<?php echo $this->translate('Never Expires'); ?>
				<?php else: ?>				  
					<span title="<?php echo date("D, j M Y", strtotime($this->result->expirydate)); ?>"><?php echo date("m-d-Y", strtotime($this->result->expirydate)); ?></span>
				<?php endif; ?>
			</div>

			<div class="sitecoupon_sidebar_date">
				<?php
					if($this->result->package_type == 'sitepage_package') {
						$moduleName = 'Pages';
					} elseif($this->result->package_type == 'package') {
						$moduleName = 'Advertising';
					} elseif($this->result->package_type == 'payment_package') {
						$moduleName = 'Subscription';
					} elseif($this->result->package_type == 'sitebusiness_package') {
						$moduleName = 'Businesses';
					}	elseif($this->result->package_type == 'sitegroup_package') {
						$moduleName = 'Groups';
					}	elseif($this->result->package_type == 'sitestore_package') {
						$moduleName = 'Stores';
					}	elseif ($this->result->package_type == 0) {
						$moduleName = 'All Items';
					}
				?>
				<?php echo $this->translate('For'); ?>
				<?php echo $moduleName; ?>
			</div>
			
			<div class='sitecoupon_sidebar_stats sitecoupon_code sitecoupon_tip_wrapper clr fleft' style="margin-top:5px;">
				<span class="sitecoupon_tip">
					<span><?php echo $this->translate('Select and Copy Code to use');?></span>
					<i></i>
				</span>
				<input type="text" value="<?php echo $this->result->code ?>" class="sitecoupon_code_num" onclick="this.select()" readonly="">
				<!--<span class="sitecoupon_code_num"><?php //echo $this->result->code ?></span>-->
			</div>
			<div class='sitecoupon_sidebar_stats sitecoupon_discount sitecoupon_tip_wrapper clr fleft'>
				<span class="sitecoupon_tip">
					<span><?php echo $this->translate('Coupon Discount Value');?></span>
					<i></i>
				</span>
				<span class="discount_value">
					<?php if ($this->result->discount_type == 'percentage'): ?>
						<?php echo $this->result->discount_value ?>%
					<?php else: ?>
						<?php echo Engine_Api::_()->sitecoupon()->getPriceWithCurrency($this->result->discount_value); ?>
					<?php endif; ?>
				</span>
			</div>
			
			<div class="sitecoupon_des">
			<?php $coupon_description = strip_tags($this->result->description);
			$coupon_description = Engine_String::strlen($coupon_description) > 90 ? Engine_String::substr($coupon_description, 0, 90) . '...' : $coupon_description;
			?>
			<?php  echo $coupon_description ?>
			</div>

			<?php if (!empty($this->print)) : ?>
			<div class="sitecoupon_action clr">
				<a href="<?php echo $this->escape($this->url(array('action'=>'print', 'coupon_id' => $this->result->coupon_id), 'sitecoupon_print' , true)); ?>" target="_blank" class="buttonlink sitecoupon_icon_print"><?php echo $this->translate("Print Coupon");?> </a>
		  </div>
		  <?php endif; ?>
		</div>
		<div class="clr" style="height:0px;"></div>	
	</li>
</ul>