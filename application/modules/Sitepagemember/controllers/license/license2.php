<?php
		$module_name = 'sitepagemember';

		$pymk_key_check = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagemember.lsettings');
		$file_path = APPLICATION_PATH . '/application/modules/' . ucfirst($module_name) . '/controllers/license/ilicense.php';
		$is_file_exist = file_exists($file_path);
		if( empty($is_file_exist) ) {
			$key = $pymk_key_check;
			$keyValue = trim($key);
			$module_file_name = 'classmodule' . $module_name . 'plugin.php';
			$c = str_replace('www.','',strtolower($_SERVER['HTTP_HOST']));
			$oposit_url = 'http://www.socialengineaddons.com/'.$module_file_name.'?checking='.$keyValue.'&surl='.$c.'&type='. $module_name;
			if (empty($get_value)) {
				$getModule = $oposit_url;
				$ch = curl_init();
				$timeout = 0;
				curl_setopt ($ch, CURLOPT_URL, $getModule);
				curl_setopt ($ch, CURLOPT_CONNECTTIMEOUT, $timeout);
				ob_start();
				curl_exec($ch);
				curl_close($ch);
				$get_value = ob_get_contents();
				ob_end_clean();
				if( empty($get_value) ) {
					$get_value = @file_get_contents($oposit_url);
				}
			}
		}else {
			$get_value = '';
		}
		$Clean_module = strrev( 'error' . $module_name );
		if( true || !@strstr($get_value, $Clean_module) ) {
			$front = Zend_Controller_Front::getInstance();
			$module = $front->getRequest()->getModuleName();
			$controller = $front->getRequest()->getControllerName();
			$action = $front->getRequest()->getActionName();
			if( $module == 'sitepagemember' && $controller == 'admin-manage' && $action == 'index' ) {
        $this->view->paginator = $paginator = Zend_Paginator::factory($select);
        $this->view->paginator->setItemCountPerPage(50);
        $this->view->paginator = $paginator->setCurrentPageNumber($this->_getParam('page', 1));
			}else if( $module == 'sitepagemember' && $controller == 'admin-settings' && $action == 'manage-category' ) {
        $this->view->manage_category = true;
			}else if( $module == 'sitepagemember' && $controller == 'admin-widgets' && $action == 'getitem' ) {
        $getTempItem = true;
			}else if( $module == 'sitepagemember' && $controller == 'admin-importgroup' && $action == 'index' ) {
        $this->view->isImportData = $getListingImportData = $getImportData = true;        
			}
		}
?>