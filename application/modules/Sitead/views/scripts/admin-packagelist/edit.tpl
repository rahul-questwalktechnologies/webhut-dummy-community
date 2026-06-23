<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitead
 * @copyright  Copyright 2009-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl  2011-02-16 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php ?>
<script type="text/javascript">
  function setModelDetail(model_id,place){
    switch(model_id){
      case "Pay/click":
        if(place=='set')
          scriptJquery('#model_click').val(scriptJquery('#model_detail').val());        
        scriptJquery('#model_click-wrapper').css('display', 'block');        
        scriptJquery('#model_view-wrapper').css('display', 'none');
        scriptJquery('#model_period-wrapper').css('display', 'none');
        scriptJquery("#renew_before_msg").html('clicks');
        break;
      case "Pay/view":
        scriptJquery('#model_click-wrapper').css('display', 'none');
        if(place=='set')
          scriptJquery('#model_view').val(scriptJquery('#model_detail').val());
        scriptJquery('#model_view-wrapper').css('display', 'block');
        scriptJquery('#model_period-wrapper').css('display', 'none');
        scriptJquery("#renew_before_msg").html('views');
        break;
      case "Pay/period":
        scriptJquery('#model_click-wrapper').css('display', 'none');
        if(place=='set')
          scriptJquery('#model_period').val(scriptJquery('#model_detail').val());
        scriptJquery('#model_view-wrapper').css('display', 'none');
        scriptJquery('#model_period-wrapper').css('display', 'block');
        scriptJquery("#renew_before_msg").html('days');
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
    setModelDetail(model_id,'set');
      setRenewBefore();
  });
</script>
<style type="text/css">
.settings form{
	float:none;
}
.settings .form-element{
	width:650px;
}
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
<?php endif; ?>
  <div>
  <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitead', 'controller' => 'packagelist', 'action' => 'index'), $this->translate('Back to Manage Ad Packages'), array('class'=>'cmad_icon_back buttonlink')) ?>
</div>
<br />
<div class='clear'>
  <div class='settings'>

    <?php echo $this->form->render($this); ?>
  </div>
</div>
<?php if (@$this->closeSmoothbox): ?>
      <script type="text/javascript">
        TB_close();
      </script>
<?php endif; ?>