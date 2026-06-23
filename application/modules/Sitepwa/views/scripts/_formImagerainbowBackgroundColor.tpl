<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepwa
 * @copyright  Copyright 2018-2019 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbowBackgroundColor.tpl 2018-11-20 00:00:00Z SocialEngineAddOns $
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
      defaultValue: document.getElementById('background_color').value,
      change: function(color) {
        scriptJquery('#'+'background_color').val(color);
      }
    });
      
  }); 
</script>

<?php
echo '
  <div id="background_color-wrapper" class="form-wrapper">
    <div id="background_color-label" class="form-label">
      <label for="background_color" class="optional">
        ' . $this->translate('Background Color') . '
      </label>
    </div>
    <div id="background_color-element" class="form-element">
      <p class="description">' . $this->translate('Set the background color of screen that will be displayed between launching the application and loading its contents. (Click on the rainbow below to choose your color.)') . '</p>
      <input name="background_color" id="background_color" value=' . $this->background_color . ' type="text">
      <input name="myRainbow3" id="myRainbow3" link="true">
    </div>
  </div>
'
?>
