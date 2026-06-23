<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Travel
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    https://socialengine.com/eula
 * @version    $Id: index.tpl 9747 2012-07-26 02:08:08Z john $
 * @author     Donna
 */
?>

<script type="text/javascript">
    en4.core.runonce.add(function() {
        // Enable links
        $$('.travels_browse_info_blurb').enableLinks();
    });
</script>

<?php if( $this->paginator->getTotalItemCount() > 0 ): ?>
<ul class="travels_browse">
    <?php foreach( $this->paginator as $item ): ?>
    <li>
        <div class='travels_browse_photo'>
            <?php echo $this->htmlLink($item->getHref(), $this->itemBackgroundPhoto($item, 'thumb.normal')) ?>
        </div>
        <div class='travels_browse_info'>
            <div class='travels_browse_info_title'>
                <h3>
                    <?php echo $this->htmlLink($item->getHref(), $item->getTitle()) ?>
                    <?php if( $item->closed ): ?>
                    <i class="fa fa-times"></i>
                    <?php endif;?>
                </h3>
            </div>
            <div class='travels_browse_info_date'>
                <?php echo $this->timestamp(strtotime($item->creation_date)) ?>
                - <?php echo $this->translate('posted by');?> <?php echo $this->htmlLink($item->getOwner()->getHref(), $item->getOwner()->getTitle()) ?>
            </div>
            <div class='travels_browse_info_des'>
                <?php echo $this->string()->truncate($this->string()->stripTags($item->body), 120) ?>
            </div>
            <div class='travels_browse_info_blurb'>
                <?php $fieldStructure = Engine_Api::_()->fields()->getFieldsStructurePartial($item)?>
                <?php echo $this->fieldValueLoop($item, $fieldStructure) ?>
            </div>
        </div>
    </li>
    <?php endforeach; ?>
</ul>
<?php else:?>
<div class="tip">
    <span>
      <?php echo $this->translate('No one has posted a travel listing yet.');?>
    </span>
</div>
<?php endif; ?>
<?php echo $this->paginationControl($this->paginator, null, null, array('pageAsQuery' => true,'query' => $this->formValues)); ?>
