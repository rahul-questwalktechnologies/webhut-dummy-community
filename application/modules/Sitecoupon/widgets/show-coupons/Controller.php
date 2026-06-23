<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Controller.php 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

class Sitecoupon_Widget_ShowCouponsController extends Engine_Content_Widget_Abstract {

  public function indexAction()	{

    $showOrderArray = $this->_getParam('interval', array('1' => 'Random', '2' => 'Created', '3' => 'Higher Percentage', '4' => 'Higher Price', '5' => 'Latest'));
    $this->view->print = $this->_getParam('print', 1);
    $this->view->usagesshow = $this->_getParam('usagesshow', 1);
    $package_type = $this->_getParam('package_type', 1);
    $this->view->title = $this->_getParam('title', null);

		//NUMBER OF OFFERS IN LISTING
		$this->view->totalCoupons = $totalCoupons = $this->_getParam('itemCount', 2);
		$sitecoupon_view_flag = Zend_Registry::isRegistered('sitecoupon_view_flag') ? Zend_Registry::get('sitecoupon_view_flag') : null;

		$sitecouponTable = Engine_Api::_()->getDbtable('coupons', 'sitecoupon');

		$select = Engine_Api::_()->sitecoupon()->getAllCoupons('ShowCoupons', $showOrderArray,'', $package_type);
    $select = $select->limit($totalCoupons);
    $this->view->coupon = 1;
    $this->view->result  = $sitecouponTable->fetchAll($select);

    //DONT RENDER IF SITEPAGE COUNT ZERO
    if (!(engine_count($this->view->result) > 0) || empty($sitecoupon_view_flag)) {
      return $this->setNoRender();
    }
  }
}