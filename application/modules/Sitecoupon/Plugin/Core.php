<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Core.php 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitecoupon_Plugin_Core extends Zend_Controller_Plugin_Abstract {

  public function onRenderLayoutDefault($event) { 

    $view = Zend_Registry::isRegistered('Zend_View') ? Zend_Registry::get('Zend_View') : null;
    $view->headTranslate(array("Coupon discount", "Have a coupon code? Enter it to avail discount.", "Apply Code", "Discount Coupons"));
    $front = Zend_Controller_Front::getInstance();
    $module = $front->getRequest()->getModuleName(); 
    $controller = $front->getRequest()->getControllerName();
    $action = $front->getRequest()->getActionName();
		$paymentMethod = Engine_Api::_()->sitecoupon()->paymentMethod();
		$paymentType = Engine_Api::_()->sitecoupon()->paymentType($paymentMethod);
    $modules_enabled = Engine_Api::_()->getApi( 'settings' , 'core' )->getSetting( 'modules.enabled' ) ;

    if (!empty($modules_enabled)) {

			$contentModuleEn = unserialize($modules_enabled) ;

      if($module === 'ynpayment')
        $module = 'payment';      

			if (!empty($paymentType) && (engine_in_array($module.'_package', $contentModuleEn) || ($module == 'communityad' && engine_in_array('package', $contentModuleEn)))) {

				if (($controller == 'subscription' || $controller == 'payment')  && $action == 'gateway') {
				
					//here we  include the core.js file, when payment page is comming. Here we check for coupon is valid or invalid.
					$view->headScript()->appendFile('application/modules/Sitecoupon/externals/scripts/core.js');
					$script = <<<EOF
						window.addEventListener('DOMContentLoaded', function()
						{
						if(scriptJquery('#sitecoupon_package_type')) {
							scriptJquery('#sitecoupon_package_type').val('$module');
							}
						});
EOF;
					$view->headScript()->appendScript($script);


					if (Engine_Api::_()->getDbtable( "modules" , "core" )->isModuleEnabled("sitecredit")){

                    $script = <<<EOF
                    window.addEventListener('DOMContentLoaded', function()
                    {
                        scriptJquery('#code_button_id').on('click',function(event) {
    if (scriptJquery('#credit_code_boxid').length) {
	    scriptJquery('#credit_code_boxid').css('display','');
	    scriptJquery('#credit_code_boxid').css('visibility','visible');
	    scriptJquery('#credit_code_boxid').val('');
	  }

	if (scriptJquery('#sitecredittest-translation').length)  
		scriptJquery('#sitecredittest-translation').css('display','visible');
	if (scriptJquery('#credit_code_button_id').length) {
		scriptJquery('#credit_code_button_id').css('display','');
		scriptJquery('#credit_code_button_id').css('visibility','visible');
	}

	if (scriptJquery('#credit_addTextBox').length)
		scriptJquery('#credit_addTextBox').css('display','visible');

	if (scriptJquery('#credit_loding_image').length)
		scriptJquery('#credit_loding_image').css('display','none');
    
    if(scriptJquery('#credit_meassge_show').length){
    	scriptJquery('#credit_meassge_show').html('');
    }

  });
                    });
EOF;
                      $view->headScript()->appendScript($script);
                    }

				}
			}
		}
  }

	public function routeShutdown(Zend_Controller_Request_Abstract $request) {
	
		if(substr($request->getPathInfo(), 1, 5) != "admin") { return; }
		$module = $request->getModuleName();
		$controller = $request->getControllerName();
		$action = $request->getActionName();
		if ($module == 'payment' && $controller == 'admin-package' && $action == 'create') {
			$request->setModuleName('sitecoupon');
			$request->setControllerName('admin-package');
			$request->setActionName('create');
		}
	}
}
