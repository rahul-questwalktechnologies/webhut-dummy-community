<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreoffer
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>


<h2 class="fleft"><?php echo $this->translate('Stores / Marketplace - Ecommerce Plugin'); ?></h2>
<?php if (engine_count($this->navigationStore)): ?>
  <div class='seaocore_admin_tabs clr'>
  <?php
  // Render the menu
  //->setUlClass()
  echo $this->navigation()->menu()->setContainer($this->navigationStore)->render()
  ?>
  </div>
<?php endif; ?>

<?php if (engine_count($this->navigation)): ?>
  <div class='tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
  </div>
<?php endif; ?>

<div class='clear sitestore_settings_form'>
  <div class='settings'>
    <?php echo $this->form->render($this) ?>
  </div>
</div>

<script type="text/javascript">
	if(scriptJquery('#sitestorecoupon_isprivate-1').length) {
		scriptJquery('#sitestorecoupon_isprivate-1').on('click', function(){
				scriptJquery('#sitestoreoffer_offer_show_menu-wrapper').css('display', (scriptJquery(this).attr('value') == '1'?'none':'block'));
        scriptJquery('#sitestoreoffer_order-wrapper').css('display', (scriptJquery(this).attr('value') == '1'?'none':'block'));
        scriptJquery('#sitestoreoffer_truncation_limit-wrapper').css('display', (scriptJquery(this).attr('value') == '1'?'none':'block'));
        
		});
		scriptJquery('#sitestorecoupon_isprivate-0').on('click', function(){
				scriptJquery('#sitestoreoffer_offer_show_menu-wrapper').css('display', (scriptJquery(this).attr('value') == '0'?'block':'none'));
        scriptJquery('#sitestoreoffer_order-wrapper').css('display', (scriptJquery(this).attr('value') == '0'?'block':'none'));
        scriptJquery('#sitestoreoffer_truncation_limit-wrapper').css('display', (scriptJquery(this).attr('value') == '0'?'block':'none'));
		});
		window.addEventListener('DOMContentLoaded', function() {
			scriptJquery('#sitestoreoffer_offer_show_menu-wrapper').css('display', (scriptJquery('#sitestorecoupon_isprivate-0').checked ?'block':'none'));
      scriptJquery('#sitestoreoffer_order-wrapper').css('display', (scriptJquery('#sitestorecoupon_isprivate-0').checked ?'block':'none'));
      scriptJquery('#sitestoreoffer_truncation_limit-wrapper').css('display', (scriptJquery('#sitestorecoupon_isprivate-0').checked ?'block':'none'));
		});
	}
</script>
