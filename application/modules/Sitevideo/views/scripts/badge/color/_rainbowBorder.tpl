<?php
    $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<script type="text/javascript">
   window.addEventListener('DOMContentLoaded', function(){
    scriptJquery('#borderColor').minicolors({
      format:'hex',
      defaultValue:'<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.sponsoredcolor', '#FC0505') ?>',
      change: function(color) {
        scriptJquery('#border_color').val(this.value);
        previewBadge(1);
      }
    });
});
</script>

<?php

echo '
   <div id="border_color-wrapper" class="form-wrapper">
      <div id="border_color-label" class="form-label">
         <label for="border_color" class="optional">
            ' . $this->translate('Badge Border Color') . '
         </label>
      </div>
      <div id="border_color-element" class="form-element">
         <p class="description">' . $this->translate('Select a color for the border of the badge. (Click on the rainbow below to choose your color.)') . '</p>
         <input name="border_color" id="border_color" value= #000000 type="text" style="width:80px;">
         <input name="borderColor" id="borderColor"   link="true" >
      </div>
   </div>
'
?>
