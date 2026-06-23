<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formEditImage.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
<?php
    $this->headScript()
      ->appendFile($this->layout()->staticBaseUrl . 'externals/cropper/cropper.js');
    $this->headLink()
      ->appendStylesheet($this->layout()->staticBaseUrl . 'externals/cropper/cropper.css');
  ?>
<?php

$product_id = Zend_Controller_Front::getInstance()->getRequest()->getParam('product_id', null);
$sitestoreproduct = Engine_Api::_()->getItem('sitestoreproduct_product', $product_id);

?>

<?php if ($sitestoreproduct->photo_id !== null): ?>
  <div>
    <?php echo $this->itemPhoto($sitestoreproduct, 'thumb.profile', "", array('id' => 'lassoImg', 'class' => 'thumb_profile_edit')) ?>
  </div>
  <br />
  <div id="preview-thumbnail" class="preview-thumbnail">
    <?php echo $this->itemPhoto($sitestoreproduct, 'thumb.icon', "", array('id' => 'previewimage')) ?>
  </div>
  <div id="thumbnail-controller" class="thumbnail-controller">
    <?php if ($sitestoreproduct->getPhotoUrl())
      echo '<a href="javascript:void(0);" onclick="lassoStart();">' . $this->translate('Edit Thumbnail') . '</a>'; ?>
  </div>
  <script type="text/javascript">
    var orginalThumbSrc;
    var originalSize;
    var loader = scriptJquery.crtEle('img',{ src:en4.core.staticBaseUrl+'application/modules/Seaocore/externals/images/core/loading.gif'});
    var lassoCrop;
        
    var lassoSetCoords = function(coords)
    {
      scriptJquery('#coordinates').val(coords.x1 + ':' + coords.y1 + ':' + coords.width + ':' + coords.height);
    }
    
    var lassoStart = function()
    {
      if( !orginalThumbSrc ) orginalThumbSrc = scriptJquery('#previewimage').attr('src');
      originalSize = scriptJquery("#lassoImg").size();
      lassoCrop = scriptJquery('#lassoImg').cropper({
        preview : ".preview-thumbnail",
        done: lassoSetCoords
      });

      scriptJquery('#previewimage').attr('src' , scriptJquery('#lassoImg').attr('src'));
      scriptJquery('#thumbnail-controller').html( '<a href="javascript:void(0);" onclick="lassoEnd();"><?php echo $this->translate('Apply Changes'); ?></a> <?php echo $this->translate('or'); ?> <a href="javascript:void(0);" onclick="lassoCancel();"><?php echo $this->translate('cancel'); ?></a>');
      scriptJquery('#coordinates').val(10 + ':' + 10 + ':' + 58+ ':' + 58);
    }

    var lassoEnd = function() {
      scriptJquery('#thumbnail-controller').html( "<div><img class='loading_icon' src='"+en4.core.staticBaseUrl+"application/modules/Seaocore/externals/images/core/loading.gif'/><?php echo $this->string()->escapeJavascript($this->translate('Loading...')) ; ?></div>");
      lassoCrop.remove();
      scriptJquery('#EditPhoto').submit();
    }

    var lassoCancel = function() {
      scriptJquery('#preview-thumbnail').html( '<img id="previewimage" src="'+orginalThumbSrc+'"/>' );
      scriptJquery('#thumbnail-controller').html( '<a href="javascript:void(0) );" onclick="lassoStart();"><?php echo $this->translate('Edit Thumbnail'); ?></a>');
      scriptJquery('#coordinates').val("");
      lassoCrop.remove();
    }
        
    var uploadPhoto = function() {
      scriptJquery('#thumbnail-controller').html( "<div><img class='loading_icon' src='"+en4.core.staticBaseUrl+"application/modules/Seaocore/externals/images/core/loading.gif'/><?php echo $this->string()->escapeJavascript($this->translate('Loading...')) ?></div>" );
      scriptJquery('#EditPhoto').submit();
      scriptJquery('#Filedata-wrapper').html( "" );
    }
  </script>

  <style type="text/css">
    img.thumb_profile_edit {
      max-height: 500px !important;
      max-width: 300px !important;
    }
  </style>  
<?php endif; ?>
