<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: email.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
 	var sitemailtemplates = '<?php echo $sitemailtemplates = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitemailtemplates');?>';
  window.addEventListener('DOMContentLoaded', function() { 
    var e1 = scriptJquery('#sitestore_insightemail-1');
    var e2 = scriptJquery('#sitestore_demo');
    scriptJquery('#sitestore_insightmail_options-wrapper').css('display', (e1.prop('checked') ?'block':'none'));
    if(sitemailtemplates == 0) {
			scriptJquery('#sitestore_header_color-wrapper').css('display', (e1.prop('checked') ?'block':'none'));
			scriptJquery('#sitestore_bg_color-wrapper').css('display', (e1.prop('checked') ?'block':'none'));
			scriptJquery('#sitestore_title_color-wrapper').css('display', (e1.prop('checked') ?'block':'none'));
			scriptJquery('#sitestore_site_title-wrapper').css('display', (e1.prop('checked') ?'block':'none'));
    }
    scriptJquery('#sitestore_demo-wrapper').css('display', (e1.prop('checked') ?'block':'none'));
    scriptJquery('#sitestore_admin-wrapper').css('display', (e2.prop('checked') && e1.prop('checked') ?'block':'none'));
 
 
 	  
    scriptJquery('#sitestore_insightemail-0').on('click', function(){
      scriptJquery('#sitestore_insightmail_options-wrapper').css('display', (this.checked ?'none':'block'));
      if(sitemailtemplates == 0) {
				scriptJquery('#sitestore_header_color-wrapper').css('display', (this.checked ?'none':'block'));
				scriptJquery('#sitestore_bg_color-wrapper').css('display', (this.checked ?'none':'block'));
				scriptJquery('#sitestore_title_color-wrapper').css('display', (this.checked ?'none':'block'));
				scriptJquery('#sitestore_site_title-wrapper').css('display', (this.checked ?'none':'block'));
      }
      scriptJquery('#sitestore_demo-wrapper').css('display', (this.checked ?'none':'block'));
      scriptJquery('#sitestore_admin-wrapper').css('display', (this.checked ?'none':'block'));
    });
 
    scriptJquery('#sitestore_insightemail-1').on('click', function(){
      scriptJquery('#sitestore_insightmail_options-wrapper').css('display', (this.checked ?'block':'none'));
      if(sitemailtemplates == 0) {
				scriptJquery('#sitestore_header_color-wrapper').css('display', (this.checked ?'block':'none'));
				scriptJquery('#sitestore_bg_color-wrapper').css('display', (this.checked ?'block':'none'));
				scriptJquery('#sitestore_title_color-wrapper').css('display', (this.checked ?'block':'none'));
				scriptJquery('#sitestore_site_title-wrapper').css('display', (this.checked ?'block':'none'));
      }
      scriptJquery('#sitestore_demo-wrapper').css('display', (this.checked ?'block':'none'));
      scriptJquery('#sitestore_admin-wrapper').css('display', (e2.prop('checked') && this.checked ?'block':'none'));
    });
       
    scriptJquery('#sitestore_demo').on('click', function(){
      scriptJquery('#sitestore_admin-wrapper').css('display', (this.checked && e1.prop('checked') ?'block':'none'));
    });
  });
</script>

<h2 class="fleft"><?php echo $this->translate('Stores / Marketplace - Ecommerce Plugin'); ?></h2>


<?php if (engine_count($this->navigation)): ?>
  <div class='seaocore_admin_tabs clr'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
  </div>
<?php endif; ?>

<div class='clear seaocore_settings_form'>
  <div class='settings'>
    <?php echo $this->form->render($this); ?>
  </div>
</div>
