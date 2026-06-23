<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitead
 * @copyright  Copyright 2009-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2011-02-16 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<style type="text/css">
  .settings form{
    float:none;
  }
  /*.settings .form-element{
    width:650px;
  }*/
  .settings .form-element .description{
    max-width: 650px;
  }
  input[type="checkbox"]{
    float:left;
  }
  label.optional{
    float:left;
    max-width:600px;
  }
</style>

<h2><?php echo $this->translate("Advertisements, Community Ads & Marketing Campaigns Plugin") ?></h2>




<?php if (engine_count($this->navigation)): ?>
  <div class='sitead_admin_tabs'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
  </div>
  <div>
    <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitead', 'controller' => 'packagelist', 'action' => 'index'), $this->translate('Back to Manage Ad Packages'), array('class' => 'cmad_icon_back buttonlink')) ?>
  </div>
  <br />
<?php endif; ?>
<script type="text/javascript">
  function setModelDetail(model_id){ 
    switch(model_id){  
      case "Pay/click":
        scriptJquery('#model_click-wrapper').css('display', 'block');
        scriptJquery('#model_view-wrapper').css('display', 'none');
        scriptJquery('#model_period-wrapper').css('display', 'none');
        document.getElementById("renew_before_msg").innerHTML='clicks';
        break;
      case "Pay/view":
        scriptJquery('#model_click-wrapper').css('display', 'none');
        scriptJquery('#model_view-wrapper').css('display', 'block');
        scriptJquery('#model_period-wrapper').css('display', 'none');
        document.getElementById("renew_before_msg").innerHTML='views';
        break;
      case "Pay/period":
        scriptJquery('#model_click-wrapper').css('display', 'none');
        scriptJquery('#model_view-wrapper').css('display', 'none');
        scriptJquery('#model_period-wrapper').css('display', 'block');
        document.getElementById("renew_before_msg").innerHTML='days';
        break;
    }
  }

  function setRenewBefore(){
    if(document.getElementById('renew').checked)
      scriptJquery('#renew_before-wrapper').css('display', 'block');
    else
      scriptJquery('#renew_before-wrapper').css('display', 'none');
  }

  window.addEventListener('DOMContentLoaded', function() {
    var model_id =  document.getElementById('price_model').value;
    setModelDetail(model_id);
    setRenewBefore();
  });
  
  function setTypeBaseContent(value){
    document.getElementById('sponsored-wrapper').style.display='';      
    document.getElementById('featured-wrapper').style.display='';        
    document.getElementById('network-wrapper').style.display='';       
    document.getElementById('public-wrapper').style.display=''; 
    document.getElementById('network').value=1;
    document.getElementById('public').value=1;
    insertOptionBefore();
    document.getElementById('urloption_description').innerHTML='<?php echo $this->string()->escapeJavascript($this->translate('Select the content types that you want to be advertised in this package. Choosing “Custom Ad” will enable the advertiser to create a custom ad. (Press Ctrl and click to select multiple types.)')); ?>';
  }
  
function insertOptionBefore()
{
  var elSel = document.getElementById('urloption');

    var elOptNew = document.createElement('option');
    elOptNew.text = '<?php echo $this->string()->escapeJavascript($this->translate('Custom Ad'))?>';
    elOptNew.value = 'website';
    var elOptOld = elSel.options[0];  
    try {
      elSel.add(elOptNew, elOptOld); // standards compliant; doesn't work in IE
    }
    catch(ex) {
      elSel.add(elOptNew, 0); // IE only
    }
  
  var i;
  for (i = elSel.length - 1; i>=0; i--) {
   elSel.options[i].selected='';
  }
  document.getElementById('urloption').options['0'].selected='selected';
}
</script>
<div class='clear'>
  <div class='settings' id="myFormId">
    <?php echo $this->form->render($this) ?>
  </div>
</div>
