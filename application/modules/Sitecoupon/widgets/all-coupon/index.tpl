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
	
	function Ordercouponselect(page) {
		var sitecouponSearchSelectbox = '<?php echo $this->selectbox ?>';
		var sitecouponPage = <?php echo sprintf('%d', $this->paginator->getCurrentPageNumber()) ?>;
		var url = en4.core.baseUrl + 'widget/index/mod/sitecoupon/name/all-coupon';

		if(scriptJquery('#'+sitecoupon_search) != null) {
			scriptJquery('#'+sitecoupon_search).html('<center><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/loading.gif" /></center>'); 
		}
		
		en4.core.request.send(scriptJquery.ajax({
			'url' : url,
			'data' : {
				'format' : 'html',
				'subject' : en4.core.subject.guid,
				'selectbox' : scriptJquery('#'+sitecoupon_search_input_selectbox).val(),
				'isajax' : '1',
				'page' : page,
				'itemCount' : '<?php echo $this->totalCoupons ?>',
			},
			success : function(responseTree, responseElements, responseHTML, responseJavaScript) {
				document.getElementById('sitecoupon_search').html(responseHTML);
      }
		}));
	}
</script>

<script type="text/javascript">
  var pageAction = function(page){
		Ordercouponselect(page);
  }
</script>

<?php if($this->result->getTotalItemCount()):?>
	<?php if (empty($this->isajax)) : ?>
		<div class="sitecoupon_search_box">
			<div class="sitecoupon_search_box_element">
				<b><?php echo $this->translate('Show Coupons For:');?></b>
				<select name="default_visibility" id="sitecoupon_search_input_selectbox" onchange = "Ordercouponselect(1)">
				
					<?php if($this->selectbox == '1'): ?>
						<option value="1" selected='selected'><?php echo $this->translate(""); ?></option>
					<?php else:?>
						<option value="1"><?php echo $this->translate(""); ?></option>
					<?php endif;?>
					
					<?php if($this->selectbox == '0'): ?>
						<option value="0" selected='selected'><?php echo $this->translate("All Items"); ?></option>
					<?php else:?>
						<option value="0"><?php echo $this->translate("All Items"); ?></option>
					<?php endif;?>
					
					<?php if($this->selectbox == 'sitepage_package'): ?>
						<option value="sitepage_package" selected='selected'><?php echo $this->translate("Pages"); ?></option>
					<?php elseif (engine_in_array("sitepage_package", $this->search_column)):?>
						<option value="sitepage_package"><?php echo $this->translate("Pages"); ?></option>
					<?php endif;?>
					
					<?php if($this->selectbox == 'package'): ?>
						<option value="package" selected='selected'><?php echo $this->translate("Advertising"); ?></option>
					<?php elseif (engine_in_array("package", $this->search_column)):?>
						<option value="package"><?php echo $this->translate("Advertising"); ?></option>
					<?php endif;?>
					
					<?php if($this->selectbox == 'payment_package'): ?>
						<option value="payment_package" selected='selected'><?php echo $this->translate("Subscription"); ?></option>
					<?php elseif (engine_in_array("payment_package", $this->search_column)):?>
						<option value="payment_package"><?php echo $this->translate("Subscription"); ?></option>
					<?php endif;?>
					
					<?php if($this->selectbox == 'sitebusiness_package'): ?>
						<option value="sitebusiness_package" selected='selected'><?php echo $this->translate("Businesses"); ?></option>
					<?php elseif (engine_in_array("sitebusiness_package", $this->search_column)):?>
						<option value="sitebusiness_package"><?php echo $this->translate("Businesses"); ?></option>
					<?php endif;?>
										
					<?php if($this->selectbox == 'sitegroup_package'): ?>
						<option value="sitegroup_package" selected='selected'><?php echo $this->translate("Groups"); ?></option>
					<?php elseif (engine_in_array("sitegroup_package", $this->search_column)):?>
						<option value="sitegroup_package"><?php echo $this->translate("Groups"); ?></option>
					<?php endif;?>
															
					<?php if($this->selectbox == 'sitestore_package'): ?>
						<option value="sitestore_package" selected='selected'><?php echo $this->translate("Stores"); ?></option>
					<?php elseif (engine_in_array("sitestore_package", $this->search_column)):?>
						<option value="sitestore_package"><?php echo $this->translate("Stores"); ?></option>
					<?php endif;?>
					
				</select>
			</div>
		</div>	
		<div id='sitecoupon_search' class="clr">
	<?php endif; ?>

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
										<?php elseif ($result->package_type == 'sitepage_package' || $result->package_type == 'sitebusiness_package'  || $result->package_type == 'sitegroup_package'  || $result->package_type == 'sitestore_package'): ?>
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
						<?php echo $this->translate($moduleName); ?>
					</div>
				</div>
				<div class='sitecoupon_info'>
					<div class='sitecoupon_title'>
						<h3><a href="javascript:void(0);" onclick="javascript:preview('<?php echo $result->coupon_id ?>', '<?php echo '500' ?>', '<?php echo '500' ?>', '<?php echo $result->package_type ?>');"><?php echo $result->name ?></a></h3>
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
								<span><?php echo $this->translate('Select and Copy Code to use');?></span>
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
								<span class="discount_value"><?php echo Engine_Api::_()->sitecoupon()->getPriceWithCurrency($result->discount_value); ?></span>
							<?php endif; ?>
						</span>
						<?php if (!empty($this->usagesshow)) : ?>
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
						<?php endif; ?>
					</div> 
					<div class='sitecoupon_des'>
						<?php echo $this->viewMore($result->description); ?><br />
					</div>
				</div>
				<?php if (!empty($this->print)) : ?>
					<div class="sitecoupon_action" style="margin-left:150px;">
						<a href="<?php echo $this->escape($this->url(array('action'=>'print', 'coupon_id' => $result->coupon_id), 'sitecoupon_print' , true)); ?>" target="_blank" class="buttonlink sitecoupon_icon_print"><?php echo $this->translate("Print Coupon");?> </a>
					</div>
				<?php endif; ?>
			</li>
		<?php endforeach; ?>
	</ul>
	<?php echo $this->paginationControl($this->result, null, array("pagination/pagination.tpl", "sitecoupon"), array("orderby" => $this->orderby)); ?>
	<?php //echo $this->paginationControl($this->result, null, null, array('pageAsQuery' => true)); ?>
	<?php if (empty($this->isajax)) : ?>
	</div>
	<?php endif;?>
<?php else: ?>
	<div class="tip">
		<span>
			<?php echo $this->translate('No Coupons have been created yet.');?>
		</span>
	</div>
<?php endif;?>