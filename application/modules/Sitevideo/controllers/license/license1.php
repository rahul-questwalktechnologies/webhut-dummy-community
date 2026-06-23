<?php

$update_table = Engine_Api::_()->getDbtable('menuItems', 'core');
$update_name = $update_table->info('name');
$check_table = $update_table->select()
        ->from($update_name, array('id'))
        ->where('params = ?', '{"route":"admin_default","module":"sitevideo","controller":"settings","action":"readme"}')
        ->where('name = ?', 'core_admin_main_plugins_sitevideo');
$fetch_result = $check_table->query()->fetchAll();
if (!empty($fetch_result)) {
    $update_table->update(array('params' => '{"route":"admin_default","module":"sitevideo","controller":"settings"}'), array('name =?' => 'core_admin_main_plugins_sitevideo'));
}
$product_type = 'sitevideo';
$sub_product_type = 'sitevideointegration';
$replace_container_temp = 0;
$tempExtensionIlicenseKeysArray = $tempExtensionLicenseKeysArray = array();

if (!empty($_POST[$product_type . '_lsettings']))
    $_POST[$product_type . '    _lsettings'] = @trim($_POST[$product_type . '_lsettings']);

if (!empty($_POST[$sub_product_type . '_lsettings']))
    $_POST[$sub_product_type . '    _lsettings'] = @trim($_POST[$sub_product_type . '_lsettings']);

$this->view->navigation = $navigation = Engine_Api::_()->getApi('menus', 'core')->getNavigation('sitevideo_admin_main', array(), 'sitevideo_admin_main_settings');
$this->view->navigationGeneral = $navigation = Engine_Api::_()->getApi('menus', 'core')->getNavigation('sitevideo_admin_main_settings', array(), 'sitevideo_admin_main_general_settings');
$this->view->form = $form = new Sitevideo_Form_Admin_Global();
$this->view->isModsSupport = Engine_Api::_()->sitevideo()->isModulesSupport();

$dbObj = Zend_Db_Table_Abstract::getDefaultAdapter();

//$sitestaticpage_server_name = '';
$getClassName = @get_class($form);

$plugin_auth_name = $product_type . '.navi.auth';
$navi_auth_value = Engine_Api::_()->getApi('settings', 'core')->getSetting($plugin_auth_name);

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

    if (isset($post_key_value['sitevideo_lsettings']) && !empty($post_key_value['sitevideo_lsettings'])) {
        $tempExtensionLicenseKeysArray[$product_type] = array('ptype' => 'sitevideo', 'key' => @trim($post_key_value['sitevideo_lsettings']));
    }

    if (isset($post_key_value[$sub_product_type . '_lsettings']) && !empty($post_key_value[$sub_product_type . '_lsettings'])) {
        $tempExtensionLicenseKeysArray[$sub_product_type] = array('ptype' => 'sitevideointegration', 'key' => @trim($post_key_value['sitevideointegration_lsettings']));
    }
}

$post_key_value = $post_key_value[$product_type . '_lsettings'];
$post_key_value = @trim($post_key_value);

$file_path = APPLICATION_PATH . '/application/modules/' . ucfirst($product_type) . '/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);

$extensionLicensePostValues = !empty($tempExtensionLicenseKeysArray) ? array('postValues' => @serialize($tempExtensionLicenseKeysArray), 'values' => Engine_Api::_()->getApi('settings', 'core')->getSetting('core_adminmenutype', null)) : array();

$module_status = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('seaocore');
$module_like = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
if (empty($module_status) && empty($is_file_exist)) {
    $replace_container_temp = '<a href="http://www.socialengineaddons.com/resources/socialengineaddons-core-plugin-free" target="_blank">The SocialEngineAddOns Core Plugin</a> is not installed on your site. Please download the latest version of this FREE plugin from your Client Area on <a href="http://www.socialengineaddons.com" target="_blank">SocialEngineAddOns</a>.';
} else {
    if ($post_key_value) {
        if (false && empty($is_file_exist)) {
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
                curl_setopt($ch, CURLOPT_POSTFIELDS, $extensionLicensePostValues);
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
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitevideo.global.type', 0);
        } else {
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitevideo.global.type', 1);
            include $file_path;
        }

        $Clean_module = strrev($product_type);
        if (true || strstr($get_value, $Clean_module)) {
            if (!empty($environment_mode)) {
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
            } else if ((array_key_exists('environment_mode', $_POST)) && APPLICATION_ENV == 'production') {
//                $form->addError('Your site is currently in production mode. We recommend that you momentarily switch your site to "Development Mode" so that the CSS of this plugin renders fine as soon as the plugin activate at your site.');
//                return;
            }

//            if (empty($is_file_exist)) {
//                if (strstr($socialengineName, 'simple')) {
//                    $getOrder = explode('::', $get_value);
//                    $sql = $getOrder[1];
//                    $querys = explode(';', $sql);
//                    foreach ($querys as $sql) {
//                        if (!empty($sql)) {
//                            $sql = trim($sql);
//                            $dbObj->query($sql);
//                        }
//                    }
//                }
//            }
//            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitevideo.global.view', 8971);

            $sitestaticpage_values_array = array(
                'host_att' => $module_like,
                'auth_att' => 1,
                'is_att' => 1
            );
            $core_adminmenutype = Engine_Api::_()->getApi('settings', 'core')->getSetting('core_adminmenutype', null);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitevideo.navigate.info', $core_adminmenutype);

            $sitestaticpage_values_serialize = @serialize($sitestaticpage_values_array);
            $sitestaticpage_values_encode = @convert_uuencode($sitestaticpage_values_serialize);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitevideo.viewtypeinfo.type', $sitestaticpage_values_encode);

            $sitestaticpage_ads_field = @convert_uuencode($module_like);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitevideo.viewtypeinfo.settings', $sitestaticpage_ads_field);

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
                        ->where('name = ?', 'core_admin_main_plugins_sitevideo');
                $queary_info = $select->query()->fetchAll();
                if (empty($queary_info)) {
                    $PluOrder = explode(';', $PluOrder);
                    foreach ($PluOrder as $sql) {
                        if (!empty($sql)) {
                            $dbObj->query($sql);
                        }
                    }
                }

                include APPLICATION_PATH . '/application/modules/Sitevideo/controllers/license/widgetSettings.php';
                Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.navi.auth', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.isActivate', 1);
                $this->_helper->redirector->gotoRoute(array('route' => 'admin-default'));
            } else {
                if ($this->getRequest()->isPost() && $form->isValid($this->getRequest()->getPost())) {
                    $values = $form->getValues();
                    $settings = Engine_Api::_()->getApi('settings', 'core');

                    if (array_key_exists('sitevideo_videolightbox_show', $values)) {
                        unset($values['sitevideo_videolightbox_show']);
                    }

                    if (isset($values['sitevideo_lsettings'])) {
                        $values['sitevideo_lsettings'] = trim($values['sitevideo_lsettings']);
                    }

                    if (isset($values['sitevideo_category_enabled']))
                        Engine_Api::_()->getDbtable('menuItems', 'core')->update(array('enabled' => $values['sitevideo_category_enabled']), array('name = ?' => 'sitevideo_main_categories'));

                    foreach ($values as $key => $value) {
                        $settings->setSetting($key, $value);
                    }
                    $form->addNotice('Your changes have been saved.');
                }
            }
            $replace_container_temp = false;
        } elseif (strstr($get_value, 'error')) {
            $tempGetValue = str_replace('error::', '', $get_value);
            $replace_container_temp = @explode('::|::', $tempGetValue);
        } else {
            if (!empty($tempExtensionLicenseKeysArray)) {
              foreach ($tempExtensionLicenseKeysArray as $values) {
                if ($values['ptype'] == 'sitevideo')
                  $pluginTitle = 'Advanced Videos / Channels / Playlists Plugin';
                else if ($values['ptype'] == 'sitevideointegration')
                  $pluginTitle = 'Advanced Videos - Pages, Businesses, Groups, Multiple Listing Types, Events, Stores, etc Extension';

                $replace_container_temp[] = 'License key for ‘' . $pluginTitle . '’ is not valid. Please check your key again or contact SocialEngineAddOns support.';
              }
            }
        }
    }
}


if (!empty($replace_container_temp)) {
    $errorsArray = array();
    if (!is_array($replace_container_temp))
        $errorsArray[] = $replace_container_temp;
    else
        $errorsArray = $replace_container_temp;

    foreach ($errorsArray as $error) {
        $is_error = 1;
        $this->view->status = false;
        $form->getDecorator('errors')->setOption('escape', false);
        $error = Zend_Registry::get('Zend_Translate')->_($error);
        $form->addError($error);
    }
    return;
}
?>
