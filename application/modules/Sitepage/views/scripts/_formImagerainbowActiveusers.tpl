<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formimagerainbowActiveuserstpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>

<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() { 

    scriptJquery('#'+'myRainbow3').minicolors({
      format: 'hex',
      defaultValue: document.getElementById('sitepage_graphuser_color').value,
      change: function(color) {
        scriptJquery('#'+'sitepage_graphuser_color').val(this.value);
      }
    });
      
  }); 
</script>

<?php
echo '
	<div id="sitepage_graphuser_color-wrapper" class="form-wrapper">
		<div id="sitepage_graphuser_color-label" class="form-label">
			<label for="sitepage_graphuser_color" class="optional">
				' . $this->translate('Active Users line Color') . '
			</label>
		</div>
		<div id="sitepage_graphuser_color-element" class="form-element">
			<p class="description">' . $this->translate('Select the color of the line which is used to represent Active Users in the graph.(Click on the rainbow below to choose your color.)') . '</p>
			<input name="sitepage_graphuser_color" id="sitepage_graphuser_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.graphuser.color', '#458B00') . ' type="text">
			<input name="myRainbow3" id="myRainbow3" link="true">
		</div>
	</div>
'
?>
