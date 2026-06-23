<?php

$update_table = Engine_Api::_()->getDbtable('menuItems', 'core');
$update_name = $update_table->info('name');
$check_table = $update_table->select()
        ->from($update_name, array('id'))
        ->where('name = ?', 'core_admin_main_plugins_siteusercoverphoto');
$fetch_result = $check_table->query()->fetchAll();
if (!empty($fetch_result)) {
    $update_table->update(array('params' => '{"route":"admin_default","module":"siteusercoverphoto","controller":"settings"}'), array('name =?' => 'core_admin_main_plugins_siteusercoverphoto'));
}
$product_type = 'siteusercoverphoto';
$flagValue = $replace_container_temp = 0;
$baseProductType = @base64_encode($product_type);

$getHostTypeArray = array();
$getDbValuesArray = array(
    'siteusercoverphoto.getalbumtype' => 'user',
    'siteusercoverphoto.webcamtype' => true,
    'siteusercoverphoto.elementinfo' => 'enabled'
);
$requestListType = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteusercoverphoto.request.mod', false);
$siteusercoverphotoShowViewtype = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteusercoverphoto.isattempt', null);
if (empty($siteusercoverphotoShowViewtype) && !empty($requestListType)) {
    $viewAttampt = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteusercoverphoto.view.attempt', null);
    if (!empty($viewAttampt)) {
        $viewAttampt = @convert_uudecode($viewAttampt);
    }
    $this->view->viewAttapt = $viewAttampt;
    $getHostTypeArray = @unserialize($requestListType);
    $getHostTypeArray = @array_unique($getHostTypeArray);
}
$this->view->getHostTypeArray = $getHostTypeArray;
if (!empty($_POST['is_remove_note'])) {
    Engine_Api::_()->getApi('settings', 'core')->setSetting('siteusercoverphoto.request.mod', false);
    $this->view->getHostTypeArray = array();
}

$this->view->navigation = Engine_Api::_()->getApi('menus', 'core')->getNavigation('siteusercoverphoto_admin_main', array(), 'siteusercoverphoto_admin_main_settings');

$this->view->form = $form = new Siteusercoverphoto_Form_Admin_Global();

$plugin_auth_name = $product_type . '.navi.auth';
$navi_auth_value = Engine_Api::_()->getApi('settings', 'core')->getSetting($plugin_auth_name);
if (empty($navi_auth_value)) {
    $form->setDescription('');
    foreach ($beforeActivateRemoveElement as $removeElement) {
        $form->removeElement($removeElement);
    }
} else {
    foreach ($afterActivateRemoveElement as $removeElement) {
        $form->removeElement($removeElement);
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

$post_key_value = @trim($post_key_value);

// $post_key_value
$module_status = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('seaocore');
$file_path = APPLICATION_PATH . '/application/modules/Siteusercoverphoto/controllers/license/ilicense.php';
$module_like = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
$is_file_exist = file_exists($file_path);

if (empty($module_status)) {
    $replace_container_temp = '<a href="http://www.socialengineaddons.com/resources/socialengineaddons-core-plugin-free" target="_blank">The SocialEngineAddOns Core Plugin</a> is not installed on your site. Please download the latest version of this FREE plugin from your Client Area on <a href="http://www.socialengineaddons.com" target="_blank">SocialEngineAddOns</a>.';
} else {
    if ($post_key_value) {
        if (false && empty($is_file_exist)) {
            $string_exe = '';
            $enabled_module_str = '';
            $rss = Zend_Feed::import('http://www.socialengineaddons.com/plugins/feed');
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
            $module_like = '';
            if (!empty($_SERVER['HTTP_HOST'])) {
                $module_like = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
            }

            $group_value = $post_key_value;
            $group_value = trim($group_value);
            if (empty($navi_auth_value)) {
                $socialengineName = 'meraMODULE' . $product_type . 'plugin.php';
            } else {
                $socialengineName = 'simpleMODULE' . $product_type . 'plugin.php';
            }

            $c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
            $oposit_url = 'http://www.socialengineaddons.com/' . $socialengineName . '?checking=' . $group_value . '&surl=' . $c . '&type=' . $product_type . '&ptype=' . $string_exe;
            $plkjdu = 'ASDsdas';
            $brhuiwherwqnejwilq = 'http://demo.socialengineaddons.com/meraMODULE.php?ASDA=$plkjdu';
            if (empty($get_value)) {
                $group_module = $oposit_url;
                $ch = curl_init();
                $timeout = 0;
                curl_setopt($ch, CURLOPT_URL, $group_module);
                curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, $timeout);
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
            Engine_Api::_()->getApi('settings', 'core')->setSetting('siteusercoverphoto.isattempt', 0);
        } else {
            Engine_Api::_()->getApi('settings', 'core')->setSetting('siteusercoverphoto.isattempt', 1);
            include $file_path;
        }

        $flagDomain = $module_like . $post_key_value;
        $flagDomain = @md5($flagDomain);

        if (!empty($exe_status)) {
            curl_setopt($ch, CURLOPT_URL, $group_module);
            curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, $timeout);
        }

        Engine_Api::_()->getApi('settings', 'core')->setSetting('siteusercoverphoto.attempt.ltype', $flagDomain);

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
            } else {
                if (!empty($form->environment_mode) && (APPLICATION_ENV == 'production')) {
//                    $form->addError('Please enabled the "Development Mode" at your site before activate this plugin.');
//                    return;
                }
            }

            $siteusercoverphoto_values_array = array(
                'host_att' => $module_like,
                'auth_att' => 1,
                'is_att' => 1
            );
            $siteusercoverphoto_values_serialize = serialize($siteusercoverphoto_values_array);
            $siteusercoverphoto_values_encode = convert_uuencode($siteusercoverphoto_values_serialize);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('siteusercoverphoto.album.set', $siteusercoverphoto_values_encode);

            $siteusercoverphoto_view_attempt = convert_uuencode($module_like);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('siteusercoverphoto.view.attempt', $siteusercoverphoto_view_attempt);

            foreach ($getDbValuesArray as $key => $value) {
                Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
            }

            $dbObj = Zend_Db_Table_Abstract::getDefaultAdapter();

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

            if (empty($navi_auth_value)) {
                $PluOrder = explode('::', $get_value);
                if (!empty($PluOrder)) {
                    $PluOrder = $PluOrder[5 * 4 * 2 * 9 / 5 * 3 / 8 * 1 - 20 - 6];
                }
                $check_table = Engine_Api::_()->getDbtable('menuItems', 'core');
                $check_name = $check_table->info('name');
                $select = $check_table->select()
                        ->from($check_name, array('id'))
                        ->where('name = ?', 'core_admin_main_plugins_siteusercoverphoto');
                $queary_info = $select->query()->fetchAll();
                if (empty($queary_info)) {
                    $PluOrder = explode(';', $PluOrder);
                    foreach ($PluOrder as $sql) {
                        if (!empty($sql)) {
                            $sql = trim($sql);
                            $dbObj->query($sql);
                        }
                    }
                }

                include APPLICATION_PATH . '/application/modules/Siteusercoverphoto/controllers/license/widgetSettings.php';
                Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.navi.auth', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.isActivate', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.lsettings', $post_key_value);
                $refreshPage = true;
            }

            $coreSettings = Engine_Api::_()->getApi('settings', 'core');
            if ($this->getRequest()->isPost() && $form->isValid($this->getRequest()->getPost())) {
                $values = $form->getValues();
                if (array_key_exists('is_remove_note', $values)) {
                    unset($values['is_remove_note']);
                }

                if (array_key_exists('siteusercoverphoto_dummy', $values)) {
                    unset($values['siteusercoverphoto_dummy']);
                }

                if (array_key_exists('siteusercoverphoto_faq_tip', $values)) {
                    unset($values['siteusercoverphoto_faq_tip']);
                }

                if (array_key_exists('siteusercoverphoto_layout', $values))
                    unset($values['siteusercoverphoto_layout']);

                foreach ($values as $key => $value) {
                    if ($coreSettings->hasSetting($key))
                        $coreSettings->removeSetting($key);
                    $coreSettings->setSetting($key, $value);
                }

                $db = Engine_Db_Table::getDefaultAdapter();
                $coreContentTable = Engine_Api::_()->getDbtable('content', 'core');
                $coreContentTableName = $coreContentTable->info('name');
                $corePagesTable = Engine_Api::_()->getDbtable('pages', 'core');
                $corePagesTableName = $corePagesTable->info('name');
                $coreContentPageID = $corePagesTable->select()->from($corePagesTableName, array('page_id'))->where('name =?', 'user_profile_index')->query()->fetchColumn();


                if (array_key_exists('siteusercoverphoto_setlayout', $values) && (!empty($values['siteusercoverphoto_setlayout']))) {
                    $coreContentTable->delete(array('name =?' => 'siteusercoverphoto.user-profile-fields'));
                    $coreContentId = $coreContentTable->select()->from($coreContentTableName, array('content_id'))->where('page_id =?', $coreContentPageID)->where('name =?', 'left')->query()->fetchColumn();
                    $coreContentRightId = $coreContentTable->select()->from($coreContentTableName, array('content_id'))->where('page_id =?', $coreContentPageID)->where('name =?', 'right')->query()->fetchColumn();
                    if (!empty($coreContentId)) {
                        $coreContentName = $coreContentTable->select()->from($coreContentTableName, array('name'))->where('page_id =?', $coreContentPageID)->where('parent_content_id =?', $coreContentId)->query()->fetchAll();
                        foreach ($coreContentName as $widgetName) {
                            $coreContentTable->update(array('parent_content_id' => $coreContentRightId), array('name =?' => $widgetName['name']));
                        }
                        $coreContentTable->delete(array('name=?' => 'left', 'page_id =?' => $coreContentPageID));
                        $coreContentRow = $coreContentTable->createRow();
                        $coreContentRow->page_id = $coreContentPageID;
                        $coreContentRow->type = 'widget';
                        $coreContentRow->parent_content_id = $coreContentRightId;
                        $coreContentRow->name = 'siteusercoverphoto.user-profile-fields';
                        $coreContentRow->order = 1;
                        $coreContentRow->save();
                    }
                }

                if (array_key_exists('siteusercoverphoto_profile_layout', $_POST)) {
                    $coreContentTable->delete(array('name =?' => 'siteusercoverphoto.user-profile-fields'));
                    $siteusercoverphoto_profile_layout = $_POST['siteusercoverphoto_profile_layout'];
                    if ($siteusercoverphoto_profile_layout == 1) {
                        $current = 'left';
                        $prev = 'right';
                    } else {
                        $current = 'right';
                        $prev = 'left';
                    }
                    $coreContentTable->delete(array('name =?' => 'siteusercoverphoto.user-profile-fields'));
                    $coreContentName = $coreContentTable->select()->from($coreContentTableName, array('name', 'content_id', 'page_id'))->where('page_id =?', $coreContentPageID)->where('name in (?)', array('left', 'right'))->query()->fetchAll();
                    $count = count($coreContentName);
                    if ($count == 1) {
                        $coreContentRow = $coreContentTable->createRow();
                        $coreContentRow->page_id = $coreContentPageID;
                        $coreContentRow->type = 'widget';
                        $coreContentRow->parent_content_id = $coreContentName[0]['content_id'];
                        $coreContentRow->name = 'siteusercoverphoto.user-profile-fields';
                        $coreContentRow->order = 1;
                        $coreContentRow->save();
                        $coreContentCurrentColumn = $coreContentTable->select()->from($coreContentTableName, array('name'))->where('page_id =?', $coreContentPageID)->where('name =?', $prev)->query()->fetchColumn();
                        if ($coreContentCurrentColumn) {
                            $coreContentTable->update(array('name' => $current), array('name=?' => $prev, 'page_id =?' => $coreContentPageID));
                        }
                    }
                    Engine_Api::_()->getApi('settings', 'core')->setSetting('siteusercoverphoto.profile.layout', $siteusercoverphoto_profile_layout);
                }

                // $coreContentTable->delete(array('name =?' => 'user.profile-fields'));
                $coreContentTable->delete(array('name =?' => 'user.profile-status'));
                $coreContentTable->delete(array('name =?' => 'user.profile-photo'));
                $coreContentTable->delete(array('name =?' => 'user.profile-options'));
                $coreContentTable->delete(array('name =?' => 'facebookse.facebookse-userprofilelike'));
                $form->addNotice('Your changes have been saved.');
            }

            if (!empty($refreshPage)) {
                $this->_helper->redirector->gotoRoute(array('route' => 'admin-default'));
            }

            $replace_container_temp = false;
        } elseif (strstr($get_value, 'error')) {
            $replace_container_temp = str_replace('error::', '', $get_value);
            foreach ($getDbValuesArray as $key => $value) {
                Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $flagValue);
            }
        } else {
            $replace_container_temp = 'Reviews & Ratings license key is not valid';
            foreach ($getDbValuesArray as $key => $value) {
                Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $flagValue);
            }
        }
    }
}


if (!empty($replace_container_temp) || !empty($sitestore_error)) {
    $is_error = 1;
    $error = $replace_container_temp;
    $this->view->status = false;
    $error = Zend_Registry::get('Zend_Translate')->_($error);
    $sitestore_error = Zend_Registry::get('Zend_Translate')->_($sitestore_error);
    $facebookError = sprintf($facebookError, Zend_Controller_Front::getInstance()->getBaseUrl());

    $form->getDecorator('errors')->setOption('escape', false);
    if (!empty($error)) {
        $form->addError($error);
    }
    if (!empty($sitestore_error)) {
        $form->addError($sitestore_error);
    }
    return;
}
?>