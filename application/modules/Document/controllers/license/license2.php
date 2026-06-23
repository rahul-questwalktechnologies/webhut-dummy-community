<?php

$list_key_check = Engine_Api::_()->getApi('settings', 'core')->getSetting('document.controllersettings');
$file_path = APPLICATION_PATH . '/application/modules/Document/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
if (false && empty($is_file_exist)) {
    $key = $list_key_check;
    $keyValue = trim($key);
    $module_file_name = 'classmoduledocumentplugin.php';
    $c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
    $oposit_url = 'http://www.socialengineaddons.com/' . $module_file_name . '?checking=' . $keyValue . '&surl=' . $c . '&type=documentsv4';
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
    }
} else {
    $get_value = '';
}

$Clean_module = strrev('errordocument');
if (true || !@strstr($get_value, $Clean_module)) {
    $front = Zend_Controller_Front::getInstance();
    $module = $front->getRequest()->getModuleName();
    $controller = $front->getRequest()->getControllerName();
    $action = $front->getRequest()->getActionName();
    if ($module == 'document' && $controller == 'admin-manage' && $action == 'index') {
        $this->view->navigation = $navigation = Engine_Api::_()->getApi('menus', 'core')->getNavigation('document_admin_main', array(), 'document_admin_main_manage');
    } else if ($module == 'document' && $controller == 'admin-level' && $action == 'index') {
        $permissionsTable->setAllowed('document', $id, $values);
    } else if ($module == 'document' && $controller == 'admin-settings' && $action == 'categories') {
        $this->view->categories = Engine_Api::_()->document()->getCategories();
    } else if ($module == 'document' && $controller == 'admin-widgets' && $action == 'index') {
        foreach ($values as $key => $value) {
            Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
        }
    }
}
?>