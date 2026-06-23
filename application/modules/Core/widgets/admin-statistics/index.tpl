<?php
/**
 * SocialEngine
 *
 * @category   Application_Core
 * @package    Core
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: index.tpl 9747 2012-07-26 02:08:08Z john $
 * @author     John
 */
?>

<h3 class="header_section">
    <?php echo $this->translate('Quick Stats') ?> <i class="fas fa-angle-double-right"></i>
</h3>
<div class="admin_stats_items">

<table class='admin_home_stats'>
  <thead>
    <tr>
      <th align="left"><?php echo $this->translate('Statistics') ?></th>
      <th style="text-align:center;"><?php echo $this->translate('Today') ?></th>
      <th style="text-align:center;"><?php echo $this->translate('Total') ?></th>
    </tr>
  </thead>
  <tbody>
    <?php foreach( $this->statistics as $statistic ): ?>
      <tr>
        <td>
          <?php echo $this->translate($statistic['label']) ?>
        </td>
        <td style="text-align:center;">
          <?php echo $this->locale()->toNumber((int)$statistic['today']) ?>
        </td>
        <td style="text-align:center;">
          <?php echo $this->locale()->toNumber((int)$statistic['total']) ?>
        </td>
      </tr>
     <?php endforeach; ?>
   </tbody>
 </table>
</div>
