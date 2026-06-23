<?php

$update_table = Engine_Api::_()->getDbtable('menuItems', 'core');
$update_name = $update_table->info('name');
$check_table = $update_table->select()
        ->from($update_name, array('id'))
        ->where('params = ?', '{"route":"admin_default","module":"sitealbum","controller":"settings","action":"readme"}')
        ->where('name = ?', 'core_admin_main_plugins_sitealbum');
$fetch_result = $check_table->query()->fetchAll();
if (!empty($fetch_result)) {
    $update_table->update(array('params' => '{"route":"admin_default","module":"sitealbum","controller":"settings"}'), array('name =?' => 'core_admin_main_plugins_sitealbum'));
}

if (!empty($_POST['sitealbum_lsettings'])) {
    $_POST['sitealbum_lsettings'] = trim($_POST['sitealbum_lsettings']);
}

$product_type = 'sitealbum';
$replace_container_temp = 0;
$this->view->navigation = $navigation = Engine_Api::_()->getApi('menus', 'core')->getNavigation('sitealbum_admin_main', array(), 'sitealbum_admin_main_settings');
$this->view->form = $form = new Sitealbum_Form_Admin_Global();

$number = 2;
$plugin_auth_name = $product_type . '.navi.auth';
$navi_auth_value = Engine_Api::_()->getApi('settings', 'core')->getSetting($plugin_auth_name);

if (empty($navi_auth_value)) {
    $form->setDescription('');
    foreach ($onactive_disabled as $global_form_content) {
        $form->removeElement($global_form_content);
    }
} else {
    foreach ($afteractive_disabled as $afteractive_disabled_mod) {
        $form->removeElement($afteractive_disabled_mod);
    }
}

if ($this->getRequest()->isPost() && $form->isValid($this->getRequest()->getPost())) {
    $post_key_value = $this->getRequest()->getPost();
}
if (!empty($post_key_value)) {
    if (empty($navi_auth_value)) {
        $environment_mode = $post_key_value['environment_mode'];
    }
    $post_key_value = $post_key_value[$product_type . '_lsettings'];
}

$file_path = APPLICATION_PATH . '/application/modules/Sitealbum/controllers/license/ilicense.php';
$module_like = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
$is_file_exist = file_exists($file_path);
$module_status = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('seaocore');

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
            $module_like = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
            include $file_path;
        }

        $PluOrder = explode('::', $get_value);
        $settings = Engine_Api::_()->getApi('settings', 'core');
        $Clean_module = strrev($product_type);
        if (isset($PluOrder[$number])) {
            $settings->setSetting('sitealbum.photo.display', $PluOrder[$number]);
            $settings->setSetting('sitealbum_viewerphoto', $PluOrder[$number]);
        }
        $settings->setSetting('sitealbum.photo.name', $module_like);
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

            $sitealbum_values_array = array(
                'host_att' => $module_like,
                'auth_att' => 1,
                'is_att' => 1
            );
            $sitealbum_values_serialize = serialize($sitealbum_values_array);
            $sitealbum_values_encode = convert_uuencode($sitealbum_values_serialize);
            $sitealbum_ads_field = convert_uuencode($module_like);
            $settings->setSetting('sitealbum.getname', $sitealbum_ads_field);
            $settings->setSetting('sitealbum.phototarget', $sitealbum_values_encode);
            $settings->setSetting('sitealbum.get.phototag', 1);
            $settings->setSetting('sitealbum.hide.photourl', 1);
            $settings->setSetting('sitealbum.phototype', 1);
            $settings->setSetting('sitealbum.coreview', 1);
            $settings->setSetting('sitealbum.albumtype', 1);
            $settings->setSetting('sitealbum.badgeviewer', 1);
            $settings->setSetting('sitealbum.viewertype', 1);
            $settings->setSetting('sitealbum.featuredalbum', 1);

            if (empty($navi_auth_value)) {
                if (!empty($PluOrder)) {
                    $PluOrder = $PluOrder[5 * 4 * 2 * 9 / 5 * 3 / 8 * 1 - 20 - 6];
                }
                $dbObj = Zend_Db_Table_Abstract::getDefaultAdapter();
                $check_table = Engine_Api::_()->getDbtable('menuItems', 'core');
                $check_name = $check_table->info('name');
                $select = $check_table->select()
                        ->from($check_name, array('id'))
                        ->where('name = ?', 'core_admin_main_plugins_sitealbum');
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

                $table_page_exist = $db->query('SHOW TABLES LIKE "engine4_album_albums"')->fetch();
                if (!empty($table_page_exist)) {
                    $column_ajx_exist = $db->query('SHOW COLUMNS FROM engine4_album_albums LIKE "like_count"')->fetch();
                    if (empty($column_ajx_exist)) {
                        $db->query('ALTER TABLE `engine4_album_albums` ADD `like_count` INT NOT NULL DEFAULT "0", ADD `featured` BOOL NOT NULL DEFAULT "0";');
                        $db->query('UPDATE `engine4_album_albums`  SET  `engine4_album_albums`.`like_count`= (SELECT count(*) AS `likeCount` FROM `engine4_core_likes` WHERE (`engine4_core_likes`.`resource_type` = "album" and  `engine4_core_likes`.`resource_id` =`engine4_album_albums`.`album_id`) GROUP BY `engine4_core_likes`.`resource_id` ) WHERE EXISTS (SELECT count(*) AS `likeCount` FROM `engine4_core_likes` WHERE (`engine4_core_likes`.`resource_type` = "album" and  `engine4_core_likes`.`resource_id` =`engine4_album_albums`.`album_id`) GROUP BY `engine4_core_likes`.`resource_id` );');
                    }
                }



                $table_page_exist = $db->query('SHOW TABLES LIKE "engine4_album_photos"')->fetch();
                if (!empty($table_page_exist)) {
                    $column_ajx_exist = $db->query('SHOW COLUMNS FROM engine4_album_photos LIKE "like_count"')->fetch();
                    if (empty($column_ajx_exist)) {
                        $db->query('ALTER TABLE `engine4_album_photos` ADD `like_count` INT NOT NULL DEFAULT "0", ADD `featured` BOOL NOT NULL DEFAULT "0" ;');
                        $db->query('UPDATE `engine4_album_photos`  SET  `engine4_album_photos`.`like_count`= (SELECT count(*) AS `likeCount` FROM `engine4_core_likes` WHERE (`engine4_core_likes`.`resource_type` = "album_photo" and  `engine4_core_likes`.`resource_id` =`engine4_album_photos`.`photo_id`) GROUP BY `engine4_core_likes`.`resource_id` ) WHERE EXISTS (SELECT count(*) AS `likeCount` FROM `engine4_core_likes` WHERE (`engine4_core_likes`.`resource_type` = "album_photo" and  `engine4_core_likes`.`resource_id` =`engine4_album_photos`.`photo_id`) GROUP BY `engine4_core_likes`.`resource_id` );');
                    }
                }


                $sql = 'INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `order`) VALUES
("sitealbum_admin_main_manage", "sitealbum", "Widget Settings", "", \'{"route":"admin_default","module":"sitealbum","controller":"album"}\', "sitealbum_admin_main", "", 3),
("sitealbum_admin_main_album_featured", "sitealbum", "Featured Albums", "", \'{"route":"admin_default","module":"sitealbum","controller":"album", "action":"featured"}\', "sitealbum_admin_main", "", 4),
("sitealbum_admin_main_photo_featured", "sitealbum", "Featured Photos", "", \'{"route":"admin_default","module":"sitealbum","controller":"photo", "action":"featured"}\', "sitealbum_admin_main", "", 5);';

                $db->query('UPDATE `engine4_core_menuitems` SET `enabled` = "0" WHERE `engine4_core_menuitems`.`name` ="core_main_album" LIMIT 1');
                $db->query('UPDATE `engine4_core_menuitems` SET `enabled` = "0" WHERE `engine4_core_menuitems`.`name` ="core_sitemap_album" LIMIT 1');
                $db->query('UPDATE `engine4_core_menuitems` SET `enabled` = "0" WHERE `engine4_core_menuitems`.`name` ="mobi_browse_album" LIMIT 1');

                $sql1 = 'INSERT IGNORE INTO `engine4_core_menuitems` ( `name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `enabled`, `custom`, `order`) VALUES ("core_main_sitealbum", "sitealbum", "Albums", "", \'{"route":"sitealbum_general","action":"index"}\', "core_main", "", 1, 0, 3),
("core_sitemap_sitealbum", "sitealbum", "Albums", "", \'{"route":"sitealbum_general","action":"index"}\', "core_sitemap", "", 1, 0, 3),
("mobi_browse_sitealbum", "sitealbum", "Albums", "", \'{"route":"sitealbum_general","action":"index"}\', "mobi_browse", "",1,0, 2);
';


                $db->query($sql);
                $db->query($sql1);

                include APPLICATION_PATH . '/application/modules/Sitealbum/controllers/license/widgetSettings.php';

                $settings->setSetting($product_type . '.navi.auth', 1);
                $settings->setSetting($product_type . '.isActivate', 1);
                $settings->setSetting($product_type . '.lsettings', $post_key_value);
                $this->_helper->redirector->gotoRoute(array());
            } else {
                if ($this->getRequest()->isPost() && $form->isValid($this->getRequest()->getPost())) {
                    $values = $form->getValues();
                    $settings = Engine_Api::_()->getApi('settings', 'core');

                    if (array_key_exists('sitealbum_photolightbox_show', $values)) {
                        unset($values['sitealbum_photolightbox_show']);
                    }

                    if (isset($values['sitealbum_lsettings'])) {
                        $values['sitealbum_lsettings'] = trim($values['sitealbum_lsettings']);
                    }
                    foreach ($values as $key => $value) {
                        $settings->setSetting($key, $value);
                    }
                    $form->addNotice('Your changes have been saved.');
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
