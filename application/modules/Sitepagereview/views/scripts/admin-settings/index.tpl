<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagereview
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<a href='<?php echo $this->url(array('module' => 'sitepage', 'controller' => 'settings'), 'admin_default', true) ?>' class="icon_sitepage_admin_back buttonlink fright"><?php echo $this->translate('BACK_TO_PAGEPLUGIN_ADMIN_PANEL') ?></a>
<h2><?php echo $this->translate('Directory / Pages - Reviews and Ratings Extension'); ?></h2>
<div class='tabs'>
  <?php
  // Render the menu
  echo $this->navigation()
          ->menu()
          ->setContainer($this->navigation)
          ->render();
  ?>
</div>
<?php include APPLICATION_PATH . '/application/modules/Seaocore/views/scripts/_upgrade_messages.tpl'; ?>

<div class='clear sitepage_settings_form'>
  <div class='settings'>
    <?php echo $this->form->render($this) ?>
  </div>
</div>
<script type="text/javascript">
  scriptJquery('input[type=radio]:([name=sitepagereview_proscons])').on('click', function(e){
    scriptJquery(this).closest('.form-wrapper').nextAll(':([id^=sitepagereview_limit_proscons-element])').css('display', (scriptJquery(this).val()>0?'none':'none'));
  });
  if(scriptJquery('#sitepagereview_proscons-1').length){	
    scriptJquery('#sitepagereview_proscons-1').on('click', function(){
      scriptJquery('#sitepagereview_limit_proscons-wrapper').css('display', (scriptJquery(this).val()>0?'block':'none'));
    });
  }
  if(scriptJquery('#sitepagereview_proscons-0').length){	
    scriptJquery('#sitepagereview_proscons-0').on('click', function(){
      scriptJquery('#sitepagereview_limit_proscons-wrapper').css('display', (scriptJquery(this).val()>0?'block':'none'));
    });
  }
	
  window.addEventListener('DOMContentLoaded', function() { 
    if(scriptJquery('#sitepagereview_proscons-1').length) {
      var e4 = scriptJquery('#sitepagereview_proscons-1');
      scriptJquery('#sitepagereview_limit_proscons-wrapper').css('display', (e4.is(':checked') ?'block':'none'));
    }
    if(scriptJquery('#sitepagereview_proscons-0').length) {
      var e5 = scriptJquery('#sitepagereview_proscons-0');
      scriptJquery('#sitepagereview_limit_proscons-wrapper').css('display', (e5.is(':checked')?'none':'block'));
    }
  });
	
</script>
