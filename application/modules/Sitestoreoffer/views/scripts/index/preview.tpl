<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreoffer
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: preview.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php 
	$this->headLink()
	  ->appendStylesheet($this->layout()->staticBaseUrl
	    . 'application/modules/Sitestoreoffer/externals/styles/style_sitestoreoffer.css');
?>

<div class="sitestore_offer_priview_popup">      
	<div class="sitestore_offer_priview_popup_head">
		<b><?php echo $this->translate('Preview') ?></b>
	</div>
	<div class="sitestore_offer_block">
		<div class="sitestore_offer_photo">
			<img class='thumb_normal'src='<?php echo $this->image_path;?>' alt='' />
		</div>
		<div class="sitestore_offer_details">
			<div id='title' class="sitestore_offer_title"></div>
      <div id='start_date' class="sitestore_offer_stats"></div>
      <div id='date' class="sitestore_offer_stats"></div>
      <div id="minimum_purchase" class="sitestore_offer_stats"></div>
      <span id='coupon_code' class="sitestore_offer_stats"></span>
      <span id="discount_amount" class="sitestore_offer_stats"></span>
	    <span id="claim" class="sitestorecoupon_stat sitestorecoupon_left fright"></span>		
      <div id="description" class="sitestore_offer_stats"></div>
		</div>		
	</div>
	<button onclick="parent.window.post()" type="submit_button"><?php echo $this->translate("Create");?></button>&nbsp;&nbsp;<?php echo $this->translate('or');?>&nbsp;
	<a onclick="javascript:parent.Smoothbox.close();" href="javascript:void(0);" type="button" id="cancel" name="cancel"><?php echo $this->translate('Edit'); ?></a>
</div>	

<script type="text/javascript">
  
  var seao_dateFormat = '<?php echo Engine_Api::_()->seaocore()->getLocaleDateFormat(); ?>';
  var start_date = parent.window.scriptJquery('#hidden_date_picker-start_time-date').val();
      start_date = new Date(start_date);
  var start_day = start_date.getDate();
  var start_month = ["January", "February", "March", "April", "May", "June",
	"July", "August", "September", "October", "November", "December"][start_date.getMonth()];
  var start_str = start_day + ' ' + start_month + ' ' + start_date.getFullYear();
  scriptJquery('#start_date').html('<?php echo $this->string()->escapeJavascript($this->translate('Start date:'));?>' + ' ' + start_str );
  
  var mydate = parent.window.scriptJquery('#hidden_date_picker-end_time-date').val();

      mydate = new Date(mydate);

  
  var day = mydate.getDate();

	var month = ["January", "February", "March", "April", "May", "June",
	"July", "August", "September", "October", "November", "December"][mydate.getMonth()];
	var str = day + ' ' + month + ' ' + mydate.getFullYear();
  var url = parent.window.scriptJquery('#url').val();
  var myTruncatedUrl = url.substring(0,30);
  var end_date = parent.window.scriptJquery('#end_settings-0').checked;
  var final_url = '<a href = "' + url + '" target="_blank" title= "' + url + '" >' +  myTruncatedUrl + '</a>';

  if(parent.window.scriptJquery('#url').val()) {
		if (end_date) {
			scriptJquery('#date').html('<?php echo $this->string()->escapeJavascript($this->translate('End date: Never Expires'));?>' + ' ' + '|' + ' ' + 'URL:' + ' ' + final_url);
		}
		else{
			scriptJquery('#date').html('<?php echo $this->string()->escapeJavascript($this->translate('End date:'));?>' + ' ' + str + ' ' + '|' + ' ' + 'URL:' + ' ' +final_url);
		}
  }
  else {
		if(end_date) {
			scriptJquery('#date').html('<?php echo $this->string()->escapeJavascript($this->translate('End date: Never Expires'));?>');
		}
		else {
			scriptJquery('#date').html('<?php echo $this->string()->escapeJavascript($this->translate('End date:'));?>' + ' ' + str);
		}
  }
  
  scriptJquery('#title').html('<h3>' + parent.window.scriptJquery('#title').val() + '</h3>');
  if(parent.window.scriptJquery('#claim_count').val() == 0) {
    scriptJquery('#claim').html('<?php echo $this->string()->escapeJavascript($this->translate('Unlimited Use'));?>');
  }
  else {
    if(parent.window.scriptJquery('#claim_count').val() == 1) {
			scriptJquery('#claim').html(parent.window.scriptJquery('#claim_count').val() + ' ' + '<?php echo $this->string()->escapeJavascript($this->translate('coupon Left'));?>');
     }
    else {   
      scriptJquery('#claim').html(parent.window.scriptJquery('#claim_count').val() + ' ' + '<?php echo $this->string()->escapeJavascript($this->translate(' coupons Left'));?>');
    }
  }

  var coupon_code = parent.window.scriptJquery('#coupon_code').val();
  if(coupon_code != '') {
    scriptJquery('#coupon_code').html('<span class="sitestore_offer_stat sitestorecoupon_code sitestorecoupon_tip_wrapper"><span class="sitestorecoupon_tip"><span><?php echo $this->translate("Select and Copy Code to use");?></span><i></i></span><input type="text" value="'+ parent.window.scriptJquery('#coupon_code').val() +'" class="sitestorecoupon_code_num" onclick="this.select()" readonly></span>');
  }
  
  var discount_type = parent.window.scriptJquery('#discount_type').val();
  var discount_amount  = ' <span class="sitestore_offer_stat sitestore_offer_discount sitestorecoupon_tip_wrapper"><span class="sitestorecoupon_tip"><span><?php echo $this->translate("Coupon Discount Value");?></span><i></i></span><span class="discount_value"><?php echo $this->discount_amount . '%';?></span>&nbsp;&nbsp;&nbsp</span>';
		if(discount_type == 1)
			{
				var discount = '<?php echo Engine_Api::_()->sitestoreoffer()->getCurrencySymbolPrice($this->discount_amount);?>';
				scriptJquery('#discount_amount').html('<span class="discount_value">' + ' ' + discount + '</span>');
		}
		else{
			scriptJquery('#discount_amount').html('<span class="discount_value">' + ' ' + discount_amount + '</span>');
			}
    
    var minimum_purchase = parent.window.scriptJquery('#minimum_purchase').val();
    if(minimum_purchase != 0 &&  minimum_purchase !== '')
      {
//       minimum_purchase = '<?php //echo Engine_Api::_()->sitestoreoffer()->getCurrencySymbolPrice($this->minimum_purchase);?>';
        scriptJquery('#minimum_purchase').html('<?php echo $this->string()->escapeJavascript($this->translate('Minimum Purchase:'));?>'+ ' ' + minimum_purchase);
      }
      else{
        scriptJquery('#minimum_purchase').html('<?php echo $this->string()->escapeJavascript($this->translate('Minimum Purchase : Applicable for all amounts of purchase'));?>');
      }
		var description = parent.window.scriptJquery('#description').val();
			  scriptJquery('#description').html(description);
</script>
