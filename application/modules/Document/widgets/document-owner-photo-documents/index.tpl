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

<?php
$itemTypeValue = $this->document->parent_type;
$documentOwnerLeader = 0;
if (strpos($this->document->parent_type, "sitereview_listing") !== false) {
    $contentitem = Engine_Api::_()->getItem('sitereview_listing', $this->document->parent_id);
    $itemTypeValue = $itemTypeValue . $contentitem->listingtype_id;
    $documentOwnerLeader = Engine_Api::_()->getApi('settings', 'core')->getSetting("document.leader.owner.$itemTypeValue", 1);
} elseif ($itemTypeValue && $itemTypeValue != 'user' && Engine_Api::_()->hasItemType($this->document->parent_type)) {
    $contentitem = Engine_Api::_()->getItem($this->document->parent_type, $this->document->parent_id);
    $documentOwnerLeader = Engine_Api::_()->getApi('settings', 'core')->getSetting("document.leader.owner.$itemTypeValue", 1);
}
if (!$documentOwnerLeader)
    $itemTypeValue = 'user';
?>

<?php if ($itemTypeValue != 'user') : ?>

    <div <?php if ($this->circularImage): ?> class='seaocore_gutter_photo seaocore_circular_gutter_photo' <?php else: ?> class='seaocore_gutter_photo' <?php endif; ?>>
        <?php echo $this->htmlLink($contentitem->getHref(), $this->itemPhoto($contentitem)) ?>
        <?php echo $this->htmlLink($contentitem->getHref(), $contentitem->getTitle(), array('class' => 'seaocore_gutter_title')) ?>
    </div>

<?php else: ?>

    <div <?php if ($this->circularImage): ?> class='seaocore_gutter_photo seaocore_circular_gutter_photo' <?php else: ?> class='seaocore_gutter_photo' <?php endif; ?>>
        <?php echo $this->htmlLink($this->owner->getHref(), $this->itemPhoto($this->owner)) ?>
        <?php echo $this->htmlLink($this->owner->getHref(), $this->owner->getTitle(), array('class' => 'seaocore_gutter_title')) ?>
    </div>

<?php endif; ?>