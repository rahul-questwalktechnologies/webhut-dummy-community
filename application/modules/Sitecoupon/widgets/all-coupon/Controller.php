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

class Sitecoupon_Widget_AllCouponController extends Engine_Content_Widget_Abstract {

  public function indexAction()	{

		//NUMBER OF OFFERS IN LISTING
		$this->view->totalCoupons = $totalCoupons = $this->_getParam('itemCount', 20);
    $this->view->print = $this->_getParam('print', 1);
    $this->view->usagesshow = $this->_getParam('usagesshow', 1);

		$modules_enabled = Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'modules.enabled' );
		$sitecoupon_allusages = Zend_Registry::isRegistered('sitecoupon_allusages') ? Zend_Registry::get('sitecoupon_allusages') : null;
		
		if (!empty($modules_enabled)) {
			$this->view->search_column = unserialize($modules_enabled) ;
		}

    $isajax = $this->_getParam('isajax', null);
    $this->view->isajax = $isajax;
    $this->view->selectbox = $selectbox = $this->_getParam('selectbox', 1);

    if (!empty($isajax)) {
			$select = Engine_Api::_()->sitecoupon()->getAllCoupons('allcoupons', $selectbox, '', '', $isajax);
    } else {
			$select = Engine_Api::_()->sitecoupon()->getAllCoupons('allcoupons', '', '');
		}

		$select = $select->limit($totalCoupons);

	  $this->view->result = $paginator = Zend_Paginator::factory($select);
    $paginator->setItemCountPerPage($totalCoupons);
    $this->view->paginator = $paginator->setCurrentPageNumber(Zend_Controller_Front::getInstance()->getRequest()->getParam('page'));

    //DONT RENDER IF SITEPAGE COUNT ZERO
    if ($sitecoupon_allusages === null) {
      return $this->setNoRender();
    }
  }
}
