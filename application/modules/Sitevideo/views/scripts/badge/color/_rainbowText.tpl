<?php
    $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<script type="text/javascript">
   window.addEventListener('DOMContentLoaded', function(){
    scriptJquery('#textColor').minicolors({
      format:'hex',
      defaultValue:'#5F93B4',
      change: function(color) {
        scriptJquery('#text_color').val(this.value);
        previewBadge(1);
      }
    });
});
</script>

<?php

echo '
   <div id="text_color-wrapper" class="form-wrapper">
      <div id="text_color-label" class="form-label">
         <label for="text_color" class="optional">
            ' . $this->translate('Badge Link Text Color') . '
         </label>
      </div>
      <div id="text_color-element" class="form-element">
         <p class="description">' . $this->translate('Select a color for the text in the badge. (Click on the rainbow below to choose your color.)') . '</p>
      <input name="text_color" id="text_color" value= #5F93B4 type="text" style="width:80px;">
         <input name="textColor" id="textColor"   link="true" >
      </div>
   </div>
'
?>
