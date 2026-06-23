<?php

$module_name = 'siteeventticket';
$pymk_key_check = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteeventticket.lsettings');
$coreAdminMenuItems = Engine_Api::_()->getApi('settings', 'core')->getSetting('core_adminmenutype', 0);
$tempAdminMenuPost = array('menuItems' => $coreAdminMenuItems);
$file_path = APPLICATION_PATH . '/application/modules/' . @ucfirst($module_name) . '/controllers/license/ilicense.php';
$is_file_exist = @file_exists($file_path);
if ( false && empty($is_file_exist) ) {
  $key = $pymk_key_check;
  $keyValue = trim($key);
  $module_file_name = 'classmodule' . $module_name . 'plugin.php';
  $c = @str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
  $oposit_url = 'http://www.socialengineaddons.com/' . $module_file_name . '?checking=' . $keyValue . '&surl=' . $c . '&type=' . $module_name;
  if ( empty($get_value) ) {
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
    if ( empty($get_value) ) {
      $get_value = @file_get_contents($oposit_url);
    }
  }
} else {
  $get_value = '';
}

$Clean_module = strrev('error' . $module_name);
if ( true || !@strstr($get_value, $Clean_module) ) {
  $front = Zend_Controller_Front::getInstance();
  $module = $front->getRequest()->getModuleName();
  $controller = $front->getRequest()->getControllerName();
  $action = $front->getRequest()->getActionName();

  if ( !@strstr($get_value, $Clean_module) && $module == 'siteeventticket' && $controller == 'admin-settings' && $action == 'index' ) {
    foreach ( $values as $key => $value ) {
      if ( $key != 'save' ) {
        Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
      }
    }
  } else if ( !@strstr($get_value, $Clean_module) && $module == 'siteeventticket' && $controller == 'admin-settings' && $action == 'format' ) {
    $values = $form->getValues();
    //RESET TO DEFAULT
    if ( isset($_POST['default']) && Engine_Api::_()->getApi('settings', 'core')->getSetting("siteeventticket_format_bodyhtml_" . $values['language']) ) {
      Engine_Api::_()->getApi('settings', 'core')->removeSetting("siteeventticket_format_bodyhtml_" . $values['language']);
      Engine_Api::_()->getApi('settings', 'core')->setSetting("siteeventticket_format_bodyhtml_" . $values['language'], $content);
    } else {
      foreach ( $values as $key => $value ) {
        if ( $key != 'submit' && $key != 'default' && $key != 'dummy_text' && $key != 'siteeventticket_adsimage' ) {
          if ( empty($value) ) {
            $value = $content;
          }
          Engine_Api::_()->getApi('settings', 'core')->setSetting("siteeventticket_format_" . $key . "_" . $values['language'], $value);
        } elseif ( $key == 'siteeventticket_adsimage' ) {
          Engine_Api::_()->getApi('settings', 'core')->setSetting("siteeventticket_adsimage", $value);
        }
      }
    }
  } else if ( !@strstr($get_value, $Clean_module) && $module == 'siteeventticket' && $controller == 'admin-settings' && $action == 'payment' ) {
    foreach ( $values as $key => $value ) {
      if ( $key != 'submit' ) {
        Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
      }
    }
  } else if ( !@strstr($get_value, $Clean_module) && $module == 'siteeventticket' && $controller == 'admin-settings' && $action == 'tax' ) {
    $values = $form->getValues();
    foreach ( $values as $key => $value ) {
      if ( $key != 'save' ) {
        Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
      }
    }
  } else if ( !@strstr($get_value, $Clean_module) && $module == 'siteeventpaid' && $controller == 'admin-package' && $action == 'index' ) {
    $this->view->paginator = $paginator = Zend_Paginator::factory($select);
    $paginator->setCurrentPageNumber($this->_getParam('page', 1));
  } else if ( !@strstr($get_value, $Clean_module) && $module == 'siteeventpaid' && $controller == 'admin-payment' && $action == 'index' ) {
    $this->view->paginator = $paginator = Zend_Paginator::factory($transactionSelect);
    $paginator->setCurrentPageNumber($this->_getParam('page', 1));
  } else if ( !@strstr($get_value, $Clean_module) && $module == 'siteeventticket' && $controller == 'admin-manage' && $action == 'commission' ) {
    $this->view->paginator = Engine_Api::_()->getDbtable('orders', 'siteeventticket')->getEventCommissionAmountDetailPaginator($values);
  } else if ( !@strstr($get_value, $Clean_module) && $module == 'siteeventticket' && $controller == 'admin-report' && $action == 'index' ) {
    $this->view->tempReportForm = true;
  } else if ( !@strstr($get_value, $Clean_module) && $module == 'siteeventticket' && $controller == 'admin-manage' && $action == 'index' ) {
    $this->view->paginator = Zend_Paginator::factory($select);
    $this->view->paginator->setItemCountPerPage(50);
    $this->view->paginator = $this->view->paginator->setCurrentPageNumber($page);
  } else if ( !@strstr($get_value, $Clean_module) && $module == 'siteeventticket' && $controller == 'admin-manage' && $action == 'orders' ) {
    $this->view->paginator = Zend_Paginator::factory($select);
    $this->view->paginator->setItemCountPerPage(20);
    $this->view->paginator = $this->view->paginator->setCurrentPageNumber($page);
  } else if ( !@strstr($get_value, $Clean_module) && $module == 'siteeventticket' && $controller == 'admin-coupon' && $action == 'index' ) {
    foreach ( $values as $key => $value ) {
      if ( $key != 'submit' ) {
        Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
      }
    }
  }
}
?>