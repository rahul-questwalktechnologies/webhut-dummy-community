<?php
/**
* SocialEngine
*
* @category   Application_Extensions
* @package    Birthday
* @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
* @license    http://www.socialengineaddons.com/license/
* @version    $Id: _formImagerainbow2.tpl 6590 2010-17-11 9:40:21Z SocialEngineAddOns $
* @author     SocialEngineAddOns
*/
?>
<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<script type="text/javascript">
	window.addEventListener('DOMContentLoaded', function() { 
	scriptJquery('#myRainbow2').minicolors({
    format:'hex',
    defaultValue: '<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('birthdayemail.title.color')?>',
    change: function(color) {
    scriptJquery('#birthdayemail_title_color').val(this.value);
       }
     });
   });
</script>

<?php
echo '
	<div id="birthdayemail_title_color-wrapper" class="form-wrapper">
		<div id="birthdayemail_title_color-label" class="form-label">
			<label for="birthdayemail_title_color" class="optional">
				'. $this->translate('Email Template Header Title Text Color').'
			</label>
		</div>
		<div id="birthdayemail_title_color-element" class="form-element">
			<p class="description">'.$this->translate('Select the color of the header title text of email template. (Click on the rainbow below to choose your color.)').'</p>
			<input name="birthdayemail_title_color" id="birthdayemail_title_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('birthdayemail.title.color', '#ffffff') . ' type="text">
			<input name="myRainbow2" id="myRainbow2">
		</div>
	</div>
'
?>
