<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestorereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php include_once APPLICATION_PATH . '/application/modules/Sitestorereview/views/scripts/_navigationAdmin.tpl'; ?>

<div class='clear sitestore_settings_form'>
  <div class='settings'>
    <?php echo $this->form->render($this) ?>
  </div>
</div>
<script type="text/javascript">
  scriptJquery('input[type=radio][name=sitestorereview_proscons]').on('click', function(e){
    scriptJquery(this).parents('.form-wrapper').nextAll('#sitestorereview_limit_proscons-element]').css('display', (scriptJquery(this).val()>0?'none':'none'));
  });
  if(scriptJquery('#sitestorereview_proscons-1').length){
    scriptJquery('#sitestorereview_proscons-1').on('click', function(){
      scriptJquery('#sitestorereview_limit_proscons-wrapper').css('display', (scriptJquery(this).val()>0?'block':'none'));
    });
  }
  if(scriptJquery('#sitestorereview_proscons-0').length){
    scriptJquery('#sitestorereview_proscons-0').on('click', function(){
      scriptJquery('#sitestorereview_limit_proscons-wrapper').css('display', (scriptJquery(this).val()>0?'block':'none'));
    });
  }
	
  window.addEventListener('DOMContentLoaded', function() { 
    if(scriptJquery('#sitestorereview_proscons-1').length) {
      var e4 = scriptJquery('#sitestorereview_proscons-1');
      scriptJquery('#sitestorereview_limit_proscons-wrapper').css('display', (e4.prop('checked') ?'block':'none'));
    }
    if(scriptJquery('#sitestorereview_proscons-0').length) {
      var e5 = scriptJquery('#sitestorereview_proscons-0');
      scriptJquery('#sitestorereview_limit_proscons-wrapper').css('display', (e5.prop('checked')?'none':'block'));
    }
  });
	
</script>
