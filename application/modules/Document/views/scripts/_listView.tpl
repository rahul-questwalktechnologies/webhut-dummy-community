<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _listView.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<li>
    <?php $fsContent = ""; ?>
    <?php if ($this->document->featured): ?>
        <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
    <?php endif; ?>
    <?php if ($this->document->sponsored): ?>
        <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
    <?php endif; ?>

    <div class='document_list_view'>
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
        } elseif ($this->document->thumbnail) {
            echo $this->htmlLink($this->document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $this->document->thumbnail . ");'></i>" . '<div class="document_icon">'. $this->document->getDocumentExtThumbnailUrl() .'</div>');
        } else {
            $defaultImage = $this->layout()->staticBaseUrl . 'application/modules/Document/externals/images/document_thumb.png';
            echo $this->htmlLink($this->document->getHref(), "<span class='document_overlay'></span> " . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $defaultImage . ");'></i>");
        }
        ?>
    </div>
    <div class='seaocore_browse_list_info document_border'>
        <?php if (engine_in_array('title', $this->documentOption) || engine_in_array('rating', $this->documentOption)) : ?>
            <div class='seaocore_browse_list_info_title'>
                <?php if (engine_in_array('rating', $this->documentOption) && ($this->document->rating > 0) && ($this->show_rate == 1)): ?>
                    <div class="document_ratings"><?php echo $this->documentRatingInfo($this->document); ?></div>
                <?php endif; ?>
                <?php if (engine_in_array('title', $this->documentOption)) : ?>     
                    <p>
                        <?php
                        $item_title = Engine_Api::_()->document()->truncateText($this->document->document_title, $this->truncation);
                        ?>
                        <?php echo $this->htmlLink($this->document->getHref(), $item_title, array('title' => $this->document->document_title)) ?>
                    </p>
                <?php endif; ?>
            </div>
        <?php endif; ?>

        <div class='document_list_view_list_info_date'>
            <?php echo $this->timestamp(strtotime($this->document->creation_date), array('class' => 'seaocore_icon_date')); ?>
        </div>
        <?php if (engine_in_array('owner', $this->documentOption)) : ?>
            <?php echo $this->postedBy($this->document); ?>
        <?php endif; ?>

        <?php if ($this->document->category_id): ?>
            <?php $category = Engine_Api::_()->getDbtable('categories', 'document')->getCategory($this->document->category_id); ?>
            <?php echo $this->translate('Category:'); ?> 
            
            <?php echo $this->htmlLink($this->url(array('category_id' => $this->document->category_id, 'categoryname' => Engine_Api::_()->getDbtable('categories', 'document')->getCategorySlug($category->category_name)), 'document_browse'), $this->translate($category->category_name)) ?>
        <?php endif; ?> 

        <?php if (engine_in_array('comment', $this->documentOption)) : ?>
            <?php $count = $this->locale()->toNumber($this->document->comment_count); ?>
            <?php $countText = $this->translate(array('%s comment', '%s comments', $this->document->comment_count), $count); ?>
            <span class="seaocore_icon_comment" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
            </span> 
        <?php endif; ?>
        <?php if (engine_in_array('view', $this->documentOption)) : ?>
            <?php $count = $this->locale()->toNumber($this->document->views); ?>
            <?php $countText = $this->translate(array('%s view', '%s views', $this->document->views), $count); ?>
            <span class="seaocore_icon_view" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
            </span> 
        <?php endif; ?>
        <?php if (engine_in_array('like', $this->documentOption)) : ?>
            <?php $count = $this->locale()->toNumber($this->document->like_count); ?>
            <?php $countText = $this->translate(array('%s like', '%s likes', $this->document->like_count), $count); ?>
            <span class="seaocore_icon_like" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
            </span>
        <?php endif; ?>

    </div>
    <div class='document_browse_description'>
        <?php echo Engine_Api::_()->document()->truncateText($this->document->document_description, $this->descriptionTruncation); ?>
    </div>
</li>

