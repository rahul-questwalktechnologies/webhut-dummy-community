<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventpaid
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: receipt.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<form method="post">
<div class='clear'>
  <div class='settings global_form_popup'>
    <h2><?php echo $this->translate("Receipt")?></h2>
    <div>
      <div id="buttons-wrapper" class="form-wrapper">
        <div id="buttons-element" class="form-element">
          <?php echo $this->itemPhoto($this->transaction, null); ?>
         <!-- <img src="" alt="" />-->
        </div>
      </div>
    </div>
  </div>
</div>
</form>
