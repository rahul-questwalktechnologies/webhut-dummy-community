<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: email.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
 	var sitemailtemplates = '<?php echo $sitemailtemplates = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitemailtemplates');?>';
  window.addEventListener('DOMContentLoaded', function() { 
    var e1 = document.getElementById('sitepage_insightemail-1');
    var e2 = document.getElementById('sitepage_demo');
    document.getElementById('sitepage_insightmail_options-wrapper').style.display = e1.checked ?'block':'none';
    if(sitemailtemplates == 0) {
			document.getElementById('sitepage_header_color-wrapper').style.display = e1.checked ?'block':'none';
			document.getElementById('sitepage_bg_color-wrapper').style.display = e1.checked ?'block':'none';
			document.getElementById('sitepage_title_color-wrapper').style.display = e1.checked ?'block':'none';
			document.getElementById('sitepage_site_title-wrapper').style.display = e1.checked ?'block':'none';
    }
    document.getElementById('sitepage_demo-wrapper').style.display = e1.checked ?'block':'none';
    document.getElementById('sitepage_admin-wrapper').style.display = e2.checked && e1.checked ?'block':'none';
 
 
 	  
    document.getElementById('sitepage_insightemail-0').addEventListener('click', function(){
      document.getElementById('sitepage_insightmail_options-wrapper').style.display = this.checked ?'none':'block';
      if(sitemailtemplates == 0) {
				document.getElementById('sitepage_header_color-wrapper').style.display = this.checked ?'none':'block';
				document.getElementById('sitepage_bg_color-wrapper').style.display = this.checked ?'none':'block';
				document.getElementById('sitepage_title_color-wrapper').style.display = this.checked ?'none':'block';
				document.getElementById('sitepage_site_title-wrapper').style.display = this.checked ?'none':'block';
      }
      document.getElementById('sitepage_demo-wrapper').style.display = this.checked ?'none':'block';
      document.getElementById('sitepage_admin-wrapper').style.display = this.checked ?'none':'block';
    });
 
    document.getElementById('sitepage_insightemail-1').addEventListener('click', function(){
      document.getElementById('sitepage_insightmail_options-wrapper').style.display = this.checked ?'block':'none';
      if(sitemailtemplates == 0) {
				document.getElementById('sitepage_header_color-wrapper').style.display = this.checked ?'block':'none';
				document.getElementById('sitepage_bg_color-wrapper').style.display = this.checked ?'block':'none';
				document.getElementById('sitepage_title_color-wrapper').style.display = this.checked ?'block':'none';
				document.getElementById('sitepage_site_title-wrapper').style.display = this.checked ?'block':'none';
      }
      document.getElementById('sitepage_demo-wrapper').style.display = this.checked ?'block':'none';
      document.getElementById('sitepage_admin-wrapper').style.display = e2.checked && this.checked ?'block':'none';
    });
       
    document.getElementById('sitepage_demo').addEventListener('click', function(){
      document.getElementById('sitepage_admin-wrapper').style.display = this.checked && e1.checked ?'block':'none';
    });
  });
</script>

<h2 class="fleft"><?php echo $this->translate('Directory / Pages Plugin'); ?></h2>
<?php //include APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/manageExtensions.tpl'; ?>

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
