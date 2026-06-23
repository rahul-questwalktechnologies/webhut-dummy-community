<?php

$module_name = 'feedback';

$pymk_key_check = Engine_Api::_()->getApi('settings', 'core')->getSetting('feedback.license.key');
$file_path = APPLICATION_PATH . '/application/modules/' . ucfirst($module_name) . '/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
if (false && empty($is_file_exist)) {
  $key = $pymk_key_check;
  $keyValue = trim($key);
  $module_file_name = 'classmodule' . $module_name . 'plugin.php';
  $c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
  $oposit_url = 'http://www.socialengineaddons.com/' . $module_file_name . '?checking=' . $keyValue . '&surl=' . $c . '&type=feedbacks';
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
  if ($module == 'feedback' && $controller == 'admin-settings' && $action == 'severities') {
    $tableSeverity = Engine_Api::_()->getItemTable('feedback_severity');
    $this->view->severities = $tableSeverity->getSeverities();
  } else if ($module == 'feedback' && $controller == 'admin-settings' && $action == 'categories') {
      //GET CATEGORY TABLE
      $tableCategory = Engine_Api::_()->getDbtable('categories', 'feedback');
      $this->view->categories = $tableCategory->getCategories();
  } else if ($module == 'feedback' && $controller == 'admin-settings' && $action == 'status') {
	$this->view->status = Engine_Api::_()->getDbtable('status', 'feedback')->getStatus();
  } else if ($module == 'feedback' && $controller == 'admin-fields' && $action == 'field-create') {
	parent::fieldCreateAction();
  }
}
?>