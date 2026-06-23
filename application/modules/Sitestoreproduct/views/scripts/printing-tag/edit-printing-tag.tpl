<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit-printing-tag.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<div id="store_back_to_tax" class="paginator_previous">
  <a href="javascript:void(0);" onclick="manage_store_dashboard(62, 'manage', 'product');" class="buttonlink icon_previous mbot10 mright5"><?php echo $this->translate('Back to Manage Products Page'); ?></a>
  <a href="javascript:void(0);" onclick="manage_store_dashboard(62, 'manage', 'printing-tag');" class="buttonlink icon_previous mbot10 mright5"><?php echo $this->translate('Back to Manage Printing Tags Page'); ?></a>
  
</div>

<?php
$fontSettingsArray = !empty($this->printingTagItem->font_settings) ? Zend_Json::decode($this->printingTagItem->font_settings) : array();
// WORK TO SHOW THE POSITION OF DETAILS IN CONFIGURATION PANEL USING COORDINATES
$coordinateString = $this->printingTagItem->coordinates;
$coordinates = @explode("|", $coordinateString);

$titleCoodinatesArray = $coordinates[0];
if ($titleCoodinatesArray != null) {
  $title_Array = @explode(",", $titleCoodinatesArray);
  $title_top = $title_Array[0];
  $title_left = $title_Array[1];
}

$categoryCoodinatesArray = $coordinates[1];
if ($categoryCoodinatesArray != null) {
  $category_Array = @explode(",", $categoryCoodinatesArray);
  $category_top = $category_Array[0];
  $category_left = $category_Array[1];
}

$priceCoodinatesArray = $coordinates[2];
if ($priceCoodinatesArray != null) {
  $price_Array = @explode(",", $priceCoodinatesArray);
  $price_top = $price_Array[0];
  $price_left = $price_Array[1];
}

$sizeCoodinatesArray = $coordinates[3];
if ($sizeCoodinatesArray != null) {
  $size_Array = @explode(",", $sizeCoodinatesArray);
  $size_top = $size_Array[0];
  $size_left = $size_Array[1];
}

$qrCoodinatesArray = $coordinates[4];
if ($qrCoodinatesArray != null) {
  $qr_Array = @explode(",", $qrCoodinatesArray);
  $qr_top = $qr_Array[0];
  $qr_left = $qr_Array[1];
}
?>

<script type="text/javascript">
  
  function editStyle(element_type){
    var url = en4.core.baseUrl + 'sitestoreproduct/printing-tag/font-family/element_type/'+ element_type;    
    Smoothbox.open(url);
  }
  
  en4.core.runonce.add(function() {
    
    scriptJquery('#title_container').css('color', '<?php echo $fontSettingsArray['title']['color']; ?>');
    scriptJquery('#title_container').css('fontSize', '<?php echo $fontSettingsArray['title']['size']; ?>');
    scriptJquery('#title_container').css('fontFamily', '<?php echo $fontSettingsArray['title']['family']; ?>');
    scriptJquery('#title_container').css('top', '<?php echo $title_top; ?>');
    scriptJquery('#title_container').css('left', '<?php echo $title_left; ?>');
    
    scriptJquery('#category_container').css('color', '<?php echo $fontSettingsArray['category']['color']; ?>');
    scriptJquery('#category_container').css('fontSize', '<?php echo $fontSettingsArray['category']['size']; ?>');
    scriptJquery('#category_container').css('fontFamily', '<?php echo $fontSettingsArray['category']['family']; ?>');
    scriptJquery('#category_container').css('top', '<?php echo $category_top; ?>');
    scriptJquery('#category_container').css('left', '<?php echo $category_left; ?>');
    
    scriptJquery('#price_container').css('color', '<?php echo $fontSettingsArray['price']['color']; ?>');
    scriptJquery('#price_container').css('fontSize', '<?php echo $fontSettingsArray['price']['size']; ?>');
    scriptJquery('#price_container').css('fontFamily', '<?php echo $fontSettingsArray['price']['family']; ?>');
    scriptJquery('#price_container').css('top', '<?php echo $price_top; ?>');
    scriptJquery('#price_container').css('left', '<?php echo $price_left; ?>');
    
    scriptJquery('#qr_container').css('height', '<?php echo $fontSettingsArray['qr']['size']; ?>');
    scriptJquery('#qr_container').css('top', '<?php echo $qr_top; ?>');
    scriptJquery('#qr_container').css('left', '<?php echo $qr_left; ?>');

    var title_new_position=null,category_new_position=null,size_new_position=null,price_new_position=null,qr_new_position=null;
    var title_position_top,title_position_left,category_position_top,category_position_left,size_position_top,size_position_left,price_position_top,price_position_left,qr_position_top,qr_position_left;
   
<?php if ($titleCoodinatesArray != 'null') : ?>
      title_position_top = '<?php echo $title_top; ?>';
      title_position_left = '<?php echo $title_left; ?>';
      title_new_position = title_position_top+","+title_position_left;
<?php endif; ?>
<?php if ($categoryCoodinatesArray != 'null') : ?>
      category_position_top = '<?php echo $category_top; ?>';
      category_position_left = '<?php echo $category_left; ?>';
      category_new_position = category_position_top+","+category_position_left;
<?php endif; ?>
<?php if ($sizeCoodinatesArray != 'null') : ?>
      size_position_top = '<?php echo $size_top; ?>';
      size_position_left = '<?php echo $size_left; ?>';
      size_new_position = size_position_top+","+size_position_left;
<?php endif; ?>
<?php if ($priceCoodinatesArray != 'null') : ?>
      price_position_top = '<?php echo $price_top; ?>';
      price_position_left = '<?php echo $price_left; ?>';
      price_new_position = price_position_top+","+price_position_left;
<?php endif; ?>
<?php if ($qrCoodinatesArray != 'null') : ?>
      qr_position_top = '<?php echo $qr_top; ?>';
      qr_position_left = '<?php echo $qr_left; ?>';
      qr_new_position = qr_position_top+","+qr_position_left;
<?php endif; ?>
    new Drag.Move(scriptJquery('#title_container'), {
      container: scriptJquery('#detail_container'),
      //          onEnter: function(element, droppable){},      
      //          onLeave: function(element, droppable){},      
      onDrop: function(element, droppable){
        title_position_top = scriptJquery('title_container').css('top');
        title_position_left = scriptJquery('#title_container').css('left');
        title_new_position = title_position_top+","+title_position_left;
      }
    });
    new Drag.Move(scriptJquery('#category_container'), {
      container: scriptJquery('#detail_container'),
      //          onEnter: function(element, droppable){},      
      //          onLeave: function(element, droppable){},      
      onDrop: function(element, droppable){
        category_position_top = scriptJquery('#category_container').css('top');
        category_position_left = scriptJquery('#category_container').css('left');
        category_new_position = category_position_top+","+category_position_left;
      }
    });
    
    new Drag.Move(scriptJquery('#price_container'), {
      container: scriptJquery('#detail_container'),
      //          onEnter: function(element, droppable){},      
      //          onLeave: function(element, droppable){},      
      onDrop: function(element, droppable){
        price_position_top = scriptJquery('#price_container').css('top');
        price_position_left = scriptJquery('#price_container').css('left');
        price_new_position = price_position_top+","+price_position_left;
      }
    });
    
    new Drag.Move(scriptJquery('#qr_container'), {
      container: scriptJquery('#detail_container'),
      //          onEnter: function(element, droppable){},      
      //          onLeave: function(element, droppable){},      
      onDrop: function(element, droppable){
        qr_position_top = scriptJquery('#qr_container').css('top');
        qr_position_left = scriptJquery('#qr_container').css('left');
        qr_new_position = qr_position_top+","+qr_position_left;
      }
    });
    
    checkDetail();
    scriptJquery('#create_printing_tag').on('submit', function(e) {
      
    
//    scriptJquery('#font_settings').value = fontSettings;
    
    
      e.stopPropagation();
      
      var font_settings = {
        title: { 
          family: scriptJquery('#title_container').css('fontFamily'),
          color: scriptJquery('#title_container').css('color'),
          size: scriptJquery('#title_container').css('fontSize')
        },

        category: { 
          family: scriptJquery('#category_container').css('fontFamily'),
          color: scriptJquery('#category_container').css('color'),
          size: scriptJquery('#category_container').css('fontSize')
        },
        price: { 
          family: scriptJquery('#price_container').css('fontFamily'),
          color: scriptJquery('#price_container').css('color'),
          size: scriptJquery('#price_container').css('fontSize')
        },

        qr: { 
          size: scriptJquery('#qr_container').css('height')
        }
      };

      font_settings = JSON.stringify(font_settings);
      
      scriptJquery('#spiner-image').html( '<center><img src="<?php echo $this->layout()->staticBaseUrl ); ?>application/modules/Sitestoreproduct/externals/images/spinner.gif" /></center>');
      en4.core.request.send(scriptJquery.ajax({
        url: en4.core.baseUrl + 'sitestoreproduct/printing-tag/savetag',
        method: 'POST',
        data: {
          format: 'json',
          font_settings: font_settings,
          tag_details: scriptJquery('#create_printing_tag').serialize(),
          coordinates: title_new_position+"|"+category_new_position+"|"+price_new_position+"|"+size_new_position+"|"+qr_new_position, 
          store_id: <?php echo $this->store_id; ?>,
          tag_id: <?php echo $this->tag_id; ?>
        },
        success: function(responseJSON) {
          scriptJquery('#spiner-image').html('');
          if (scriptJquery('#create_printing_tag').find('.form-errors'))
            scriptJquery('#create_printing_tag').find('.form-errors').remove();
          // IF THERE ARE NO ERROR FOUND THEN REDIRECT TO MANAGE SHIPPING METHODS PAGE.
          if (responseJSON.errorFlag === '0') {
            var globalWrapperElement = en4.seaocore.getDomElements('contentWrapper');
            // new Fx.Scroll(window).start(0, scriptJquery(globalWrapperElement).seaoGetCoordinates().top);
            manage_store_dashboard(62, "manage/notice/2", "printing-tag");
          } else {
            var addErrors = scriptJquery.crtEle('ul', {
              'class': 'form-errors',
            }).html(responseJSON.errorMsgStr);
            addErrors.insertBefore(scriptJquery('#create_printing_tag').find('.form-elements'));
            // new Fx.Scroll(window).start(0, scriptJquery('#create_printing_tag').find('.form-errors').seaoGetCoordinates().top);
          }
        }
      }));
    });
    showDependency();
    showRegions(<?php echo $this->store_id ?>, 0, null, 0, null);
  });
</script>
<?php echo $this->form->render($this); ?>

<script type="text/javascript">

  function checkDetail(){

    if(scriptJquery('#details-title').prop('checked')){
      scriptJquery('#title_container').css( 'display', 'block' );
    }
    else{
      scriptJquery('#title_container').css( 'display', 'none' );
    }
    
    if(scriptJquery('#details-category').prop('checked'))
      scriptJquery('#category_container').css( 'display', 'block' );
    else
      scriptJquery('#category_container').css( 'display', 'none' );
    if(scriptJquery('#details-price').prop('checked'))
      scriptJquery('#price_container').css( 'display', 'block' );
    else
      scriptJquery('#price_container').css( 'display', 'none' );
    if(scriptJquery('#details-qr').prop('checked'))
      scriptJquery('#qr_container').css( 'display', 'block' );
    else
      scriptJquery('#qr_container').css( 'display', 'none' );
  }
</script>
