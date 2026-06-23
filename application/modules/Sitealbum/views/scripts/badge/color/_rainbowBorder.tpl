<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitealbum
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _rainbowBorder.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<script type="text/javascript">

  window.addEventListener('DOMContentLoaded', function(){
      scriptJquery('#borderColor').minicolors({
       format:'hex',
       defaultValue:'"#FFFFFF"',
       change: function(color) {
          scriptJquery('#border_color').val(this.value);
          previewBadge(1);
        }
      });
  });

</script>

<?php
echo '
	<div id="border_color-wrapper" class="form-wrapper">
		<div id="border_color-label" class="form-label">
			<label for="border_color" class="optional">
				'. $this->translate('Badge Border Color').'
			</label>
		</div>
		<div id="border_color-element" class="form-element">
			<p class="description">'.$this->translate('Select a color for the border of the badge. (Click on the rainbow below to choose your color.)').'</p>
			<input name="border_color" id="border_color" value= #000000 type="text" style="width:80px;">
			<input name="borderColor" id="borderColor" onclick="return false" src="' . $this->layout()->staticBaseUrl . 'application/modules/Sitealbum/externals/images/rainbow.png" link="true" type="image">
		</div>
	</div>
'
?>
