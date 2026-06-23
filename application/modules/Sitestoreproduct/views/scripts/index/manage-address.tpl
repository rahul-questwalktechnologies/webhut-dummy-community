<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: manage-address.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php if (!empty($this->noCountryEnable)) : ?>
<div id="no_country_tip" class="tip">
      <span>
    <?php echo $this->translate("There are no locations enabled by site administrator.") ?>
      </span>
    </div>
<?php return; endif; ?> 

<div id="show_form_errors"></div>
<script type="text/javascript">
  var tempBillAddressErrorMsg = 0;
  var tempShipAddressErrorMsg = 0;
  // en4.core.runonce.add(function() {    
    
    <?php if (empty($this->flag_same_address)): ?>
      document.getElementById('common').checked = false;
      scriptJquery('#common').val(2);      
    <?php else: ?>
      document.getElementById('common').checked = true;
      scriptJquery('#common').val(2);
    <?php endif; ?>
      
    <?php if (empty($this->is_populate)): ?>
      document.getElementById('state_billing-wrapper').style.display = 'none';   
    <?php endif; ?>
      
     if( scriptJquery('#common').val() )  
     {
       scriptJquery.crtEle('div', {'id' : 'sitestoreproduct_shipping_address_form' ,'class' : 'fleft'}).injectSeaoCustom(scriptJquery('#common-wrapper'), 'after');

       scriptJquery('#dummy_shipping_address_title-wrapper').injectSeaoCustom(scriptJquery('#sitestoreproduct_shipping_address_form'));
       scriptJquery('#f_name_shipping-wrapper').injectSeaoCustom(scriptJquery('#sitestoreproduct_shipping_address_form'));
       scriptJquery('#l_name_shipping-wrapper').injectSeaoCustom(scriptJquery('#sitestoreproduct_shipping_address_form'));
       scriptJquery('#phone_shipping-wrapper').injectSeaoCustom(scriptJquery('#sitestoreproduct_shipping_address_form'));
       scriptJquery('#country_shipping-wrapper').injectSeaoCustom(scriptJquery('#sitestoreproduct_shipping_address_form'));
       document.getElementById('state_shipping-wrapper').style.display = 'none'; 
		   document.getElementById('shippingregion_backgroundimage').style.display = 'inline-block'; 
       scriptJquery('#state_shipping-wrapper').injectSeaoCustom(scriptJquery('#sitestoreproduct_shipping_address_form'));
       scriptJquery('#city_shipping-wrapper').injectSeaoCustom(scriptJquery('#sitestoreproduct_shipping_address_form'));
       scriptJquery('#locality_shipping-wrapper').injectSeaoCustom(scriptJquery('#sitestoreproduct_shipping_address_form'));
       scriptJquery('#zip_shipping-wrapper').injectSeaoCustom(scriptJquery('#sitestoreproduct_shipping_address_form'));
       scriptJquery('#address_shipping-wrapper').injectSeaoCustom(scriptJquery('#sitestoreproduct_shipping_address_form'));
     }
     if( scriptJquery('#shippingregion_backgroundimage') )  
       scriptJquery('#shippingregion_backgroundimage').injectSeaoCustom(document.getElementById('country_shipping'), 'after');
     
     if(!document.getElementById('country_billing').value) {
       document.getElementById('state_billing-wrapper').style.display = 'none';
     }
     if(!document.getElementById('country_shipping').value) {
       document.getElementById('state_shipping-wrapper').style.display = 'none';
     }
     
    onSameAddress();
    
    scriptJquery('#store_address').on('submit', function(e) {
     e.stopPropagation();
     e.preventDefault();
     scriptJquery('#show_form_errors').html("");
     scriptJquery('#spiner-image').html('<center><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/spinner.gif" /></center>');
     en4.core.request.send(scriptJquery.ajax({
        url : en4.core.baseUrl + 'sitestoreproduct/index/saveaddress',
        method : 'POST',
        dataType : 'json',
        data : {
          format : 'json',
          address : scriptJquery('#store_address').serialize(),
          show_shipping : 1,
          billing_add_id : <?php echo $this->billingAddId ?>,
          shipping_add_id : <?php echo $this->shippingAddId ?>
          
        },
        success : function(responseJSON) {
          scriptJquery('#spiner-image').html('');
          if( responseJSON.errorFlag === '0') {
            var subcatss = responseJSON.errorStr . split("::");
            for (var i=0; i < subcatss.length;++i){
              var subcatsss = subcatss[i].split("=");
                scriptJquery(subcatsss[0]).html(''); 
            }
            scriptJquery('#show_form_errors').html( '<ul class="form-notices"><li><?php echo $this->translate("Your changes have been saved.") ?></li></ul>' );
            
          }else{
            scriptJquery('#show_form_errors').html('');
             var subcatss = responseJSON.errorStr.split("::");
            for (var i=0; i < subcatss.length;++i){
              var subcatsss = subcatss[i].split("=");
              if(subcatsss[1] != '0'){       
                 if( ( subcatsss[0] == tempBillAddressErrorMsg) || (subcatsss[0] == tempShipAddressErrorMsg) ) {
                   continue;
                 }

                 if( subcatsss[0] == 'country_billing_error' && country_billing.length != 0 ) 
                   subcatsss[1] = '<?php echo $this->translate('There are no region available for selected country.') ?>';
                 
                 if( subcatsss[0] == 'country_shipping_error' && country_shipping.length != 0 ) 
                   subcatsss[1] = '<?php echo $this->translate('There are no region available for selected country.') ?>';
                 
                 scriptJquery("#" + subcatsss[0]).html(subcatsss[1]);
              }
              else
                scriptJquery("#" + subcatsss[0]).html(''); 
            }
          }
        }

      })
    ); 
   });
  // });

  function showRegions(flag){
    var country='country_billing';
    var state='state_billing';
    if(flag){
      country='country_shipping';
      state='state_shipping';
    }
    
    // IF THERER IS NO COUNTRY SELECT THEN HIDE STATE WRAPPER
    if(scriptJquery('#' + country).val() == 0){
      document.getElementById(state+'-wrapper').style.display = 'none';
      return;
    }
      
    document.getElementById(state+'-wrapper').style.display = 'none'; 
    var addressType = state.split('_');
		
		if( addressType[1] == 'billing' ) {
		scriptJquery('#' + addressType[1]+'region_backgroundimage').injectSeaoCustom(document.getElementById('country_billing'), 'after');
		scriptJquery('#' + addressType[1]+'region_backgroundimage').css('display', 'inline-block');
    scriptJquery('#' + addressType[1]+'region_backgroundimage').html('<div class="pleft10"><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/loading.gif" /><div>');
		}
		else
		{
			scriptJquery('#' + addressType[1]+'region_backgroundimage').html('<div class="pleft10"><centre><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/loading.gif" /></center><div>');
		}
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'sitestoreproduct/index/changestate',
      method : 'GET',
      dataType : 'json',
      data : {
        format : 'json',
        country : scriptJquery('#' + country).val()
      },
      success : function(responseJSON) {
        scriptJquery('#' + addressType[1]+'region_backgroundimage').html("");
        var subcatss = JSON.parse(responseJSON.length);
        
        if(subcatss.length > 0){
        document.getElementById(state+'-wrapper').style.display = 'block';
        scriptJquery('#' + state).html("");
        
        for (var i=0; i < subcatss.length;++i){   
          var subcatsss = subcatss[i].split('_');
          if((responseJSON.tempFlag > 0)) {
            if(subcatsss[0]) {
              addOption(document.getElementById(state), subcatsss[0], subcatsss[1],state);
            }
          }else {
            addOption(document.getElementById(state), subcatsss[0], subcatsss[1],state);
            document.getElementById(state+'-wrapper').style.display = 'none';
          }
        }
        
        }else{

        if(flag){      
          tempShipAddressErrorMsg = country + '_error';
        }else{
          tempBillAddressErrorMsg = country + '_error';
        }
         document.getElementById(country + '_error').innerHTML = "<span id='" + state + "_error' class='seaocore_txt_red'><?php echo $this->translate('There are no region available for selected country.') ?></span>";
        }
        
    <?php if (!empty($this->is_populate)): ?>
          if(flag == 0){
            scriptJquery('#state_billing').val('<?php echo $this->billingRegionId ?>');
          }
    <?php endif; ?>
    <?php if (!empty($this->is_populate)): ?>
          if(flag == 1)
            scriptJquery('#state_shipping').val('<?php echo $this->shippingRegionId ?>');
    <?php endif; ?>
  
      }

    })
  );
  }

  function onSameAddress(){
    if(scriptJquery('#common').val() == 1){
      // new Fx.Slide('sitestoreproduct_shipping_address_form').slideOut().toggle();
      document.getElementById('common').checked=true;
      scriptJquery('#common').val(2);
    }else{
      document.getElementById('common').checked=false;
      // new Fx.Slide('sitestoreproduct_shipping_address_form', {resetHeight : true}).slideIn().toggle();
      <?php if (empty($this->tempShippingRegionFlag) && !empty($this->is_populate)): ?>
          if(scriptJquery('#country_shipping').val() != 0)
            document.getElementById('state_shipping-wrapper').style.display = 'block';   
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
      scriptJquery(state).css( 'display', 'block' );
      scriptJquery(state+'-wrapper').css( 'display', 'block' );
      selectbox.options.add(optn);
    } else {
      scriptJquery(state).css( 'display', 'none' );
      scriptJquery(state+'-wrapper').css( 'display', 'none' );
      selectbox.options.add(optn);
    }
  }
  
</script>

<div class="sitestoreproduct_manage_address" id="dynamic_address_content">
  <?php echo $this->form->render($this) ?>
</div>
