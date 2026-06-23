<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagelikebox
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formBorderColor.tpl 2011-10-10 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>

<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() { 

    scriptJquery('#'+'border_color_rainbow').css('backgroundColor', document.getElementById('border_color_rainbow').value);

    scriptJquery('#'+'border_color').minicolors({
      format: 'hex',
      defaultValue: document.getElementById('border_color_rainbow').value,
      change: function(color) {
        scriptJquery('#'+'border_color_rainbow').val(this.value);
        scriptJquery('#'+'border_color_rainbow').css('backgroundColor', this.value); 
      }
    });
      
  }); 
</script>

<div id="border_color-wrapper" class="form-wrapper">
	<label for="border_color" class="optional"><?php echo $this->translate('Border Color'); ?>
		<a href="javascript:void(0);" class="sitepagelikebox_show_tooltip_wrapper"> [?]
			<span class="sitepagelikebox_show_tooltip">
				<img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitepage/externals/images/tooltip_arrow.png"><?php echo $this->translate('Border color of the embeddable badge. Choose color code of your choice by clicking on the rainbow.'); ?>
			</span>
		</a>
	</label>
	<div id="border_color-element" class="form-element">
		<!-- <input type="text" value="" style="width:80px; max-width:80px;" onblur="setLikeBox()" /> -->
		<input name="border_color_rainbow" id="border_color_rainbow" type="text" />
		<input type="hidden" name="border_color" id="border_color" value=""  onblur="setLikeBox()" />
	</div>
</div>

