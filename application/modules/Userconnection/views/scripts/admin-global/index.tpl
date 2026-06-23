<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    User Connection
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2010-07-27 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h2><?php echo $this->translate('Userconnection Plugin')?></h2>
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
<div class='seaocore_settings_form'>
  <div class='settings'>
		<?php  echo $this->form->render($this)  ?>
  </div>
</div>
  
<script type="text/javascript">

scriptJquery('input[name=message]:checked').on('click', function(e){
    scriptJquery(this).closest('.form-wrapper').nextAll("#show_msg-element").css('display', (this.value>0?'none':'none'));
});
scriptJquery('#userconnection_message-5').on('click', function(){
    scriptJquery('#show_msg-wrapper').css('display', ($(this).get('value')>0?'block':'none'));
    scriptJquery('#show_msg-label').css('display', ($(this).get('value')>0?'block':'none'));
});
scriptJquery('#userconnection_message-6').on('click', function(){
    scriptJquery('#show_msg-wrapper').css('display', ($(this).get('value')>0?'none':'block'));
    scriptJquery('#show_msg-label').css('display', ($(this).get('value')>0?'none':'block'));
});  

scriptJquery(document).ready(function () { 
var e4 = scriptJquery('#userconnection_message-5');
scriptJquery('#show_msg-wrapper').css('display', (e4.is(':checked') ?'block':'none'));
scriptJquery('#show_msg-label').css('display', (e4.is(':checked') ?'block':'none'));
var e5 = scriptJquery('#userconnection_message-6');
scriptJquery('#show_msg-wrapper').css('display', (e5.is(':checked')?'none':'block'));
scriptJquery('#show_msg-label').css('display', (e5.is(':checked')?'none':'block'));
});
</script>