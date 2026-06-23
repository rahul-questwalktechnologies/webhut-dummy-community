<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: vat.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
<?php if (empty($this->is_ajax)) : ?>
  <?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl'; ?>
  <div class="layout_middle">
    <?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/edit_tabs.tpl'; ?>
    <div class="sitestore_edit_content">
      <div class="sitestore_edit_header">
        <?php echo $this->htmlLink(Engine_Api::_()->sitestore()->getHref($this->sitestore->store_id, $this->sitestore->owner_id, $this->sitestore->getSlug()),$this->translate('VIEW_STORE')) ?>
        <h3><?php echo $this->translate('Dashboard: ').$this->sitestore->title; ?></h3>
      </div>
      <div id="show_tab_content">
<?php endif; ?> 
<div class="sitestoreproduct_manage_store">
  <h3 class="mbot10"><?php echo $this->translate('Default VAT') ?></h3>
  <p>
    <?php echo $this->translate('Enter the default VAT for all Products. But, If store owner has entered "Special VAT" for product then in that case special VAT will be applied on the product.'); ?>
  </p>
  <br />
<!--<div class="mtop10">
    <?php //echo $this->translate("Here, you can configure tax. For tax, you can configure tax percentage / amount. The amount for the taxes created by you will be payable to you. <br /><strong>Note:</strong> General taxes on %s will be applied on all the products in addition to the taxes created by you.", $this->site_title); ?>
</div>-->

<ul class="form-errors" id="vat_invalid_rate_message" style="display: none">
  <li>
    <?php echo $this->translate("Please enter the Rate(%) value between 0 to 100."); ?>
  </li>                                   
</ul>

<ul class="form-notices" id="vat_creation_success_message" style="display: none">
  <li>
    <?php echo $this->translate("Changes Successfully Saved."); ?>
  </li>                                   
</ul>



  <div>
    <?php echo $this->form->render($this); ?>
  </div>

  <?php if (empty($this->is_ajax)) : ?>
      </div>
    </div>
  </div>
<?php endif; ?> 
  
<script>
en4.core.runonce.add(function(){
  console.log('here e');
  showPriceType();
  
  scriptJquery("#store_vat").off('submit').on('submit', function(e) {
  e.stopPropagation();//alert(scriptJquery("#store_vat").serialize());return;
  e.preventDefault();
  en4.core.request.send(scriptJquery.ajax({
        url : en4.core.baseUrl + 'sitestoreproduct/tax/save-vat-detail/store_id/<?php echo $this->store_id ?>',
        method : 'POST',
        beforeSend: function(){
          scriptJquery('#vat_loading_image-wrapper').css( 'display', 'block' );
          scriptJquery('#vat_loading_image-wrapper').css( 'clear', 'none' );                                            
          scriptJquery("#vat_creation_success_message").css( 'display', 'none' );
          scriptJquery("#vat_invalid_rate_message").css( 'display', 'none' );
        },
        data : {
          format : 'json',
          vat_id : '<?php echo $this->vat_id ?>',
          storeVatValues : scriptJquery("#store_vat").serialize()
        },
        success : function(responseJSON) {
          scriptJquery('#vat_loading_image-wrapper').css( 'display', 'none' );
          
          if( responseJSON.VATinvalidRateMessage )
            scriptJquery("#vat_invalid_rate_message").css( 'display', 'block' );
          
          if( responseJSON.VATSuccessMessage )
            scriptJquery("#vat_creation_success_message").css( 'display', 'block' );
          
        }
      })
    ); 
  });
});

function showPriceType(){
  if(document.getElementById('handling_type')){
    if(document.getElementById('handling_type').value == 1) {
      document.getElementById('tax_price-wrapper').style.display = 'none';
      document.getElementById('tax_rate-wrapper').style.display = 'block';

    } else{
      document.getElementById('tax_price-wrapper').style.display = 'block';
      document.getElementById('tax_rate-wrapper').style.display = 'none';
    }
  }
}


</script>
