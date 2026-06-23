<?php
    $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<script type="text/javascript">
   window.addEventListener('DOMContentLoaded', function(){
    scriptJquery('#myRainbow1').minicolors({
     format:'hex',
     defaultValue:'<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.lightbox.bgcolor', '#0A0A0A') ?>',
     change: function(color) {
        scriptJquery('#sitevideo_lightbox_bgcolor').val(this.value);
      }
    });
});
</script>

<?php
echo '
	<div id="sitevideo_lightbox_bgcolor-wrapper" class="form-wrapper">
		<div id="sitevideo_lightbox_bgcolor-label" class="form-label">
			<label for="sitevideo_lightbox_bgcolor" class="optional">
				' . $this->translate('Videos Lightbox Background Color') . '
			</label>
		</div>
		<div id="sitevideo_lightbox_bgcolor-element" class="form-element">
			<p class="description">' . $this->translate('Select a color for the background of the lightbox displaying videos. (Click on the rainbow below to choose your color.)') . '</p>
			<input name="sitevideo_lightbox_bgcolor" id="sitevideo_lightbox_bgcolor" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.lightbox.bgcolor', '#0A0A0A') . ' type="text">
			<input name="myRainbow1" id="myRainbow1" link="true" type="image">
		</div>
	</div>
'
?>