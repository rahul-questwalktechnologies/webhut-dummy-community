<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: list.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$documentOption = array('title',
    'owner',
    'featured',
    'sponsored',
    'view',
    'like',
    'comment',
    'rating',
    'likeButton',
    'facebook',
    'twitter',
    'linkedin',
    'googleplus');
$this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Document/externals/scripts/core.js');
?>

<?php $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Document/externals/styles/style_document.css'); ?>

<script type="text/javascript">
    var pageAction = function (page) {
        document.getElementById('page').value = page;
        document.getElementById('filter_form').submit();
    }
    var categoryListAction = function (category) {
        document.getElementById('page').value = 1;
        document.getElementById('category').value = category;
        document.getElementById('filter_form').submit();
    }
    var tagListAction = function (tag) {
        document.getElementById('page').value = 1;
        document.getElementById('tag').value = tag;
        document.getElementById('filter_form').submit();
    }
</script>

<?php
$itemTypeValue = null;
if($this->contentItem) {
   $itemTypeValue = $this->contentItem->parent_type;
}
$documentOwnerLeader = 0;
if ($itemTypeValue && ( strpos($this->contentItem->parent_type, "sitereview_listing") !== false) ) {
    $contentitem = Engine_Api::_()->getItem('sitereview_listing', $this->contentItem->parent_id);
    $itemTypeValue = $itemTypeValue . $contentitem->listingtype_id;
    $documentOwnerLeader = Engine_Api::_()->getApi('settings', 'core')->getSetting("document.leader.owner.$itemTypeValue", 1);
} elseif ($itemTypeValue && $itemTypeValue != 'user' && Engine_Api::_()->hasItemType($this->contentItem->parent_type)) {
    $contentitem = Engine_Api::_()->getItem($this->contentItem->parent_type, $this->contentItem->parent_id);
    $documentOwnerLeader = Engine_Api::_()->getApi('settings', 'core')->getSetting("document.leader.owner.$itemTypeValue", 1);
}
if (!$documentOwnerLeader)
    $itemTypeValue = 'user';
?>
<div class="generic_layout_container layout_main">

    <div class='generic_layout_container layout_left'>
        <?php if ($itemTypeValue != 'user') : ?>

            <div <?php if ($this->circularImage): ?> class='seaocore_circular_gutter_photo' <?php else: ?> class='seaocore_gutter_photo' <?php endif; ?>>
                <?php echo $this->htmlLink($contentitem->getHref(), $this->itemPhoto($contentitem)) ?>
                <?php echo $this->htmlLink($contentitem->getHref(), $contentitem->getTitle(), array('class' => 'seaocore_gutter_title')) ?>
            </div>

        <?php else: ?>

            <div <?php if ($this->circularImage): ?> class='seaocore_circular_gutter_photo' <?php else: ?> class='seaocore_gutter_photo' <?php endif; ?>>
                <?php echo $this->htmlLink($this->owner->getHref(), $this->itemPhoto($this->owner)) ?>
                <?php echo $this->htmlLink($this->owner->getHref(), $this->owner->getTitle(), array('class' => 'seaocore_gutter_title')) ?>
            </div>

        <?php endif; ?>
        <div class="quicklinks seaocore_gutter_blocks">
            <ul>
                <li>
                    <?php echo $this->htmlLink(array('route' => 'document_browse'), $this->translate('View All Documents'), array('class' => 'buttonlink icon_type_document')) ?>
                </li>
            </ul>
        </div> 
        <div class="seaocore_gutter_blocks generic_layout_container">
            <h3><?php echo $this->translate('Search Documents') ?></h3>
            <ul>
                <form id='filter_form' class='global_form_box' method='get'>
                    <input type='text' id="search" name="<?php echo $this->translate('search') ?>" value="<?php if ($this->search) echo $this->search; ?>"/>
                    <input type="hidden" id="tag" name="tag" value="<?php if ($this->tag) echo $this->tag; ?>"/>
                    <input type="hidden" id="category" name="category" value="<?php if ($this->category) echo $this->category; ?>"/>
                    <input type="hidden" id="page" name="page" value="<?php if ($this->page) echo $this->page; ?>"/>
                </form>
            </ul>
        </div>  
        <?php if (engine_count($this->userCategories)): ?>
            <div class="seaocore_gutter_blocks generic_layout_container">
                <h3><?php echo $this->translate('Categories'); ?></h3>
                <ul class="quicklinks">
                    <li> 
                        <a href='javascript:void(0);' onclick='javascript:categoryListAction(0);' <?php if ($this->category == 0) echo " style='font-weight: bold;'"; ?>><?php echo $this->translate('All Categories'); ?></a>
                    </li>
                    <?php foreach ($this->userCategories as $category): ?>
                        <li>
                            <a href='javascript:void(0);' onclick='javascript:categoryListAction(<?php echo $category->category_id ?>);' <?php if ($this->category == $category->category_id) echo " style='font-weight: bold;'"; ?>><?php echo $category->category_name ?></a>
                        </li>
                    <?php endforeach; ?>
                </ul>
            </div>  
        <?php endif; ?>
    </div>

    <div class='generic_layout_container layout_middle'>
        <div class='seaocore_gutter_view_title'>
            <?php if ($itemTypeValue == 'user') : ?>
                <h3><?php echo $this->translate("%s's Documents", $this->htmlLink($this->owner->getHref(), $this->owner->getTitle())) ?></h3>
            <?php else: ?>
                <h3><?php echo $this->translate("%s's Documents", $this->htmlLink($contentitem->getHref(), $contentitem->getTitle())) ?></h3>
            <?php endif; ?>
        </div><br />
        <div class="seaocore_gutter_view" style="background-color: #fff;">

            <?php if ($this->paginator->getTotalItemCount() > 0): ?>
                <ul class="seaocore_browse_list">
                    <?php foreach ($this->paginator as $document): ?>
                        <li>
                            <?php $fsContent = ""; ?>
                            <?php if ($document->featured): ?>
                                <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
                            <?php endif; ?>
                            <?php if ($document->sponsored): ?>
                                <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
                            <?php endif; ?>

                            <div class='seaocore_browse_list_photo document_list_view' style="width:140px;height:140px;">
                                <?php $fsContent = ""; ?>
                                <?php if ($document->featured && engine_in_array('featured', $documentOption)): ?>
                                    <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
                                <?php endif; ?>
                                <?php if ($document->sponsored && engine_in_array('sponsored', $documentOption)): ?>
                                    <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
                                <?php endif; ?>
                                <div class="document_social_share_links">
                                    <?php echo $this->documentShareLinks($document, $documentOption, true) ?>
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
                            <div class='seaocore_browse_list_info document_border'>
                                <?php if (engine_in_array('title', $documentOption) || engine_in_array('rating', $documentOption)) : ?>
                                    <div class='seaocore_browse_list_info_title'>
                                        <?php if (engine_in_array('rating', $documentOption) && ($document->rating > 0) && ($this->show_rate == 1)): ?>
                                            <div class="document_ratings"><?php echo $this->documentRatingInfo($document); ?></div>
                                        <?php endif; ?>
                                        <?php if (engine_in_array('title', $documentOption)) : ?>     
                                            <p>
                                                <?php
                                                $truncation = $this->truncation;
                                                $item_title = $document->document_title;
                                                if (empty($truncation)) {
                                                    $item_title = Engine_Api::_()->document()->truncateText($item_title, 80);
                                                }
                                                ?>
                                                <?php echo $this->htmlLink($document->getHref(), $item_title, array('title' => $document->document_title)) ?>
                                            </p>
                                        <?php endif; ?>
                                    </div>
                                <?php endif; ?>

                                <div class='document_list_view_list_info_date'>
                                    <?php echo $this->timestamp(strtotime($document->creation_date)) ?>
                                </div>
                                <?php if (engine_in_array('owner', $documentOption)) : ?>
                                    <?php echo $this->postedBy($document); ?>
                                <?php endif; ?>

                                <?php if ($document->category_id): ?>
                                    <?php $category = Engine_Api::_()->getDbtable('categories', 'document')->getCategory($document->category_id); ?>
                                   <?php echo $this->translate('Category:'); ?> 
            
            <?php echo $this->htmlLink($this->url(array('category_id' => $document->category_id, 'categoryname' => Engine_Api::_()->getDbtable('categories', 'document')->getCategorySlug($category->category_name)), 'document_browse'), $this->translate($category->category_name)) ?> 
                                <?php endif; ?> 

                                <?php if (engine_in_array('comment', $documentOption)) : ?>
                                    <?php $count = $this->locale()->toNumber($document->comment_count); ?>
                                    <?php $countText = $this->translate(array('%s comment', '%s comments', $document->comment_count), $count); ?>
                                    <span class="seaocore_icon_comment" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                    </span> 
                                <?php endif; ?>
                                <?php if (engine_in_array('view', $documentOption)) : ?>
                                    <?php $count = $this->locale()->toNumber($document->views); ?>
                                    <?php $countText = $this->translate(array('%s view', '%s views', $document->views), $count); ?>
                                    <span class="seaocore_icon_view" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                    </span> 
                                <?php endif; ?>
                                <?php if (engine_in_array('like', $documentOption)) : ?>
                                    <?php $count = $this->locale()->toNumber($document->like_count); ?>
                                    <?php $countText = $this->translate(array('%s like', '%s likes', $document->like_count), $count); ?>
                                    <span class="seaocore_icon_like" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                    </span>
                                <?php endif; ?>

                            </div>
                            <div class='document_browse_description'>
                                <?php echo Engine_Api::_()->document()->truncateText($document->document_description, 250); ?>
                            </div>
                        </li>
                    <?php endforeach; ?>
                </ul>
            <?php elseif ($this->category || $this->tags || $this->search): ?>
                <div class="tip">
                    <span>
                        <?php echo $this->translate('No documents were found matching your search criteria.'); ?>
                    </span>
                </div>
            <?php else: ?>
                <div class="tip">
                    <span>
                        <?php echo $this->translate('%1$s has not created a document yet.', $this->owner->getTitle()); ?>
                    </span>
                </div>
            <?php endif; ?>
            <div class='browse_nextlast'>
                <?php echo $this->paginationControl($this->paginator, null, null, array('query' => $this->formValues, 'pageAsQuery' => true,)); ?>
            </div>
        </div>	
    </div>

</div>