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
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
  	. 'application/modules/Seaocore/externals/styles/styles.css');
?>
<script type="text/javascript">
  function multiDelete() {
    return confirm('<?php echo $this->string()->escapeJavascript($this->translate("Are you sure you want to delete selected coupons?")) ?>');
  }

  function selectAll() {
		var i;
		var inputs = scriptJquery('#multidelete_form');
    // var inputs = multidelete_form.elements;
		for (i = 1; i < inputs.length; i++) {
			if (!inputs[i].prop('disabled')) {
				inputs[i].prop('checked', inputs[0].prop('checked'));
			}
		}
  }
</script>

<h2><?php echo $this->translate("Discount Coupons Plugin") ?></h2>
<?php if (engine_count($this->navigation)): ?>
  <div class='tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
  </div>
<?php endif; ?>

<h3><?php echo $this->translate('Manage Coupons'); ?></h3>
<p>
  <?php echo $this->translate('This page lists all the coupons created by you. Here, you can monitor coupons, enable / disable them and also edit or delete coupons, etc. Entering criteria into the filter fields will help you find specific coupon entries. Leaving the filter fields blank will show all the coupon entries on your social network.'); ?>
</p>
<br />

<?php if( $this->paginator->getTotalItemCount() > 0 ): ?>
  <script type="text/javascript">
		var currentOrder = '<?php echo $this->order ?>';
		var currentOrderDirection = '<?php echo $this->order_direction ?>';
		var changeOrder = function(order, default_direction) {
			if( order == currentOrder ) {
				scriptJquery('#'+order_direction).val( currentOrderDirection == 'ASC' ? 'DESC' : 'ASC' );
			} 
			else {
				scriptJquery('#'+order).val(order);
				scriptJquery('#'+order_direction).val(default_direction);
			}
			scriptJquery('#'+filter_form).submit();
		}
  </script>
<?php endif; ?>

<div class="admin_search sitepage_admin_search">
  <div class="search">
    <form method="post" class="global_form_box" action="">
      <div>
	      <label>
	      	<?php echo  $this->translate("Coupon Name") ?>
	      </label>
	      <?php if( empty($this->name)):?>
	      	<input type="text" name="name" /> 
	      <?php else: ?>
	      	<input type="text" name="name" value="<?php echo $this->translate($this->name)?>"/>
	      <?php endif;?>
      </div>
      <div>
      	<label>
      		<?php echo  $this->translate("Coupon Code") ?>
      	</label>	
      	<?php if( empty($this->code)):?>
      		<input type="text" name="code" /> 
      	<?php else: ?> 
      		<input type="text" name="code" value="<?php echo $this->translate($this->code)?>" />
      	<?php endif;?>
      </div>
      <div>
	      <label>
	      	<?php echo  $this->translate("Expiry Date : ex (2000-12-01)") ?>
	      </label>
	      <?php if( empty($this->expirydate)):?>
	      	<input type="text" name="expirydate" /> 
	      <?php else: ?>
	      	<input type="text" name="expirydate" value="<?php echo $this->translate($this->expirydate)?>"/>
	      <?php endif;?>
      </div>
      <div>
	      <label>
	      	<?php echo  $this->translate("Discount Value") ?>
	      </label>
	      <?php if( empty($this->discount_value)):?>
	      	<input type="text" name="discount_value" /> 
	      <?php else: ?>
	      	<input type="text" name="discount_value" value="<?php echo $this->translate($this->discount_value)?>"/>
	      <?php endif;?>
      </div>
      <div>
	    	<label>
	      	<?php echo  $this->translate("Discount Type") ?>
	      </label>
        <select name="discount_type">
          <option value="0" ></option>
          <option value="2" <?php if( $this->discount_type == 2) echo "selected";?> ><?php echo $this->translate("Percentage") ?></option>
          <option value="1" <?php if( $this->discount_type == 1) echo "selected";?> ><?php echo $this->translate("Price") ?></option>
         </select>
      </div>
      <?php if(!empty($this->contentModule)): ?>
      <div>
	    	<label>
	      	<?php echo  $this->translate("Product Type") ?>
	      </label>
        <select id="" name="package_type">
        <option value="0" ></option>
          <!--<option value="00" ><?php //echo $this->translate('All') ?></option>		-->
          <?php foreach ( $this->contentModule as $package): ?>
          <option value="<?php echo $package['package_type'] ?>" <?php if( $this->package_type == $package['package_type']) echo "selected";?> > <?php echo ucfirst($package['title']) ?></option>
         <?php  endforeach; ?>
         </select>
      </div>
      <?php endif; ?>
<!--      <div>
	    	<label>
	      	<?php //echo  $this->translate("Recurrence") ?>
	      </label>
        <select name="recurrence">
          <option value="0" ></option>
          <option value="2" <?php //if( $this->recurrence == 2) echo "selected";?> ><?php //echo $this->translate("Yes") ?></option>
          <option value="1" <?php //if( $this->recurrence == 1) echo "selected";?> ><?php //echo $this->translate("No") ?></option>
         </select>
      </div>-->
      <div>
	    	<label>
	      	<?php echo  $this->translate("Enabled") ?>
	      </label>
        <select name="enabled">
          <option value="0" ></option>
          <option value="2" <?php if( $this->enabled == 2) echo "selected";?> ><?php echo $this->translate("Yes") ?></option>
          <option value="1" <?php if( $this->enabled == 1) echo "selected";?> ><?php echo $this->translate("No") ?></option>
         </select>
      </div>
      <div>
	    	<label>
	      	<?php echo  $this->translate("Status") ?>
	      </label>
        <select name="status">
          <option value="0" ></option>
          <option value="2" <?php if( $this->status == 2) echo "selected";?> ><?php echo $this->translate("Active") ?></option>
          <option value="1" <?php if( $this->status == 1) echo "selected";?> ><?php echo $this->translate("Expired") ?></option>
         </select>
      </div>
      <div class="sitepage_search_button">
        <button type="submit" name="search" ><?php echo $this->translate("Search") ?></button>
      </div>
    </form>
  </div>
</div>
<br />

<div class='admin_search'>
  <?php echo $this->formFilter->render($this) ?>
</div>

<div class='admin_results'>
  <div>
    <?php $count = $this->paginator->getTotalItemCount() ?>
    <?php echo $this->translate(array("%s coupon found.", "%s coupons found.", $count), $count) ?>
  </div>
  <div>
    <?php echo $this->paginationControl($this->paginator, null, null, array(
      'query' => $this->formValues,
      'pageAsQuery' => true,
    )); ?>
  </div>
</div>
<br />

<?php if( engine_count($this->paginator) ): ?>
  <form id='multidelete_form' method="post" action="<?php echo $this->url(array('action' => 'deleteselected'), 'admin_default');
?>" onSubmit="return multiDelete()" class="global_form">

<div>
  <table class='admin_table' width= "100%">
    <thead>
      <tr>
        <th class='admin_table_short' align="left"><input onclick='selectAll();' type='checkbox' class='checkbox' /></th>
        <?php $class = ( $this->order == 'coupon_id' ? 'admin_table_ordering admin_table_direction_' . strtolower($this->order_direction) : '' ) ?>
        <th class="<?php echo $class ?>" align="center"><a href="javascript:void(0);" onclick="javascript:changeOrder('coupon_id', 'DESC');"><?php echo $this->translate('ID'); ?></a></th>
        <?php $class = ( $this->order == 'name' ? 'admin_table_ordering admin_table_direction_' . strtolower($this->order_direction) : '' ) ?>
        <th class="<?php echo $class ?>" align="left"><a href="javascript:void(0);" onclick="javascript:changeOrder('name', 'ASC');"><?php echo $this->translate('Coupon Name'); ?></a></th>
        <?php $class = ( $this->order == 'code' ? 'admin_table_ordering admin_table_direction_' . strtolower($this->order_direction) : '' ) ?>
        <th class="<?php echo $class ?>" align="left"><a href="javascript:void(0);" onclick="javascript:changeOrder('code', 'ASC');"><?php echo $this->translate('Coupon Code'); ?></a></th>
        <?php $class = ( $this->order == 'expirydate' ? 'admin_table_ordering admin_table_direction_' . strtolower($this->order_direction) : '' ) ?>
				<th class="<?php echo $class ?>" align="center"><a href="javascript:void(0);" onclick="javascript:changeOrder('expirydate', 'ASC');"><?php echo $this->translate('Expiry Date'); ?></a></th>
				 <?php $class = ( $this->order == 'discount_value' ? 'admin_table_ordering admin_table_direction_' . strtolower($this->order_direction) : '' ) ?>
        <th class="<?php echo $class ?>" align="center"><a href="javascript:void(0);" onclick="javascript:changeOrder('discount_value', 'ASC');"><?php echo $this->translate('Discount Value'); ?></a></th>
        <?php $class = ( $this->order == 'package_type' ? 'admin_table_ordering admin_table_direction_' . strtolower($this->order_direction) : '' ) ?>
        <th class="<?php echo $class ?>" align="center"><a href="javascript:void(0);" onclick="javascript:changeOrder('package_type', 'ASC');"><?php echo $this->translate('Product Type'); ?></a></th>
        <?php $class = ( $this->order == 'expirydate' ? 'admin_table_ordering admin_table_direction_' . strtolower($this->order_direction) : '' ) ?>
        <th class="<?php echo $class ?>" align="center"><a href="javascript:void(0);" onclick="javascript:changeOrder('expirydate', 'ASC');"><?php echo $this->translate('Status'); ?></a></th>
        <?php $class = ( $this->order == 'status' ? 'admin_table_ordering admin_table_direction_' . strtolower($this->order_direction) : '' ) ?>
        <th class="<?php echo $class ?>" align="center"><a href="javascript:void(0);" onclick="javascript:changeOrder('status', 'ASC');"><?php echo $this->translate('Enabled'); ?></a></th>
        <th class='admin_table_options' align="left"><?php echo $this->translate('Options'); ?></th>
      </tr>
    </thead>
    <tbody>
      <?php foreach( $this->paginator as $item ): ?>
        <tr>
					<td><input type='checkbox' name='delete_<?php echo $item->coupon_id; ?>' value='<?php echo $item->coupon_id ?>' class='checkbox' /></td>
					<td class="admin_table_centered"><?php echo $item->coupon_id ?></td>
					<?php
						$truncation_limit = 16;
						$tmpBody = strip_tags($item->name);
						$item_title = ( Engine_String::strlen($tmpBody) > $truncation_limit ? Engine_String::substr($tmpBody, 0, $truncation_limit) . '..' : $tmpBody );
					?>
					<td style="white-space: nowrap;" title="<?php echo $item->name ?>"><?php echo $item_title; ?></td> 
					<td align="center" title="<?php echo $item->code ?>"><?php echo $item->code ?></td>
					<?php if ($item->expirydate == '2250-01-01') : ?>
					<td align="center" class="admin_table_centered"><?php echo $this->translate('Never Expires') ?></td>
					<?php else : ?>
					<td align="center" class="admin_table_centered"><?php echo $this->translate($item->expirydate) ?></td>
					<?php endif; ?>
					<?php if ($item->discount_type == 'percentage'): ?>
					  <td class="admin_table_centered"><?php echo $item->discount_value ?>%</td>
					<?php else: ?>
					  <td class="admin_table_centered">
					  <?php echo $this->locale()->toCurrency($item->discount_value,Engine_Api::_()->getApi('settings', 'core')->getSetting('payment.currency', 'USD')) ?></td>
					<?php endif; ?>
					
					<?php if($item->package_type == 'sitepage_package') {
						$moduleName = 'Directory Items / Pages';
					} elseif($item->package_type == 'package') {
						$moduleName = 'Advertisements / Community Ads';
					} elseif($item->package_type == 'payment_package') {					
						$moduleName = 'Membership Subscriptions';
					} elseif($item->package_type == 'sitebusiness_package') {
						$moduleName = 'Directory Items / Businesses';
					}	elseif($item->package_type == 'sitegroup_package') {
						$moduleName = 'Group / Communities';
					} elseif($item->package_type == 'sitestore_package') {
						$moduleName = 'Stores / Marketplace - Ecommerce';
					}
					elseif ($item->package_type == 0) {
						 $moduleName = 'All Items';
					} 
					?>
					<td class="admin_table_centered"><?php echo $moduleName ?></td>
					<?php $today = date('Y-m-d') ;
						if($item->expirydate >= $today ) :
							$couponstatus = 'Active';
						else : 
							$couponstatus = 'Expired';
						endif;
					?>
					<td align="center" class="admin_table_centered"><?php echo $this->translate($couponstatus) ?></td>
					<td class="admin_table_centered"><?php echo ( $item->status ? $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitecoupon', 'controller' => 'manage', 'action' => 'enabled-coupon', 'coupon_id' => $item->coupon_id), $this->htmlImage('application/modules/Seaocore/externals/images/approved.gif', '', array('title' => $this->translate('Disable Coupon'))), array())  : $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitecoupon', 'controller' => 'manage', 'action' => 'enabled-coupon', 'coupon_id' => $item->coupon_id), $this->htmlImage('application/modules/Seaocore/externals/images/disapproved.gif', '', array('title' => $this->translate('Enable Coupon')))) ) ?></td >						
					<td><?php	echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitecoupon', 'controller' => 'coupon', 'action' => 'edit', 'coupon_id' => $item->coupon_id), $this->translate("Edit")) ;	?>
					<?php //if(empty($item->default)):?>
						| <a href='<?php echo $this->url(array('route' => 'admin_default', 'module' => 'sitecoupon', 'controller' => 'manage', 'action' => 'delete', 'coupon_id' => $item->coupon_id)) ?>' class="smoothbox">
							<?php echo $this->translate("Delete") ?>
						</a>
						<?php //endif; ?>
					</td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
  <br/>
  <div class='buttons'>
    <button type='submit'><?php echo $this->translate('Delete Selected'); ?></button>
  </div>
  <?php else:?>
    <div class="tip">
      <span><?php echo $this->translate("No results were found.") ?></span>
    </div>
  <?php endif; ?>
  </div>
</form>
