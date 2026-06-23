<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: AdminSettingsController.php 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitecoupon_AdminSettingsController extends Core_Controller_Action_Admin {

  //ACTION FOR GLOBAL SETTINGS.
  public function indexAction() {
      
    $this->view->isModsSupport = Engine_Api::_()->sitecoupon()->isModulesSupport();
    $onactive_disabled = array('sitecoupon_link', 'modules_enabled', 'submit');
    $afteractive_disabled = array('environment_mode', 'submit_lsetting');
    
    $pluginName = 'sitecoupon';
    if (!empty($_POST[$pluginName . '_lsettings']))
      $_POST[$pluginName . '_lsettings'] = @trim($_POST[$pluginName . '_lsettings']);
    
		include APPLICATION_PATH . '/application/modules/Sitecoupon/controllers/license/license1.php';

		$this->view->isActivate = $isActivate = Engine_Api::_()->getApi('settings', 'core')->getSetting("sitecoupon.isActivate", null);
		if( !empty($isActivate) ) {
			//CHECKING GATEWAY IS ENABLED OR NOT.
			$gatewaysTable = Engine_Api::_()->getDbtable('gateways', 'payment');
			$gatewaysTableName = $gatewaysTable->info('name');
			$enabledGetway = $gatewaysTable->select()
							->from($gatewaysTableName)
							->where($gatewaysTableName . '.enabled = ?', 1);
			$this->view->enabledGetway = $enabledGetway->query()->fetchAll(Zend_Db::FETCH_COLUMN);

			//HERE WE CAN CHECK CHANGES IN THE CLIENT.PHP FILE. IF 2CHECKOUT IS ENABLED AND CREATE COUPON FOR MULTI PRODUCT ID THEN THEASE CHNAGE IS MUST IN THE CLIENT.PHP FILE.
			$enabledGetway = Engine_Api::_()->sitecoupon()->enabled2Checkout();
			$path = APPLICATION_PATH . '/application/libraries/Zend/Http/Client.php';
			$string = 'if (isset($this->paramsPost["product_id"]) && is_array($this->paramsPost["product_id"])) {';
			if (!Engine_Api::_()->sitecoupon()->isContentInFile($path, $string) && (!empty($enabledGetway))) {
				$this->view->client_filecheck = true;
			}
		}
  }

  //SHOWING THE SOME GUIDELINE.
  public Function guidelinesAction() {
    $this->view->navigation = $navigation = Engine_Api::_()->getApi('menus', 'core')->getNavigation('sitecoupon_admin_main', array(), 'sitecoupon_admin_settings');
  }

  //SHOWING THE SOME GUIDELINE.
  public Function paypalGuidelinesAction() {
    $this->view->navigation = $navigation = Engine_Api::_()->getApi('menus', 'core')->getNavigation('sitecoupon_admin_main', array(), 'sitecoupon_admin_settings');
  }
  
  //SHOWING THE PLUGIN RELETED QUESTIONS AND ANSWERS
  public function faqAction() {
    $this->view->navigation = $navigation = Engine_Api::_()->getApi('menus', 'core')
            ->getNavigation('sitecoupon_admin_main', array(), 'sitecoupon_admin_main_faq');
  }

  public function readmeAction() {

  }
}
?>