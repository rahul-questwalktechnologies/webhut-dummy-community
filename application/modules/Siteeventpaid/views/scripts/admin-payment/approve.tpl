<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventpaid
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: approve.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<form method="post">
<div class='clear'>
  <div class='settings global_form_popup'>
    <h2><?php echo $this->translate('Approve Payment'); ?></h2>
    <p><?php echo $this->translate('Are you sure that you want to approve this payment?'); ?></p>
    <div>
      <div id="buttons-wrapper" class="form-wrapper">
        <div id="buttons-element" class="form-element">
          <button name="submit" id="submit" type="submit"><?php echo $this->translate('Approve Payment'); ?></button>
          <?php echo $this->translate('or'); ?> <a name="cancel" id="cancel" type="button" href="javascript:void(0);" onclick="javascript:parent.Smoothbox.close()"><?php echo $this->translate('cancel'); ?></a></div></div>
    </div>
  </div>
</div>
</form>
