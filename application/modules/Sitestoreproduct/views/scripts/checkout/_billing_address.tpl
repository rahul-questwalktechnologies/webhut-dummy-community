<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _billing_address.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php $showShippingAddress = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.virtual.product.shipping', 1); ?>
<?php if( (!empty($this->sitestoreproduct_virtual_product) && !empty($showShippingAddress)) || !empty($this->sitestoreproduct_other_product_type)) :
$showShippingAddredss = 1;
else:
  $showShippingAddredss = 0;
endif;
?>
<input type="hidden" id ="sitestoreproduct_address" name="sitestoreproduct_address" />
<div id="show_form_errors"></div>
<script type="text/javascript">
  var tempBillAddressErrorMsg = 0;
  var tempShipAddressErrorMsg = 0;
  en4.core.runonce.add(function() {    

   <?php if(!empty($showShippingAddredss)) : ?>
    <?php if (empty($this->flag_same_address)): ?>
      scriptJquery('#common').checked = false;
      scriptJquery('#common').val(2);      
    <?php else: ?>
      scriptJquery('#common').checked = true;
      scriptJquery('#common').val(1);
    <?php endif; ?>
  <?php endif; ?>
  if( scriptJquery('#common').val() )  
  {
   scriptJquery.crtEle('div', {'id' : 'sitestoreproduct_shipping_address_form' ,'class' : 'fleft'}).after(scriptJquery('#common-wrapper'));

   scriptJquery('#dummy_shipping_address_title-wrapper').appendTo(scriptJquery('#sitestoreproduct_shipping_address_form'));
   scriptJquery('#f_name_shipping-wrapper').appendTo(scriptJquery('#sitestoreproduct_shipping_address_form'));
   scriptJquery('#l_name_shipping-wrapper').appendTo(scriptJquery('#sitestoreproduct_shipping_address_form'));
   scriptJquery('#phone_shipping-wrapper').appendTo(scriptJquery('#sitestoreproduct_shipping_address_form'));
   scriptJquery('#country_shipping-wrapper').appendTo(scriptJquery('#sitestoreproduct_shipping_address_form'));
   scriptJquery('#state_shipping-wrapper').css('display','none'); 
   scriptJquery('#shippingregion_backgroundimage').css('display', 'inline-block'); 
   scriptJquery('#state_shipping-wrapper').appendTo(scriptJquery('#sitestoreproduct_shipping_address_form'));
   scriptJquery('#city_shipping-wrapper').appendTo(scriptJquery('#sitestoreproduct_shipping_address_form'));
   scriptJquery('#locality_shipping-wrapper').appendTo(scriptJquery('#sitestoreproduct_shipping_address_form'));
   scriptJquery('#zip_shipping-wrapper').appendTo(scriptJquery('#sitestoreproduct_shipping_address_form'));
   scriptJquery('#address_shipping-wrapper').appendTo(scriptJquery('#sitestoreproduct_shipping_address_form'));

   if(scriptJquery('#common').val() == 1)
    scriptJquery('#sitestoreproduct_shipping_address_form').hide();
}
<?php if (empty($this->is_populate)): ?>
  scriptJquery('#state_billing-wrapper').css('display', 'none');   
<?php endif; ?>

<?php if(!empty($showShippingAddredss)) : ?>
  onSameAddress();
<?php endif; ?>
});

  function onSameAddress(){console.log('asadsad');
    if(scriptJquery('#common').val() == 1){
      // new Fx.Slide('sitestoreproduct_shipping_address_form', {resetHeight : true}).slideOut().toggle();
      scriptJquery('#common').checked=true;
      scriptJquery('#common').val(2);
    }else{
      if(!scriptJquery('#common').attr('checked')){
              scriptJquery('#sitestoreproduct_shipping_address_form').slideToggle();
              scriptJquery('#sitestoreproduct_shipping_address_form').slideToggle();
            }

            scriptJquery('#common').attr('checked', false);

            <?php if (empty($this->tempShippingRegionFlag) && !empty($this->is_populate)): ?>
            if(scriptJquery('#country_shipping').val() != 0)
              scriptJquery('#state_shipping-wrapper').css('display', 'inline-block'); 
          <?php endif; ?>
          <?php if (empty($this->is_populate)): ?>
            scriptJquery('#f_name_shipping').val('');
            scriptJquery('#l_name_shipping').val('');
            scriptJquery('#phone_shipping').val('');
            scriptJquery('#country_shipping').val(0);
            scriptJquery('#city_shipping').val('');
            scriptJquery('#locality_shipping').val('');
            scriptJquery('#zip_shipping').val('');
            scriptJquery('#address_shipping').val('');
          <?php endif; ?>
          scriptJquery('#common').val(1);
        }
      }

      function addOption( selectbox, text, value ,state)
      { 
        var optn = document.createElement("OPTION");
        optn.text = text;
        optn.value = value;
        if(optn.text != '' && optn.value != '') {
          scriptJquery("#" + state).css('display', 'inline-block');
          scriptJquery("#" + state+'-wrapper').css('display', 'inline-block');
          selectbox.options.add(optn);
        } else {
          scriptJquery("#" + state).css('display', 'none');
          scriptJquery("#" + state+'-wrapper').css('display', 'none');
          selectbox.options.add(optn);
        }
      }

    </script>

    <div  id="dynamic_address_content">
      <?php echo $this->form->setAttrib('class', 'sitestoreproduct_checkout_form_address')->render($this) ?>
    </div>

    <script type="text/javascript">
      en4.core.runonce.add(function() {    
        scriptJquery('#country_billing').appendTo(scriptJquery('#country_billing-element'));
        scriptJquery('#billingregion_backgroundimage').css('display', 'inline-block');
        if( scriptJquery('#shippingregion_backgroundimage').length )  
          scriptJquery('#country_shipping').appendTo(scriptJquery('#country_shipping-element'));
      });
    </script>

    <div class='buttons'>
      <?php if( empty($this->sitestoreproduct_logged_in_viewer) ): ?>
       <div class="m10 fleft"><a href="javascript:void(0)" onclick="checkoutProcess(1)">&laquo; Back</a></div>
     <?php endif; ?>
     <button type='button' name="continue" onclick="billingAddress()" class="m10 fright"><?php echo $this->translate("Continue") ?></button>
     <div id="loading_image_2" class="fright mtop10 ptop10" style="display: inline-block;"></div>
   </div>

   <script type="text/javascript">

     function showRegions(flag){

      var country='country_billing';
      var state='state_billing';
      
      if(flag){      
        tempShipAddressErrorMsg = 0;
        country='country_shipping';
        state='state_shipping';
      }else {
        tempBillAddressErrorMsg = 0;
      }


      scriptJquery('#'+country + '_error').html("");    

    // IF THERER IS NO COUNTRY SELECT THEN HIDE STATE WRAPPER
    if(scriptJquery('#'+ country).val() == 0){
      scriptJquery('#'+state+'-wrapper').css('display', 'none');
      return;
    }

    scriptJquery('#'+state+'-wrapper').css('display', 'none'); 
    var addressType = state.split('_');
    scriptJquery('#'+addressType[1]+'region_backgroundimage').html('<img class="pleft10" src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/loading.gif" />');

    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'sitestoreproduct/index/changestate',
      method : 'GET',
      dataType : 'json',
      data : {
        format : 'json',
        country : scriptJquery("#" + country).val()
      },
      success : function(responseJSON) {
        console.log(responseJSON);
        scriptJquery('#'+addressType[1]+'region_backgroundimage').html("");
        var subcatss = JSON.parse(responseJSON.length);
        if(subcatss.length > 0){
          scriptJquery('#'+state+'-wrapper').css('display', 'block');
          scriptJquery('#' + state).html("");

          for (var i=0; i < subcatss.length;++i){
            var subcatsss = subcatss[i].split('_'); 
            if((responseJSON.tempFlag > 0)) {
              if(subcatsss[0]) {
                addOption(document.getElementById(state), subcatsss[0], subcatsss[1],state);
              }
            }else {
              addOption(document.getElementById(state), subcatsss[0], subcatsss[1],state);
              scriptJquery('#'+state+'-wrapper').css('display', 'none');
            }
          }

        }else{

          if(flag){      
            tempShipAddressErrorMsg = country + '_error';
          }else{
            tempBillAddressErrorMsg = country + '_error';
          }
          scriptJquery('#'+country + '_error').html("<span id='" + state + "_error' class='seaocore_txt_red'><?php echo $this->translate("There are no region available for selected country.") ?></span>");
        }

        
        <?php if (!empty($this->is_populate)): ?>
          if(flag == 0){
            scriptJquery('#state_billing').val('<?php echo $this->billingRegionId ?>');
          }
        <?php endif; ?>
        <?php if (!empty($this->is_populate)): ?>
          <?php if (!empty($showShippingAddredss)): ?>
            if(flag == 1)
              scriptJquery('#state_shipping').val('<?php echo $this->shippingRegionId ?>');
          <?php endif; ?>
        <?php endif; ?>
      }
    })
    );
  }

  function billingAddress()
  {
    sitestoreproduct_address = scriptJquery('#store_address').serialize();
    if(sitestoreproduct_address)
      scriptJquery("#sitestoreproduct_address").val( sitestoreproduct_address);
    
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'sitestoreproduct/index/saveaddress',
      method : 'POST',
      dataType : 'json',
      beforeSend: function(){
        scriptJquery('#loading_image_2').html('<img src='+en4.core.staticBaseUrl+'application/modules/Sitestoreproduct/externals/images/loading.gif height=15 width=15>');

      },
      data : {
       format : 'json',
       address : sitestoreproduct_address,
       show_shipping : <?php echo $showShippingAddredss ?>,
       billing_add_id : <?php echo $this->billingAddId ?>,
       shipping_add_id : <?php echo $this->shippingAddId ?>
     },
     success : function(responseJSON) 
     {
      if( responseJSON.errorFlag === '0' ) 
      {
        var subcatss = responseJSON.errorStr.split("::");
        for (var i=0; i < subcatss.length;++i)
        {
          var subcatsss = subcatss[i].split("=");          
          scriptJquery(subcatsss[0]).html(''); 
        }

        var address = new Array(4);
        address[0] = responseJSON.shipping_region_id;
        address[1] = responseJSON.shipping_country_id;
        address[2] = responseJSON.billing_region_id;
        address[3] = responseJSON.billing_country_id;

        var addresses_id = address.toString();
        if(scriptJquery('#state_billing option:selected').text()){
          checkout_process_billing_address = scriptJquery('#f_name_billing').val() + ' ' +scriptJquery('#l_name_billing').val() + '<br/>' + scriptJquery('#address_billing').val() + '<br/>' + scriptJquery('#city_billing').val() + '<br/>' + scriptJquery('#country_billing option:selected').text() + '<br/>' + scriptJquery('#state_billing option:selected').text() + '&nbsp;&nbsp;&nbsp;&nbsp;' + scriptJquery('#zip_billing').val() + '<br/>';
        }else {
         checkout_process_billing_address = scriptJquery('#f_name_billing').val() + ' ' +scriptJquery('#l_name_billing').val() + '<br/>' + scriptJquery('#address_billing').val() + '<br/>' + scriptJquery('#city_billing').val() + '<br/>' + scriptJquery('#state_billing option:selected').text() + '<br/>' + scriptJquery('#zip_billing').val() + '<br/>';
       }

       <?php if( !empty($showShippingAddredss) ) : ?>
      // IF BILLING AND SHIPPING ADDRESSES ARE SAME
      if( scriptJquery('#common').attr('checked') == true )
      {
        checkout_process_shipping_address = checkout_process_billing_address + scriptJquery('#phone_billing').val();
      }
      else
      {
        if(scriptJquery('#state_shipping option:selected').text()){
         checkout_process_shipping_address = scriptJquery('#f_name_shipping').val() + ' ' +scriptJquery('#l_name_shipping').val() + '<br/>' + scriptJquery('#address_shipping').val() + '<br/>' + scriptJquery('#city_shipping').val() + '<br/>' + scriptJquery('#country_shipping option:selected').text() + '<br/>' + scriptJquery('#state_shipping option:selected').text() + '&nbsp;&nbsp;&nbsp;&nbsp;' + scriptJquery('#zip_shipping').val() + '<br/>' + scriptJquery('#phone_shipping').val(); 
       }else {
         checkout_process_shipping_address = scriptJquery('#f_name_shipping').val() + ' ' +scriptJquery('#l_name_shipping').val() + '<br/>' + scriptJquery('#address_shipping').val() + '<br/>' + scriptJquery('#city_shipping').val() + '<br/>' + scriptJquery('#country_shipping option:selected').text()+ '<br/>' + scriptJquery('#zip_shipping').val() + '<br/>' + scriptJquery('#phone_shipping').val(); 
       }        
     }
   <?php endif; ?>

   <?php if( empty($this->sitestoreproduct_logged_in_viewer) ): ?>
    checkout_process_billing_address += scriptJquery('#email_billing').val() + '<br />';
  <?php endif; ?>
  
  checkout_process_billing_address += scriptJquery('#phone_billing').val();
  setTimeout("checkout(3, '"+addresses_id+"')", 100);
}
else
{
  var subcatss = responseJSON.errorStr.split("::");
  for (var i=0; i < subcatss.length;++i)
  {
    var subcatsss = subcatss[i].split("=");

    if(subcatsss[1] != '0')
    {
      if( ( subcatsss[0] == tempBillAddressErrorMsg) || (subcatsss[0] == tempShipAddressErrorMsg) ) 
      {
        continue;
      }

      var country_billing = document.getElementById('country_billing').value;
      var country_shipping= '';

      <?php if( !empty($showShippingAddredss) ) : ?>
       country_shipping = document.getElementById('country_shipping').value;     
     <?php endif; ?>

     if( subcatsss[0] == 'country_billing_error' && country_billing.length != 0 ) 
      subcatsss[1] = '<?php echo $this->translate("There are no region available for selected country.") ?>';

    if( subcatsss[0] == 'country_shipping_error' && country_shipping.length != 0 ) 
      subcatsss[1] = '<?php echo $this->translate("There are no region available for selected country.") ?>';

    document.getElementById(subcatsss[0]).innerHTML = subcatsss[1];
  }
  else
    document.getElementById(subcatsss[0]).innerHTML = ''; 
}
scriptJquery('#loading_image_2').html('');
}
}
})
);
}
</script>

<?php if ( Zend_Controller_Front::getInstance()->getRequest()->getParam("singleAddressFlag", 0) ): ?>
<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() {
    setTimeout("showState()", 1000);
  });

  function showState() {
    scriptJquery("#state_billing-wrapper").css( 'display', 'block' );
    scriptJquery("#state_shipping-wrapper").css( 'display', 'block' );
  }
</script>
<?php endif; ?>
