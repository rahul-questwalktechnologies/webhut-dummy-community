<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbowLikes.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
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
      defaultValue:'<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.graphlike.color', '#CD6839') ?>',
      change: function() {
        scriptJquery('#sitestore_graphlike_color').val(this.value);
      }
    });
  }); 
</script>

<?php
echo '
 	<div id="sitestore_graphlike_color-wrapper" class="form-wrapper">
 		<div id="sitestore_graphlike_color-label" class="form-label">
 			<label for="sitestore_graphlike_color" class="optional">
 				' . $this->translate('Likes Line Color') . '
 			</label>
 		</div>
 		<div id="sitestore_graphlike_color-element" class="form-element">
 			<p class="description">' . $this->translate('Select the color of the line which is used to represent Likes in the graph. (Click on the rainbow below to choose your color.)') . '</p>
 			<input name="sitestore_graphlike_color" id="sitestore_graphlike_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.graphlike.color', '#CD6839') . ' type="text">
 			<input name="myRainbow2" id="myRainbow2" link="true" type="image">
 		</div>
 	</div>
 '
?>
