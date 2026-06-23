<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventpaid
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: cancel.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<form method="post">
<div class='clear'>
  <div class='settings global_form_popup'>
    <h2><?php echo $this->translate('Reject Payment'); ?></h2>
    <p><?php echo $this->translate('Are you sure that you want to reject this payment?'); ?></p>
    <div>
      <div id="buttons-wrapper" class="form-wrapper">
        <div id="buttons-element" class="form-element">
          <button name="submit" id="submit" type="submit"><?php echo $this->translate('Reject Payment'); ?></button>
          or <a name="cancel" id="cancel" type="button" href="javascript:void(0);" onclick="javascript:parent.Smoothbox.close()">cancel</a>
        </div>
      </div>
    </div>
  </div>
</div>
</form>
