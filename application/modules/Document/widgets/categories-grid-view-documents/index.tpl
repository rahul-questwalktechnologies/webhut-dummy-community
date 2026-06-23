
<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Document/externals/styles/style_document.css'); ?>

<?php $this->ratngShow = 0; ?>

<div class="document_border clr">
    <h3><?php echo $this->categoryObj->getTitle(); ?></h3>
    <?php if ($this->documentCount > 5): ?>
        <a href="<?php echo $this->categoryObj->getHref(); ?>" class="document_see_all"><span>+</span> <?php echo $this->translate("See All %s", $this->categoryObj->getTitle()); ?></a>
    <?php endif; ?>
</div>


<?php if (engine_count($this->documents)): ?>
    <div class="document_img_view document_categorybased_view">
        <ul>
            <?php foreach ($this->documents as $document): ?>
                <li class="document_grid_wrapper" style="width:<?php echo $this->widgetSettings['columnWidth'] ?>px;height:<?php echo $this->widgetSettings['columnHeight'] ?>px;">
                    <?php $fsContent = ""; ?>
                    <?php if ($document->featured && engine_in_array('featured', $this->widgetSettings['documentOption'])): ?>
                        <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
                    <?php endif; ?>
                    <?php if ($document->sponsored && engine_in_array('sponsored', $this->widgetSettings['documentOption'])): ?>
                        <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
                    <?php endif; ?>
                    <div class="document_social_share_links">
                        <div class="doc_category_grid_view">
                            <div class="doc_cat_title">
                                <?php if (engine_in_array('title', $this->widgetSettings['documentOption'])) : ?>
                                    <span>
                                        <?php echo $this->htmlLink($document->getHref(), Engine_Api::_()->document()->truncateText($document->document_title, $this->truncation)); ?>
                                    </span>
                                <?php endif; ?>
                            </div>
                            <div class="category_grid_view_thumb_info">
                                <?php if (engine_in_array('owner', $this->widgetSettings['documentOption']) || engine_in_array('rating', $this->widgetSettings['documentOption'])) : ?>

                                    <?php if (engine_in_array('owner', $this->widgetSettings['documentOption'])) : ?>
                                        <span> <?php echo $this->postedBy($document); ?></span>
                                    <?php endif; ?>

                                    <?php if ($this->ratngShow && $document->rating > 0 && engine_in_array('rating', $this->widgetSettings['documentOption'])): ?>
                                        <div class="document_ratings"><?php echo $this->documentRatingInfo($document, array('widget_id' => $identity . '_l_b')); ?></div>
                                    <?php endif; ?>
                                <?php endif; ?>
                            </div>
                        </div>
                        <?php echo $this->documentShareLinksGrid($document, $this->widgetSettings['documentOption'], true) ?>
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


                </li>
            <?php endforeach; ?>
        </ul>
    </div>
<?php endif; ?>
 