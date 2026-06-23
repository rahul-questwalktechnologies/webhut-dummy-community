<?php
    $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
    $sponsored_color = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.video.sponsoredcolor', '#FC0505');
?>
<script type="text/javascript">
   window.addEventListener('DOMContentLoaded', function(){
    scriptJquery('#myRainbow2').minicolors({
     format:'hex',
     defaultValue:'<?php echo $sponsored_color ?>',
     change: function(color) {
        scriptJquery('#sitevideo_video_sponsoredcolor').val(this.value);
      }
    });
});
</script>

<?php
echo '
	<div id="sponsored_color-wrapper aaaaaaaa" class="form-wrapper">
		<div id="sponsored_color-label" class="form-label">
			<label for="sponsored_color" class="optional">
				' . $this->translate('Sponsored Label Color') . '
			</label>
		</div>
		<div id="sponsored_color-element" class="form-element">
			<p class="description">' . $this->translate('Select the color of the "SPONSORED" labels. (Click on the rainbow below to choose your color.)') . '</p>
			<input name="sitevideo_video_sponsoredcolor" id="sitevideo_video_sponsoredcolor" value="' . $sponsored_color . '" type="text">
			<input name="myRainbow2" id="myRainbow2"   link="true" type="image">
		</div>
	</div>
'
?>
