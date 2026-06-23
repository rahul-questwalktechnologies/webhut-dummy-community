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

class Sitecoupon_Widget_CouponDayController extends Engine_Content_Widget_Abstract {

  public function indexAction()	{

    $this->view->print = $this->_getParam('print', 1);
    $this->view->usagesshow = $this->_getParam('usagesshow', 1);

    $sitecouponTable = Engine_Api::_()->getDbtable('coupons', 'sitecoupon');
    $select = Engine_Api::_()->sitecoupon()->getAllCoupons('CouponDay', '', $this->_getParam('coupon_id'));
		$sitecoupon_id_flag = Zend_Registry::isRegistered('sitecoupon_id_flag') ? Zend_Registry::get('sitecoupon_id_flag') : null;
    $this->view->result  = $sitecouponTable->fetchRow($select);

    //DONT RENDER IF SITEPAGE COUNT ZERO
    if (!(engine_count($this->view->result) > 0) || $sitecoupon_id_flag === null) {
      return $this->setNoRender();
    }

    //LEVEL CHECK.
    //GET THE VIEWER AND VIEWER ID.
    $viewer = Engine_Api::_()->user()->getViewer();
    $viewer_id = $viewer->getIdentity();

    if ($this->view->result->restriction_type == 1) {
      $level_id = $viewer->level_id;
      $levels = explode(",", $this->view->result->level_ids);

      if (!engine_in_array($level_id, $levels)) {
        return $this->setNoRender();
      }
    }
    else if ($this->view->result->restriction_type == 2) {
      $user_idsValues = explode(",", $this->view->result->user_ids);

      if (!engine_in_array($viewer_id, $user_idsValues)) {
        return $this->setNoRender();
      }
    }
  }
}
