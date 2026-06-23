<div class="form-wrapper" id="dummy_sitestoreproduct_title-wrapper">
  <div class="form-label" id="dummy_sitestoreproduct_title-label">
    <label class="optional" for="dummy_sitestoreproduct_title"><?php echo $this->translate("Configuration Panel"); ?></label>
  </div>
  <div class="form-element" id="dummy_sitestoreproduct_title-element">
    <p class="description"><?php echo $this->translate("Drag and drop your selected Product Fields to generate a unique printing tag in the configuration panel below:"); ?></p>

    <div id="detail_container" style="width:100px; height: 100px; background: #DDD; position: relative; border:1px solid #000;">
      <div id="title_container" style="display:none; top:19px;left:30px; font-size: 18px; font-weight: bold; color: #666; font-family: Arial">
        <?php echo $this->translate("Product Title"); ?>
      </div>
      <div id="category_container" style="display:none; top:81px;left:30px; font-size: 12px; font-weight: bold; font-style: italic; color: #666; font-family: Arial">
        <?php echo $this->translate("Product Category"); ?>
      </div>
<!--      <div id="size_container" style="display:none; top:110px;left:30px; font-size: 12px; font-weight: bold; color: #666; font-family: Arial">
        <?php //echo $this->translate("Product Size"); ?>
      </div>-->
      <div id="price_container" style="display:none; top:105px;left:225px; font-size: 12px; font-weight: bold; color: #666; font-family: Arial">
        <?php echo $this->translate("Product Price"); ?>
      </div>
      <div id="qr_container" style="display:none; top:16px; left:215px; height: 72px;">
        <img style="height:100%" src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/qr.png"/> 
      </div>
    </div>
  </div>
</div>

<script type="text/javascript">
  en4.core.runonce.add(function() {
    previewSize();
  });

  function previewSize() {
    if(!scriptJquery('#width').val() || scriptJquery('#width').val() < 1){
      scriptJquery('#div_width_message').css( 'display', 'block' );
      scriptJquery('#div_width_message').addClass('seaocore_txt_red');
      scriptJquery('#detail_container').css('width', 37.795 + "px");
    }else if(scriptJquery('#width').val() && scriptJquery('#width').val() > 16){
      scriptJquery('#div_width_message').css( 'display', 'block' );
      scriptJquery('#div_width_message').addClass('seaocore_txt_red');
      scriptJquery('#detail_container').css('width', 16 * 37.795 + "px");
    }else {
      scriptJquery('#div_width_message').css( 'display', 'none' );
      scriptJquery('#div_width_message').removeClass('seaocore_txt_red');
      scriptJquery('#detail_container').css('width', scriptJquery('#width').val() * 37.795 + "px");
    }
    
    if(!scriptJquery('#height').val() || scriptJquery('#height').val() < 1){
      scriptJquery('#div_height_message').css( 'display', 'block' );
      scriptJquery('#div_height_message').addClass('seaocore_txt_red');
      scriptJquery('#detail_container').css('height', 37.795 + "px");
    }else if(scriptJquery('#height').val() && scriptJquery('#height').val() > 25){
      scriptJquery('#div_height_message').css( 'display', 'block' );
      scriptJquery('#div_height_message').addClass('seaocore_txt_red');
      scriptJquery('#detail_container').css('height', 25 * 37.795 + "px");
    }else {
      scriptJquery('#div_height_message').css( 'display', 'none' );
      scriptJquery('#div_height_message').removeClass('seaocore_txt_red');
      scriptJquery('#detail_container').css('height', scriptJquery('#height').val() * 37.795 + "px");
    }
      
//    if (scriptJquery('#width').value && IsNumeric(scriptJquery('#width').value))
//      scriptJquery('#detail_container').css( 'width', scriptJquery(' )                                            #width').value * 37.795 + "px";
//
//    if (scriptJquery('#height').value && IsNumeric(scriptJquery('#height').value))
//      scriptJquery('#detail_container').css( 'height', scriptJquery(' )                                            #height').value * 37.795 + "px";
//    scriptJquery('#qr_container').css( 'height', scriptJquery(' )#qr_container').css( 'width', scriptJquery(' )                                            #height').value*37.795*0.5+"px";
  }

  function IsNumeric(input)
  {
    return (input - 0) == input && ('' + input).replace(/^\s+|\s+$/g, "").length > 0;
  }
</script>
