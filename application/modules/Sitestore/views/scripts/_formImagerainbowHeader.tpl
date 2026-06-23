<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formimagerainbowHeader.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?> 

<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() { 
    scriptJquery('#myRainbow1').minicolors({
      format:'hex',
      defaultValue:'rgb(58, 142, 246)',
      change: function() {
        scriptJquery('#sitestore_header_color').val(this.value);
      }
    });
  }); 
</script>

<?php

echo '
<div id="sitestore_header_color-wrapper" class="form-wrapper">
	<div id="sitestore_header_color-label" class="form-label">
		<label for="sitestore_header_color" class="optional">
			' . $this->translate('Email Template Header Background Color') . '
		</label>
	</div>
	<div id="sitestore_header_color-element" class="form-element">
		<p class="description">' . $this->translate('Select the color of the header background of email template. (Click on the rainbow below to choose your color.)') . '</p>
		<input name="sitestore_header_color" id="sitestore_header_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.header.color', '#79b4d4') . ' type="text">
		<input name="myRainbow1" id="myRainbow1" link="true" type="image">
	</div>
</div>
'
?>
