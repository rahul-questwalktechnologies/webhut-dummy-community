<?php

$module_name = 'sitestore';
$pymk_key_check = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.lsettings');
$file_path = APPLICATION_PATH . '/application/modules/' . ucfirst($module_name) . '/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
if (empty($is_file_exist)) {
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
if (!@strstr($get_value, $Clean_module)) {
    $front = Zend_Controller_Front::getInstance();
    $module = $front->getRequest()->getModuleName();
    $controller = $front->getRequest()->getControllerName();
    $action = $front->getRequest()->getActionName();
    if ($module == 'sitestore' && $controller == 'admin-package' && $action == 'create') {
        $package = $packageTable->createRow();
        $package->setFromArray($values);
        $package->save();
    } else if ($module == 'sitestore' && $controller == 'admin-package' && $action == 'edit') {
        $package->setFromArray($values);
        $package->save();
    } else if ($module == 'sitestore' && $controller == 'admin-level' && $action == 'index') {
        $permissionsTable->setAllowed('sitestore_store', $id, $values);
    } else if ($module == 'sitestore' && $controller == 'admin-settings' && $action == 'sitestorecategories') {
        $this->view->categories = $categories;
    } else if ($module == 'sitestore' && $controller == 'admin-fields' && $action == 'index') {
        parent::indexAction();
    } else if ($module == 'sitestore' && $controller == 'admin-widgets' && $action == 'index') {
        foreach ($values as $key => $value) {
            if ($key != 'submit') {
                Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
            }
        }
    } else if ($module == 'sitestore' && $controller == 'admin-profilemaps' && $action == 'manage') {
        $this->view->paginator = $paginator = Zend_Paginator::factory($select);
    } else if ($module == 'sitestore' && $controller == 'admin-claim' && $action == 'processclaim') {
        $this->view->paginator = $paginator = Zend_Paginator::factory($select);
        $this->view->paginator->setItemCountPerPage(50);
        $this->view->paginator = $paginator->setCurrentPageNumber($store);
    } else if ($module == 'sitestore' && $controller == 'admin-settings' && $action == 'email') {
        Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestore_insightmail_time', $values['sitestore_insightmail_options']);
        $sitemailtemplates = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitemailtemplates');
        if (empty($sitemailtemplates)) {
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestore_header_color', $values['sitestore_header_color']);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestore_site_title', $values['sitestore_site_title']);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestore_title_color', $values['sitestore_title_color']);
        }
        Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestore_demo', $values['sitestore_demo']);
        Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestore_admin', $values['sitestore_admin']);
        $taskstable->update(array('processes' => $values['sitestore_insightemail']), array('title = ?' => 'Sitestore Insight Mail', 'plugin = ?' => 'Sitestore_Plugin_Task_InsightNotification'));
    } else if ($module == 'sitestore' && $controller == 'admin-settings' && $action == 'graph') {
        foreach ($values as $key => $value) {
            Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
        }
    } else if ($module == 'sitestore' && $controller == 'admin-claim' && $action == 'listclaimmember') {
        $row = $table->createRow();
        $row->user_id = $userid;
        $row->save();
    } else if ($module == 'sitestore' && $controller == 'admin-settings' && $action == 'adsettings') {
        foreach ($values as $key => $value) {
            if ($key != 'submit') {
                Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
            }
        }
    } else if ($module == 'sitestorealbum' && $controller == 'admin-manage' && $action == 'index') {
        $this->view->paginator = $paginator = Zend_Paginator::factory($select);
        $this->view->paginator->setItemCountPerPage(50);
        $this->view->paginator = $paginator->setCurrentPageNumber($store);
    } else if ($module == 'sitestorealbum' && $controller == 'admin-widgets' && $action == 'index') {
        foreach ($values as $key => $value) {
            if ($key != 'submit') {
                Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
            }
        }
    } else if ($module == 'sitestoreform' && $controller == 'admin-manage' && $action == 'index') {
        $this->view->paginator = $paginator = Zend_Paginator::factory($select);
        $this->view->paginator->setItemCountPerPage(100);
        $this->view->paginator = $paginator->setCurrentPageNumber($store);
    } else if ($module == 'sitestoreoffer' && $controller == 'admin-manage' && $action == 'index') {
        $this->view->paginator = $paginator = Zend_Paginator::factory($select);
        $this->view->paginator->setItemCountPerPage(50);
        $this->view->paginator = $paginator->setCurrentPageNumber($store);
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-settings' && $action == 'level') {
        if (empty($levelFlag)) {
            $permissionsTable->setAllowed('sitestoreproduct_product', $id, $otherSettings);
            $permissionsTable->setAllowed('sitestoreproduct_wishlist', $id, $wishlistSettings);
        } else {
            $permissionsTable->setAllowed('sitestoreproduct_product', $id, $fixed_values);
        }
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-settings' && $action == 'categories') {
        $row = $tableCategory->createRow();
        $row->setFromArray($values);
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-fields' && $action == 'index') {
        parent::indexAction();
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-profilemaps' && $action == 'map') {
        $category->profile_type = $values['profile_type'];
        $category->save();
        $tempCatFlag = true;
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-review' && $action == 'index') {
        $values = $form->getValues();
        foreach ($values as $key => $value) {
            Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
        }
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-fields-review' && $action == 'index') {
        parent::indexAction();
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-profilemaps-review' && $action == 'map') {
        $category->profile_type_review = $values['profile_type_review'];
        $category->save();
        $tempCatFlag = true;
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-ratingparameters' && $action == 'create') {
        $tableReviewParams = Engine_Api::_()->getDbtable('ratingparams', 'sitestoreproduct');
        foreach ($options as $option) {
            $row = $tableReviewParams->createRow();
            $row->category_id = $this->_getParam('category_id');
            $row->ratingparam_name = $option;
            $row->resource_type = 'sitestoreproduct_product';
            $row->save();
        }
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-manage' && $action == 'index') {
        $tempManageProductFlag = true;
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-settings' && $action == 'compare') {
        $compareSettingsTable->update($values, array('category_id = ?' => $compare_categories_id));
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-editors' && $action == 'manage') {
        $this->view->paginator = Zend_Paginator::factory($select);
        $this->view->paginator->setItemCountPerPage(50);
        $this->view->paginator->setCurrentPageNumber($page);
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-wishlist' && $action == 'manage') {
        $this->view->paginator = Zend_Paginator::factory($select);
        $this->view->paginator->setItemCountPerPage(100);
        $this->view->paginator->setCurrentPageNumber($page);
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-settings' && $action == 'form-search') {
        $this->view->searchForm = $tableSearchForm->fetchAll($select);
    } else if ($module == 'sitestoreproduct' && $controller == 'admin-settings' && $action == 'adsettings') {
        $values = $form->getValues();
        foreach ($values as $key => $value) {
            if ($key != 'submit' && $key != 'note') {
                Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
            }
        }
    } else if ($module == 'sitestorereview' && $controller == 'admin-manage' && $action == 'manage') {
        $this->view->paginator = $paginator = Zend_Paginator::factory($select);
        $this->view->paginator->setItemCountPerPage(50);
        $this->view->paginator = $paginator->setCurrentPageNumber($store);
    } else if ($module == 'sitestorereview' && $controller == 'admin-settings' && $action == 'widget') {
        foreach ($values as $key => $value) {
            if ($key != 'submit') {
                Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
            }
        }
    } else if ($module == 'sitestorevideo' && $controller == 'admin-manage' && $action == 'index') {
        $this->view->paginator = $paginator = Zend_Paginator::factory($select);
        $this->view->paginator->setItemCountPerPage(50);
        $this->view->paginator = $paginator->setCurrentPageNumber($store);
    } else if ($module == 'sitestorevideo' && $controller == 'admin-widgets' && $action == 'index') {
        foreach ($values as $key => $value) {
            if ($key != 'submit') {
                Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
            }
        }
    } else if ($module == 'sitestorelikebox' && $controller == 'admin-css' && $action == 'save') {
        if (!file_exists($basePath . '/original.' . $file)) {
            if (!copy($fullFilePath, $basePath . '/original.' . $file)) {
                $this->view->status = false;
                $this->view->message = Zend_Registry::get('Zend_Translate')->_('Could not create backup');
                return;
            }
            chmod($basePath . '/original.' . $file, 0777);
        }
    } else if ($module == 'sitestoredocument' && $controller == 'admin-widgets' && $action == 'index') {
        foreach ($values as $key => $value) {
            if ($key != 'submit') {
                Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
            }
        }
    } else if ($module == 'sitestoredocument' && $controller == 'admin-manage' && $action == 'index') {
        $this->view->paginator = $paginator = Zend_Paginator::factory($select);
        $this->view->paginator->setItemCountPerPage(50);
        $this->view->paginator = $paginator->setCurrentPageNumber($store);
    }
}
?>