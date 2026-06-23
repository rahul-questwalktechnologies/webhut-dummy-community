<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepwa
 * @copyright  Copyright 2018-2019 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formColor.tpl 2018-11-20 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>

<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function () {
      scriptJquery('#<?php echo $this->name ?>').minicolors({
        format:'hex',
        defaultValue: "<?php echo $this->value ?>",
        change: function(color) {
          scriptJquery('#<?php echo $this->name ?>').val(this.value);
          scriptJquery('#<?php echo $this->name ?>').css('backgroundColor', this.value);
          theme_color_s.okButton.click();
        }
      });
  });
</script>


<div id="<?php echo $this->name ?>-wrapper" class="form-wrapper <?php echo $this->class ?>" style="width: 24%; display: inline-block; box-sizing: border-box;">
	<div id="<?php echo $this->name ?>-label" class="form-label" style="float: none;">
		<label for="<?php echo $this->name ?>" class="optional">
			<?php echo $this->label ?>
		</label>
	</div>
	<div id="<?php echo $this->name ?>-element" class="form-element">
		<p class="description"></p>
		<input name="<?php echo $this->name ?>" id="<?php echo $this->name ?>" style="background-color:<?php echo $this->value ?>" value='<?php echo $this->value ?>' type="text">
	</div>
</div>

