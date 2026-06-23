<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit-rate.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<script type="text/javascript">
  
  var setRegion = null;
  window.addEventListener('DOMContentLoaded', function() {
    document.getElementById('tax_rate-wrapper').style.display = 'none';
<?php if ($this->flag_region != 0): ?>
          setRegion = <?php echo $this->flag_region ?>;
<?php endif; ?>
        
         <?php  if (!empty($this->flagAllCountries)): ?>
      document.getElementById('state-wrapper').style.display = 'none';
        <?php  endif; ?>
          
//        showRegions();
        showPriceType();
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
 
//    function showRegions(){    
//    // IF THERER IS NO COUNTRY SELECT THEN HIDE STATE WRAPPER
//    if(scriptJquery('#country').value == 0 || scriptJquery('#country').value == 'ALL'){
//      document.getElementById('state-wrapper').style.display = 'none';
//      return;
//    }
//      
//    document.getElementById('state-wrapper').style.display = 'none'; 
//
//    scriptJquery('#region_backgroundimage').innerHTML='<center><img src="application/modules/Sitestoreproduct/externals/images/spinner.gif" /></center>';
//      
//    en4.core.request.send(new scriptJquery.ajax({
//      url : en4.core.baseUrl + 'sitestoreproduct/index/changestate',
//      method : 'GET',
//      data : {
//        format : 'json',
//        country : scriptJquery('#country').value,
//        tax_id : <?php // echo $this->tax_id ?>,
//        flag_add_tax_rate : 1
//      },
//      success : function(responseJSON) {//alert(responseJSON);
//        scriptJquery('#region_backgroundimage').innerHTML="";
//      document.getElementById('state-wrapper').style.display = 'block'; 
//      var states = 0;
//      states = JSON.decode(responseJSON.length);
//      scriptJquery('#state').html("");
//      if(states != 0){
//        addOption(scriptJquery('#state'), 'All Regions', 0,'state');
//        for (var i=0; i < states.length;++i){       
//          var statess = states[i].split('_');
//          addOption(scriptJquery('#state'), statess[0], statess[1],'state');
//        }
//        
//        if(setRegion) {
//          scriptJquery('#state').value = setRegion;
//        }
//      }else{
//        if(type == 1 && country == scriptJquery('#country').value){
//          addOptionTableRate(scriptJquery('#state'), region, regionId,'state');
//        }else{    
//          scriptJquery('#region_backgroundimage').html("There is no region available for this country now. ");
//          scriptJquery('#region_backgroundimage').css( 'display', 'block' );
//          scriptJquery('#state-wrapper').css( 'display', 'none' );         
//        }        
//      }
//      }
//
//    })
//  );
//  }
  
//      function addOption( selectbox, text, value)
//      {
//        var optn = document.createElement("OPTION");
//        optn.text = text;
//        optn.value = value;
//
//        if(optn.text != '' && optn.value != '') {
//          scriptJquery('#state').css( 'display', 'block' );
//          scriptJquery('#state-wrapper').css( 'display', 'block' );
//          selectbox.options.add(optn);
//        } else {
//          scriptJquery('#state').css( 'display', 'none' );
//          scriptJquery('#state-wrapper').css( 'display', 'none' );
//          selectbox.options.add(optn);
//        }
//      }
 
</script>

<div class="global_form_popup">
  <?php echo $this->form->render($this) ?>
</div>
