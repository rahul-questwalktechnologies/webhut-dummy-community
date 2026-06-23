<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formimagerainbowHeader.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>

<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() { 

    scriptJquery('#'+'myRainbow1').minicolors({
      format: 'hex',
      defaultValue: document.getElementById('sitepage_header_color').value,
      change: function(color) {
        scriptJquery('#'+'sitepage_header_color').val(this.value);
      }
    });
      
  });	
</script>

<?php

echo '
<div id="sitepage_header_color-wrapper" class="form-wrapper">
	<div id="sitepage_header_color-label" class="form-label">
		<label for="sitepage_header_color" class="optional">
			' . $this->translate('Email Template Header Background Color') . '
		</label>
	</div>
	<div id="sitepage_header_color-element" class="form-element">
		<p class="description">' . $this->translate('Select the color of the header background of email template. (Click on the rainbow below to choose your color.)') . '</p>
		<input name="sitepage_header_color" id="sitepage_header_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.header.color', '#79b4d4') . ' type="text">
		<input name="myRainbow1" id="myRainbow1" link="true">
	</div>
</div>
'
?>
