<?php
    $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<script type="text/javascript">
   window.addEventListener('DOMContentLoaded', function(){
    scriptJquery('#backgroundColor').minicolors({
     format:'hex',
     defaultValue:'<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.sponsoredcolor', '#FC0505') ?>',
     change: function(color) {
        scriptJquery('#background_color').val(this.value);
        previewBadge(1);
      }
    });
});
</script>


<?php

echo '
   <div id="background_color-wrapper" class="form-wrapper">
      <div id="background_color-label" class="form-label">
         <label for="background_color" class="optional">
            ' . $this->translate('Badge Background Color') . '
         </label>
      </div>
      <div id="background_color-element" class="form-element">
         <p class="description">' . $this->translate('Select a color for the background in the badge. (Click on the rainbow below to choose your color.)') . '</p>
         <input name="background_color" id="background_color" value= #FFFFFF type="text" style="width:80px;">
         <input name="backgroundColor" id="backgroundColor"   link="true" >
      </div>
   </div>
'
?>
