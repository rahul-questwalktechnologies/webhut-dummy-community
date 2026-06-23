<?php
/**
 * SocialEngine
 *
 * @category   Application_Core
 * @package    User
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: Delete.php 9747 2012-07-26 02:08:08Z john $
 * @author     John
 */

/**
 * @category   Application_Core
 * @package    User
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 */
class User_Form_Admin_Manage_Ban extends Engine_Form
{
  public function init()
  {
    $this
      ->setTitle('Take Action')
      ->setDescription('Are you sure you want to ban or suspend this user?');

    $this->addElement('Radio', 'action_user', array(
        'label' => 'Action',
        'attribs' => array('onchange'=>"ShowUptoField(this)"),
        'multiOptions' => array(
            '0' => 'Default',
            '1' => 'Ban user',
            '2' => 'Suspend user',
        ),
        'value' => '0',
    ));
    $this->addElement('Text', 'to_date', array(
        'label' => 'Suspend to Date and Time',
        'required' => true,
        'filters' => array('StringTrim'),
        'validators' => array(
            array('Date', false, array('format' => 'Y-m-d H:i:s')) // Date and Time format
        ),
    ));
    $this->addElement('Textarea', 'reason', array(
        'label' => 'Reason',
        'filters' => array(
            'StripTags',
            new Engine_Filter_Censor(),
    	)
    ));

    $this->addElement('Button', 'submit', array(
      'type' => 'submit',
      'label' => 'Submit',
      'decorators' => array('ViewHelper')
    ));

    $this->addElement('Cancel', 'cancel', array(
      'label' => 'cancel',
      'link' => true,
      'prependText' => Zend_Registry::get('Zend_Translate')->_(' or '),
      'href' => '',
      'onclick' => 'parent.Smoothbox.close();',
      'decorators' => array(
        'ViewHelper'
      )
    ));
    $this->addDisplayGroup(array('submit', 'cancel'), 'buttons');
    $button_group = $this->getDisplayGroup('buttons');

    // Set default action
    $this->setAction(Zend_Controller_Front::getInstance()->getRouter()->assemble(array()));
  }
}
