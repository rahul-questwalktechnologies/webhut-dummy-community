<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-rate.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
   
<?php
$allRegionsAdded = $this->allRegionsAdded;
if(!empty($allRegionsAdded['all_country']) && !empty($allRegionsAdded['all_regions']) ):
  ?>
<div class="tip">
  <span><?php echo $this->translate('All available regions for this tax is already added.') ?></span></div>
<div class='buttons'>
  <button type='button' name="cancel" onclick="javascript:parent.Smoothbox.close();"><?php echo $this->translate("Close") ?></button>
</div>
<?php return; endif;
/*
 * store
 * shipping methods
 */
?>

<script type="text/javascript">
  
  var setRegion = null;
  window.addEventListener('DOMContentLoaded', function() {
    scriptJquery('#all_regions-wrapper').css('display', 'none');
    document.getElementById('tax_rate-wrapper').css('display', 'none');
<?php if (!empty($this->flag_region)): ?>
      setRegion = <?php echo $this->flag_region ?>;
<?php endif; ?>
    showRegions();
    showPriceType();
  });
  
  function showPriceType(){
    if(document.getElementById('handling_type')){
      if(document.getElementById('handling_type').value == 1) {
        document.getElementById('tax_price-wrapper').css('display', 'none');
        document.getElementById('tax_rate-wrapper').css('display', 'block');

      } else{
        document.getElementById('tax_price-wrapper').css('display', 'block');
        document.getElementById('tax_rate-wrapper').css('display', 'none');
      }
    }
  }
 
  function showRegions(){
    // IF THERER IS NO COUNTRY SELECT THEN HIDE STATE WRAPPER
    if(scriptJquery('#country').val() == 0 || scriptJquery('#country').val() == 'ALL'){
      document.getElementById('all_regions-wrapper').css('display', 'none');
      document.getElementById('state-wrapper').css('display', 'none');
      return;
    }
      
    document.getElementById('state-wrapper').css('display', 'none'); 
    document.getElementById('all_regions-wrapper').css('display', 'none');

    scriptJquery('#region_backgroundimage').html('<center><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/spinner.gif" /></center>');
      
    en4.core.request.send(new scriptJquery.ajax({
      url : en4.core.baseUrl + 'sitestoreproduct/index/changestate',
      method : 'GET',
      data : {
        format : 'json',
        country : scriptJquery('#country').val(),
        tax_id : <?php echo $this->tax_id ?>,
        flag_add_tax_rate : 1
      },
      success : function(responseJSON) {
        scriptJquery('#region_backgroundimage').html("");
        var states = 0;
        states = JSON.decode(responseJSON.length);
        var all_region = JSON.parse(responseJSON.all_region);
        scriptJquery('#state').html("");
        if(states != 0){
          
          scriptJquery('#all_regions-wrapper').css('display', 'block');
          if(all_region == 1)
            document.getElementById('all_regions-wrapper').style.display = 'none'; 
          for (var i=0; i < states.length;++i){       
            var statess = states[i].split('_');
          if((responseJSON.tempFlag > 0)) {
            if(statess[0]) {
              addOption(scriptJquery('#state'), statess[0], statess[1],'state');
            }
          }else {
            addOption(scriptJquery('#state')[0], statess[0], statess[1],'state');
            document.getElementById('all_regions-yes').checked = 1;
            document.getElementById('all_regions-no').checked = 0;
            document.getElementById('all_regions-wrapper').css('display', 'none');
//            document.getElementById('state-wrapper').style.display = 'none';
          }
          }
        
          if(setRegion) {
            scriptJquery('#state').val(setRegion);
          }
        }else{
          if(type == 1 && country == scriptJquery('#country').val()){
            addOptionTableRate(scriptJquery('#state')[0], region, regionId,'state');
          }else{    
            scriptJquery('#region_backgroundimage').html("There is no region available for this country now. ");
            scriptJquery('#region_backgroundimage').css( 'display', 'block' );
            scriptJquery('#state-wrapper').css( 'display', 'none' );         
          }        
        }
        if((responseJSON.tempFlag > 0)) {
         showAllRegions();
        }
      }

    })
  );
  }
  
  function addOption( selectbox, text, value)
  {
    var optn = document.createElement("OPTION");
    var getTemImplodeState = '<?php echo $this->getImplodeState; ?>';
    optn.text = text;
    optn.value = value;
    if( getTemImplodeState.search("::" + value +"::") >= 0 ) {
      optn.selected = "selected";
    }

    if(optn.text != '' && optn.value != '') {
      scriptJquery('#state').css( 'display', 'block' );
      scriptJquery('#state-wrapper').css( 'display', 'block' );
      selectbox.options.add(optn);
    } else {
      scriptJquery('#state').css( 'display', 'none' );
      scriptJquery('#state-wrapper').css( 'display', 'none' );
      selectbox.options.add(optn);
    }
  }
  
  function showAllRegions()
  {
    var radios = document.getElementsByName("all_regions");
         var radioValue;
        if (radios[0].checked) {
            radioValue = radios[0].value; 
          }else {
            radioValue = radios[1].value; 
          }
          if(radioValue == 'yes') {
            scriptJquery('#state-wrapper').css( 'display', 'none' );
          } else{
           scriptJquery('#state-wrapper').css( 'display', 'block' );
           
          }
  }
 
</script>
<?php if( empty($this->form) ): ?>
  <div class="tip">
    <span>
       <?php echo $this->translate("There are no location available for applying this tax. May be you have applyied tax on all allowed locations or location not allowed by site administrator."); ?>
    </span>
  </div>
  <div class='buttons'>
    <button type='button' name="cancel" onclick="javascript:parent.Smoothbox.close();"><?php echo $this->translate("Cancel") ?></button>
  </div>
<?php else: ?>
  <div class="global_form_popup">
  <?php echo $this->form->render($this) ?>
</div>
<?php endif; ?>
