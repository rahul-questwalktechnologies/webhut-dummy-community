<?php

$module_name = 'sitevideo';
$tempAdminMenuPost = array('values' => Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo_navigate_info', null));
$sitevideoMainManageType = $sitevideoMainInfoType = null;
$c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
$pymk_key_check = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.lsettings');
$file_path = APPLICATION_PATH . '/application/modules/' . ucfirst($module_name) . '/controllers/license/ilicense.php';
$is_file_exist = @file_exists($file_path);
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
    if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-channel' && $action == 'index') {
        $this->view->tabs = $tabs = Engine_Api::_()->getItemTable('seaocore_tab')->getTabs(array('module' => 'sitevideo', 'type' => 'albums'));
    } else if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-channel' && $action == 'featured') {
        $this->view->isChannel = true;
    } else if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-video' && $action == 'featured') {
        $this->view->isChannel = true;
    } else if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-level' && $action == 'index') {
        $permissionsTable->setAllowed('sitevideo_channel', $id, $values);
    } else if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-video-level' && $action == 'index') {
        $permissionsTable->setAllowed('video', $id, $values);
    } else if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-settings' && $action == 'categories') {
        $this->view->getCategoriesTempInfo = $getCategoriesTempInfo = true;
    } else if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-settings' && $action == 'video-categories') {
        $this->view->getCategoriesTempInfo = $getCategoriesTempInfo = true;
    } else if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-fields' && $action == 'index') {
        parent::indexAction();
    } else if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-video-fields' && $action == 'index') {
        parent::indexAction();
    } else if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-settings' && $action == 'form-search') {
        $select = $tableSearchForm->select()->where('module = ?', 'sitevideo_channel')->order('order');
        $this->view->searchForm = $tableSearchForm->fetchAll($select);
    } else if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-settings' && $action == 'video-form-search') {
        $select = $tableSearchForm->select()->where('module = ?', 'sitevideo_video')->order('order');
        $this->view->searchForm = $tableSearchForm->fetchAll($select);
    } else if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-profilemaps' && $action == 'manage') {
        $this->view->categories = $categories;
    } else if (!@strstr($get_value, $Clean_module) && $module == 'sitevideo' && $controller == 'admin-videoprofilemaps' && $action == 'manage') {
        $this->view->categories = $categories;
    }
}
?>
