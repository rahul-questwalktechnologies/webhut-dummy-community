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
<script type="text/javascript">
  en4.core.runonce.add(function() {
    scriptJquery('th.admin_table_short input[type=checkbox]').on('click', function() {
      scriptJquery('input[type=checkbox]').set('checked', $(this).get('checked', false));
    });
  });
  
  var delectSelected = function() {
    var checkboxes = scriptJquery('input[type=checkbox]');
    var selecteditems = [];

    checkboxes.each(function(item, index){
      var checked = item.get('checked', false);
      var value = item.get('value', false);
      if (checked == true && value != 'on'){
        selecteditems.push(value);
      }
    });

    scriptJquery('#'+ids).val(selecteditems);
    scriptJquery('#'+delete_selected).submit();
  }

  function multiDelete() {
    return confirm('<?php echo $this->string()->escapeJavascript($this->translate("Are you sure that you want to delete this coupon?")) ?>');
  }

</script>

<h2><?php echo $this->translate("Discount Coupons Plugin") ?></h2>
<?php if (engine_count($this->navigation)): ?>
  <div class='tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
  </div>
<?php endif; ?>

<h3><?php echo $this->translate('Coupon Reports'); ?></h3>
<p>
  <?php echo $this->translate('This page lists all the used coupons on your site and their details. Below, you can view the order details for a coupon code by clicking on its "Order Id". You can also view payment status, total paid, etc below. Entering criteria into the filter fields will help you find specific used coupon entries. Leaving the filter fields blank will show all the used coupon entries on your social network.'); ?>
</p>
<br />

<?php if( $this->paginator->getTotalItemCount() > 0 ): ?>
  <script type="text/javascript">
  var currentOrder = '<?php echo $this->order ?>';
  var currentOrderDirection = '<?php echo $this->order_direction ?>';
  var changeOrder = function(order, default_direction) {
    if( order == currentOrder ) {
      scriptJquery('#'+order_direction).val(currentOrderDirection == 'ASC' ? 'DESC' : 'ASC' );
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
	      	<?php echo  $this->translate("Coupon Code") ?>
	      </label>
	      <?php if( empty($this->name)):?>
	      	<input type="text" name="name" /> 
	      <?php else: ?>
	      	<input type="text" name="name" value="<?php echo $this->translate($this->name)?>"/>
	      <?php endif;?>
      </div>
      <div>
	    	<label>
	      	<?php echo  $this->translate("Payment Status") ?>
	      </label>
        <select id="" name="state">
          <option value="0" ></option>
          <option value="pending" <?php if( $this->state == 'pending') echo "selected";?> ><?php echo $this->translate("Pending") ?></option>
          <option value="cancelled" <?php if( $this->state == 'cancelled') echo "selected";?> ><?php echo $this->translate("Cancelled") ?></option>
          <option value="failed" <?php if( $this->state == 'failed') echo "selected";?> ><?php echo $this->translate("Failed") ?></option>
          <option value="incomplete" <?php if( $this->state == 'incomplete') echo "selected";?> ><?php echo $this->translate("Incomplete") ?></option>
          <option value="complete" <?php if( $this->state == 'complete') echo "selected";?> ><?php echo $this->translate("Complete") ?></option>
         </select>
      </div>
      <?php if(!empty($this->contentModule)): ?>
      <div>
	    	<label>
	      	<?php echo  $this->translate("Product Type") ?>
	      </label>
        <select id="" name="package_type">
          <option value="0" ></option>		
          <?php foreach ( $this->contentModule as $package): ?>
          <option value="<?php echo $package['package_type'] ?>" <?php if( $this->package_type == $package['package_type']) echo "selected";?> > <?php echo ucfirst($package['title']) ?></option>
         <?php  endforeach; ?>
         </select>
      </div>
      <?php endif; ?>
      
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
    <?php echo $this->translate(array("%s coupon report found.", "%s coupon reports found.", $count), $count) ?>
  </div>
  <div>
    <?php echo $this->paginationControl($this->paginator, null, null, array(
      'query' => $this->formValues,
      'pageAsQuery' => true,
    )); ?>
  </div>
</div>
<br />

<?php if( engine_count($this->paginator) && !empty($this->is_userReport) ): ?>
  <form id='multidelete_form' method="post" action="<?php echo $this->url(array('action' => 'deleteselected'), 'admin_default');
?>" onSubmit="return multiDelete()" class="global_form">

<div>
  <table class='admin_table' width= "100%">
    <thead>
      <tr>
        <th align="center"><?php echo $this->translate('ID'); ?></th>        
        <th align="center"><?php echo $this->translate('Coupon Id'); ?></th>
        <th align="left"><?php echo $this->translate('Coupon Code'); ?></th>
        <th align="center"><?php echo $this->translate('Order Id'); ?></th>
        <th align="left"><?php echo $this->translate('Used By'); ?></th>
        <th align="left"><?php echo $this->translate('Used Date'); ?></th>
        <th align="left"><?php echo $this->translate('Product Type'); ?></th>
        <th align="left"><?php echo $this->translate('Payment Status'); ?></th>
        <th align="center"><?php echo $this->translate('Coupon Value'); ?></th>
        <th align="center"><?php echo $this->translate('Total Paid'); ?></th>
      </tr>
    </thead>
    <tbody>
      <?php foreach( $this->paginator as $item ): ?>
        <tr>
					<td class="admin_table_centered"><?php echo $item->usage_id ?></td>
					<td class="admin_table_centered"><?php echo $item->coupon_id ?></td>
					<td title="<?php echo $item->code ?>"><?php echo $item->code ?></td>
					<td class="admin_table_centered">
						<a href='<?php echo $this->url(array('route' => 'admin_default', 'module' => 'sitecoupon', 'controller' => 'usagereport', 'action' => 'ordershow', 'source_id' => $item->source_id, 'source_type' => $item->source_type)) ?>' class="smoothbox"><?php echo $item->order_id ?></a>
          </td>
					<?php $user_subject = Engine_Api::_()->user()->getUser($item->user_id);
	              $profile_url = $this->url(array('id' => $item->user_id), 'user_profile'); ?>
					<td title=""><a href="<?php echo $profile_url ?>" target="_parent"><?php echo $this->user($user_subject)->getTitle(); ?></a></td>
					<td><?php echo date("m-d-Y", strtotime($item->usage_date)); ?> </td>
					<?php
						if($item->source_type == 'sitepage_page') {
							$moduleName = 'Directory Items / Pages';
						} elseif($item->source_type == 'userads') {
							$moduleName = 'Advertisements / Community Ads';
						} elseif($item->source_type == 'payment_subscription') {					
							$moduleName = 'Membership Subscriptions';
						} elseif($item->source_type == 'sitebusiness_business') {
							$moduleName = 'Directory Items / Businesses';
						}	elseif($item->source_type == 'sitegroup_group') {
							$moduleName = 'Groups / Communities';
						}	elseif($item->source_type == 'sitestore_store') {
							$moduleName = 'Stores / Marketplace - Ecommerce';
						}	
					?>
					<td title="<?php echo $moduleName ?>"><?php echo $moduleName ?></td>
					<td title="<?php echo $item->state ?>"><?php echo $item->state ?></td>
					<?php if ($item->discount_type == 'percentage'): ?>
					  <td class="admin_table_centered"><?php echo $item->discount_value ?>%</td>
					<?php else: ?>
					  <td class="admin_table_centered">
					  <?php echo $this->locale()->toCurrency($item->discount_value,Engine_Api::_()->getApi('settings', 'core')->getSetting('payment.currency', 'USD')) ?></td>
					<?php endif; ?>
				  <td class="admin_table_centered">
						<?php echo $this->locale()->toCurrency($item->value , Engine_Api::_()->getApi('settings', 'core')->getSetting('payment.currency', 'USD')) ?>
					</td>
        </tr>
      <?php endforeach; ?>
    </tbody>
  </table>
  <br/>
  <?php else:?>
    <div class="tip">
      <span><?php echo $this->translate("No results were found.") ?></span>
    </div>
  <?php endif; ?>
  </div>
</form>