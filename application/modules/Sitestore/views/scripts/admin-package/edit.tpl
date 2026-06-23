<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() {
//    document.getElementById('product_type-wrapper').style.display = 'none';
//    document.getElementById('max_product-wrapper').style.display = 'none';
//    document.getElementById('comission_handling-wrapper').style.display = 'none';
//    document.getElementById('comission_rate-wrapper').style.display = 'none';
//    document.getElementById('comission_fee-wrapper').style.display = 'none';
//    document.getElementById('allow_selling_products-wrapper').style.display = 'none';
//    document.getElementById('online_payment_threshold-wrapper').style.display = 'none';
//    document.getElementById('transfer_threshold-wrapper').style.display = 'none';
//    document.getElementById('sitestoreproduct_main_files-wrapper').style.display = 'none';
//    document.getElementById('sitestoreproduct_sample_files-wrapper').style.display = 'none';          
//    document.getElementById('filesize_main-wrapper').style.display = 'none';
//    document.getElementById('filesize_sample-wrapper').style.display = 'none';
    showComissionType();
    showSellingOptions();
	});  
  
  function showComissionType(){
    if(document.getElementById('comission_handling')){
      if(document.getElementById('comission_handling').value == 1) {
        document.getElementById('comission_fee-wrapper').style.display = 'none';
        document.getElementById('comission_rate-wrapper').style.display = 'block';		
      } else{
        document.getElementById('comission_fee-wrapper').style.display = 'block';
        document.getElementById('comission_rate-wrapper').style.display = 'none';
      }
    }
  }
  
  function isDownloadable() {
    if( document.getElementById('product_type-downloadable').checked ){
      document.getElementById('sitestoreproduct_main_files-wrapper').style.display = 'block';
      document.getElementById('sitestoreproduct_sample_files-wrapper').style.display = 'block';
      document.getElementById('filesize_main-wrapper').style.display = 'block';
      document.getElementById('filesize_sample-wrapper').style.display = 'block';
    }else {
      document.getElementById('sitestoreproduct_main_files-wrapper').style.display = 'none';
      document.getElementById('sitestoreproduct_sample_files-wrapper').style.display = 'none';
      document.getElementById('filesize_main-wrapper').style.display = 'none';
      document.getElementById('filesize_sample-wrapper').style.display = 'none';
    }
  }
   
 function showStoreSettings(value) {
    if(document.getElementById('enable-0').checked){
      document.getElementById('product_type-wrapper').style.display = 'none';
      document.getElementById('max_product-wrapper').style.display = 'none';
      document.getElementById('comission_handling-wrapper').style.display = 'none';
      document.getElementById('comission_rate-wrapper').style.display = 'none';
      document.getElementById('comission_fee-wrapper').style.display = 'none';
      if(document.getElementById('allow_selling_products-wrapper'))
        document.getElementById('allow_selling_products-wrapper').style.display = 'none';
      document.getElementById('online_payment_threshold-wrapper').style.display = 'none';
      document.getElementById('transfer_threshold-wrapper').style.display = 'none';
      document.getElementById('sitestoreproduct_main_files-wrapper').style.display = 'none';
      document.getElementById('sitestoreproduct_sample_files-wrapper').style.display = 'none';          
      document.getElementById('filesize_main-wrapper').style.display = 'none';
      document.getElementById('filesize_sample-wrapper').style.display = 'none';
    }else {
      document.getElementById('product_type-wrapper').style.display = 'block';
      document.getElementById('max_product-wrapper').style.display = 'block';
      document.getElementById('comission_handling-wrapper').style.display = 'block';
      if(document.getElementById('allow_selling_products-wrapper'))
        document.getElementById('allow_selling_products-wrapper').style.display = 'block';
      document.getElementById('online_payment_threshold-wrapper').style.display = 'block';
      document.getElementById('transfer_threshold-wrapper').style.display = 'block';
      showComissionType();
      isDownloadable();
    }
 }
</script>
<?php if( !empty($this->siteStoreproductEnable) ): ?>
<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function() {
    showComissionType();
    if(document.getElementById('modules-sitestoreproduct')){
      storeEnable();
      document.getElementById('modules-sitestoreproduct').addEventListener('click',function() {
        storeEnable();
      });
    }
	});   
  
  function storeEnable(){
    if (document.getElementById('modules-sitestoreproduct').checked == true) {
          document.getElementById('max_product-wrapper').style.display = 'block';
          document.getElementById('comission_handling-wrapper').style.display = 'block';
          if(document.getElementById('allow_selling_products-wrapper'))
            document.getElementById('allow_selling_products-wrapper').style.display = 'block';
          document.getElementById('online_payment_threshold-wrapper').style.display = 'block';
          document.getElementById('transfer_threshold-wrapper').style.display = 'block';
          showComissionType();
        } else {
          document.getElementById('max_product-wrapper').style.display = 'none';
          document.getElementById('comission_handling-wrapper').style.display = 'none';
          document.getElementById('comission_rate-wrapper').style.display = 'none';
          document.getElementById('comission_fee-wrapper').style.display = 'none';
          if(document.getElementById('allow_selling_products-wrapper'))
            document.getElementById('allow_selling_products-wrapper').style.display = 'none';
          document.getElementById('online_payment_threshold-wrapper').style.display = 'none';
          document.getElementById('transfer_threshold-wrapper').style.display = 'none';
        } 
  }
  function showComissionType(){
    if(document.getElementById('comission_handling')){
          if(document.getElementById('comission_handling').value == 1) {
            document.getElementById('comission_fee-wrapper').style.display = 'none';
            document.getElementById('comission_rate-wrapper').style.display = 'block';		
          } else{
            document.getElementById('comission_fee-wrapper').style.display = 'block';
            document.getElementById('comission_rate-wrapper').style.display = 'none';
          }
        }
  }
  
  
</script>
<?php endif; ?>
<h2 class="fleft"><?php echo $this->translate('Stores / Marketplace - Ecommerce Plugin'); ?></h2>

<?php if (engine_count($this->navigation)) { ?>
  <div class='seaocore_admin_tabs clr'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
  </div>
<?php } ?>

<div class="sitestore_pakage_form">
	<div class="settings">
	  <?php echo $this->form->render($this) ?>
	</div>
</div>	

<script type="text/javascript">
  function setRenewBefore(){

    if(scriptJquery('#duration-select').val()=="forever"|| scriptJquery('#duration-select').val()=="lifetime" || (scriptJquery('#recurrence-select').val()!=="forever" && scriptJquery('#recurrence-select').val()!=="lifetime")){
      scriptJquery('#renew-wrapper').css('display', 'none');
      scriptJquery('#renew_before-wrapper').css('display', 'none');
    }else{
      scriptJquery('#renew-wrapper').css('display', 'block');
      if(scriptJquery('#renew').checked)
        scriptJquery('#renew_before-wrapper').css('display', 'block');
      else
        scriptJquery('#renew_before-wrapper').css('display', 'none');
    }
  }
  scriptJquery('#duration-select').on('change', function(){
    setRenewBefore();
  });
  window.addEventListener('DOMContentLoaded', function() {
    setRenewBefore();
  });
  
  function showSellingOptions(){
    if(document.getElementById('allow_selling_products-wrapper') && scriptJquery('#allow_selling_products-1').checked){
      showComissionType();
      scriptJquery('#sale_to_access_levels-wrapper').css( 'display', 'block' );                                             
      scriptJquery('#comission_handling-wrapper').css( 'display', 'block' );                                             
      scriptJquery('#online_payment_threshold-wrapper').css( 'display', 'block' );                                             
      scriptJquery('#transfer_threshold-wrapper').css( 'display', 'block' );                                             
      scriptJquery('#allow_non_selling_product_price-wrapper').css( 'display', 'none' );                                             
    }else{
      scriptJquery('#sale_to_access_levels-wrapper').css( 'display', 'none' );                                             
      scriptJquery('#comission_handling-wrapper').css( 'display', 'none' );                                             
      scriptJquery('#comission_fee-wrapper').css( 'display', 'none' );                                             
      scriptJquery('#comission_rate-wrapper').css( 'display', 'none' );                                             
      scriptJquery('#online_payment_threshold-wrapper').css( 'display', 'none' );                                             
      scriptJquery('#transfer_threshold-wrapper').css( 'display', 'none' );                                             
      scriptJquery('#allow_non_selling_product_price-wrapper').css( 'display', 'block' );                                             
    }
  }
</script>
