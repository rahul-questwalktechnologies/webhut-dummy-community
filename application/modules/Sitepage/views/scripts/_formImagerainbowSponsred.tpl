<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbowSponsred.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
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
      defaultValue: document.getElementById('sitepage_sponsored_color').value,
      change: function(color) {
        scriptJquery('#'+'sitepage_sponsored_color').val(this.value);
      }
    });

    showsponsored("<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.sponsored.image', 1) ?>")
      
  }); 
</script>

<?php
echo '
	<div id="sitepage_sponsored_color-wrapper" class="form-wrapper">
		<div id="sitepage_sponsored_color-label" class="form-label">
			<label for="sitepage_sponsored_color" class="optional">
				' . $this->translate('Sponsored Label Color') . '
			</label>
		</div>
		<div id="sitepage_sponsored_color-element" class="form-element">
			<p class="description">' . $this->translate('Select the color of the "SPONSORED" labels. (Click on the rainbow below to choose your color.)') . '</p>
			<input name="sitepage_sponsored_color" id="sitepage_sponsored_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.sponsored.color', '#FC0505') . ' type="text">
			<input name="myRainbow2" id="myRainbow2" link="true">
		</div>
	</div>
'
?>

<script type="text/javascript">
  function showsponsored(option) {
    if(option == 1) {
      document.getElementById('sitepage_sponsored_color-wrapper').style.display = 'block';
    }
    else {
      document.getElementById('sitepage_sponsored_color-wrapper').style.display = 'none';
    }
  }
</script>
