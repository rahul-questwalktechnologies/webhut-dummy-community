<?php

$list_key_check = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitealbum.lsettings');
$file_path = APPLICATION_PATH . '/application/modules/Sitealbum/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
$get_value = '';
if (false && empty($is_file_exist)) {
  $key = $list_key_check;
  $keyValue = trim($key);
  $module_file_name = 'classmodulesitealbumplugin.php';
  $c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
  $oposit_url = 'http://www.socialengineaddons.com/' . $module_file_name . '?checking=' . $keyValue . '&surl=' . $c . '&type=sitealbum';
  if (empty($get_value)) {
	$getModule = $oposit_url;
	$ch = curl_init();
	$timeout = 0;
	curl_setopt($ch, CURLOPT_URL, $getModule);
	curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, $timeout);
	ob_start();
	curl_exec($ch);
	curl_close($ch);
	$get_value = ob_get_contents();
	ob_end_clean();
	if (empty($get_value)) {
	  $get_value = @file_get_contents($oposit_url);
	}
  }
}
$Clean_module = strrev('errorsitealbum');
if (true || !@strstr($get_value, $Clean_module)) {
  $front = Zend_Controller_Front::getInstance();
  $module = $front->getRequest()->getModuleName();
  $controller = $front->getRequest()->getControllerName();
  $action = $front->getRequest()->getActionName();
  if ($module == 'sitealbum' && $controller == 'admin-album' && $action == 'index') {
	$this->view->tabs = $tabs = Engine_Api::_()->getItemTable('seaocore_tab')->getTabs(array('module' => 'sitealbum', 'type' => 'albums'));
  } else if ($module == 'sitealbum' && $controller == 'admin-album' && $action == 'featured') {
	$this->view->isAlbum = true;
  } else if ($module == 'sitealbum' && $controller == 'admin-photo' && $action == 'featured') {
	$this->view->isAlbum = true;
  }
}
?>