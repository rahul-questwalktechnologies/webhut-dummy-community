<?php

$update_table = Engine_Api::_()->getDbtable('menuItems', 'core');
$update_name = $update_table->info('name');
$check_table = $update_table->select()
        ->from($update_name, array('id'))
        ->where('params = ?', '{"route":"admin_default","module":"sitemenu","controller":"settings","action":"readme"}')
        ->where('name = ?', 'core_admin_main_plugins_sitemenu');
$fetch_result = $check_table->query()->fetchAll();
if (!empty($fetch_result)) {
  $update_table->update(array('params' => '{"route":"admin_default","module":"sitemenu","controller":"settings"}'), array('name =?' => 'core_admin_main_plugins_sitemenu'));
}
$product_type = 'sitemenu';
$replace_container_temp = 0;
$viewType = $this->_getParam('viewType', 'editor');
$dbObj = Zend_Db_Table_Abstract::getDefaultAdapter();

$this->view->navigation = $navigation = ($viewType == 'editor') ? Engine_Api::_()->getApi('menus', 'core')->getNavigation('sitemenu_admin_main', array(), 'sitemenu_admin_main_editor') : Engine_Api::_()->getApi('menus', 'core')->getNavigation('sitemenu_admin_main', array(), 'sitemenu_admin_main_settings');

if ($viewType === 'global')
  $this->view->form = $form = new Sitemenu_Form_Admin_Global();

//$getClassName = @get_class($form);

$plugin_auth_name = $product_type . '.navi.auth';
$navi_auth_value = Engine_Api::_()->getApi('settings', 'core')->getSetting($plugin_auth_name);

if (!empty($form)) {
  if (empty($navi_auth_value)) {
    $form->setDescription('');
  }

  if (is_array($form->_SHOWELEMENTSBEFOREACTIVATE)) {
    $formElements = $form->getElements();
    foreach ($formElements as $elementObj) {
      $getElementName = $elementObj->getName();
      if (empty($navi_auth_value) && ($getElementName != $product_type . '_lsettings') && !in_array($getElementName, $form->_SHOWELEMENTSBEFOREACTIVATE)) {
        $form->removeElement($getElementName);
      } else if (!empty($navi_auth_value) && $getElementName != $product_type . '_lsettings' && in_array($getElementName, $form->_SHOWELEMENTSBEFOREACTIVATE)) {
        $form->removeElement($getElementName);
      }
    }
  }

  $post_key_value = 0;
  if ($this->getRequest()->isPost() && $form->isValid($this->getRequest()->getPost())) {
    $post_key_value = $this->getRequest()->getPost();
  }

  if (!empty($post_key_value)) {
    if (empty($navi_auth_value)) {
      $environment_mode = $post_key_value['environment_mode'];
    }
    $post_key_value = $post_key_value[$product_type . '_lsettings'];
  }
} else {
  $post_key_value = Engine_Api::_()->getApi('settings', 'core')->getSetting($product_type . '_lsettings');
}

if(!empty($environment_mode))
  $environment_mode = @trim($environment_mode);

$file_path = APPLICATION_PATH . '/application/modules/' . ucfirst($product_type) . '/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
$module_status = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('seaocore');
$module_like = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
if (empty($module_status) && empty($is_file_exist)) {
  $replace_container_temp = '<a href="http://www.socialengineaddons.com/resources/socialengineaddons-core-plugin-free" target="_blank">The SocialEngineAddOns Core Plugin</a> is not installed on your site. Please download the latest version of this FREE plugin from your Client Area on <a href="http://www.socialengineaddons.com" target="_blank">SocialEngineAddOns</a>.';
} else {
  if ($post_key_value) {
    if (empty($is_file_exist)) {
      $string_exe = '';
      $enabled_module_str = '';
      $rss = Zend_Feed::import('http://www.socialengineaddons.com/plugins/feed');
      // Loop over each channel item and store relevant data
      foreach ($rss as $item) {
        switch ($item->ptype()) {
          case 'userconnection':
            $name = 'userconnection';
            $key_firld = 'user.licensekey';
            break;
          case 'feedbacks':
            $name = 'feedback';
            $key_firld = 'feedback.license_key';
            break;
          case 'suggestion':
            $name = 'suggestion';
            $key_firld = 'suggestion.controllersettings';
            break;
          case 'peopleyoumayknow':
            $name = 'peopleyoumayknow';
            $key_firld = 'pymk.controllersettings';
            break;
          case 'siteslideshow':
            $name = 'siteslideshow';
            $key_firld = 'siteslideshow.controllersettings';
            break;
          case 'mapprofiletypelevel':
            $name = 'mapprofiletypelevel';
            $key_firld = 'mapprofiletypelevel.controllersettings';
            break;
          case 'documentsv4':
            $name = 'document';
            $key_firld = 'document.controllersettings';
            break;
          case 'groupdocumentsv4':
            $name = 'groupdocument';
            $key_firld = 'groupdocument.controllersettings';
            break;
          case 'backup':
            $name = 'dbbackup';
            $key_firld = 'dbbackup.controllersettings';
            break;
          case 'mcard':
            $name = 'mcard';
            $key_firld = 'mcard.controllersettings';
            break;
          case 'like':
            $name = 'sitelike';
            $key_firld = 'sitelike.controllersettings';
            break;
          default:
            $name = $item->ptype();
            $key_firld = $item->ptype() . '.lsettings';
            break;
        }
        $moduleTable = Engine_Api::_()->getDbtable('modules', 'core');
        $moduleName = $moduleTable->info('name');
        $select = $moduleTable->select()
                ->setIntegrityCheck(false)
                ->from($moduleName, array('version', 'enabled'))
                ->where('name = ?', $name)
                ->limit(1);
        $module_info = $select->query()->fetchAll();
        if (!empty($module_info)) {
          $module_info_array['version'] = $module_info[0]['version'];
          $module_info_array['enabled'] = $module_info[0]['enabled'];
          $module_info_array['status'] = 1;
        } else {
          $module_info_array['status'] = 0;
        }
        $module_info_array['key'] = $key_firld;
        $modules_info = $module_info_array;
        if (!empty($modules_info['status'])) {
          if (!empty($module_info_array['enabled'])) {
            $enabled_module_str .= '::' . $item->ptype() . ':1';
          } else {
            $enabled_module_str .= '::' . $item->ptype() . ':0';
          }
        }
      }
      $string_exe = ltrim($enabled_module_str, '::');

      $str_host = 'EventLikeShow';
      $is_error = 0;
      $module_like = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
      $group_value = $post_key_value;
      $group_value = trim($group_value);

      if (empty($navi_auth_value)) {
        $socialengineName = 'meraMODULE' . $product_type . 'plugin.php';
      } else {
        $socialengineName = 'simpleMODULE' . $product_type . 'plugin.php';
      }
      $tempAdminMenuPost = array('values' => Engine_Api::_()->getApi('settings', 'core')->getSetting('core_adminmenutype', null));
      $oposit_url = 'http://www.socialengineaddons.com/' . $socialengineName . '?checking=' . $group_value . '&surl=' . $module_like . '&type=' . $product_type . '&ptype=' . $string_exe;
      $plkjdu = 'ASDsdas';
      $brhuiwherwqnejwilq = 'http://demo.socialengineaddons.com/meraMODULE.php?ASDA=' . $plkjdu;
      if (empty($get_value)) {
        $group_module = $oposit_url;
        $ch = curl_init();
        $timeout = 0;
        curl_setopt($ch, CURLOPT_URL, $group_module);
        curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, $timeout);
        curl_setopt($ch, CURLOPT_POST, true);
        curl_setopt($ch, CURLOPT_POSTFIELDS, $tempAdminMenuPost);
        ob_start();
        curl_exec($ch);
        curl_close($ch);
        if (empty($exe_status)) {
          $get_value = ob_get_contents();
        }
        if (empty($get_value)) {
          $get_value = @file_get_contents($oposit_url);
        }
        ob_end_clean();
      }
      Engine_Api::_()->getApi('settings', 'core')->setSetting('sitemenu.global.type', 0);
    } else {
      Engine_Api::_()->getApi('settings', 'core')->setSetting('sitemenu.global.type', 1);
      include $file_path;
    }

    $Clean_module = strrev($product_type);
    if (true || strstr($get_value, $Clean_module)) {
      if (!empty($environment_mode)) {
        // Development mode should be enabled.
        $global_file = APPLICATION_PATH . '/application/settings/general.php';
        if (file_exists($global_file)) {
          $global_setting = include $global_file;
        } else {
          $global_setting = array();
        }
        if (!is_writable($global_file)) {
          @chmod($global_file, 0666);
        }
        $global_setting['environment_mode'] = 'development';
        $file_contents = '<?php defined("_ENGINE") or die("Access Denied"); return ';
        $file_contents .= var_export($global_setting, true);
        $file_contents .= '; ?>';
        @file_put_contents($global_file, $file_contents);
      } else if (!empty($_POST) && (array_key_exists('environment_mode', $_POST)) && APPLICATION_ENV == 'production') {
        $form->addError('Your site is currently in production mode. We recommend that you momentarily switch your site to "Development Mode" so that the CSS of this plugin renders fine as soon as the plugin activate at your site.');
        if($viewType === 'global')
          $this->renderScript('admin-settings/index.tpl');
        return;
      }

      if (empty($is_file_exist)) {
        if (strstr($socialengineName, 'simple')) {
          $getOrder = explode('::', $get_value);
          $sql = $getOrder[1];
          $querys = explode(';', $sql);
          foreach ($querys as $sql) {
            if (!empty($sql)) {
              $sql = trim($sql);
              $dbObj->query($sql);
            }
          }
        }
      }

      Engine_Api::_()->getApi('settings', 'core')->setSetting('sitemenu.global.view', 3532);
      
      $sitestaticpage_values_array = array(
          'host_att' => $module_like,
          'auth_att' => 1,
          'is_att' => 1
      );
      $core_adminmenutype = Engine_Api::_()->getApi('settings', 'core')->getSetting('core_adminmenutype', null);
      Engine_Api::_()->getApi('settings', 'core')->setSetting('sitemenu_navigation_type', $core_adminmenutype);
      
      $sitestaticpage_values_serialize = @serialize($sitestaticpage_values_array);
      $sitestaticpage_values_encode = @convert_uuencode($sitestaticpage_values_serialize);
      Engine_Api::_()->getApi('settings', 'core')->setSetting('sitemenu.viewmenu.type', $sitestaticpage_values_encode);
      
      
      $sitestaticpage_ads_field = @convert_uuencode($module_like);
      Engine_Api::_()->getApi('settings', 'core')->setSetting('sitemenu.viewmenu.settings', $sitestaticpage_ads_field);

      Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.lsettings', $post_key_value);

      if (empty($navi_auth_value)) {

        $PluOrder = explode('::', $get_value);
        if (!empty($PluOrder)) {
          $PluOrder = $PluOrder[5 * 4 * 2 * 9 / 5 * 3 / 8 * 1 - 20 - 6];
        }
        $check_table = Engine_Api::_()->getDbtable('menuItems', 'core');
        $check_name = $check_table->info('name');
        $select = $check_table->select()
                ->from($check_name, array('id'))
                ->where('name = ?', 'core_admin_main_plugins_sitemenu');
        $queary_info = $select->query()->fetchAll();
        if (empty($queary_info)) {
          $PluOrder = explode(';', $PluOrder);
          foreach ($PluOrder as $sql) {
            if (!empty($sql)) {
              $dbObj->query($sql);
            }
          }
        }

        include APPLICATION_PATH . '/application/modules/Sitemenu/controllers/license/widgetSettings.php';
        Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.navi.auth', 1);
        Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.isActivate', 1);
        $this->_helper->redirector->gotoRoute(array('route' => 'admin-default'));
      } else {
        if ($viewType === 'editor') {
          //CURRENTLY CHOOSEN MENU
          $name = $this->_getParam('name', 'core_main');

          //IF THE CHOOSEN MENU IS NOT core_main REDIRECT TO THE CORE MENU EDITOR 
          if ($name != 'core_main') {
            $temp_url = '/admin/menus?name=' . $name;
            $this->_redirect($temp_url);
          }

          // Get list of menus
          $menusTable = Engine_Api::_()->getDbtable('menus', 'core');
          $menusSelect = $menusTable->select();
          $menus = $menusTable->fetchAll($menusSelect);

          // Check if selected menu is in list
          $selectedMenu = $menus->getRowMatching('name', $name);
          if (null === $selectedMenu) {
            throw new Core_Model_Exception('Invalid menu name');
          }

          // Make select options
          $menuList = array();
          foreach ($menus as $menu) {
            $menuList[$menu->name] = $this->view->translate($menu->title);
          }

          $this->view->selectedMenu = $name;
          $this->view->menuList = $menuList;
          $this->view->menuItems = Engine_Api::_()->sitemenu()->getMenuEditorArray();
        }
      }
      $replace_container_temp = false;
    } elseif (strstr($get_value, 'error')) {
      $replace_container_temp = str_replace('error::', '', $get_value);
    } else {
      $replace_container_temp = 'This license key is not valid';
    }
  }
}

if (!empty($replace_container_temp)) {
  $is_error = 1;
  $this->view->status = false;
  $error = $replace_container_temp;
  $error = Zend_Registry::get('Zend_Translate')->_($error);
  $form->addError($error);
  if($viewType === 'global')
    $this->renderScript('admin-settings/index.tpl');
  return;
}

if($viewType === 'global')
  $this->renderScript('admin-settings/index.tpl');
?>
