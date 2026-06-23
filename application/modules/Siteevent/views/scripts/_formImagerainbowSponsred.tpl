<?php 
 /**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoretheme
 * @copyright  Copyright 2019-2020 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formColor.tpl 2019-07-09 15:11:20Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>

<?php $sponsored_color = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.sponsoredcolor', '#000000'); ?>

<script type="text/javascript">
   window.addEventListener('DOMContentLoaded', function(){
    scriptJquery('#sponsored_color').minicolors({
     format:'hex',
     defaultValue:'<?php echo $sponsored_color ?>',
     change: function(color) {
        scriptJquery('#sponsored_color').val(this.value);
        scriptJquery('#sponsored_color').css('backgroundColor', this.value);
        // theme_color_s.okButton.click();
      }
    });
});
</script>


<div id="sponsored_color-wrapper" class="form-wrapper">
    <div id="sponsored_color-label" class="form-label">
        <label for="sponsored_color" class="optional">
            <?php echo $this->translate('Sponsored Label Color') ?>
        </label>
    </div>
    <div id="sponsored_color-element" class="form-element">
        <p class="description"><?php echo $this->translate('Select the color of the "SPONSORED" labels. (Click on the rainbow below to choose your color.)'); ?></p>
        <input name="sponsored_color" id="sponsored_color" style="background-color:<?php echo $sponsored_color ?>" value='<?php echo $sponsored_color ?>' type="text">
    </div>
</div>

