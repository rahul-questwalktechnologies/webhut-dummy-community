<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbowFeatured.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php $featured_color = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.featuredcolor', '#000000'); ?>

<script type="text/javascript">
   window.addEventListener('DOMContentLoaded', function(){
    scriptJquery('#featured_color').minicolors({
     format:'hex',
     defaultValue:'<?php echo $featured_color ?>',
     change: function(color) {
        scriptJquery('#featured_color').val(this.value);
        scriptJquery('#featured_color').css('backgroundColor', this.value);
        // theme_color_s.okButton.click();
      }
    });
});
</script>


<div id="featured_color-wrapper" class="form-wrapper">
    <div id="featured_color-label" class="form-label">
        <label for="featured_color" class="optional">
            <?php echo $this->translate('Sponsored Label Color') ?>
        </label>
    </div>
    <div id="featured_color-element" class="form-element">
        <p class="description"><?php echo $this->translate('Select the color of the "SPONSORED" labels. (Click on the rainbow below to choose your color.)'); ?></p>
        <input name="featured_color" id="featured_color" style="background-color:<?php echo $featured_color ?>" value='<?php echo $featured_color ?>' type="text">
    </div>
</div>

