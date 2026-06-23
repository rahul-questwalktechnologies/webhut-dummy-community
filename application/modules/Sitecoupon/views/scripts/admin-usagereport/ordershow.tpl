<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: ordershow.tpl 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<div class="sitepage_admin_popup"> 
  <div>
    <h3><?php echo $this->translate('Order Details'); ?></h3>
    <br />
    <table cellpadding="0" cellspacing="0">
      <tr>
        <td>
          <table cellpadding="0" cellspacing="0" width="350" class="product_entry">
            <tr>
            <?php if($this->itemType == 'sitepage_page' || $this->itemType == 'sitebusiness_business' || $this->itemType == 'userads') : ?>
              <td width="120"><b><?php echo $this->translate('Ordered Item:'); ?></b></td>
              <?php elseif ($this->itemType == 'payment_subscription') : ?>
              <td width="120"><b><?php echo $this->translate('Subscribed By:'); ?></b></td>
              <?php endif; ?>
              <td>
                 <?php $primary_id = $this->primary_id; ?>
                 <?php if($this->itemType == 'sitepage_page' || $this->itemType == 'sitebusiness_business'  || $this->itemType == 'sitegroup_group'  || $this->itemType == 'sitestore_store') : ?>
									 <?php echo $this->htmlLink($this->item($this->itemType, $this->itemResults->$primary_id)->getHref(), $this->translate($this->itemResults->title), array('target' => '_blank')) ?>&nbsp;&nbsp;
                 <?php elseif ($this->itemType == 'userads') : ?>
										<?php echo $this->htmlLink(array('route' => 'communityad_userad', 'ad_id' => $this->itemResults->userad_id), $this->translate($this->itemResults->cads_title), array('title' => ucfirst($item->cads_title), 'target' => '_blank')) ?>&nbsp;&nbsp;
								<?php elseif ($this->itemType == 'payment_subscription') :  ?>
										<?php $user_subject = Engine_Api::_()->user()->getUser($this->itemResults->user_id);
									 echo $this->user($user_subject)->getTitle();
										?>
                 <?php endif; ?>
              </td>
            <tr>
              <td><b><?php echo $this->translate('Ordered By:'); ?></b></td>
              <td>
                <?php echo $this->htmlLink($this->itemResults->getOwner()->getHref(), $this->itemResults->getOwner()->getTitle(), array('target' => '_blank')) ?>
              </td>
            </tr>
            <tr>
              <td><b><?php echo $this->translate('Order Date:'); ?></b></td>
              <td>
                <?php echo $this->translate(gmdate('M d,Y g:i A', strtotime($this->itemResults->usage_date))); ?>
              </td>
            </tr>
          </table>
        </td>
        <?php if ($this->itemType == 'payment_subscription') :  ?>
					<td align="right" style="border:1px solid #ccc;" valign="middle">
						<?php $user_subject = Engine_Api::_()->user()->getUser($this->itemResults->user_id); ?>
						<?php echo $this->htmlLink($user_subject->getHref(), $this->itemPhoto($this->itemResults->getOwner(), 'thumb.icon'), array('target' => '_blank')); ?>
					</td>	
        <?php else : ?>
					<td align="right" style="border:1px solid #ccc;" valign="middle">
	          <?php echo $this->htmlLink($this->itemResults->getHref(), $this->itemPhoto($this->itemResults, 'thumb.icon', '', array('align' => 'right')), array('target' => '_blank')) ?>
					</td>	
        <?php endif; ?>
      </tr>
    </table>		
    <br />
    <button  onclick='javascript:parent.Smoothbox.close()' ><?php echo $this->translate('Close') ?></button>
  </div>
</div>
<style type="text/css">
td, a, b{
	font-weight:bold;
}
.product_entry td{
	padding:5px;
}
</style>
<?php if (@$this->closeSmoothbox): ?>
  <script type="text/javascript">
    TB_close();
  </script>
<?php endif; ?>