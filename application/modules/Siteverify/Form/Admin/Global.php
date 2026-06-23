<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteverify
 * @copyright  Copyright 2014-2015 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Global.php 2014-09-11 00:00:00 SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

class Siteverify_Form_Admin_Global extends Engine_Form {

  public function init() {

    $coreSettings = Engine_Api::_()->getApi('settings', 'core');
    $this
            ->setTitle('Global Settings')
            ->setDescription('These settings affect all members in your community.');

    //VALUE FOR COMMENT ON VERIFY POP-UP
    $this->addElement('Radio', 'siteverify_comment_verifypopup', array(
        'label' => 'Adding Comments',
        'description' => 'Do you want comments to be enabled while verifying a member? (If enabled, then users will be able to enter details while verifying other members, or mention why they are verifying the member.)',
        'multiOptions' => array(
            1 => 'Yes',
            0 => 'No'
        ),
        'value' => $coreSettings->getSetting('siteverify.comment.verifypopup', 1),
    ));

    //ADD SUBMIT BUTTON
    $this->addElement('Button', 'submit', array(
        'label' => 'Save Changes',
        'type' => 'submit',
        'ignore' => true
    ));
  }
}