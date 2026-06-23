<?php 
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Suggestion
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbow1.tpl 2010-08-17 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php $baseUrl = $this->layout()->staticBaseUrl; ?>

<?php	
  $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?> 
<script type="text/javascript">
	window.addEventListener('DOMContentLoaded', function(){
    scriptJquery('#myRainbow1').minicolors({
    format:'hex',
    defaultValue: '<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sugg.bg.color')?>',
    change: function(color) {
    scriptJquery('#sugg_bg_color').val(this.value);
       }
     });
   });
</script>

<?php
echo '
	<div id="sugg_bg_color-wrapper" class="form-wrapper">
		<div id="sugg_bg_color-label" class="form-label">
			<label for="sugg_bg_color" class="optional">
				'.$this->translate('Customize the background of the introduction popup').'
			</label>
		</div>
		<div id="sugg_bg_color-element" class="form-element">
			<p class="description">'.$this->translate('Select the background color of the introduction popup. [Click on the rainbow icon below to choose your color.]').'</p>
			<input name="sugg_bg_color" id="sugg_bg_color" value="' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sugg.bg.color') . '" type="text">
			<input name="myRainbow1" id="myRainbow1" >
		</div>
	</div>
'
?>
