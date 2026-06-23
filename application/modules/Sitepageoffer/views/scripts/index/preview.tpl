<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepageoffer
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: preview.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php 
	$this->headLink()
	  ->appendStylesheet($this->layout()->staticBaseUrl
	    . 'application/modules/Sitepageoffer/externals/styles/style_sitepageoffer.css');
?>

<div class="sitepage_offer_priview_popup">      
	<div class="sitepage_offer_priview_popup_head">
		<b><?php echo $this->translate('Preview') ?></b>
	</div>
	<div class="sitepage_offer_block">
		<div class="sitepage_offer_photo">
			<img src='<?php echo $this->image_path;?>' alt='' />
		</div>
		<div class="sitepage_offer_details">
			<div id='title' class="sitepage_offer_title"></div>
      <div id='date' class="sitepage_offer_stats"></div>
      <div id='coupon_code' class="sitepage_offer_stats"></div>
      <?php if(Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepageoffer.getofferlink', 1)): ?>
        <div class="sitepage_offer_date seaocore_txt_light">
          <span>
            <a href='javascript:void(0);'>
              <img src="<?php echo $this->layout()->staticBaseUrl?>application/modules/Sitepageoffer/externals/images/invite.png" alt="" class="get_offer_icon" />	
              <?php echo $this->translate('Get Offer');?>
            </a>
          </span>	
          <span><b>&middot;</b></span><span id="claim"></span>
        </div>
      <?php endif; ?>
		</div>		
	</div>
	<button onclick="parent.window.post()" type="submit_button"><?php echo $this->translate("Post");?></button>&nbsp;&nbsp;<?php echo $this->translate("or");?>&nbsp;
	<a onclick="javascript:parent.Smoothbox.close();" href="javascript:void(0);" type="button" id="cancel" name="cancel"><?php echo $this->translate('Edit'); ?></a>
</div>	

<script type="text/javascript">
  
  var mydate = new Date(parent.window.scriptJquery('#hidden_date_picker-end_time-date').val());

  var day = mydate.getDate();

	var month = ["January", "February", "March", "April", "May", "June",
	"July", "August", "September", "October", "November", "December"][mydate.getMonth()];
	var str = day + ' ' + month + ' ' + mydate.getFullYear();
  var url = parent.window.scriptJquery('#url').val();
  var myTruncatedUrl = url.substring(0,30);
  var end_date = parent.window.scriptJquery('#end_settings-0').is(':checked');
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
  
  scriptJquery('#title').html(parent.window.scriptJquery('#title').val());
  <?php if(Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepageoffer.getofferlink', 1)): ?>
    if(parent.window.scriptJquery('#claim_count').val() == 0) {
      scriptJquery('#claim').html('<?php echo $this->string()->escapeJavascript($this->translate('Unlimited claims'));?>');
    }
    else {
      if(parent.window.scriptJquery('#claim_count').val() > 1) {
        scriptJquery('#claim').html(parent.window.scriptJquery('#claim_count').val() + ' ' + '<?php echo $this->string()->escapeJavascript($this->translate('Claims left'));?>');
      }
      else {   
        scriptJquery('#claim').html(parent.window.scriptJquery('#claim_count').val() + ' ' + '<?php echo $this->string()->escapeJavascript($this->translate('Claim left'));?>');
      }
    }
  <?php endif; ?>

  var coupon_code = parent.window.scriptJquery('#coupon_code').val();
  if(coupon_code != '') {
    scriptJquery('#coupon_code').html('<?php echo $this->string()->escapeJavascript($this->translate('Coupon Code:'));?>'+ ' ' + parent.window.scriptJquery('#coupon_code').val());
  }

</script>
