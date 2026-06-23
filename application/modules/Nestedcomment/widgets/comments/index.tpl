<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Nestedcomment
 * @copyright  Copyright 2014-2015 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2014-11-07 00:00:00 SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php $this->headTranslate(array('Write a comment...', 'Write a reply...', 'Attach a Photo', 'Post a comment...', 'Post a reply...')); ?>

<?php if($this->subjectSet): ?>

    <?php if($this->loaded_by_ajax):?>
      <script type="text/javascript">
        var params = {
          requestParams :<?php echo json_encode($this->params) ?>,
          responseContainer :scriptJquery('.layout_nestedcomment_comments')
        }
        en4.nestedcomment.ajaxTab.attachEvent('<?php echo $this->identity ?>',params);
      </script>
    <?php endif;?>
    <?php
    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'externals/dropzone/css/dropzone.css')
                 ->appendStylesheet($this->layout()->staticBaseUrl . 'externals/dropzone/css/style.css');
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'externals/dropzone/js/dropzone.js');
    $this->headScript()
            ->appendFile($this->layout()->staticBaseUrl . 'externals/mdetect/mdetect' . ( APPLICATION_ENV != 'development' ? '.min' : '' ) . '.js')
            ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Nestedcomment/externals/scripts/core.js')
            ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Nestedcomment/externals/scripts/composer.js')
            ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Nestedcomment/externals/scripts/composer_tag.js')
            ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Nestedcomment/externals/scripts/like.js');
    ?>
    <?php
    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/style_comment.css');
    $this->headLink()
            ->appendStylesheet($this->layout()->staticBaseUrl
                    . 'application/modules/Seaocore/externals/styles/style_infotooltip.css');
    ?>

    <?php
    $this->headScript()
            ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Nestedcomment/externals/scripts/composer_photo.js')
            ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Nestedcomment/externals/scripts/composer_link.js');
    $this->headTranslate(array(
      'Remove', 'Click to remove this entry.',
      'Upload failed', 'Upload Progress ({size})',
      '{name} already added.', 'An error occurred.',
      'FAILED ( {name} ) : {error}', 'Reached Maximum File Uploads',
      'Minimum Files Size Deceeded - {filename} ( {filesize} )',
      'Maximum Files Size Exceeded - {filename} ( {filesize} )',
      'Invalid File Type - %s (%s)',
      'Add Photo',
      'Add Link',
      'Select File',
      'cancel',
      'Loading...',
      'Unable to upload photo. Please click cancel and try again',
      'Last',
      'Next',
      'Attach',
      'Loading...',
      'Don\'t show an image',
      'Choose Image:',
      '%d of %d',
    ));
    ?>
    <?php $photoLightboxComment = 0;?>
    <?php $params = Zend_Controller_Front::getInstance()->getRequest()->getParams();?>
    <?php if((isset($params['lightbox_type']) &&  $params['lightbox_type'] == 'photo') || isset($params['action']) && $params['action'] == 'light-box-view'): ?> 
      <?php $photoLightboxComment = 1;?>
    <?php endif;?>
    <?php echo $this->hooks('onRenderNestedcomment', $this) ?>
    <script type="text/javascript">
      var composeInstanceComment;
      var parameters = <?php echo Zend_Json_Encoder::encode($params); ?>;
      var taggingContent = '<?php echo $this->taggingContent ?>';
      var showAsNested = '<?php echo $this->showAsNested ?>';
      var showAsLike = '<?php echo $this->showAsLike ?>';
      nestedcomment_content_type = '<?php echo $this->subject->getType(); ?>';
      var showAddPhoto = '<?php echo $this->showAddPhoto; ?>';
      var showAddLink = '<?php echo $this->showAddLink; ?>';
      var showSmilies= '<?php echo $this->showSmilies; ?>';
      var showDislikeUsers = '<?php echo $this->showDislikeUsers ?>';
      var showLikeWithoutIcon = '<?php echo $this->showLikeWithoutIcon ?>';
      var showLikeWithoutIconInReplies = '<?php echo $this->showLikeWithoutIconInReplies ?>';
      var nestedCommentPressEnter = '<?php echo $this->nestedCommentPressEnter;?>';
      var commentsorder = '<?php echo $this->commentsorder ?>';
      //var photoLightboxComment = 0;        
     // if(typeof parameters.lightbox_type != 'undefined' && parameters.lightbox_type == 'photo')  
      var photoLightboxComment = '<?php echo $photoLightboxComment;?>';     
       
    </script>

    <?php if($this->showContent): ?>
      <?php echo $this->action("list", "comment", "nestedcomment", array("type" => $this->subject()->getType(), "id" => $this->subject->getIdentity(), "taggingContent" => $this->taggingContent, 'showAsNested' => $this->showAsNested, 'showAsLike' => $this->showAsLike, 'showDislikeUsers' => $this->showDislikeUsers, 'showLikeWithoutIcon' => $this->showLikeWithoutIcon, 'showLikeWithoutIconInReplies' => $this->showLikeWithoutIconInReplies, 'nestedCommentPressEnter' => $this->nestedCommentPressEnter, 'showSmilies' => $this->showSmilies, 'showComposerOptions' => $this->showComposerOptions, 'photoLightboxComment' => $photoLightboxComment, 'commentsorder' => $this->commentsorder)); ?>
    <?php endif;?>
    
 <?php else:?> 
    <div class="tip">
        <span>
           <?php echo $this->translate('You\'re a Super Admin and this message is visible only to you. The "Comments & Replies" widget is only for Content View / Profile Pages and Static Pages. You have placed this widget on a wrong page from the ‘Layout Editor’. Please place this widget on a Content View / Profile Page or a Static Page. If the page you are currently viewing is not a widgetized page, then you can enable ‘Advanced Comments’ for it from the "Manage Modules" section available in the administration of this plugin.');?>
        </span>
    </div><br />
 <?php endif;?>

 <?php if($this->showSmilies):?>
    <?php include APPLICATION_PATH . '/application/modules/Nestedcomment/views/scripts/_smiliesComment.tpl' ?>
 <?php endif;?>
<?php if ($this->settings('sitereaction.collection.active', 1) && Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitereaction')): ?>
    <?php echo $this->stickerCollections()->render() ?>
<?php endif; ?>
