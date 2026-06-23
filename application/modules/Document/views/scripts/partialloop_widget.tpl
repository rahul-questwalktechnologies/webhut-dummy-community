<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: partialloop_widget.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$identity = $this->idenity;
if ($this->id) :
    $identity = $this->id;
endif;
?>
<?php
$this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Document/externals/scripts/core.js');
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
        . 'application/modules/Seaocore/externals/styles/styles.css');
?>
<?php $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Document/externals/styles/style_document.css'); ?>
<li>
    <div class="document_thumb_wrapper" style="width:<?php echo $this->columnWidth ?>px;height:<?php echo $this->columnHeight ?>px;">
        <?php $fsContent = ""; ?>
        <?php if ($this->document->featured && engine_in_array('featured', $this->documentOption)): ?>
            <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
        <?php endif; ?>
        <?php if ($this->document->sponsored && engine_in_array('sponsored', $this->documentOption)): ?>
            <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
        <?php endif; ?>
        <div class="document_social_share_links">
            <?php echo $this->documentShareLinks($this->document, $this->documentOption, true) ?>
        </div>
        <?php
        if ($this->document->photo_id) {
            echo $this->htmlLink($this->document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $this->document->getPhotoUrl() . ");'></i>" . '<div class="document_icon">'. $this->document->getDocumentExtThumbnailUrl() .'</div>');
        } else if ($this->document->thumbnail) {
            echo $this->htmlLink($this->document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $this->document->thumbnail . ");'></i>" . '<div class="document_icon">'. $this->document->getDocumentExtThumbnailUrl() .'</div>');
        } else {
            $defaultImage = $this->layout()->staticBaseUrl . 'application/modules/Document/externals/images/document_thumb.png';
            echo $this->htmlLink($this->document->getHref(), "<span class='document_overlay'></span> " . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $defaultImage . ");'></i>");
        }
        ?>
        <div class="document_info">
            <div class="document_bottom_info">
                <?php if (engine_in_array('title', $this->documentOption) || engine_in_array('rating', $this->documentOption)) : ?>
                    <div class="document_title_rating_info">
                        <?php if (engine_in_array('title', $this->documentOption)): ?>
                            <?php
                            $this->document_title = Engine_Api::_()->document()->truncateText($this->document->document_title, $this->truncation);
                            ?>
                            <h3> <?php echo $this->htmlLink($this->document->getHref(), $this->document_title, array('title' => $this->document->document_title)) ?> </h3>
                        <?php endif; ?>
                       
                    </div>
                <?php endif; ?>

                <div class="document_stats clr"> 
                    <span class="document_views">
                        <?php if (engine_in_array('comment', $this->documentOption)): ?>
                            <?php $count = $this->locale()->toNumber($this->document->comment_count); ?>
                            <?php $countText = $this->translate(array('%s comment', '%s comments', $this->document->comment_count), $count); ?>
                            <span class="seaocore_icon_comment" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                            </span> 
                        <?php endif; ?> 

                        <?php if (engine_in_array('view', $this->documentOption)): ?>
                            <?php $count = $this->locale()->toNumber($this->document->views); ?>
                            <?php $countText = $this->translate(array('%s view', '%s views', $this->document->views), $count); ?>
                            <span class="seaocore_icon_view" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                            </span> 
                        <?php endif; ?>
                        <?php if (engine_in_array('like', $this->documentOption)): ?>
                            <?php $count = $this->locale()->toNumber($this->document->like_count); ?>
                            <?php $countText = $this->translate(array('%s like', '%s likes', $this->document->like_count), $count); ?>
                            <span class="seaocore_icon_like" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                            </span>
                        <?php endif; ?>
                    </span> 
                </div>
                 <?php if (engine_in_array('rating', $this->documentOption) && $this->document->rating > 0): ?>
                            <div class="document_ratings"><?php echo $this->documentRatingInfo($this->document); ?></div>
                        <?php endif; ?>
            </div>
        </div>
    </div>
</li>
