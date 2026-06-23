<?php

$list_key_check = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereview.lsettings');
$file_path = APPLICATION_PATH . '/application/modules/Sitereview/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
$get_value = '';
if (false && empty($is_file_exist)) {
    $key = $list_key_check;
    $keyValue = trim($key);
    $module_file_name = 'classmodulesitereviewplugin.php';
    $c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
    $oposit_url = 'http://www.socialengineaddons.com/' . $module_file_name . '?checking=' . $keyValue . '&surl=' . $c . '&type=sitereview';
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
$Clean_module = strrev('errorsitereview');
if (true || !@strstr($get_value, $Clean_module)) {
    $front = Zend_Controller_Front::getInstance();
    $module = $front->getRequest()->getModuleName();
    $controller = $front->getRequest()->getControllerName();
    $action = $front->getRequest()->getActionName();

    if ($module == 'sitereview' && $controller == 'admin-general' && $action == 'listing-types') {
        $titleSingular = $listingType->title_singular;
        $titlePlural = $listingType->title_plural;

        if (!$values['translation_file']) {
            unset($values['language_phrases']);
        }
        $listingType->setFromArray($values);
        $listingType->save();
    } else if ($module == 'sitereview' && $controller == 'admin-settings' && $action == 'level-type') {
        if (empty($levelFlag)) {
            $permissionsTable->setAllowed('sitereview_listing', $id, $otherSettings);
            $permissionsTable->setAllowed('sitereview_wishlist', $id, $wishlistSettings);
        } else {
            $permissionsTable->setAllowed('sitereview_listing', $id, $fixed_values);
        }
    } else if ($module == 'sitereview' && $controller == 'admin-settings' && $action == 'categories') {
        $listinTypeCategoryInfo = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereviewlistingtype.cat.info', 0);
        if (!empty($listinTypeCategoryInfo)) {
            $row = $tableCategory->createRow();
            $row->setFromArray($values);
        } else {
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitereviewlistingtype.type.info', 0);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitereviewlistingtype.mod.type', 0);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitereviewlistingtype.list.create', 0);
        }
    } else if ($module == 'sitereview' && $controller == 'admin-fields' && $action == 'index') {
        parent::indexAction();
    } else if ($module == 'sitereview' && $controller == 'admin-profilemaps' && $action == 'map') {
        $category->profile_type = $values['profile_type'];
        $category->save();
        $tempCatFlag = true;
    } else if ($module == 'sitereview' && $controller == 'admin-review' && $action == 'index') {
        $values = $form->getValues();
        foreach ($values as $key => $value) {
            Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
        }
    } else if ($module == 'sitereview' && $controller == 'admin-fields-review' && $action == 'index') {
        parent::indexAction();
    } else if ($module == 'sitereview' && $controller == 'admin-profilemaps-review' && $action == 'map') {
        $category->profile_type_review = $values['profile_type_review'];
        $category->save();
        $tempCatFlag = true;
    } else if ($module == 'sitereview' && $controller == 'admin-ratingparameters' && $action == 'create') {
        $tableReviewParams = Engine_Api::_()->getDbtable('ratingparams', 'sitereview');
        foreach ($options as $option) {
            $row = $tableReviewParams->createRow();
            $row->category_id = $this->_getParam('category_id');
            $row->ratingparam_name = $option;
            $row->resource_type = 'sitereview_listing';
            $row->save();
        }
    } else if ($module == 'sitereview' && $controller == 'admin-manage' && $action == 'index') {
        $tempManageListingFlag = true;
    } else if ($module == 'sitereview' && $controller == 'admin-settings' && $action == 'compare') {
        $compareSettingsTable->update($values, array('category_id = ?' => $compare_categories_id));
    } else if ($module == 'sitereview' && $controller == 'admin-editors' && $action == 'manage') {
        $this->view->paginator = Zend_Paginator::factory($select);
        $this->view->paginator->setItemCountPerPage(50);
        $this->view->paginator->setCurrentPageNumber($page);
    } else if ($module == 'sitereview' && $controller == 'admin-wishlist' && $action == 'manage') {
        $this->view->paginator = Zend_Paginator::factory($select);
        $this->view->paginator->setItemCountPerPage(100);
        $this->view->paginator->setCurrentPageNumber($page);
    } else if ($module == 'sitereview' && $controller == 'admin-where-to-buy' && $action == 'index') {
        $this->view->list = Engine_Api::_()->getItemTable('sitereview_wheretobuy')->getList();
    } else if ($module == 'sitereview' && $controller == 'admin-where-to-buy' && $action == 'add') {
        $wheretobuy = $table->createRow();
        $wheretobuy->setFromArray($values);
        $wheretobuy->save();
    } else if ($module == 'sitereview' && $controller == 'admin-settings' && $action == 'form-search') {
        $this->view->searchForm = $tableSearchForm->fetchAll($select);
    } else if ($module == 'sitereview' && $controller == 'admin-settings' && $action == 'adsettings') {
        $values = $form->getValues();
        foreach ($values as $key => $value) {
            if ($key != 'submit' && $key != 'note') {
                Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
            }
        }
    } else if ($module == 'sitereviewlistingtype' && $controller == 'admin-listingtypes' && $action == 'manage') {
        $listingTypeListCreate = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereviewlistingtype.list.create', 0);
        if (!empty($listingTypeListCreate)) {
            $select = $listingTypeTable->select()->order('order ASC');
            $this->view->listingTypes = $listingTypeTable->fetchAll($select);
            $this->view->showListingTypeLink = true;
        } else {
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitereviewlistingtype.type.info', 0);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitereviewlistingtype.mod.type', 0);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitereviewlistingtype.cat.info', 0);
        }
    } else if ($module == 'sitereviewpaidlisting' && $controller == 'admin-package' && $action == 'create') {
        $package = $packageTable->createRow();
        $package->setFromArray($values);
        $package->save();
    } else if ($module == 'sitereviewpaidlisting' && $controller == 'admin-package' && $action == 'edit') {
        $package->setFromArray($values);
        $package->save();
    }
}
?>
