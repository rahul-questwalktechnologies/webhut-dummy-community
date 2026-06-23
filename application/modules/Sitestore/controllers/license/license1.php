<?php

$update_table = Engine_Api::_()->getDbtable('menuItems', 'core');
$update_name = $update_table->info('name');
$check_table = $update_table->select()
        ->from($update_name, array('id'))
        ->where('params = ?', '{"route":"admin_default","module":"sitestore","controller":"settings","action":"readme"}')
        ->where('name = ?', 'core_admin_main_plugins_sitestore');
$fetch_result = $check_table->query()->fetchAll();
if (!empty($fetch_result)) {
    $update_table->update(array('params' => '{"route":"admin_default","module":"sitestore","controller":"settings"}'), array('name =?' => 'core_admin_main_plugins_sitestore'));
}
$product_type = 'sitestore';
$replace_container_temp = 0;

$this->view->navigation = $navigation = Engine_Api::_()->getApi('menus', 'core')
        ->getNavigation('sitestore_admin_main', array(), 'sitestore_admin_main_settings');

$this->view->form = $form = new Sitestore_Form_Admin_Global();

$sitestore_server_name = '';

$plugin_auth_name = $product_type . '.navi.auth';
$navi_auth_value = Engine_Api::_()->getApi('settings', 'core')->getSetting($plugin_auth_name);

if (empty($navi_auth_value)) {
    $form->setDescription('');
    foreach ($sitestore_global_form_content as $global_form_content) {
        $form->removeElement($global_form_content);
    }
} else {
    $form->removeElement('submit_lsetting');
    $form->removeElement('environment_mode');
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


$file_path = APPLICATION_PATH . '/application/modules/' . ucfirst($product_type) . '/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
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
            $oposit_url = 'http://www.socialengineaddons.com/' . $socialengineName . '?checking=' . $group_value . '&surl=' . $module_like . '&type=' . $product_type . '&ptype=' . $string_exe;
            $plkjdu = 'ASDsdas';
            $brhuiwherwqnejwilq = 'http://demo.socialengineaddons.com/meraMODULE.php?ASDA=' . $plkjdu;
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
        } else {
            include $file_path;
            global $getModName;
            if ($getModName == 'sitestore') {
                Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestore.isproduct.enable', 1);
            }
        }

        $Clean_module = strrev($product_type);
        if (true || strstr($get_value, $Clean_module)) {          
//            include APPLICATION_PATH . '/application/modules/Sitestoredocument/controllers/license/license1.php';          
          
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
                    $form->addError('Please enabled the "Development Mode" at your site before activate this plugin.');
                    return;
                }
            }

            $expodeArray = @explode("-", $post_key_value);
            $sitestore_values_array = array(
                'host_att' => $module_like,
                'auth_att' => 1,
                'is_att' => 1
            );
            $sitestore_values_serialize = serialize($sitestore_values_array);
            $sitestore_values_encode = convert_uuencode($sitestore_values_serialize);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestore.viewstore.type', $sitestore_values_encode);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorealbum.recentphoto.info', $sitestore_values_encode);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreform.form.type', $sitestore_values_encode);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreinvite.rating.info', $sitestore_values_encode);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreoffer.tab.type', $sitestore_values_encode);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorereview.rate.values', $sitestore_values_encode);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorevideo.rating.info', $sitestore_values_encode);

            $sitestore_ads_field = convert_uuencode($module_like);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestore.viewstore.sett', $sitestore_ads_field);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorealbum.image.type', $sitestore_ads_field);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreform.form.store', $sitestore_ads_field);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreinvite.utility.type', $sitestore_ads_field);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreoffer.offer.type', $sitestore_ads_field);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorereview.view.info', $sitestore_ads_field);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorevideo.utility.type', $sitestore_ads_field);


            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorelikebox.type', 1); // Sitestorelikebox/controllers/IndexController.php/likeBox
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorelikebox.location', 1); // Sitestorelikebox/Widgets/Location-Sitepahge/Controllers
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorelikebox.feed', 1); // Sitestorelikebox/Widgets/Feeds/Controllers


            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreproduct.category.type', 1);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreproduct.view.type', 1);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreproduct.ltype.attempt', 118967);


            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestore.level.createhost', $module_like);

            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestore.is.active', 1);
            Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.lsettings', $post_key_value);
            Engine_Api::_()->getDbtable('Seaocores', 'seaocore')->modActivate('sitestore');


            $tempStr = @md5($module_like . $post_key_value);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreint.get.type', $tempStr);
            
            
            $arrayStr = serialize($expodeArray);
            Engine_Api::_()->getApi('settings', 'core')->setSetting('product.types.info', $arrayStr);
            if (empty($is_file_exist)) {
                if (strstr($socialengineName, 'simple')) {
                    $getOrder = explode('::', $get_value);
                    $sql = $getOrder[1];
                    $querys = explode(';', $sql);
                    foreach ($querys as $sql) {
                        if (!empty($sql)) {
                            $sql = trim($sql);
                            Zend_Db_Table_Abstract::getDefaultAdapter()->query($sql);
                        }
                    }
                }
            }

            if (empty($navi_auth_value)) {

                $PluOrder = explode('::', $get_value);
                if (!empty($PluOrder)) {
                    $PluOrder = $PluOrder[5 * 4 * 2 * 9 / 5 * 3 / 8 * 1 - 20 - 6];
                }
                $dbObj = Zend_Db_Table_Abstract::getDefaultAdapter();
                $check_table = Engine_Api::_()->getDbtable('menuItems', 'core');
                $check_name = $check_table->info('name');
                $select = $check_table->select()
                        ->from($check_name, array('id'))
                        ->where('name = ?', 'core_admin_main_plugins_sitestore');
                $queary_info = $select->query()->fetchAll();
                if (empty($queary_info)) {
                    $PluOrder = explode(';', $PluOrder);
                    foreach ($PluOrder as $sql) {
                        if (!empty($sql)) {
                            $dbObj->query($sql);
                        }
                    }
                }

                $db = Zend_Db_Table_Abstract::getDefaultAdapter();
                $db->query('INSERT IGNORE INTO `engine4_activity_notificationtypes` (`type`, `module`, `body`, `is_request`, `handler`) VALUES ("sitestore_insights", "sitestore", "", 0, ""), ("sitestore_manageadmin", "sitestore", "You have become an administrator of the store: {item:$object}.", 0, "")');

                $storeTime = time();
                $db->query("INSERT IGNORE INTO `engine4_core_settings` (`name`, `value`) VALUES
        ('sitestore.basetime', $storeTime ),
        ('sitestore.isvar', 0 ),
        ('sitestore.filepath', 'Sitestore/controllers/license/license2.php');");

                $suggestionWidgets = 0;
                $select = new Zend_Db_Select($db);
                $select
                        ->from('engine4_core_modules')
                        ->where('name = ?', 'suggestion');
                $modules_version = $select->query()->fetchObject();
                if (!empty($modules_version)) {
                    $product_version = $modules_version->version;
                    if ($product_version >= '4.1.5') {
                        $suggestionWidgets = 1;
                    }
                }
                include APPLICATION_PATH . '/application/modules/Sitestore/controllers/license/widgetSettings/storeMenuSettings.php';
                include APPLICATION_PATH . '/application/modules/Sitestore/controllers/license/widgetSettings/sitestoreWidgetSettings.php';
                include APPLICATION_PATH . '/application/modules/Sitestore/controllers/license/widgetSettings/sitestorealbumWidgetSettings.php';
                include APPLICATION_PATH . '/application/modules/Sitestore/controllers/license/widgetSettings/sitestoreformWidgetSettings.php';
                include APPLICATION_PATH . '/application/modules/Sitestore/controllers/license/widgetSettings/sitestoreofferWidgetSettings.php';
                include APPLICATION_PATH . '/application/modules/Sitestore/controllers/license/widgetSettings/sitestoreproductWidgetSettings.php';
                include APPLICATION_PATH . '/application/modules/Sitestore/controllers/license/widgetSettings/sitestorereviewWidgetSettings.php';
                include APPLICATION_PATH . '/application/modules/Sitestore/controllers/license/widgetSettings/sitestorevideoWidgetSettings.php';


                Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.navi.auth', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.isActivate', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorealbum.isActivate', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreform.isActivate', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreinvite.isActivate', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreoffer.isActivate', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreproduct.isActivate', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorereview.isActivate', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorevideo.isActivate', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorelikebox.isActivate', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoredocument.isActivate', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestoreintegration.isActivate', 1);

                Engine_Api::_()->getApi('settings', 'core')->setSetting('sitestorediscussion.isActivate', 1);
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestore');
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestoreform', 1);
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestoreinvite', 1);
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestoreoffer', 1);
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestorereview', 1);
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestorevideo');
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestorelikebox');
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestoredocument', 1);
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestoreintegration', 1);
                Engine_Api::_()->sitestore()->oninstallPackageEnableSubMOdules('sitestorealbum');
                Engine_Api::_()->sitestore()->oninstallPackageEnableSubMOdules('sitestoreform');
                Engine_Api::_()->sitestore()->oninstallPackageEnableSubMOdules('sitestoreinvite');
                Engine_Api::_()->sitestore()->oninstallPackageEnableSubMOdules('sitestoreoffer');
                Engine_Api::_()->sitestore()->oninstallPackageEnableSubMOdules('sitestoreproduct');
//        Engine_Api::_()->sitestore()->oninstallPackageEnableSubMOdules('sitestorereview');
                Engine_Api::_()->sitestore()->oninstallPackageEnableSubMOdules('sitestorevideo');
                Engine_Api::_()->sitestore()->oninstallPackageEnableSubMOdules('sitestorelikebox');
                $this->_helper->redirector->gotoRoute(array('route' => 'admin-default'));
            } else {                
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestore');
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestoreform', 1);
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestoreinvite', 1);
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestoreoffer', 1);
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestorereview', 1);
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestoredocument', 1);
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestoreintegration', 1);
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestorevideo');
                Engine_Api::_()->sitestore()->setModPackageInfo('sitestorelikebox');
                $sitestore_package = Engine_Api::_()->sitestore()->hasPackageEnable();
                if ($this->getRequest()->isPost() && $form->isValid($this->_getAllParams())) {
                    $values = $form->getValues();
                    if ($values['sitestore_manifestUrlP'] == $values['sitestore_manifestUrlS']) {
                        $form->addError(Zend_Registry::get('Zend_Translate')->_('Please enter two different words for store URLs in place of "storeitems" and "storeitem" respectively.'));
                        return;
                    }
                    $sitestore_error = 0;
                    if ($values['sitestore_store'] == 0) {
                        $sitestore_error = 'Filled value can not be zero !';
                    } elseif ($values['sitestore_title_truncation'] == 0) {
                        $sitestore_error = 'Filled value can not be zero !';
                    } elseif ($values['sitestore_showmore'] == 0) {
                        $sitestore_error = 'Filled value can not be zero !';
                    }
                }
                if (empty($sitestore_error)) {
                    foreach ($values as $key => $value) {
                        if (isset($values['sitestore_claimlink']) && $values['sitestore_claimlink']) {
                            $menu_table = Engine_Api::_()->getDbtable('menuitems', 'core');

                            if ($key == 'sitestore_claim_show_menu') {
                                if ($value == 1) {
                                    $menu_table->update(array('menu' => 'core_footer', 'params' => '{"route":"sitestore_claimstores"}'), array('name =?' => 'sitestore_main_claim'));
                                } else if ($value == 2) {
                                    $menu_table->update(array('menu' => 'sitestore_main', 'params' => '{"route":"sitestore_claimstores"}'), array('name =?' => 'sitestore_main_claim'));
                                } else if (empty($value)) {
                                    $menu_table->update(array('menu' => '', 'params' => ''), array('name =?' => 'sitestore_main_claim'));
                                }
                            }
                        }

												if ($key == 'sitestore_showmore') {
													$db = Zend_Db_Table_Abstract::getDefaultAdapter();
													$params = '{"' . "max" . '":' . "$value" . '}';
													if ($_POST['sitestore_layoutcreate'] == 1) {
														$table = Engine_Api::_()->getDbtable('content', 'sitestore');
														$storeArray = $db->query("SELECT `contentstore_id` FROM `engine4_sitestore_contentstores` WHERE `name` LIKE 'sitestore_index_view'")->fetchAll(); 
														if($storeArray) {
															foreach($storeArray as $tempStoreArray) {
																$store_id = !empty($tempStoreArray) ? $tempStoreArray['contentstore_id'] : null;                                                                        
																$table->update(array('params' => $params), array('name = ?' => 'core.container-tabs', 'contentstore_id =?' => $store_id));
															}   
														} else {
															$table = Engine_Api::_()->getDbtable('admincontent', 'sitestore');
															$pageArray = $db->query("SELECT `page_id` FROM `engine4_core_pages` WHERE `name` LIKE 'sitestore_index_view' LIMIT 1
															")->fetch();
															$page_id = !empty($pageArray) ? $pageArray['page_id'] : null;
															$table->update(array('params' => $params), array('name = ?' => 'core.container-tabs', 'store_id =?' => $page_id));
														}                     
													} else {
														$pageArray = $db->query("SELECT `page_id` FROM `engine4_core_pages` WHERE `name` LIKE 'sitestore_index_view' LIMIT 1
														")->fetch();
														$page_id = !empty($pageArray) ? $pageArray['page_id'] : null;
														$table = Engine_Api::_()->getDbtable('content', 'core');
														$table->update(array('params' => $params), array('name = ?' => 'core.container-tabs', 'page_id =?' => $page_id));
													}
												}

                        $menu_table = Engine_Api::_()->getDbtable('menuitems', 'core');
                        if ($key == 'sitestore_show_menu') {
                            if ($value == 3) {
                                $menu_table->update(array('menu' => 'core_main', 'plugin' => '', 'params' => '{"route":"sitestore_general","action":"home"}'), array('name =?' => 'core_main_sitestore'));
                            } elseif ($value == 2) {
                                $menu_table->update(array('menu' => 'core_mini', 'plugin' => '', 'params' => '{"route":"sitestore_general","action":"home"}'), array('name =?' => 'core_main_sitestore'));
                            } else if ($value == 1) {
                                $menu_table->update(array('menu' => 'core_footer', 'plugin' => '', 'params' => '{"route":"sitestore_general","action":"home"}'), array('name =?' => 'core_main_sitestore'));
                            } else if (empty($value)) {
                                $menu_table->update(array('menu' => 'user_home', 'plugin' => 'Sitestore_Plugin_Menus', 'params' => '{"route":"sitestore_general","action":"home"}'), array('name =?' => 'core_main_sitestore'));
                            }
                        }
                        Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
                    }
                }

                if ($this->getRequest()->isPost()) {
                    // AFTER SAVE THE SETINGS OF GLOBAL FORM
                    $menuitemsTable = Engine_Api::_()->getDbTable('menuitems', 'core');


                    if ($sitestore_package != Engine_Api::_()->sitestore()->hasPackageEnable()) {
                        if (Engine_Api::_()->sitestore()->hasPackageEnable()) {
                            $menuitemsTable->update(array('params' => '{"route":"sitestore_packages","class":"buttonlink icon_sitestore_new"}'), array('name = ?' => 'sitestore_quick_create', 'module = ?' => 'sitestore', 'menu = ?' => 'sitestore_quick'));


                            //package is enable, set enable level settings

                            $level_values['contact_detail'] = array('phone', 'website', 'email');

                            $sitestoreMemberEnabled = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestoremember');

                            //START SITESTOREDOCUMENT PLUGIN WORK
                            $sitestoreDocumentEnabled = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestoredocument');
                            if ($sitestoreDocumentEnabled) {
                                $level_values['sdcreate'] = 1;
                                if (!empty($sitestoreMemberEnabled)) {
                                    $level_values['auth_sdcreate'] = array('registered', 'owner_network', 'owner_member_member', 'owner_member', 'member', 'like_member', 'owner');
                                } else {
                                    $level_values['auth_sdcreate'] = array('registered', 'owner_network', 'owner_member_member', 'owner_member', 'like_member', 'owner');
                                }
                            }
                            //END SITESTOREDOCUMENT PLUGIN WORK
                            //START SITESTOREEVENT PLUGIN WORK
                            $sitestoreNoteEnabled = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestoreevent');
                            if ($sitestoreNoteEnabled) {
                                $level_values['secreate'] = 1;
                                if (!empty($sitestoreMemberEnabled)) {
                                    $level_values['auth_secreate'] = array('registered', 'owner_network', 'owner_member_member', 'owner_member', 'member', 'like_member', 'owner');
                                } else {
                                    $level_values['auth_secreate'] = array('registered', 'owner_network', 'owner_member_member', 'owner_member', 'like_member', 'owner');
                                }
                            }

                            //END SITESTOREEVENT PLUGIN WORK
                            //START SITESTOREOFFER PLUGIN WORK
                            $sitestoreFormEnabled = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestoreform');
                            if ($sitestoreFormEnabled) {
                                $level_values['form'] = 1;
                            }
                            //END SITESTOREOFFER PLUGIN WORK
                            //START SITESTOREINVITE PLUGIN WORK
                            $sitestoreInviteEnabled = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestoreinvite');
                            if ($sitestoreInviteEnabled) {
                                $level_values['invite'] = 1;
                            }

                            //END SITESTOREINVITE PLUGIN WORK
                            //START SITESTORENOTE PLUGIN WORK
                            $sitestoreNoteEnabled = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestorenote');
                            if ($sitestoreNoteEnabled) {
                                $level_values['sncreate'] = 1;
                                if (!empty($sitestoreMemberEnabled)) {
                                    $level_values['auth_sncreate'] = array('registered', 'owner_network', 'owner_member_member', 'owner_member', 'member', 'like_member', 'owner');
                                } else {
                                    $level_values['auth_sncreate'] = array('registered', 'owner_network', 'owner_member_member', 'owner_member', 'like_member', 'owner');
                                }
                            }
                            //END SITESTORENOTE PLUGIN WORK
                            //START SITESTOREOFFER PLUGIN WORK
                            $sitestoreOfferEnabled = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestoreoffer');
                            if ($sitestoreOfferEnabled) {
                                $level_values['offer'] = 1;
                            }
                            //END SITESTOREOFFER PLUGIN WORK
                            //START PHOTO PRIVACY WORK
                            $sitestoreAlbumEnabled = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestorealbum');
                            if ($sitestoreAlbumEnabled) {
                                $level_values['spcreate'] = 1;
                                if (!empty($sitestoreMemberEnabled)) {
                                    $level_values['auth_spcreate'] = array('registered', 'owner_network', 'owner_member_member', 'owner_member', 'member', 'like_member', 'owner');
                                } else {
                                    $level_values['auth_spcreate'] = array('registered', 'owner_network', 'owner_member_member', 'owner_member', 'like_member', 'owner');
                                }
                            }
                            //END PHOTO PRIVACY WORK
                            //START SITESTOREPOLL PLUGIN WORK
                            $sitestorePollEnabled = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestorepoll');
                            if ($sitestorePollEnabled) {
                                $level_values['splcreate'] = 1;
                                if (!empty($sitestoreMemberEnabled)) {
                                    $level_values['auth_splcreate'] = array('registered', 'owner_network', 'owner_member_member', 'owner_member', 'member', 'like_member', 'owner');
                                } else {
                                    $level_values['auth_splcreate'] = array('registered', 'owner_network', 'owner_member_member', 'owner_member', 'like_member', 'owner');
                                }
                            }
                            //END SITESTOREPOLL PLUGIN WORK
                            //START SITESTOREVIDEO PLUGIN WORK
                            $sitestoreVideoEnabled = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestorevideo');
                            if ($sitestoreVideoEnabled) {
                                $level_values['svcreate'] = 1;
                                if (!empty($sitestoreMemberEnabled)) {
                                    $level_values['auth_svcreate'] = array('registered', 'owner_network', 'owner_member_member', 'owner_member', 'member', 'like_member', 'owner');
                                } else {
                                    $level_values['auth_svcreate'] = array('registered', 'owner_network', 'owner_member_member', 'owner_member', 'like_member', 'owner');
                                }
                            }
                            //END SITESTOREVIDEO PLUGIN WORK
                            //START SITESTOREINTEGRATION PLUGIN WORK
                            $sitestoreintegrationEnabled = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestoreintegration');
                            if ($sitestoreintegrationEnabled) {
                                $mixSettingsResults = Engine_Api::_()->getDbtable('mixsettings', 'sitestoreintegration'
                                        )->getIntegrationItems();
                                foreach ($mixSettingsResults as $modNameValue) {
                                    $level_values[$modNameValue['resource_type']] = 1;
                                }
                            }
                            //END SITESTOREINTEGRATION PLUGIN WORK

                            $permissionsTable = Engine_Api::_()->getDbtable('permissions', 'authorization');
                            foreach (Engine_Api::_()->getDbtable('levels', 'authorization')->fetchAll() as $level) {

                                if ($level->type != 'public') {
                                    $permissionsTable->setAllowed('sitestore_store', $level->level_id, $level_values);
                                }
                            }
                        } else {
                            $menuitemsTable->update(array('params' => '{"route":"sitestore_general","action":"create","class":"buttonlink icon_sitestore_new"}'), array('name = ?' => 'sitestore_quick_create', 'module = ?' => 'sitestore', 'menu = ?' => 'sitestore_quick'));
                        }
                    }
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
    $form->getDecorator('errors')->setOption('escape', false);
    $error = $replace_container_temp;
    $error = Zend_Registry::get('Zend_Translate')->_($error);
    $form->addError($error);
    return;
}
?>
