<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Item.php 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitecoupon_Form_Admin_Item extends Engine_Form {

  public function init() {
  
    $this->setMethod('post');
    $this->setTitle('Special Offer')
      ->setDescription('Displays a coupon as special offer as selected by Admin by using edit option link.');

		//VALUE FOR BORDER COLOR.
		$this->addElement( 'Text' , 'coupon_title' , array (
			'label' => 'Coupon' ,
			'decorators' => array ( array ( 'ViewScript' , array (
			'viewScript' => '/application/modules/Sitecoupon/views/scripts/admin-manage/add-item.tpl' ,
			'class' => 'form element' )))
		));
		$this->addElement('Hidden', 'coupon_id', array('order' => 998,));
		
		$this->addElement( 'Radio' , 'print' , array (
      'label' => 'Show print option.',
				'multiOptions' => array(
					1 => 'Yes',
					0 => 'No'
				),
				'value' => 1,
    ));

    $this->addElement( 'Radio' , 'usagesshow' , array (
      'label' => 'Show remaining usage count.',
				'multiOptions' => array(
					1 => 'Yes',
					0 => 'No'
				),
				'value' => 1,
    ));
  }
}
?>