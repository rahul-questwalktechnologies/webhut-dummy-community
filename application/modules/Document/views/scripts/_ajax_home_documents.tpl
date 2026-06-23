<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _ajax_home_documents.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$identity = $this->idenity;
if ($this->id) :
    $identity = $this->id;
endif;
?>

<?php $this->ratngShow = Engine_Api::_()->getApi('settings', 'core')->getSetting('document.rating', 1); ?>

<?php if ($this->listView): ?>
    <div id="rgrid_view_document" style="display: none;">
        <?php if (engine_count($this->documents)): ?>
            <?php
            $counter = '1';
            $limit = $this->active_tab_list;
            ?>
            <ul class="seaocore_browse_list">
                <?php foreach ($this->documents as $document): ?>
                    <?php
                    if ($counter > $limit):
                        break;
                    endif;
                    $counter++;
                    ?>
                    <li>
                        <div class='document_list_view'>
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
                        </div>
                        <div class='seaocore_browse_list_info'>
                            <?php if (engine_in_array('title', $this->widgetSettings['documentOption']) || engine_in_array('rating', $this->widgetSettings['documentOption'])) : ?>
                                <div class='seaocore_browse_list_info_title'>
                                    <?php if (engine_in_array('title', $this->widgetSettings['documentOption'])) : ?>
                                        <div class="document_list_view_title">
                                            <p><?php echo $this->htmlLink($document->getHref(), $document->document_title) ?></p>
                                        </div>
                                    <?php endif; ?>

                                    <?php if ($this->ratngShow && $document->rating > 0 && engine_in_array('rating', $this->widgetSettings['documentOption'])): ?>
                                        <div class="document_ratings"><?php echo $this->documentRatingInfo($document, array('widget_id' => $identity . '_b')); ?></div>
                                    <?php endif; ?>

                                </div>
                            <?php endif; ?>


                            <div class='document_list_view_list_info_date seaocore_icon_date'>
                                <?php echo $this->timestamp(strtotime($document->creation_date)) ?>
                            </div>

                            <div class='seaocore_browse_list_info_date'>
                                <?php if (engine_in_array('owner', $this->widgetSettings['documentOption'])) : ?>

                                    <?php echo $this->postedBy($document); ?>
                                <?php endif; ?>
                                <?php if (engine_in_array('comment', $this->widgetSettings['documentOption'])) : ?>
                                    <?php $count = $this->locale()->toNumber($document->comment_count); ?>
                                    <?php $countText = $this->translate(array('%s comment', '%s comments', $document->comment_count), $count); ?>
                                    <span class="seaocore_icon_comment" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                    </span> 
                                <?php endif; ?>
                                <?php if (engine_in_array('view', $this->widgetSettings['documentOption'])) : ?>
                                    <?php $count = $this->locale()->toNumber($document->views); ?>
                                    <?php $countText = $this->translate(array('%s view', '%s views', $document->views), $count); ?>
                                    <span class="seaocore_icon_view" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                    </span> 
                                <?php endif; ?>
                                <?php if (engine_in_array('like', $this->widgetSettings['documentOption'])) : ?>
                                    <?php $count = $this->locale()->toNumber($document->like_count); ?>
                                    <?php $countText = $this->translate(array('%s like', '%s likes', $document->like_count), $count); ?>
                                    <span class="seaocore_icon_like" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                    </span>
                                <?php endif; ?>
                            </div>

                            <div class="document_bottom_description">
                                <?php echo Engine_Api::_()->document()->truncateText($document->document_description, $this->widgetSettings['descriptionListTruncation']); ?>
                            </div>
                        </div>
                    </li>
                <?php endforeach; ?>
            </ul>
        <?php endif; ?>
    </div>
<?php endif; ?>
<?php if ($this->gridView): ?>
    <div id="rimage_view_document" style="display: none;">
        <?php if (engine_count($this->documents)): ?>

            <?php
            $counter = 1;
            $total_list = engine_count($this->documents);
            $limit = $this->active_tab_image;
            ?>
            <div class="document_img_view">
                <ul>
                    <?php foreach ($this->documents as $document): ?>
                        <?php
                        if ($counter > $limit):
                            break;
                        endif;
                        $counter++;
                        ?>

                        <li class="document_grid_wrapper" style="width:<?php echo $this->widgetSettings['columnWidth'] ?>px;height:<?php echo $this->widgetSettings['columnHeight'] ?>px;">
                            <?php $fsContent = ""; ?>
                            <?php if ($document->featured && engine_in_array('featured', $this->widgetSettings['documentOption'])): ?>
                                <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
                            <?php endif; ?>
                            <?php if ($document->sponsored && engine_in_array('sponsored', $this->widgetSettings['documentOption'])): ?>
                                <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
                            <?php endif; ?>
                            <div class="document_social_share_links"> 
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

                            <div class="document_img_view_thumb_info">
                                <div>
                                    <?php if (engine_in_array('title', $this->widgetSettings['documentOption'])) : ?>
                                        <span>
                                            <?php echo $this->htmlLink($document->getHref(), Engine_Api::_()->document()->truncateText($document->document_title, 23)); ?>
                                        </span>
                                    <?php endif; ?>
                                </div>
                                <div class="document_img_thumb_info">
                                    <?php if (engine_in_array('owner', $this->widgetSettings['documentOption']) || engine_in_array('rating', $this->widgetSettings['documentOption'])) : ?>

                                        <?php if (engine_in_array('owner', $this->widgetSettings['documentOption'])) : ?>
                                            <span><?php echo $this->translate('by'); ?> <?php echo $this->htmlLink($document->getOwner()->getHref(), $document->getOwner()->getTitle()) ?> </span>
                                        <?php endif; ?>

                                        <?php if ($this->ratngShow && $document->rating > 0 && engine_in_array('rating', $this->widgetSettings['documentOption'])): ?>
                                            <div class="document_ratings"><?php echo $this->documentRatingInfo($document, array('widget_id' => $identity . '_l_b')); ?></div>
                                        <?php endif; ?>
                                    <?php endif; ?>
                                </div>
                            </div>
                        </li>
                    <?php endforeach; ?>
            </div>
        </ul>
    <?php endif; ?>
    </div>
<?php endif; ?>