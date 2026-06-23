<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteusercoverphoto
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formimagerainbowFontColor.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>

<script type="text/javascript">

	window.addEventListener('DOMContentLoaded', function() { 

    scriptJquery('#'+'siteusercover_font_color').css('backgroundColor', document.getElementById('hiddenfontcolor').value);

    scriptJquery('#'+'myRainbow3').minicolors({
      format: 'hex',
      defaultValue: document.getElementById('hiddenfontcolor').value,
      change: function(color) {
        scriptJquery('#'+'siteusercover_font_color').val(color);
        scriptJquery('#'+'siteusercover_font_color').css('backgroundColor', color); 
      }
    });
      
  }); 

</script>

<div id="siteusercover_font_color-wrapper" class="form-wrapper">
	<div id="siteusercover_font_color-label" class="form-label">
		<label for="siteusercover_font_color" class="optional">
			<?php //echo $this->translate("Edit Font Color");?>
		</label>
	</div>
	<div id="siteusercover_font_color-element" class="form-element">
		<p class="description"></p>
		<input name="siteusercover_font_color" id="siteusercover_font_color" type="text" value=""/>
		<input name="myRainbow3" id="myRainbow3" link="true">
	</div>
</div>

<style type="text/css">

	.form-wrapper{
		clear:both;
	}

	.form-label{
		display:none;
	}

	.moor-okButton{
		display:none;
	}

	.moor-cursor {
		background-image: url(./application/modules/Seaocore/externals/images/moor_cursor.gif);
		width: 12px;
		height: 12px;
	}

	.moor-arrows {
		background-image: url(./application/modules/Seaocore/externals/images/moor_arrows.gif);
		top: 9px;
		left: 270px;
		width: 41px;
		height: 9px;
	}

</style>