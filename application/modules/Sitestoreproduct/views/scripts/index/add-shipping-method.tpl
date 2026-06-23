<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-shipping-method.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<div id="store_back_to_tax" class="paginator_previous">
  <a href="javascript:void(0);" onclick="manage_store_dashboard(51, 'shipping-methods', 'index');" class="buttonlink icon_previous mbot10"><?php echo $this->translate('Back to Manage Shipping Methods'); ?></a>
</div>

<?php if (empty($this->noCountryEnable)) : ?>
  <div id="no_country_tip" class="tip">
    <span>
      <?php echo $this->translate("There are no locations enabled by site administrator.") ?>
    </span>
  </div>

  <div class='buttons'>
    <button type='button' name="cancel" onclick="javascript:parent.Smoothbox.close();"><?php echo $this->translate("Cancel") ?></button>
  </div>
  <?php return;
endif; ?> 

<script type="text/javascript">
  
    var setRegion = null;
    var optn = document.createElement("OPTION");

    en4.core.runonce.add(function() {
    showHandlingType();
    if (document.getElementById('country').value == 'ALL') {
      document.getElementById('all_regions-wrapper').style.display = 'none';
      document.getElementById('state-wrapper').style.display = 'none';
    }
      scriptJquery('#create_shipping_methods').on('submit', function(e) {
        scriptJquery('#spiner-image').html('<center><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/spinner.gif" /></center>');
        en4.core.request.send(scriptJquery.ajax({
          url: en4.core.baseUrl + 'sitestoreproduct/product/saveshippment',
          method: 'POST',
          data: {
            format: 'json',
            shipping_method: scriptJquery('#create_shipping_methods').serialize(),
            store_id: <?php echo $this->store_id; ?>
          },
          success: function(responseJSON) {
            scriptJquery('#spiner-image').html('');
            if (scriptJquery('#create_shipping_methods').find('.form-errors'))
              scriptJquery('#create_shipping_methods').find('.form-errors').remove();
            // IF THERE ARE NO ERROR FOUND THEN REDIRECT TO MANAGE SHIPPING METHODS PAGE.
            if (responseJSON.errorFlag === '0') {
              var globalWrapperElement = en4.seaocore.getDomElements('contentWrapper');
              // new Fx.Scroll(window).start(0, scriptJquery(globalWrapperElement).seaoGetCoordinates().top);
              manage_store_dashboard(51, "shipping-methods/notice/1", "index");
            } else {
              var addErrors = scriptJquery.crtEle('ul', {
                'class': 'form-errors'
              }).html(responseJSON.errorMsgStr);
              addErrors.insertBefore(scriptJquery('#create_shipping_methods').find('.form-elements'));
              // new Fx.Scroll(window).start(0, scriptJquery('#create_shipping_methods').find('.form-errors').seaoGetCoordinates().top);
            }
          }
        }));
        return false;
      });
      showDependency();
      showRegions(<?php echo $this->store_id ?>, 0, null, 0, null);
    });

    function showDependency() {
      var handlingTypeLength = document.getElementById("handling_type").length;
      if (document.getElementById('ship_start_limit') && document.getElementById('ship_start_limit').value == 0.00)
        document.getElementById('ship_start_limit').value = '0';
        
      if (document.getElementById('dependency').value == 1) {
        scriptJquery("#handling_type-element").find('p').css('display', 'block');
        document.getElementById("ship_type-wrapper").style.display = 'none';
        document.getElementById('weight_limit-wrapper').style.display = 'none';
        document.getElementById('handling_type-wrapper').style.display = 'block';
        document.getElementById('ship_limit-label').innerHTML = "<label class='optional' for='price'><?php echo $this->translate('Order Weight between (in %s)', $this->weightUnit) ?></label>";
        showShipType();
      } 
      else if (document.getElementById('dependency').value == 2) {
        scriptJquery("#handling_type-element").find('p').css('display', 'none');
        document.getElementById('ship_type-wrapper').style.display = 'block';
        document.getElementById('weight_limit-wrapper').style.display = 'block';
        document.getElementById('ship_type').value = 1;
        document.getElementById('ship_limit-label').innerHTML = "<label class='optional' for='price'><?php echo $this->translate('Products Quantity between') ?></label>";
        showShipType();
      }
      else {
        scriptJquery("#handling_type-element").find('p').css('display', 'none');
        document.getElementById('handling_type-wrapper').style.display = 'block';
        document.getElementById('ship_type-wrapper').style.display = 'none';
        document.getElementById('weight_limit-wrapper').style.display = 'block';
        if (handlingTypeLength == 3) {
          document.getElementById('handling_type').options.remove(2);
        }
        if (handlingTypeLength == 1) {
          optn.text = '<?php echo $this->translate("Percentage") ?>';
          optn.value = 1;
          document.getElementById('handling_type').options.add(optn);
        }
        showHandlingType();
        document.getElementById('ship_limit-label').innerHTML = "<label class='optional' for='price'><?php echo $this->translate('Order Cost between (%s)', $this->currencyName) ?></label>";
      }
    }
    
    function showShipType()
    {
      var handlingTypeLength = document.getElementById("handling_type").length;

      if(document.getElementById('dependency').value == 1){
        if (handlingTypeLength == 1) {
            optn.text = '<?php echo $this->translate("Percentage") ?>';
            optn.value = 1;
            document.getElementById('handling_type').options.add(optn);
            optn.text = '<?php echo $this->translate("Per Unit Weight") ?>';
            optn.value = 2;
            document.getElementById('handling_type').options.add(optn);
          }
          if (handlingTypeLength == 2) {
            optn.text = '<?php echo $this->translate("Per Unit Weight") ?>';
            optn.value = 2;
            document.getElementById('handling_type').options.add(optn);
          }
      }else{
        if (document.getElementById('ship_type').value == 0)
            document.getElementById('handling_type-wrapper').style.display = 'none';
          else {
            document.getElementById('handling_type-wrapper').style.display = 'block';
            if (handlingTypeLength == 1) {
              optn.text = '<?php echo $this->translate("Percentage") ?>';
              optn.value = 1;
              document.getElementById('handling_type').options.add(optn);
            }
            if (handlingTypeLength == 3)
              document.getElementById('handling_type').options.remove(2);
          }  
      }
      showHandlingType();
    }
    
    function showHandlingType() {
      if (scriptJquery('#handling_type').length)                                                  {
        if (scriptJquery('#handling_type').val() == 1) {
          document.getElementById('price-wrapper').style.display = 'none';
          document.getElementById('rate-wrapper').style.display = 'block';
        } else {
          document.getElementById('price-wrapper').style.display = 'block';
          document.getElementById('rate-wrapper').style.display = 'none';
        }
      }
    }

    function showRegions(storeId, type, region, regionId, country) {
      // IF THERER IS NO COUNTRY SELECT THEN HIDE STATE WRAPPER
      if (scriptJquery('#country').val() == 'ALL') {
        scriptJquery('#region_backgroundimage').html("");
        document.getElementById('all_regions-wrapper').style.display = 'none';
        document.getElementById('state-wrapper').style.display = 'none';
        return;
      }

      document.getElementById('all_regions-wrapper').style.display = 'none';
      document.getElementById('state-wrapper').style.display = 'none';

      scriptJquery('#region_backgroundimage').html('<div class="form-label" id="country-label"></div><div class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/spinner.gif" /></div>');
      en4.core.request.send(scriptJquery.ajax({
        url: en4.core.baseUrl + 'sitestoreproduct/index/changestate',
        method: 'GET',
        data: {
          format: 'json',
          country: scriptJquery('#country').val(),
          store_id: storeId
        },
        success: function(responseJSON) {
          scriptJquery('#region_backgroundimage').html("");
          var states = 0;
         
          states = JSON.parse(responseJSON.length);

         scriptJquery('#state').html("");
          if (states && states != 0) {
          document.getElementById('all_regions-wrapper').style.display = 'block';
          document.getElementById('state-wrapper').style.display = 'block';
            // addSelectBoxOption(scriptJquery('#state'), 'All Regions', 0,'state');
            for (var i = 0; i < states.length; ++i) {
              var statess = states[i].split('_');
              if((responseJSON.tempFlag > 0)) {
                if(statess[0]) {
                  addSelectBoxOption(scriptJquery('#state')[0], statess[0], statess[1], 'state');
                }
              }else {
                addSelectBoxOption(scriptJquery('#state')[0], statess[0], statess[1], 'state');
                document.getElementById('all_regions-yes').checked = 1;
                document.getElementById('all_regions-no').checked = 0;
                document.getElementById('all_regions-wrapper').style.display = 'none';
                document.getElementById('state-wrapper').style.display = 'none';
              }
//              addSelectBoxOption(scriptJquery('#state'), statess[0], statess[1], 'state');
            }

            if (setRegion) {
              scriptJquery('#state').val(setRegion);
            }
            if((responseJSON.tempFlag > 0)) {
              showAllRegions();
            }
          } else {
            if (type == 1 && country == scriptJquery('#country').val()) {
              addSelectBoxOptionTableRate(scriptJquery('#state')[0], region, regionId, 'state');
            } else {
              document.getElementById('all_regions-yes').checked = "checked";
              scriptJquery('#region_backgroundimage').css( 'display', 'block' );
              document.getElementById('all_regions-wrapper').style.display = 'none';
              document.getElementById('state-wrapper').style.display = 'none';

            }
          }          
        }

      })
              );
    }

    function addSelectBoxOption(selectbox, text, value, state)
    {
      var optn = document.createElement("OPTION");
      optn.text = text;
      optn.value = value;

      if (optn.text != '' && optn.value != '') {
        document.getElementById(state).style.display = 'block';
        document.getElementById(state + '-wrapper').style.display = 'block';
        selectbox.options.add(optn);
      } else {
        document.getElementById(state).style.display = 'none';
        document.getElementById(state + '-wrapper').style.display = 'none';
        selectbox.options.add(optn);
      }
    }

    function showAllRegions()
    {
      var radios = document.getElementsByName("all_regions");
      var radioValue;
      if (radios[0].checked) {
        radioValue = radios[0].value;
      } else {
        radioValue = radios[1].value;
      }
      if (radioValue == 'yes') {
        scriptJquery('#state-wrapper').css( 'display', 'none' );
      } else {
        scriptJquery('#state-wrapper').css( 'display', 'block' );
      }
    }
</script>

<?php echo $this->form->render($this) ?>
