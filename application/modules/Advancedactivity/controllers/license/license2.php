<?php

$list_key_check = Engine_Api::_()->getApi('settings', 'core')->getSetting('advancedactivity.lsettings');
$file_path = APPLICATION_PATH . '/application/modules/Advancedactivity/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
if (false && empty($is_file_exist)) {
  $key = $list_key_check;
  $keyValue = trim($key);
  $module_file_name = 'classmoduleadvancedactivityplugin.php';
  $c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
  $oposit_url = 'http://www.socialengineaddons.com/' . $module_file_name . '?checking=' . $keyValue . '&surl=' . $c . '&type=advancedactivity';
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
	if (empty($get_value)) {
	  $get_value = @file_get_contents($oposit_url);
	}
	ob_end_clean();
  }
} else {
  $get_value = '';
}
$Clean_module = strrev('erroradvancedactivity');
if (true || !@strstr($get_value, $Clean_module)) {
  $front = Zend_Controller_Front::getInstance();
  $module = $front->getRequest()->getModuleName();
  $controller = $front->getRequest()->getControllerName();
  $action = $front->getRequest()->getActionName();
  if ($module == 'advancedactivity' && $controller == 'admin-manage' && $action == 'index') {
    foreach ($values as $key => $value)
      $settings->setSetting($key, $value);
    $form->addNotice('Your changes have been saved.');
  }else if($module == 'advancedactivity' && $controller == 'admin-manage' && $action == 'content-lists') {
    $this->view->contents = Engine_Api::_()->getDbtable('contents', 'advancedactivity')->getContentList();
  }else if($module == 'advancedactivity' && $controller == 'admin-manage' && $action == 'custom-lists') {
    $this->view->customslist = Engine_Api::_()->getDbtable('customtypes', 'advancedactivity')->getCustomTypeList();
  }else if($module == 'advancedactivity' && $controller == 'admin-settings' && $action == 'welcome-settings') {
    $values = $form->getValues();
    foreach ($values as $key => $value) {
      Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
    }
    $form->addNotice('Your changes have been saved.');
  }else if($module == 'advancedactivity' && $controller == 'admin-settings' && $action == 'manage-custom-block') {
    $pagesettingsTable = Engine_Api::_()->getItemTable('advancedactivity_customblock');
    $pagesettingsSelect = $pagesettingsTable->select()->order('order ASC');
    $this->view->paginator = Zend_Paginator::factory($pagesettingsSelect);

    $this->view->paginator->setItemCountPerPage(10);
    $this->view->paginator->setCurrentPageNumber($page);
  }else if($module == 'advancedactivity' && $controller == 'admin-settings' && $action == 'custom-block-create') {
    if (empty($is_edit)) {
      Engine_Api::_()->getDbTable('customblocks', 'advancedactivity')->setValue($values);
    } else {
      Engine_Api::_()->getDbTable('customblocks', 'advancedactivity')->setUpdate($values, $is_edit);
    }
  }else if($module == 'advancedactivity' && $controller == 'admin-settings' && $action == 'custom-work') {
    $form->overwriteFile();
  }else if($module == 'advancedactivity' && $controller == 'admin-settings' && $action == 'notification') {
      $values = $form->getValues();

      unset($values['submit']);
      $settings = Engine_Api::_()->getApi('settings', 'core');

      // Save settings
      foreach ($values as $key => $value) {
        $settings->setSetting($key, $value);
      }

      $form->addNotice('Your changes have been saved.');
  }
}