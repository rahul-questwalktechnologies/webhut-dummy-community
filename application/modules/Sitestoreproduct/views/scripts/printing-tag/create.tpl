<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<div id="store_back_to_tax" class="paginator_previous">
  <a href="javascript:void(0);" onclick="manage_store_dashboard(62, 'manage', 'product');" class="buttonlink icon_previous mbot10 mright5"><?php echo $this->translate('Back to Manage Products Page'); ?></a>
  <a href="javascript:void(0);" onclick="manage_store_dashboard(62, 'manage', 'printing-tag');" class="buttonlink icon_previous mbot10 mright5"><?php echo $this->translate('Back to Manage Printing Tags Page'); ?></a>
 
</div>

<script type="text/javascript">
//  function savePrintingTag() {
//    var fontSettings = [];
//    
//    fontSettings['title_size'] = scriptJquery('#title_container').style.fontSize;
//    fontSettings['title_color'] = scriptJquery('#title_container').style.color;
//    fontSettings['title_fontFamily'] = scriptJquery('#title_container').style.fontFamily;
//    
//    scriptJquery('#font_settings').value = fontSettings;
//    
////    scriptJquery('#create_printing_tag').submit();
//  }
  
  function editStyle(element_type){
    var url = en4.core.baseUrl + 'sitestoreproduct/printing-tag/font-family/element_type/'+ element_type;    
    Smoothbox.open(url);
  }
  en4.core.runonce.add(function() {
    var title_new_position="19px,30px",category_new_position="81px,30px",size_new_position="110px,30px",price_new_position="105px,225px",qr_new_position="16px,215px";
   
    new Drag.Move(scriptJquery('#title_container'), {
      container: scriptJquery('#detail_container'),
      //          onEnter: function(element, droppable){},      
      //          onLeave: function(element, droppable){},      
      onDrop: function(element, droppable){
        var title_position_top = scriptJquery('#title_container')[0].style.top; 
        var title_position_left = scriptJquery('#title_container')[0].style.left;
        title_new_position = title_position_top+","+title_position_left;
      }
    });
    
    new Drag.Move(scriptJquery('#category_container'), {
      container: scriptJquery('#detail_container'),
      //          onEnter: function(element, droppable){},      
      //          onLeave: function(element, droppable){},      
      onDrop: function(element, droppable){
        var category_position_top = scriptJquery('#category_container').style.top;
        var category_position_left = scriptJquery('#category_container').style.left;
        category_new_position = category_position_top+","+category_position_left;
       
      }
    });
    
    new Drag.Move(scriptJquery('#price_container'), {
      container: scriptJquery('#detail_container'),
      //          onEnter: function(element, droppable){},      
      //          onLeave: function(element, droppable){},      
      onDrop: function(element, droppable){
        var price_position_top = scriptJquery('#price_container').style.top;
        var price_position_left = scriptJquery('#price_container').style.left;
        price_new_position = price_position_top+","+price_position_left;
      }
    });
    
    new Drag.Move(scriptJquery('#qr_container'), {
      container: scriptJquery('#detail_container'),
      //          onEnter: function(element, droppable){},      
      //          onLeave: function(element, droppable){},      
      onDrop: function(element, droppable){
        var qr_position_top = scriptJquery('#qr_container').style.top;
        var qr_position_left = scriptJquery('#qr_container').style.left;
        qr_new_position = qr_position_top+","+qr_position_left;
        //        alert(qr_position.left);alert(qr_position.right);alert(qr_position.top);alert(qr_position.bottom);
      }
    });
    
    checkDetail();
    scriptJquery('#create_printing_tag').on('submit', function(e) {

    
    // scriptJquery('#font_settings').value = fontSettings;
 
      e.stopPropagation();

      var font_settings = {
        title: { 
          family: scriptJquery('#title_container')[0].style.fontFamily,
          color: scriptJquery('#title_container')[0].style.color,
          size: scriptJquery('#title_container')[0].style.fontSize
        },

        category: { 
          family: scriptJquery('#category_container')[0].style.fontFamily,
          color: scriptJquery('#category_container')[0].style.color,
          size: scriptJquery('#category_container')[0].style.fontSize
        },

        price: { 
          family: scriptJquery('#price_container')[0].style.fontFamily,
          color: scriptJquery('#price_container')[0].style.color,
          size: scriptJquery('#price_container')[0].style.fontSize
        },

        qr: { 
          size: scriptJquery('#qr_container')[0].style.height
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
          store_id: <?php echo $this->store_id; ?>          
        },
        success: function(responseJSON) {
          scriptJquery('#spiner-image').html('');
          if (scriptJquery('#create_printing_tag').find('.form-errors'))
            scriptJquery('#create_printing_tag').find('.form-errors').remove();
          // IF THERE ARE NO ERROR FOUND THEN REDIRECT TO MANAGE SHIPPING METHODS PAGE.
          if (responseJSON.errorFlag === '0') {
            var globalWrapperElement = en4.seaocore.getDomElements('contentWrapper');
            // new Fx.Scroll(window).start(0, scriptJquery(globalWrapperElement).seaoGetCoordinates().top);
            manage_store_dashboard(62, "manage/notice/1", "printing-tag");
          } else {
            var addErrors = scriptJquery.crtEle('ul', {
              'class': 'form-errors',
            }).html(responseJSON.errorMsgStr);
            addErrors.injectSeaoCustom(scriptJquery('#create_printing_tag').find('.form-elements'), 'before');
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
    if(scriptJquery('#details-title').attr('checked')){
      scriptJquery('#title_container').css( 'display', 'block' );
    }
    else{
      scriptJquery('#title_container').css( 'display', 'none' );
    }
    if(scriptJquery('#details-category').attr('checked'))
      scriptJquery('#category_container').css( 'display', 'block' );
    else
      scriptJquery('#category_container').css( 'display', 'none' );
    if(scriptJquery('#details-price').attr('checked'))
      scriptJquery('#price_container').css( 'display', 'block' );
    else
      scriptJquery('#price_container').css( 'display', 'none' );
    if(scriptJquery('#details-qr').attr('checked'))
      scriptJquery('#qr_container').css( 'display', 'block' );
    else
      scriptJquery('#qr_container').css( 'display', 'none' );
  }
</script>
