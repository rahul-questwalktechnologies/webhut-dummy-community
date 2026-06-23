<?php
    $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<script type="text/javascript">
   window.addEventListener('DOMContentLoaded', function(){
    scriptJquery('#linkColor').minicolors({
      format:'hex',
      defaultValue:'#4E81A1',
      change: function(color) {
        scriptJquery('#link_color').val(this.value);
        previewBadge(1);
      }
    });
});
</script>


<?php

echo '
   <div id="link_color-wrapper" class="form-wrapper">
      <div id="link_color-label" class="form-label">
         <label for="link_color" class="optional">
            ' . $this->translate('Badge Link Hover Color') . '
         </label>
      </div>
      <div id="link_color-element" class="form-element">
         <p class="description">' . $this->translate('Select a color for the link on-hover in the badge. (Click on the rainbow below to choose your color.)') . '</p>
         <input name="link_color" id="link_color" value= #4E81A1 type="text" style="width:80px;">
         <input name="linkColor" id="linkColor" link="true" >
      </div>
   </div>
'
?>
