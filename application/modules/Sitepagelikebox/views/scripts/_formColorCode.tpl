<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagelikebox
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formColorCode.tpl 2011-10-10 9:40:21Z SocialEngineAddOns $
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
        change: function(color) {
          scriptJquery('#sitepage_sponsored_color').val(this.value);
        }
      });
  });
</script>

<?php
echo '
	<div class="splb-admin-colorpicker-wrapper">
		<div class="splb-admin-colorpicker-label">
				' . $this->translate('Color Code:') . '
		</div>
		<div class="splb-admin-colorpicker-element">
			<input name="sitepage_sponsored_color" id="sitepage_sponsored_color" value="#FC0505" type="text">
			<input name="myRainbow2" id="myRainbow2" link="true" type="image">
		</div>
	</div>
'
?>
