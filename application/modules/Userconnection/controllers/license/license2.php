<?php

$module_name = 'userconnection';

$pymk_key_check = Engine_Api::_()->getApi('settings', 'core')->getSetting('user.licensekey');
$file_path = APPLICATION_PATH . '/application/modules/' . ucfirst($module_name) . '/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
if (false && empty($is_file_exist)) {
  $key = $pymk_key_check;
  $keyValue = trim($key);
  $module_file_name = 'classmodule' . $module_name . 'newplugin.php';
  $c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
  $oposit_url = 'http://www.socialengineaddons.com/' . $module_file_name . '?checking=' . $keyValue . '&surl=' . $c . '&type=' . $module_name;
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
} else {
  $get_value = '';
}
$Clean_module = strrev('error' . $module_name);
if (true || !@strstr($get_value, $Clean_module)) {
  $front = Zend_Controller_Front::getInstance();
  $module = $front->getRequest()->getModuleName();
  $controller = $front->getRequest()->getControllerName();
  $action = $front->getRequest()->getActionName();
  if ($module == 'userconnection' && $controller == 'admin-level' && $action == 'index') {
	foreach ($values as $permition_keys => $permition_value) {
	  // Here inserting the value in the data base.
	  $permissionTable = Engine_Api::_()->getDbtable('permissions', 'authorization');
	  $PermitionSelect = $permissionTable->select()
					  ->where('level_id = ?', $level_id)
					  ->where('type = ?', 'userconnection')
					  ->where('name = ?', $permition_keys);
	  $fetchRowPermition = $permissionTable->fetchRow($PermitionSelect);
	  if (!empty($fetchRowPermition)) {
		if (is_numeric($permition_value) && $permition_value < 3) {
		  $fetchRowPermition->value = $permition_value;
		  $fetchRowPermition->params = null;
		} else {
		  $fetchRowPermition->value = 2;
		  $fetchRowPermition->params = $permition_value;
		}
		$fetchRowPermition->save();
	  } else {
		$list = $permissionTable->createRow();
		$list->level_id = $level_id;
		$list->type = 'userconnection';
		$list->name = $permition_keys;
		$list->value = 2;
		$list->params = $permition_value;
		$list->save();
	  }
	}
  }
}
?>