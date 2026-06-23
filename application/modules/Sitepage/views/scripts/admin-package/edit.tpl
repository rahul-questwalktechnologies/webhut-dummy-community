<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2 class="fleft"><?php echo $this->translate('Directory / Pages Plugin'); ?></h2>
<?php include APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/manageExtensions.tpl'; ?>

<?php if (engine_count($this->navigation)) { ?>
  <div class='seaocore_admin_tabs clr'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
  </div>
<?php } ?>

<div>
  <?php echo $this->htmlLink(array('action' => 'index', 'reset' => false), $this->translate('Back to Manage Packages'), array('class' => 'icon_sitepage_admin_back buttonlink')) ?>
</div>

<br />
<div class="sitepage_pakage_form">
	<div class="settings">
	  <?php echo $this->form->render($this) ?>
	</div>
</div>	

<script type="text/javascript">
  function setRenewBefore(){

    if(document.getElementById('duration-select').value=="forever"|| document.getElementById('duration-select').value=="lifetime" || (document.getElementById('recurrence-select').value!=="forever" && document.getElementById('recurrence-select').value!=="lifetime")){
      document.getElementById('renew-wrapper').style.display = 'none';
      document.getElementById('renew_before-wrapper').style.display = 'none';
    }else{
      document.getElementById('renew-wrapper').style.display = 'block';
      if(document.getElementById('renew').checked)
        document.getElementById('renew_before-wrapper').style.display = 'block';
      else
        document.getElementById('renew_before-wrapper').style.display = 'none';
    }
  }
  document.getElementById('duration-select').addEventListener('change', function(){
    setRenewBefore();
  });
  window.addEventListener('DOMContentLoaded', function() {
    setRenewBefore();
  });
</script>

<style type="text/css">
    
    #modules-sitepagemember {
        display:none;
    } 
    
    label[for="modules-sitepagemember"] { display:none; }
</style>
