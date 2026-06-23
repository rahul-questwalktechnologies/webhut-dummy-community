<?php

$module_name = 'siteforum';
$tempAdminMenuPost = array('values' => Engine_Api::_()->getApi('settings', 'core')->getSetting('siteforum_navigate_info', null));
$siteforumMainManageType = $siteforumMainInfoType = null;
$c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
$pymk_key_check = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteforum.lsettings');
$file_path = APPLICATION_PATH . '/application/modules/' . ucfirst($module_name) . '/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
if (false && empty($is_file_exist)) {
    $key = $pymk_key_check;
    $keyValue = trim($key);
    $module_file_name = 'classmodule' . $module_name . 'plugin.php';
    $oposit_url = 'http://www.socialengineaddons.com/' . $module_file_name . '?checking=' . $keyValue . '&surl=' . $c . '&type=' . $module_name;
    if (empty($get_value)) {
        $getModule = $oposit_url;
        $ch = curl_init();
        $timeout = 0;
        curl_setopt($ch, CURLOPT_URL, $getModule);
        curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, $timeout);
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, $tempAdminMenuPost);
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
    if (!@strstr($get_value, $Clean_module) && $module == 'siteforum' && $controller == 'admin-level' && $action == 'index') {
        foreach ($fixedPermissionValues as $type => $fixedValues) {
            $permissionsTable->setAllowed($type, $level_id, $fixedValues);
        }
    } else if (!@strstr($get_value, $Clean_module) && $module == 'siteforum' && $controller == 'admin-manage' && $action == 'index') {
        $table = Engine_Api::_()->getItemTable('forum_category');
        $select = $table->select()->where('cat_dependency = 0')->order('order ASC');
        $this->view->storage = Engine_Api::_()->storage();
        $this->view->categories = $table->fetchAll($select);
    }
}
?>
