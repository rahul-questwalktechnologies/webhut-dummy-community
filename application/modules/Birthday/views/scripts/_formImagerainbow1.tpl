<?php
/**
* SocialEngine
*
* @category   Application_Extensions
* @package    Birthday
* @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
* @license    http://www.socialengineaddons.com/license/
* @version    $Id: _formImagerainbow1.tpl 6590 2010-17-11 9:40:21Z SocialEngineAddOns $
* @author     SocialEngineAddOns
*/
?>
<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<script type="text/javascript">
	window.addEventListener('DOMContentLoaded', function() { 
	scriptJquery('#myRainbow1').minicolors({
    format:'hex',
    defaultValue: '<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('birthdayemail.color') ?>',
    change: function(color) {
    scriptJquery('#birthdayemail_color').val(this.value);
       }
     });
   });
</script>

<?php
echo '
	<div id="birthdayemail_color-wrapper" class="form-wrapper">
		<div id="birthdayemail_color-label" class="form-label">
			<label for="birthdayemail_color" class="optional">
				'.$this->translate('Email Template Header Background Color').'
			</label>
		</div>
		<div id="birthdayemail_color-element" class="form-element">
			<p class="description">'.$this->translate('Select the color of the header background of email template. (Click on the rainbow below to choose your color.)').'</p>
			<input name="birthdayemail_color" id="birthdayemail_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('birthdayemail.color', '#79b4d4') . ' type="text">
			<input name="myRainbow1" id="myRainbow1">
		</div>
	</div>
'
?>
