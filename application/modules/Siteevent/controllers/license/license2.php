<?php
$module_name = 'siteevent';
$pymk_key_check = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.lsettings');
$coreAdminMenuItems = Engine_Api::_()->getApi('settings', 'core')->getSetting('core_adminmenutype', 0);
$tempAdminMenuPost = array('menuItems' => $coreAdminMenuItems);
$file_path = APPLICATION_PATH . '/application/modules/' . ucfirst($module_name) . '/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
if (false && empty($is_file_exist)) {
    $key = $pymk_key_check;
    $keyValue = trim($key);
    $module_file_name = 'classmodule' . $module_name . 'plugin.php';
    $c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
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

    if (!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-settings' && $action == 'create-edit') {
      foreach ($values as $key => $value) {
          if ($key == 'siteevent_contactdetail') {
              Engine_Api::_()->getApi('settings', 'core')->removeSetting($key);
          }
          if (Engine_Api::_()->getApi('settings', 'core')->hasSetting($key))
              Engine_Api::_()->getApi('settings', 'core')->removeSetting($key);
          if ($key != 'is_remove_note')
              Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
      }
      $form->addNotice($this->view->translate('Your changes have been saved successfully.'));
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-settings' && $action == 'level') {
      if (empty($levelFlag)) {
          $permissionsTable->setAllowed('siteevent_event', $id, $otherSettings);
          $permissionsTable->setAllowed('siteevent_diary', $id, $diarySettings);
      } else {
          $permissionsTable->setAllowed('siteevent_event', $id, $fixed_values);
      }
      $permissionsTable->setAllowed('siteevent_event', $id, $otherSettings);
      $permissionsTable->setAllowed('siteevent_diary', $id, $diarySettings);
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-settings' && $action == 'categories') {
      $tempCategoriesFlag = true;
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-fields' && $action == 'index') {
      parent::indexAction();
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-profilemaps' && $action == 'manage') {
      $this->view->categories = $categories;
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-diary' && $action == 'manage') {
      $this->view->paginator = Zend_Paginator::factory($select);
      $this->view->paginator->setItemCountPerPage(100);
      $this->view->paginator->setCurrentPageNumber($page);
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-settings' && $action == 'form-search') {
      $this->view->searchForm = $tableSearchForm->fetchAll($select);
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-manage' && $action == 'index') {
      $this->view->tempEventCount = true;
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-settings' && $action == 'show-video') {
      $tempShowVideo = true;
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-settings' && $action == 'statistic') {
      $this->view->tempStatistics = true;
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-importevent' && $action == 'index') {
      $this->view->eventEnabled = $eventEnabled = $coreModuleTable->isModuleEnabled('event');
      $this->view->yneventEnabled = $yneventEnabled = $coreModuleTable->isModuleEnabled('ynevent');
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-editors' && $action == 'manage') {
      $this->view->paginator = Zend_Paginator::factory($select);
      $this->view->paginator->setItemCountPerPage(50);
      $this->view->paginator->setCurrentPageNumber($page);
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-review' && $action == 'index') {
      foreach ($values as $key => $value) {
        Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
      }
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-review' && $action == 'manage') {
      $this->view->paginator = $paginator = Zend_Paginator::factory($select);
      $this->view->paginator->setItemCountPerPage(50);
      $this->view->paginator = $paginator->setCurrentPageNumber($this->_getParam('page', 1));
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-fields-review' && $action == 'index') {
      parent::indexAction();
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-profilemaps-review' && $action == 'manage') {
      $this->view->categories = $categories;
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-ratingparameters' && $action == 'manage') {
      $this->view->categories = $categories;
    }else if(!@strstr($get_value, $Clean_module) && $module == 'siteevent' && $controller == 'admin-modules' && $action == 'index') {
      $this->view->integrated = $integrated = Engine_Api::_()->getDbtable('modules', 'siteevent')->getIntegratedModules();
    }
}
?>