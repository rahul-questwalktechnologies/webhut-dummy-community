<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: MoneyorderPaymentApprove.php 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

class Sitestoreproduct_Form_MoneyorderPaymentApprove extends Engine_Form {
  
  protected $_tracking_no;

  public function setTracking_no($id) {
    $this->_tracking_no = $id;
    return $this;
  }
  
  public function init() {
    $this->setAttribs(array(
                'id' => 'moneyorder_payment_approve_form',
                'title' => 'Moneyorder Payment Approve',
                'class' => 'global_form_box',
            ));

    $this->addElement('Text', 'tracking_no', array(
      'label' => 'Tracking #',
      'value' => $this->_tracking_no,
      'attribs' => array('disabled' => 'disabled'),
      'filters' => array(
             'StripTags',
            new Engine_Filter_Censor(),
        )
    ));

    // Buttons
    $this->addElement('Button', 'submit', array(
      'label' => 'Approve Payment',
      'type' => 'submit',
      'ignore' => true,
      'decorators' => array(
        'ViewHelper',
      ),
    ));

    $this->addElement('Cancel', 'cancel', array(
      'label' => 'cancel',
      'link' => true,
      'onclick' => 'javascript:parent.Smoothbox.close()',
      'prependText' => ' or ',
      'decorators' => array(
        'ViewHelper',
      ),
    ));

    $this->addDisplayGroup(array('submit', 'cancel'), 'buttons', array(
      'decorators' => array(
        'FormElements',
        'DivDivDivWrapper',
      ),
    ));
  }
}