<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<script type="text/javascript">
  var fetchPackagesFromStore = function(store_name) {
    window.location.href = en4.core.baseUrl + 'admin/sitestoreproduct/settings/index/store/' + store_name;
  }
</script>

<h2 class="fleft">
  <?php echo $this->translate('Stores / Marketplace - Ecommerce Plugin');?>
</h2>

<?php if (engine_count($this->navigationStore)): ?>
	<div class='seaocore_admin_tabs'>
		<?php echo $this->navigation()->menu()->setContainer($this->navigationStore)->render() ?>
	</div>
<?php endif; ?>

<?php if( engine_count($this->navigationStoreGlobal) ): ?>
  <div class='tabs'>
    <?php
      echo $this->navigation()->menu()->setContainer($this->navigationStoreGlobal)->render()
    ?>
  </div>
<?php endif; ?>

<?php if( engine_count($this->subNavigation) ): ?>
  <div class='tabs'>
    <?php
      echo $this->navigation()->menu()->setContainer($this->subNavigation)->render()
    ?>
  </div>
<?php endif; ?>

  <?php if(empty($this->isAnyCountryEnable)):?>
    <div class="seaocore_tip">
      <span>
        <?php echo $this->translate("You have not configured the shipping locations for the Stores on your site. Please %s.", $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitestoreproduct', 'controller' => 'location', 'action' => 'index'), $this->translate("click here"))) ?>
      </span>
    </div>
  <?php endif; ?>

  <?php if(!$this->hasLanguageDirectoryPermissions):?>
    <div class="seaocore_tip">
      <span>
        <?php echo "Please log in over FTP and set CHMOD 0777 (recursive) on the application/languages/ directory for change the setting 'Singular Product Title' and 'Plural Product Title'." ?>
      </span>
    </div>
  <?php endif; ?>

<?php if(empty($this->isAnyGatewayEnable)):?>
<div class="seaocore_tip">
  <span>
    <?php echo $this->translate("You have not configured to payment information for your site. Please %s.", $this->htmlLink(array('route' => 'admin_default', 'module' => 'payment', 'controller' => 'gateway', 'action' => 'index'), $this->translate("click here"))) ?>
  </span>
</div>
<?php endif; ?>

<div class='seaocore_settings_form'>
	<div class='settings'>    
    <?php 
      if(Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.isActivate', null)) {
        $this->form->setDescription($this->translate('These settings affect all members in your community.'));
        $this->form->getDecorator('Description')->setOption('escape', false);
      }
      echo $this->form->render($this); 
    ?>
  </div>
</div>

<?php $settings = Engine_Api::_()->getApi('settings', 'core'); ?>

<script type="text/javascript">

	window.addEventListener('DOMContentLoaded', function() {
		showDefaultNetwork('<?php echo $settings->getSetting('sitestoreproduct.network', 0) ?>');
//    scriptJquery('#sitestoreproduct_check_combination_quantity-wrapper').css('display', (scriptJquery('#sitestoreproduct_combination-1').checked ?'block':'none'));
	});
  
//  scriptJquery('#sitestoreproduct_combination-1').addEventListener('click', function(){
//				scriptJquery('#sitestoreproduct_check_combination_quantity-wrapper').css('display', (scriptJquery(this).attr('value                                     ') == '1'?'block':'none'));
//		});
//		scriptJquery('#sitestoreproduct_combination-0').addEventListener('click', function(){
//				scriptJquery('#sitestoreproduct_check_combination_quantity-wrapper').css('display', (scriptJquery(this).attr('value                                     ') == '0'?'none':'block'));
//		});

	function showDefaultNetwork(option) {
		if(scriptJquery('#sitestoreproduct_default_show-wrapper').length)                                                  {
			if(option == 0) {
				scriptJquery('#sitestoreproduct_default_show-wrapper').css( 'display', 'block' );
         showDefaultNetworkType(scriptJquery('#sitestoreproduct_default_show-1').prop('checked'));
			}
			else{
         showDefaultNetworkType(1);
				scriptJquery('#sitestoreproduct_default_show-wrapper').css( 'display', 'none' );
			}
		}
	}
  function showDefaultNetworkType(option) {
    if(scriptJquery('#sitestoreproduct_networks_type-wrapper').length)                                                  {
      if(option == 1) {
        scriptJquery('#sitestoreproduct_networks_type-wrapper').css( 'display', 'flex' );
      }else{
        scriptJquery('#sitestoreproduct_networks_type-wrapper').css( 'display', 'none' );
      }
    }
  }
  
</script>

<script type="text/javascript">

	window.addEventListener('DOMContentLoaded', function() {
    //toogleLaguagePhase('none');
		showOverviewText('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.overview', 1) ?>');
    hideOwnerReviews('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.reviews', 2);?>');
    showDescription('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.bodyallow', 1);?>');  
    showCheckboxSettings('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.vat', 0);?>');
       var expiry=0;

       if(scriptJquery('#sitestoreproduct_expiry-2').length)
       {
        if(scriptJquery('#sitestoreproduct_expiry-2').prop('checked')){
          expiry=2;
        }
       }

      showExpiryDuration(expiry);
	});

  function showOverviewText(option) {
    if(scriptJquery('#sitestoreproduct_overviewcreation-wrapper').length) {
      if(option == 1) {
        scriptJquery('#sitestoreproduct_overviewcreation-wrapper').css( 'display', 'block' );
      } else {
        scriptJquery('#sitestoreproduct_overviewcreation-wrapper').css( 'display', 'none' );
      }
    }
  }

  function hideOwnerReviews(option) {
    if(scriptJquery('#sitestoreproduct_allowownerreview-wrapper').length) {
      if(option == 2 || option == 3) {
        scriptJquery('#sitestoreproduct_allowownerreview-wrapper').css( 'display', 'block' );
      }else{
        scriptJquery('#sitestoreproduct_allowownerreview-wrapper').css( 'display', 'none' );
      }
    }
  }

  function showExpiryDuration(option) {
    if(scriptJquery('#sitestoreproduct_adminexpiryduration-wrapper').length) {
      if(option == 2) {
        scriptJquery('#sitestoreproduct_adminexpiryduration-wrapper').css( 'display', 'flex' );
      }else{
        scriptJquery('#sitestoreproduct_adminexpiryduration-wrapper').css( 'display', 'none' );
      }
    }
  }

  function showDescription(option) {
    if(scriptJquery('#sitestoreproduct_bodyrequired-wrapper').length) {
      if(option == 1) {
        scriptJquery('#sitestoreproduct_bodyrequired-wrapper').css( 'display', 'block' );
      } else{
        scriptJquery('#sitestoreproduct_bodyrequired-wrapper').css( 'display', 'none' );
      }
    }
  }
  

	if(scriptJquery('#sitestoreproduct_multilanguage-1').length)                                                  {
		scriptJquery('#sitestoreproduct_multilanguage-1').on('click', function(){
				scriptJquery('#sitestoreproduct_languages-wrapper').css('display', (scriptJquery(this).val() == '1'?'flex':'none'));
		});
		scriptJquery('#sitestoreproduct_multilanguage-0').on('click', function(){
				scriptJquery('#sitestoreproduct_languages-wrapper').css('display', (scriptJquery(this).val() == '0'?'none':'flex'));
		});
		window.addEventListener('DOMContentLoaded', function() {
			scriptJquery('#sitestoreproduct_languages-wrapper').css('display', (scriptJquery('#sitestoreproduct_multilanguage-1').prop('checked') ?'flex':'none'));
		});
	}
  
  function showCheckboxSettings(option) {
    if(scriptJquery('#sitestoreproduct_show_checkbox_vat_inclusive-wrapper').length) {
      if(option == 1) {
        scriptJquery('#sitestoreproduct_show_checkbox_vat_inclusive-wrapper').css( 'display', 'flex' );
      } else{
        scriptJquery('#sitestoreproduct_show_checkbox_vat_inclusive-wrapper').css( 'display', 'none' );
      }
    }
    if(scriptJquery('#sitestoreproduct_show_checkbox_net_prices-wrapper').length) {
      if(option == 1) {
        scriptJquery('#sitestoreproduct_show_checkbox_net_prices-wrapper').css( 'display', 'flex' );
      } else{
        scriptJquery('#sitestoreproduct_show_checkbox_net_prices-wrapper').css( 'display', 'none' );
      }
    }
  }

</script>
