<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: home-sponsored.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php if ($this->direction == 1): ?>
    <?php foreach ($this->documents as $document): ?>
        <div class="SlideItMoo_element seaocore_sponsored_carousel_items">
            <div class="seaocore_sponsored_carousel_items_thumb">
                <div class="document_thumb_wrapper" style="width:<?php echo $this->widgetSettings['columnWidth'] ?>px;height:<?php echo $this->widgetSettings['columnHeight'] ?>px;">
                    <?php $fsContent = ""; ?>
                    <?php if ($document->featured && engine_in_array('featured', $this->widgetSettings['documentOption'])): ?>
                        <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
                    <?php endif; ?>
                    <?php if ($document->sponsored && engine_in_array('sponsored', $this->widgetSettings['documentOption'])): ?>
                        <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
                    <?php endif; ?>
                    <div class="document_social_share_links">
                        <?php echo $this->documentShareLinks($document, $this->widgetSettings['documentOption'], true) ?>
                    </div>
                    <?php
                    if ($document->photo_id) {
                        echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $document->getPhotoUrl() . ");'></i>" . '<div class="document_icon">'. $document->getDocumentExtThumbnailUrl() .'</div>');
                    } else if ($document->thumbnail) {
                        echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $document->thumbnail . ");'></i>" . '<div class="document_icon">'. $document->getDocumentExtThumbnailUrl() .'</div>');
                    } else {
                        $defaultImage = $this->layout()->staticBaseUrl . 'application/modules/Document/externals/images/document_thumb.png';
                        echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span> " . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $defaultImage . ");'></i>");
                    }
                    ?>
                    <div class="document_info">
                        <div class="document_bottom_info">
                            <?php if (engine_in_array('title', $this->widgetSettings['documentOption']) || engine_in_array('rating', $this->widgetSettings['documentOption'])) : ?>
                                <div class="document_title_rating_info">
                                    <?php if (engine_in_array('title', $this->widgetSettings['documentOption'])): ?>
                                        <?php
                                        $document_title = Engine_Api::_()->document()->truncateText($document->document_title, $this->truncation);
                                        ?>
                                        <h3> <?php echo $this->htmlLink($document->getHref(), $document_title, array('title' => $document->document_title)) ?> </h3>
                                    <?php endif; ?>
                                    <?php if (engine_in_array('rating', $this->widgetSettings['documentOption']) && $document->rating > 0): ?>
                                        <div class="document_ratings"><?php echo $this->documentRatingInfo($document); ?></div>
                                    <?php endif; ?>
                                </div>
                            <?php endif; ?>

                            <div class="document_stats clr"> 
                                <span class="document_views">
                                    <?php if (engine_in_array('comment', $this->widgetSettings['documentOption'])): ?>
                                        <?php $count = $this->locale()->toNumber($document->comment_count); ?>
                                        <?php $countText = $this->translate(array('%s comment', '%s comments', $document->comment_count), $count); ?>
                                        <span class="seaocore_icon_comment" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                        </span> 
                                    <?php endif; ?> 

                                    <?php if (engine_in_array('view', $this->widgetSettings['documentOption'])): ?>
                                        <?php $count = $this->locale()->toNumber($document->views); ?>
                                        <?php $countText = $this->translate(array('%s view', '%s views', $document->views), $count); ?>
                                        <span class="seaocore_icon_view" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                        </span> 
                                    <?php endif; ?>
                                    <?php if (engine_in_array('like', $this->widgetSettings['documentOption'])): ?>
                                        <?php $count = $this->locale()->toNumber($document->like_count); ?>
                                        <?php $countText = $this->translate(array('%s like', '%s likes', $document->like_count), $count); ?>
                                        <span class="seaocore_icon_like" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                        </span>
                                    <?php endif; ?>
                                </span> 
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    <?php endforeach; ?>
<?php else: ?>
    <?php $count = $this->totalDocuments; ?>
    <?php for ($i = $this->totalDocuments; $i < engine_count($this->documents); $i++): ?>
        <div class="SlideItMoo_element seaocore_sponsored_carousel_items">
            <div class="seaocore_sponsored_carousel_items_thumb">
                <div class="document_thumb_wrapper" style="width:<?php echo $this->widgetSettings['columnWidth'] ?>px;height:<?php echo $this->widgetSettings['columnHeight'] ?>px;">
                    <?php $fsContent = ""; ?>
                    <?php $document = $this->documents[$i]; ?>
                    <?php if ($document->featured && engine_in_array('featured', $this->widgetSettings['documentOption'])): ?>
                        <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
                    <?php endif; ?>
                    <?php if ($document->sponsored && engine_in_array('sponsored', $this->widgetSettings['documentOption'])): ?>
                        <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
                    <?php endif; ?>
                    <div class="document_social_share_links">
                        <?php echo $this->documentShareLinks($document, $this->widgetSettings['documentOption'], true) ?>
                    </div>
                    <?php
                    if ($document->photo_id) {
                        echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $document->getPhotoUrl() . ");'></i>" . '<div class="document_icon">'. $document->getDocumentExtThumbnailUrl() .'</div>');
                    } else if ($document->thumbnail) {
                        echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $document->thumbnail . ");'></i>" . '<div class="document_icon">'. $document->getDocumentExtThumbnailUrl() .'</div>');
                    } else {
                        $defaultImage = $this->layout()->staticBaseUrl . 'application/modules/Document/externals/images/document_thumb.png';
                        echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span> " . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $defaultImage . ");'></i>");
                    }
                    ?>
                    <div class="document_info">
                        <div class="document_bottom_info">
                            <?php if (engine_in_array('title', $this->widgetSettings['documentOption']) || engine_in_array('rating', $this->widgetSettings['documentOption'])) : ?>
                                <div class="document_title_rating_info">
                                    <?php if (engine_in_array('title', $this->widgetSettings['documentOption'])): ?>
                                        <?php
                                        $document_title = Engine_Api::_()->document()->truncateText($document->document_title, $this->truncation);
                                        ?>
                                        <h3> <?php echo $this->htmlLink($document->getHref(), $document_title, array('title' => $document->document_title)) ?> </h3>
                                    <?php endif; ?>
                                    <?php if (engine_in_array('rating', $this->widgetSettings['documentOption']) && $document->rating > 0): ?>
                                        <div class="document_ratings"><?php echo $this->documentRatingInfo($document); ?></div>
                                    <?php endif; ?>
                                </div>
                            <?php endif; ?>

                            <div class="document_stats clr"> 
                                <span class="document_views">
                                    <?php if (engine_in_array('comment', $this->widgetSettings['documentOption'])): ?>
                                        <?php $countcomment = $this->locale()->toNumber($document->comment_count); ?>
                                        <?php $countText = $this->translate(array('%s comment', '%s comments', $document->comment_count), $countcomment); ?>
                                        <span class="seaocore_icon_comment" title="<?php echo $countText; ?>"> <?php echo $countcomment; ?> 
                                        </span> 
                                    <?php endif; ?> 

                                    <?php if (engine_in_array('view', $this->widgetSettings['documentOption'])): ?>
                                        <?php $countview = $this->locale()->toNumber($document->views); ?>
                                        <?php $countText = $this->translate(array('%s view', '%s views', $document->views), $countview); ?>
                                        <span class="seaocore_icon_view" title="<?php echo $countText; ?>"> <?php echo $countview; ?> 
                                        </span> 
                                    <?php endif; ?>
                                    <?php if (engine_in_array('like', $this->widgetSettings['documentOption'])): ?>
                                        <?php $countlike = $this->locale()->toNumber($document->like_count); ?>
                                        <?php $countText = $this->translate(array('%s like', '%s likes', $document->like_count), $countlike); ?>
                                        <span class="seaocore_icon_like" title="<?php echo $countText; ?>"> <?php echo $countlike; ?> 
                                        </span>
                                    <?php endif; ?>
                                </span> 
                            </div>
                        </div>
                    </div>
                </div>
            </div>	 
        </div>	 
    <?php endfor; ?>
    <?php for ($i = 0; $i < $count; $i++): ?>

        <div class="SlideItMoo_element seaocore_sponsored_carousel_items">
            <div class="seaocore_sponsored_carousel_items_thumb">
                <div class="document_thumb_wrapper" style="width:<?php echo $this->widgetSettings['columnWidth'] ?>px;height:<?php echo $this->widgetSettings['columnHeight'] ?>px;">
                    <?php $fsContent = ""; ?>
                    <?php $document = $this->documents[$i]; ?>
                    <?php if ($document->featured && engine_in_array('featured', $this->widgetSettings['documentOption'])): ?>
                        <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
                    <?php endif; ?>
                    <?php if ($document->sponsored && engine_in_array('sponsored', $this->widgetSettings['documentOption'])): ?>
                        <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
                    <?php endif; ?>
                    <div class="document_social_share_links">
                        <?php echo $this->documentShareLinks($document, $this->widgetSettings['documentOption'], true) ?>
                    </div>
                    <?php
                    if ($document->photo_id) {
                        echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $document->getPhotoUrl() . ");'></i>" . '<div class="document_icon">'. $document->getDocumentExtThumbnailUrl() .'</div>');
                    } else if ($document->thumbnail) {
                        echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $document->thumbnail . ");'></i>" . '<div class="document_icon">'. $document->getDocumentExtThumbnailUrl() .'</div>');
                    } else {
                        $defaultImage = $this->layout()->staticBaseUrl . 'application/modules/Document/externals/images/document_thumb.png';
                        echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span> " . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $defaultImage . ");'></i>");
                    }
                    ?>
                    <div class="document_info">
                        <div class="document_bottom_info">
                            <?php if (engine_in_array('title', $this->widgetSettings['documentOption']) || engine_in_array('rating', $this->widgetSettings['documentOption'])) : ?>
                                <div class="document_title_rating_info">
                                    <?php if (engine_in_array('title', $this->widgetSettings['documentOption'])): ?>
                                        <?php
                                        $document_title = Engine_Api::_()->document()->truncateText($document->document_title, $this->truncation);
                                        ?>
                                        <h3> <?php echo $this->htmlLink($document->getHref(), $document_title, array('title' => $document->document_title)) ?> </h3>
                                    <?php endif; ?>
                                    <?php if (engine_in_array('rating', $this->widgetSettings['documentOption']) && $document->rating > 0): ?>
                                        <div class="document_ratings"><?php echo $this->documentRatingInfo($document); ?></div>
                                    <?php endif; ?>
                                </div>
                            <?php endif; ?>

                            <div class="document_stats clr"> 
                                <span class="document_views">
                                    <?php if (engine_in_array('comment', $this->widgetSettings['documentOption'])): ?>
                                        <?php $count = $this->locale()->toNumber($document->comment_count); ?>
                                        <?php $countText = $this->translate(array('%s comment', '%s comments', $document->comment_count), $count); ?>
                                        <span class="seaocore_icon_comment" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                        </span> 
                                    <?php endif; ?> 

                                    <?php if (engine_in_array('view', $this->widgetSettings['documentOption'])): ?>
                                        <?php $count = $this->locale()->toNumber($document->views); ?>
                                        <?php $countText = $this->translate(array('%s view', '%s views', $document->views), $count); ?>
                                        <span class="seaocore_icon_view" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                        </span> 
                                    <?php endif; ?>
                                    <?php if (engine_in_array('like', $this->widgetSettings['documentOption'])): ?>
                                        <?php $count = $this->locale()->toNumber($document->like_count); ?>
                                        <?php $countText = $this->translate(array('%s like', '%s likes', $document->like_count), $count); ?>
                                        <span class="seaocore_icon_like" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                        </span>
                                    <?php endif; ?>
                                </span> 
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    <?php endfor; ?>
<?php endif; ?>

<style type="text/css">

    .seaocore_sponsored_carousel_items {
        height: <?php echo $this->widgetSettings['columnHeight'] ?>px !important;
    }

    .seaocore_sponsored_carousel_items_thumb{
        width: <?php echo $this->widgetSettings['columnWidth'] ?>px !important;
    }

</style>