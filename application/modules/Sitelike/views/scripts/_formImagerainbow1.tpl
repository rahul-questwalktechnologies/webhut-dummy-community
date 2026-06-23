<?php 
 /**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitelike
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbow1.tpl 6590 2010-11-04 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>

<script type="text/javascript">
	window.addEventListener('DOMContentLoaded', function() { 
		var r = scriptJquery('#myRainbow1').minicolors({
			format:'hex',
			defaultValue:'rgb(58, 142, 246)',
			change: function() {
				scriptJquery('#like_background_color').val(this.value);
			}
		});
	});	
</script>
	<div id="like_background_color-wrapper" class="form-wrapper">
		<div id="like_background_color-label" class="form-label">
			<label for="like_background_color" class="optional">
				<?php echo $this->translate('Like Button Background');?>
			</label>
		</div>
		<div id="like_background_color-element" class="form-element">
			<p class="description"><?php echo $this->translate('Select the background color of the Like button. (Click on the rainbow below to choose your color.)')?></p>
			<input name="like_background_color" id="like_background_color" value="<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('like.background.color', '#f1f2f1')?>" type="text">
			<input name="myRainbow1" id="myRainbow1" 
			 link="true" type="image">
		</div>
	</div>
