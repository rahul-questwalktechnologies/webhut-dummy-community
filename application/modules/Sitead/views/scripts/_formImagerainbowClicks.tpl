<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitead
 * @copyright  Copyright 2009-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formimagerainbowClicks.tpl  2011-02-16 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
	$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>

<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() {

    scriptJquery('#'+'myRainbow2').minicolors({
      format: 'hex',
      id: 'myDemo2',
      defaultValue: document.getElementById('sitead_graphclick_color').value,
      change: function(color) {
        scriptJquery('#'+'sitead_graphclick_color').val(color);
      }
    });
      
  }); 
</script>

<?php
echo '
	<div id="sitead_graphclick_color-wrapper" class="form-wrapper">
		<div id="sitead_graphclick_color-label" class="form-label">
			<label for="sitead_graphclick_color" class="optional">
				'. $this->translate('Clicks Line Color').'
			</label>
		</div>
		<div id="sitead_graphclick_color-element" class="form-element">
			<p class="description">'.$this->translate('Select the color of the lines which are used to represent Clicks in the graphs. (Click on the rainbow below to choose your color.)').'</p>
			<input name="sitead_graphclick_color" id="sitead_graphclick_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitead.graphclick.color', '#458B00') . ' type="text">
			<input name="myRainbow2" id="myRainbow2" link="true">
		</div>
	</div>
'
?>