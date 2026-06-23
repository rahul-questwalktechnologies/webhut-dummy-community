<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: faq_help.tpl 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
  function faq_show(id) {
    if(scriptJquery('#'+id).css('display') == 'block'){
      scriptJquery('#'+id).css('display','none');
    } else {
      scriptJquery('#'+id).css('display','block');
    }
  }
</script>
<div class="admin_sitepage_files_wrapper">
	<ul class="admin_sitepage_files sitepage_faq">
		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_1');"><?php echo $this->translate("How can I make my coupons more relevant and attractive for users?");?></a>
			<div class='faq' style='display: none;' id='faq_1'>
				<?php echo $this->translate("Ans: To make your coupons more relevant and attractive for users, enter their names, descriptions and photos matching with their properties, like discount amount, etc.");?>
			</div>
		</li>	
		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_3');"><?php echo $this->translate("I do not want to create Coupons for a particular Product Type. What should I do to remove the “Discount Coupons” link from that Product Type?");?></a>
			<div class='faq' style='display: none;' id='faq_3'>
				<?php echo $this->translate("Ans: To do so, go to the “Global Settings” section of this Plugin and choose appropriate options for the “Product Types” field.");?>
			</div>
		</li>	
		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_4');"><?php echo $this->translate("Coupons are not working on my site. What might be the reason?");?></a>
			<div class='faq' style='display: none;' id='faq_4'>
				<?php echo $this->translate("Ans: This might happen if you have enabled 2Checkout payment gateway on your site. In this case, make sure that you have done the below mentioned points on your site:<br>
				a) You have done the modifications mentioned in the “Guidelines for minor modification for coupons to work with 2Checkout enabled on your website.” section available from “Global Settings” of this plugin.<br />
				b) You have edited and saved the packages / plans created for the product items on your site after enabling 2Checkout payment gateway, to send their entries to 2Checkout.<br />
				c) You might have enabled 2Checkout after creating some Coupons. Entries of such Coupons will not be sent to 2Checkout, so in this case you will have to create new Coupons with same properties and different coupon codes to send their entries to 2Checkout payment gateway.<br />
				");?>
			</div>
		</li>	
		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_5');"><?php echo $this->translate("I want to send Coupons to users via attractive emails. How can I do this?");?></a>
			<div class='faq' style='display: none;' id='faq_5'>
				<?php echo $this->translate('Ans: You can send Coupons to your users via rich, branded, professional and impact-ful emails by using our <a href="http://www.socialengineaddons.com/socialengine-email-templates-plugin" target="_blank">“Email Templates Plugin”</a>.To see details, please <a href="http://www.socialengineaddons.com/socialengine-email-templates-plugin" target="_blank">visit here</a>.');?>
			</div>
		</li>	
		<li>
			<a href="javascript:void(0);" onClick="faq_show('faq_6');"><?php echo $this->translate("When I click on “Create Coupon” button, I am redirected to “Manage Coupons” page. Why is this happening?");?></a>
			<div class='faq' style='display: none;' id='faq_6'>
				<?php echo $this->translate('Ans: This happens when you try to create a Coupon with “Discount Value” greater than the price of any package / plan for the chosen Product Type. If you want to create such Coupon, then choose particular packages / plans having price greater than the “Discount Value”.');?>
			</div>
		</li>	
	  <li>
			<a href="javascript:void(0);" onClick="faq_show('faq_2');"><?php echo $this->translate("The CSS of this plugin is not coming on my site. What should I do ?");?></a>
			<div class='faq' style='display: none;' id='faq_2'>
				<?php echo $this->translate("Ans: Please enable the 'Development Mode' system mode for your site from the Admin homepage and then check the page which was not coming fine. It should now seem fine. Now you can again change the system mode to 'Production Mode'.");?>
			</div>
		</li>
	  <li>
			<a href="javascript:void(0);" onClick="faq_show('faq_7');"><?php echo $this->translate("I want to create a Coupon to allow my users to purchase any Product Item for free. How can I do this?");?></a>
			<div class='faq' style='display: none;' id='faq_7'>
				<?php echo $this->translate("Ans: To do so, go to the “Create New Coupon” section of this Plugin. Fill up the form and choose the “Percentage” option from the “Discount Type” field and enter the discount value “100” in the “Discount Value” field. Such a coupon will give 100% discount to your users on the Product Item chosen from the “Ordered Item” field.<br /> Note: If you do not select any particular item then this coupon will be used to purchase all the Product Items on your site for free. So, it is recommended that you choose particular plans / packages for which this coupon should be applicable.");?>
			</div>
		</li>
	</ul>
</div>