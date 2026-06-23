<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbowSponsred.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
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
      defaultValue:'<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.sponsored.color', '#FC0505') ?>',
      change: function() {
        scriptJquery('#sitestore_sponsored_color').val(this.value);
      }
    });
    
    showsponsored("<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.sponsored.image', 1) ?>")
  });
</script>

<?php
echo '
<div id="sitestore_sponsored_color-wrapper" class="form-wrapper">
<div id="sitestore_sponsored_color-label" class="form-label">
<label for="sitestore_sponsored_color" class="optional">
' . $this->translate('Sponsored Label Color') . '
</label>
</div>
<div id="sitestore_sponsored_color-element" class="form-element">
<p class="description">' . $this->translate('Select the color of the "SPONSORED" labels. (Click on the rainbow below to choose your color.)') . '</p>
<input name="sitestore_sponsored_color" id="sitestore_sponsored_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.sponsored.color', '#FC0505') . ' type="text">
<input name="myRainbow2" id="myRainbow2" link="true" type="image">
</div>
</div>
'
?>

<script type="text/javascript">
  function showsponsored(option) {
    if(option == 1) {
      scriptJquery('#sitestore_sponsored_color-wrapper').css( 'display', 'block' );                                             
    }
    else {
      scriptJquery('#sitestore_sponsored_color-wrapper').css( 'display', 'none' );                                             
    }
  }
</script>
