<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepwa
 * @copyright  Copyright 2018-2019 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbowThemeColor.tpl 2018-11-20 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() { 
    
    scriptJquery('#'+'myRainbow4').minicolors({
      format: 'hex',
      defaultValue: document.getElementById('theme_color').value,
      change: function(color) {
        scriptJquery('#'+'theme_color').val(color);
      }
    });
      
  }); 
</script>

<?php
echo '
  <div id="theme_color-wrapper" class="form-wrapper">
    <div id="theme_color-label" class="form-label">
      <label for="theme_color" class="optional">
        ' . $this->translate('Theme Color') . '
      </label>
    </div>
    <div id="theme_color-element" class="form-element">
      <p class="description">' . $this->translate('Set the default theme color for the application... (Click on the rainbow below to choose your color.') . '</p>
      <input name="theme_color" id="theme_color" value=' . $this->theme_color . ' type="text">
      <input name="myRainbow4" id="myRainbow4" link="true">
    </div>
  </div>
'
?>
