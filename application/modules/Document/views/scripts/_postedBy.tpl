<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _postedBy.tpl 6590 2016-07-12 00:00:00Z SocialEngineAddOns $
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

    <?php echo $this->translate('Uploaded through %s', $contentitem->__toString()); ?>

<?php else: ?>

    <?php echo $this->translate('Uploaded by %s', $this->document->getOwner()->toString()); ?>

<?php endif; ?>