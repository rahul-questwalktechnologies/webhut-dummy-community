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
<?php $this->ratngShow = Engine_Api::_()->getApi('settings', 'core')->getSetting('document.rating', 1); ?>
<li class="document_grid_wrapper" style="width:<?php echo $this->columnWidth ?>px;height:<?php echo $this->columnHeight ?>px;">
    <?php $fsContent = ""; ?>
    <?php if ($this->document->featured && engine_in_array('featured', $this->documentOption)): ?>
        <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
    <?php endif; ?>
    <?php if ($this->document->sponsored && engine_in_array('sponsored', $this->documentOption)): ?>
        <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
    <?php endif; ?>
    <div class="document_social_share_links"> 
        <?php echo $this->documentShareLinksGrid($this->document, $this->documentOption, true) ?>
    </div>

    <?php
    if ($this->document->photo_id) {
        echo $this->htmlLink($this->document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $this->document->getPhotoUrl() . ");'></i>" . '<div class="document_icon">' . $this->document->getDocumentExtThumbnailUrl() . '</div>');
    } else if ($this->document->thumbnail) {
        echo $this->htmlLink($this->document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $this->document->thumbnail . ");'></i>" . '<div class="document_icon">' . $this->document->getDocumentExtThumbnailUrl() . '</div>');
    } else {
        $defaultImage = $this->layout()->staticBaseUrl . 'application/modules/Document/externals/images/document_thumb.png';
        echo $this->htmlLink($this->document->getHref(), "<span class='document_overlay'></span> " . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $defaultImage . ");'></i>");
    }
    ?>

    <div class="document_img_view_thumb_info">
        <div>
            <?php if (engine_in_array('title', $this->documentOption)) : ?>
                <span>
                    <?php echo $this->htmlLink($this->document->getHref(), Engine_Api::_()->document()->truncateText($this->document->document_title, 23)); ?>
                </span>
            <?php endif; ?>
            <?php if ($this->can_view || $this->can_edit || $this->can_delete || $this->can_profile_doc ): ?>
                <div class='document_options'>
                    <span class="dot"></span>
                    <span class="dot"></span>
                    <span class="dot"></span>
                    <ul class="document_options_dropdown">

                        <?php if ($this->can_view): ?>
                            <li>
                                <?php echo $this->htmlLink($this->document->getHref(), $this->translate('View Document'), array('class' => 'seaocore_icon_view')) ?></li>
                        <?php endif; ?>
                        <?php if ($this->can_edit): ?>
                            <li>
                                <?php
                                if ($this->document->draft == 1)
                                    echo $this->htmlLink(array('route' => 'document_publish', 'document_id' => $this->document->document_id), $this->translate('Publish Document'), array(
                                        'class' => 'buttonlink smoothbox icon_document_publish'))
                                    ?>   
                                <?php echo $this->htmlLink(array('route' => 'document_edit', 'document_id' => $this->document->document_id, 'tab' => $this->identity), $this->translate('Edit Document'), array('class' => 'seaocore_icon_edit')) ?>
                            </li>
                        <?php endif; ?>
                        <?php if ($this->can_delete): ?>
                            <li>
                                <?php
                                echo $this->htmlLink(array('route' => 'document_delete', 'document_id' => $this->document->document_id, 'tab' => $this->identity), $this->translate('Delete Document'), array(
                                    'class' => 'seaocore_icon_remove'))
                                ?>
                            </li>
                        <?php endif; ?>
                            
                            <?php if ($this->can_profile_doc && empty($this->document->profile_doc)): ?>                          <li>
                            <?php echo $this->htmlLink(array('route' => 'document_profile_doc', 'document_id' => $this->document->document_id), $this->translate('Make Profile Document'), array('class' => 'smoothbox seaocore_icon_profile')) ?>
                                  </li>
                        <?php elseif ($this->can_profile_doc && !empty($this->document->profile_doc)): ?>  <li>
                            <?php echo $this->htmlLink(array('route' => 'document_profile_doc', 'document_id' => $this->document->document_id), $this->translate('Remove as Profile Document'), array('class' => 'smoothbox seaocore_icon_delete')) ?>  </li>
                        <?php endif; ?> 
                    </ul>
                </div>
            <?php endif; ?>
        </div>
        <div class="document_img_thumb_info">
            <?php if (engine_in_array('owner', $this->documentOption) || engine_in_array('rating', $this->documentOption)) : ?>

                <?php if (engine_in_array('owner', $this->documentOption)) : ?>
                    <span><?php echo $this->translate('by'); ?> <?php echo $this->htmlLink($this->document->getOwner()->getHref(), $this->document->getOwner()->getTitle()) ?> </span>
                <?php endif; ?>

                <?php 
                if ($this->ratngShow && $this->document->rating > 0 && engine_in_array('rating', $this->documentOption)): ?>
                    <div class="document_ratings"><?php echo $this->documentRatingInfo($this->document, array('widget_id' => 'document_ratings_l_b')); ?></div>
                <?php endif; ?>
            <?php endif; ?>
        </div>


    </div>
</li>