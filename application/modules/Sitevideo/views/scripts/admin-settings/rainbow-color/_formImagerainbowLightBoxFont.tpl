<?php
    $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<script type="text/javascript">
   window.addEventListener('DOMContentLoaded', function(){
    scriptJquery('#myDemo2').minicolors({
     format:'hex',
     defaultValue:'<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.lightbox.fontcolor', '#FFFFFF') ?>',
     change: function(color) {
        scriptJquery('#sitevideo_lightbox_fontcolor').val(this.value);
      }
    });
});
</script>

<?php
echo '
	<div id="sitevideo_lightbox_fontcolor-wrapper" class="form-wrapper">
		<div id="sitevideo_lightbox_fontcolor-label" class="form-label">
			<label for="sitevideo_lightbox_fontcolor" class="optional">
				' . $this->translate('Font Color of Statistics') . '
			</label>
		</div>
		<div id="sitevideo_lightbox_fontcolor-element" class="form-element">
			<p class="description">' . $this->translate('Select a color for the statistics (Likes, Views and Comments) to be shown in the Video Lightbox viewer. (Click on the rainbow below to choose your color.)') . '</p>
			<input name="sitevideo_lightbox_fontcolor" id="sitevideo_lightbox_fontcolor" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.lightbox.fontcolor', '#FFFFFF') . ' type="text">
			<input name="myRainbow2" id="myRainbow2" src="'. $this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/rainbow.png" link="true" type="image">
		</div>
	</div>
'
?>
