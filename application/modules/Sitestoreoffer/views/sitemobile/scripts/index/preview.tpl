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
			<img src='<?php echo $this->image_path;?>' alt='' />
		</div>
		<div class="sitestore_offer_details">
			<div id='title' class="sitestore_offer_title"></div>
      <div id='date' class="sitestore_offer_stats"></div>
      <div id='coupon_code' class="sitestore_offer_stats"></div>
			<div class="sitestore_offer_date seaocore_txt_light">
				<span>
					<a href='javascript:void(0);'>
						<img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreoffer/externals/images/invite.png" alt="" class="get_offer_icon" />	
						<?php echo $this->translate('Get Coupon');?>
					</a>
				</span>	
	      <span><b>&middot;</b></span><span id="claim"></span>
			</div>			
		</div>		
	</div>
	<button onclick="window.parent.post()" type="submit_button"><?php echo $this->translate("Post");?></button>&nbsp;&nbsp;or&nbsp;
	<a href="#" data-rel="back" data-role="button">
          <?php echo $this->translate('Edit') ?>
        </a>
</div>	

<script type="text/javascript">
  
  var mydate = new Date(window.parent.scriptJquery('#calendar_output_span_end_time-date').html());

  var day = mydate.getDate();

	var month = ["January", "February", "March", "April", "May", "June",
	"July", "August", "September", "October", "November", "December"][mydate.getMonth()];
	var str = day + ' ' + month + ' ' + mydate.getFullYear();
  var url = window.parent.scriptJquery('#url').val();
  var myTruncatedUrl = url.substring(0,30);
  var end_date = window.parent.scriptJquery('#end_settings-0').checked;
  var final_url = '<a href = "' + url + '" target="_blank" title= "' + url + '" >' +  myTruncatedUrl + '</a>';

  if(window.parent.scriptJquery('#url').val()) {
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
  
  scriptJquery('#title').html(window.parent.scriptJquery('#title').val());
  if(window.parent.scriptJquery('#claim_count').val() == 0) {
    scriptJquery('#claim').html('<?php echo $this->string()->escapeJavascript($this->translate('Unlimited claims'));?>');
  }
  else {
    if(window.parent.scriptJquery('#claim_count').val() > 1) {
			scriptJquery('#claim').html(window.parent.scriptJquery('#claim_count').val() + ' ' + '<?php echo $this->string()->escapeJavascript($this->translate('#Claims left'));?>');
    }
    else {   
      scriptJquery('#claim').html(window.parent.scriptJquery('#claim_count').val() + ' ' + '<?php echo $this->string()->escapeJavascript($this->translate('#Claims left'));?>');
    }
  }

  var coupon_code = window.parent.scriptJquery('#coupon_code').val();
  if(coupon_code != '') {
    scriptJquery('#coupon_code').html('<?php echo $this->string()->escapeJavascript($this->translate('Coupon Code:'));?>'+ ' ' + window.parent.scriptJquery('#coupon_code').val());
  }

</script>
