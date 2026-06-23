<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbowTitle.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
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
      defaultValue: document.getElementById('sitepage_title_color').value,
      change: function(color) {
        scriptJquery('#'+'sitepage_title_color').val(this.value);
      }
    });
      
  }); 
</script>



<?php

echo '
 	<div id="sitepage_title_color-wrapper" class="form-wrapper">
 		<div id="sitepage_title_color-label" class="form-label">
 			<label for="sitepage_title_color" class="optional">
 				' . $this->translate('Email Template Header Title Text Color') . '
 			</label>
 		</div>
 		<div id="sitepage_title_color-element" class="form-element">
 			<p class="description">' . $this->translate('Select the color of the header title text of email template. (Click on the rainbow below to choose your color.)') . '</p>
 			<input name="sitepage_title_color" id="sitepage_title_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.title.color', '#ffffff') . ' type="text">
 			<input name="myRainbow2" id="myRainbow2" link="true">
 		</div>
 	</div>
 '
?>
