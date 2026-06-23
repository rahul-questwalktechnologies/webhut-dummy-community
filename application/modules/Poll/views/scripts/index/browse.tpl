<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Poll
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: browse.tpl 9747 2012-07-26 02:08:08Z john $
 * @author     Steve
 */
?>

<?php if( 0 == count($this->paginator) ): ?>
  <div class="tip">
    <span>
      <?php echo $this->translate('There are no polls yet.') ?>
      <?php if( $this->canCreate): ?>
        <?php echo $this->translate('Why don\'t you %1$screate one%2$s?',
          '<a href="'.$this->url(array('action' => 'create'), 'poll_general').'">', '</a>') ?>
      <?php endif; ?>
    </span>
  </div>

<?php else: // $this->polls is NOT empty ?>

  <ul class="polls_browse">
    <?php foreach ($this->paginator as $poll): ?>
    <li id="poll-item-<?php echo $poll->poll_id ?>">
      <div class='polls_browse_photo'>
          <?php echo $this->htmlLink($poll->getHref(), $this->itemBackgroundPhoto($poll, 'thumb.main')) ?>
      </div>
      <div class="polls_browse_info">
        <h3 class="polls_browse_info_title">
          <?php echo $this->htmlLink($poll->getHref(), $poll->getTitle()) ?>
          <?php if( $poll->closed ): ?>
             <i class="fa fa-lock" alt="<?php echo $this->translate('Closed') ?>"></i>
          <?php endif ?>
        </h3>
         <p class='polls_browse_info_date'>
          <?php echo $this->translate('Posted');?>
          <?php echo $this->timestamp(strtotime($poll->creation_date)) ?>
          <?php echo $this->translate('by');?>
          <?php echo $this->htmlLink($poll->getOwner()->getHref(), $poll->getOwner()->getTitle()) ?>
        </p>
        <div class="polls_browse_bottom">
          <span><i class="far fa-hand-point-up"></i><?php echo $this->translate(array('%s vote', '%s votes', $poll->vote_count), $this->locale()->toNumber($poll->vote_count)) ?></span>
          <span><i class="far fa-eye"></i><?php echo $this->translate(array('%s view', '%s views', $poll->view_count), $this->locale()->toNumber($poll->view_count)) ?></span>
        </div>
    </li>
    <?php endforeach; ?>
  </ul>
<?php endif; // $this->polls is NOT empty ?>

<?php echo $this->paginationControl($this->paginator, null, null, array(
  'pageAsQuery' => true,
  'query' => $this->formValues,
  //'params' => $this->formValues,
)); ?>
