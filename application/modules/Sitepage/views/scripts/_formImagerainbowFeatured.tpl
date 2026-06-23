<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formimagerainbowFeatured.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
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
      defaultValue: document.getElementById('sitepage_featured_color').value,
      change: function(color) {
        scriptJquery('#'+'sitepage_featured_color').val(this.value);
      }
    });

    showfeatured("<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.feature.image', 1) ?>")
      
  }); 
</script>

<?php
echo '
	<div id="sitepage_featured_color-wrapper" class="form-wrapper">
		<div id="sitepage_featured_color-label" class="form-label">
			<label for="sitepage_featured_color" class="optional">
				' . $this->translate('Featured Label Color') . '
			</label>
		</div>
		<div id="sitepage_featured_color-element" class="form-element">
			<p class="description">' . $this->translate('Select the color of the "FEATURED" labels. (Click on the rainbow below to choose your color.)') . '</p>
			<input name="sitepage_featured_color" id="sitepage_featured_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.featured.color', '#0CF523') . ' type="text">
			<input name="myRainbow1" id="myRainbow1" link="true">
		</div>
	</div>
'
?>

<script type="text/javascript">
  function showfeatured(option) {
    if(option == 1) {
      document.getElementById('sitepage_featured_color-wrapper').style.display = 'block';
    }
    else {
      document.getElementById('sitepage_featured_color-wrapper').style.display = 'none';
    }
  }
</script>
