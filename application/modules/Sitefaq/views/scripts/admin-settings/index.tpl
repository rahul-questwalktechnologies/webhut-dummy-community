<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitefaq
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2012-18-05 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2><?php echo $this->translate('FAQs, Knowledgebase, Tutorials & Help Center Plugin')?></h2>

<?php if( engine_count($this->navigation) ):?>
	<div class='seaocore_admin_tabs tabs clr'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
	</div>
<?php endif; ?>

<div class='clear seaocore_settings_form'>
  <div class='settings' style="margin-top:15px;">
    <?php echo $this->form->render($this) ?>
  </div>
</div>

<script type="text/javascript">
	if(scriptJquery('#sitefaq_multilanguage-1').length) {
		scriptJquery('#sitefaq_multilanguage-1').on('click', function(){
			scriptJquery('#sitefaq_languages-wrapper').css('display', (document.getElementById(this).value == '1'?'block':'none'));
		});
		scriptJquery('#sitefaq_multilanguage-0').on('click', function(){
			scriptJquery('#sitefaq_languages-wrapper').css('display', (document.getElementById(this).value == '0'?'none':'block'));
		});
		window.addEventListener('DOMContentLoaded', function() {
			scriptJquery('#sitefaq_languages-wrapper').css('display', (scriptJquery('#sitefaq_multilanguage-1').is(':checked') ?'block':'none'));
		});
	}
</script>