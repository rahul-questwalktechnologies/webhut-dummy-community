<?php 
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Feedback
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2010-07-08 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2><?php echo $this->translate('Feedback Plugin');?></h2>
<?php if( engine_count($this->navigation) ): ?>
	<div class='seaocore_admin_tabs'> <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?> </div>
<?php endif; ?>
<?php include APPLICATION_PATH . '/application/modules/Seaocore/views/scripts/_upgrade_messages.tpl'; ?>
<div class='clear seaocore_settings_form'>
  <div class='settings'> <?php echo $this->form->render($this) ?> </div>
</div>
<script type="text/javascript">
scriptJquery('input:radio[name=feedback_post][value=NO]').attr('checked', true).on('click', function(e){
	    scriptJquery(this).closest('.form-wrapper').nextAll(':([id^=feedback_option_post-element])').css('display', (scriptJquery(this).attr('value')>0?'none':'none'));
	});
	
	scriptJquery('#feedback_post-1').on('click', function(){
	    scriptJquery('#feedback_option_post-wrapper').css('display', (scriptJquery(this).attr('value') == '1'?'none':'block'));
	});
	scriptJquery('#feedback_post-0').on('click', function(){
	    scriptJquery('#feedback_option_post-wrapper').css('display', (scriptJquery(this).attr('value') == '0'?'block':'none'));
	});
	
	window.addEventListener('DOMContentLoaded', function(){
	 var e4 = scriptJquery('#feedback_post-1');
	 scriptJquery('#feedback_option_post-wrapper').css('display', (e4.is(':checked') ?'none':'block'));
	 var e5 = scriptJquery('#feedback_post-0');
	 scriptJquery('#feedback_option_post-wrapper').css('display', (e5.is(':checked')?'block':'none'));
	});

	scriptJquery('input:radio[name=feedback_show_browse][value=NO]').attr('checked', true).on('click', function(e){

		// scriptJquery('input:radio[name=show_card_label][value=No]').attr('checked', true).on('click', function(e){


	    scriptJquery(this).closest('.form-wrapper').nextAll(':([id^=feedback_default_visibility-element])').css('display', (scriptJquery(this).attr('value')>0?'none':'none'));
	});
	
	scriptJquery('#feedback_show_browse-1').on('click', function(){
	    scriptJquery('#feedback_default_visibility-wrapper').css('display', (scriptJquery(this).attr('value') == '1'?'block':'none'));
	});
	scriptJquery('#feedback_show_browse-0').on('click', function(){
	    scriptJquery('#feedback_default_visibility-wrapper').css('display', (scriptJquery(this).attr('value') == '0'?'none':'block'));
	});
	
	window.addEventListener('DOMContentLoaded', function(){
	 var e4 = scriptJquery('#feedback_show_browse-1');
	 scriptJquery('#feedback_default_visibility-wrapper').css('display', (e4.is(':checked') ?'block':'none'));
	 var e5 = scriptJquery('#feedback_show_browse-0');
	 scriptJquery('#feedback_default_visibility-wrapper').css('display', (e5.is(':checked')?'none':'block'));
	});

	scriptJquery('input:radio[name=feedback_show_browse][value=NO]').attr('checked', true).on('click', function(e){
	    scriptJquery(this).closest('.form-wrapper').nextAll(':([id^=feedback_public-element])').css('display', (scriptJquery(this).attr('value')>0?'none':'none'));
	});
	
	scriptJquery('#feedback_show_browse-1').on('click', function(){
	    scriptJquery('#feedback_public-wrapper').css('display', (scriptJquery(this).attr('value') == '1'?'block':'none'));
	});
	scriptJquery('#feedback_show_browse-0').on('click', function(){
	    scriptJquery('#feedback_public-wrapper').css('display', (scriptJquery(this).attr('value') == '0'?'none':'block'));
	});
	
	window.addEventListener('DOMContentLoaded', function(){
	 var e4 = scriptJquery('#feedback_show_browse-1');
	 scriptJquery('#feedback_public-wrapper').css('display', (e4.is(':checked') ?'block':'none'));
	 var e5 = scriptJquery('#feedback_show_browse-0');
	 scriptJquery('#feedback_public-wrapper').css('display', (e5.is(':checked')?'none':'block'));
	});
</script>