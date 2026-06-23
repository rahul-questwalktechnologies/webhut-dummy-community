<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formimagerainbowcomments.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>

<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() { 

    scriptJquery('#'+'myRainbow5').minicolors({
      format: 'hex',
      defaultValue: document.getElementById('sitepage_graphcomment_color').value,
      change: function(color) {
        scriptJquery('#'+'sitepage_graphcomment_color').val(this.value);
      }
    });
      
  }); 
</script>

<?php
echo '
 	<div id="sitepage_graphcomment_color-wrapper" class="form-wrapper">
 		<div id="sitepage_graphcomment_color-label" class="form-label">
 			<label for="sitepage_graphcomment_color" class="optional">
 				' . $this->translate('Comments Line Color') . '
 			</label>
 		</div>
 		<div id="sitepage_graphcomment_color-element" class="form-element">
 			<p class="description">' . $this->translate('Select the color of the line which is used to represent Comments in the graph. (Click on the rainbow below to choose your color.)') . '</p>
 			<input name="sitepage_graphcomment_color" id="sitepage_graphcomment_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.graphcomment.color', '#9F5F9F') . ' type="text">
 			<input name="myRainbow5" id="myRainbow5" link="true">
 		</div>
 	</div>
 '
?>
