<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formEditImage.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$event_id = Zend_Controller_Front::getInstance()->getRequest()->getParam('event_id', null);
$siteevent = Engine_Api::_()->getItem('siteevent_event', $event_id);
?>
<?php
  $this->headScript()
    ->appendFile($this->layout()->staticBaseUrl . 'externals/cropper/cropper.js');
  $this->headLink()
    ->appendStylesheet($this->layout()->staticBaseUrl . 'externals/cropper/cropper.css');
?>
<?php if ($siteevent->photo_id !== null): ?>
    <div>
        <?php echo $this->itemPhoto($siteevent, 'thumb.profile', "", array('id' => 'lassoImg', 'class' => 'thumb_profile_edit')) ?>
    </div>
    <br />
    <div id="preview-thumbnail" class="preview-thumbnail">
        <?php echo $this->itemPhoto($siteevent, 'thumb.icon', "", array('id' => 'previewimage')) ?>
    </div>
    <div id="thumbnail-controller" class="thumbnail-controller">
        <?php
        if (!empty($siteevent->photo_id) && $siteevent->getPhotoUrl())
            echo '<a href="javascript:void(0);" onclick="lassoStart();">' . $this->translate('Edit Thumbnail') . '</a>';
        ?>
    </div>

  <script type="text/javascript">
    var loader = scriptJquery.crtEle('img',{ src: en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/core/loading.gif'});;
    var orginalThumbSrc;
    var originalSize;
    var lassoCrop;

    var lassoSetCoords = function(coords)
    {
      scriptJquery('#coordinates').val(coords.x1 + ':' + coords.y1 + ':' + coords.width + ':' + coords.height);
    }

    var myLasso;
    var lassoStart = function()
    {
      if( !orginalThumbSrc ) orginalThumbSrc = scriptJquery('#previewimage').attr('src');

      scriptJquery('#lassoImg').cropper({
        preview : ".preview-thumbnail",
        done: lassoSetCoords
      });

      originalSize = scriptJquery("#lassoImg");
      var sourceImg = scriptJquery('#lassoImg').attr("src");
      scriptJquery('#previewimage').attr("src",scriptJquery('#lassoImg').attr("src"));
      scriptJquery('#coordinates').val(10 + ':' + 10 + ':' + 58+ ':' + 58);

      scriptJquery('#thumbnail-controller').html('<a href="javascript:void(0);" onclick="lassoEnd();"><?php echo $this->translate('Apply Changes');?></a>');
    }

    var uploadPhoto =function(){
      scriptJquery('#uploadPhoto').val(true);
      scriptJquery('#thumbnail-controller').html("<div><img class='loading_icon' src='application/modules/Seaocore/externals/images/core/loading.gif'/><?php echo $this->translate('Loading...');?></div>");
      scriptJquery('#EditPhoto').trigger("submit");
      scriptJquery('#Filedata-wrapper').html("");
    }

    var lassoEnd = function(){
      scriptJquery('#lassoImg').css('display', 'block');
      scriptJquery('#thumbnail-controller').html('<a href="javascript:void(0);" onclick="lassoStart();"><?php echo $this->string()->escapeJavascript($this->translate('Edit Profile Photo'));?></a>');
      scriptJquery('#lassoMask').remove();
      document.getElementById('EditPhoto').submit();
    }

  </script>

    <style type="text/css">
        img.thumb_profile_edit {
            max-height: 500px !important;
            max-width: 300px !important;
        }
    </style>  
<?php endif; ?>