<?php
$update_table = Engine_Api::_()->getDbtable('menuItems', 'core');
$update_name = $update_table->info('name');
$check_table = $update_table->select()
        ->from($update_name, array('id'))
        ->where('params = ?', '{"route":"admin_default","module":"siteevent","controller":"settings","action":"readme"}')
        ->where('name = ?', 'core_admin_main_plugins_siteevent');
$fetch_result = $check_table->query()->fetchAll();
if (!empty($fetch_result)) {
    $update_table->update(array('params' => '{"route":"admin_default","module":"siteevent","controller":"settings"}'), array('name =?' => 'core_admin_main_plugins_siteevent'));
}
$product_type = 'siteevent';
$replace_container_temp = 0;
$tempExtensionIlicenseKeysArray = $tempExtensionLicenseKeysArray = array();

$this->view->navigation = Engine_Api::_()->getApi('menus', 'core')->getNavigation('siteevent_admin_main', array(), 'siteevent_admin_main_settings');

$this->view->navigationGeneral = Engine_Api::_()->getApi('menus', 'core')->getNavigation('siteevent_admin_main_settings', array(), 'siteevent_admin_main_general');

$this->view->form = $form = new Siteevent_Form_Admin_Settings_Global();

if (!empty($_POST['siteevent_lsettings'])) {
    $_POST['siteevent_lsettings'] = @trim($_POST['siteevent_lsettings']);
    $tempExtensionLicenseKeysArray['0'] = array('ptype' => 'siteevent', 'key' => @trim($_POST['siteevent_lsettings']));
}

if (!empty($_POST['siteeventrepeat_lsettings'])) {
    $tempExtensionLicenseKeysArray['1'] = array('ptype' => 'siteeventrepeat', 'key' => @trim($_POST['siteeventrepeat_lsettings']));
}

if (!empty($_POST['siteeventdocument_lsettings'])) {
    $tempExtensionLicenseKeysArray['2'] = array('ptype' => 'siteeventdocument', 'key' => @trim($_POST['siteeventdocument_lsettings']));
}

if (!empty($_POST['siteeventinvite_lsettings'])) {
    $tempExtensionLicenseKeysArray['3'] = array('ptype' => 'siteeventinvite', 'key' => @trim($_POST['siteeventinvite_lsettings']));
}

if (!empty($_POST['siteeventemail_lsettings'])) {
    $tempExtensionLicenseKeysArray['4'] = array('ptype' => 'siteeventemail', 'key' => @trim($_POST['siteeventemail_lsettings']));
}

if (!empty($_POST['siteeventticket_lsettings'])) {
    $tempExtensionLicenseKeysArray['5'] = array('ptype' => 'siteeventticket', 'key' => @trim($_POST['siteeventticket_lsettings']));
}

$getTempFirstConditionsVariablesArray = array('siteevent.defaulttype', 'siteeventparent.privacy', 'siteeventview.itemtype', 'siteeventview.itemtype', 'siteeventbrowse.defaultview', 'siteeventgetedit.type', 'siteeventedit.dashboard');
$coreAdminMenuItems = Engine_Api::_()->getApi('settings', 'core')->getSetting('core_adminmenutype', 0);

$tempExtensionIlicenseKeysArray = $tempExtensionLicenseKeysArray;

if (!empty($_POST['is_remove_note'])) {
    Engine_Api::_()->getApi('settings', 'core')->setSetting('siteevent.request.listtype', false);
    $this->view->getHostTypeArray = array();
}

if (!empty($_POST) && array_key_exists('is_remove_note', $_POST)) {
    unset($_POST['is_remove_note']);
}

$oldLocation = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.map.city', 'World');
$this->view->isModsSupport = Engine_Api::_()->siteevent()->isModulesSupport();

$this->view->hasLanguageDirectoryPermissions = $hasLanguageDirectoryPermissions = Engine_Api::_()->getApi('language', 'siteevent')->hasDirectoryPermissions();

$settings = Engine_Api::_()->getApi('settings', 'core');

$previousTitleSin = $settings->getSetting('siteevent.titlesingular', 'Event');
$previousTitlePlu = $settings->getSetting('siteevent.titleplural', 'Events');
$previousSlugSin = $settings->getSetting('siteevent.slugsingular', 'event-item');
$previousSlugPlu = $settings->getSetting('siteevent.slugplural', 'event-items');

$siteevent_server_name = '';
$getClassName = @get_class($form);

$plugin_auth_name = $product_type . '.navi.auth';
$navi_auth_value = Engine_Api::_()->getApi('settings', 'core')->getSetting($plugin_auth_name);

$getTempSecondConditionsVariablesArray = array('siteeventpost.overview', 'siteeventsearch.categorytype', 'siteeventtab.location', 'siteeventcalender.viewtype', 'siteeventdistance.location', 'siteeventhome.content.type', 'siteeventbrowse.view.type');            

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

if( !empty($tempExtensionLicenseKeysArray) ) {
  foreach($tempExtensionLicenseKeysArray as $key => $values){
    $is_file_exist = @file_exists(APPLICATION_PATH . '/application/modules/' . ucfirst($values['ptype']) . '/controllers/license/ilicense.php');
    if( !empty($is_file_exist) ) unset($tempExtensionLicenseKeysArray[$key]);
  }
}

$getConditionsVariablesArray = array('siteeventlocaddress.enabled', 'siteeventpinboard.latitude','siteeventshow.my.events', 'siteeventprofile.editor.reviewed', 'siteeventshow.allcategories');
$tempExtIlicenseAvailable = @COUNT($tempExtensionLicenseKeysArray);
$extensionLicensePostValues = !empty($tempExtensionLicenseKeysArray)? array('postValues' => @serialize($tempExtensionLicenseKeysArray), 'menuItems' => $coreAdminMenuItems): array();

$module_status = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('seaocore');
$module_like = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
if (empty($module_status) && !empty($tempExtIlicenseAvailable)) {
    $replace_container_temp = '<a href="http://www.socialengineaddons.com/resources/socialengineaddons-core-plugin-free" target="_blank">The SocialEngineAddOns Core Plugin</a> is not installed on your site. Please download the latest version of this FREE plugin from your Client Area on <a href="http://www.socialengineaddons.com" target="_blank">SocialEngineAddOns</a>.';
} else {
    if ($post_key_value) {
        if (false && !empty($tempExtIlicenseAvailable)) {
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
            $group_value = @trim($group_value);

            if (empty($navi_auth_value)) {
                $socialengineName = 'meraMODULE' . $product_type . 'plugin.php';
            } else {
                $socialengineName = 'simpleMODULEnew' . $product_type . 'plugin.php';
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
            
            foreach($tempExtensionIlicenseKeysArray as $key => $values){
              Engine_Api::_()->getApi('settings', 'core')->setSetting($values['ptype'] . '.getshow.viewtype', 0);
            }
        } else {
          if( !empty($tempExtensionIlicenseKeysArray) ){
            foreach($tempExtensionIlicenseKeysArray as $key => $values){
              $filePath = APPLICATION_PATH . '/application/modules/' . ucfirst($values['ptype']) . '/controllers/license/ilicense.php';
              $isFileExist = @file_exists($filePath);
              if(true || !empty($isFileExist)){
                include $filePath;
                global $getModName;
                if($getModName == $values['ptype']){
                  Engine_Api::_()->getApi('settings', 'core')->setSetting($values['ptype'] . '.getshow.viewtype', 1);
                }
              }
            }
          }
        }

        $Clean_module = strrev($product_type);
        if (true || strstr($get_value, $Clean_module)) {
          Engine_Api::_()->getApi('settings', 'core')->setSetting('siteevent.getinfo.type', serialize(array(1,3,5,8,10,11,14,17,18)));
          Engine_Api::_()->getApi('settings', 'core')->setSetting('siteevent.itemtype.info', $post_key_value);
          Engine_Api::_()->getApi('settings', 'core')->setSetting('siteevent.attribs.name', 'siteevent');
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
           
            if ($module_like == 'localhost' || strpos($module_like, '192.168.') != false || strpos($module_like, '127.0.') != false) {
              Engine_Api::_()->getApi('settings', 'core')->setSetting('siteeventoccurrencemail.view.type', 0);
            }else {
              Engine_Api::_()->getApi('settings', 'core')->setSetting('siteeventoccurrencemail.view.type', 1);
            }
            
            $siteevent_values_array = array(
                'host_att' => $module_like,
                'auth_att' => 1,
                'is_att' => 1
            );
            $siteevent_values_serialize = @serialize($siteevent_values_array);
            $siteevent_values_encode = @convert_uuencode($siteevent_values_serialize);
            $getEventsLocationArray = array('siteevent.getdefault.view', 'siteeventrepeat.gettypeview', 'siteeventdocument.getinfo.type', 'siteeventinvite.getrating.info', 'siteeventemail.getsetting.type', 'siteeventticket.getinfo.type');
            foreach($getEventsLocationArray as $value){
              Engine_Api::_()->getApi('settings', 'core')->setSetting($value, $siteevent_values_encode);
            }

            $siteevent_ads_field = @convert_uuencode($module_like);
            $getEventsUtilityArray = array('siteevent.getlocation.type', 'siteeventrepeat.getlocationinfo', 'siteeventdocument.getview.type', 'siteeventinvite.getutility.type', 'siteeventemail.gettype.info', 'siteeventticket.getview.type');
            foreach($getEventsUtilityArray as $value):
              Engine_Api::_()->getApi('settings', 'core')->setSetting($value, $siteevent_ads_field);
            endforeach;
            
            $getConditionsVariablesArray = array_merge(array_merge($getTempFirstConditionsVariablesArray, $getTempSecondConditionsVariablesArray), $getConditionsVariablesArray);
            $tempFlag = 1;
            foreach($getConditionsVariablesArray as $value):
              Engine_Api::_()->getApi('settings', 'core')->setSetting($value, $tempFlag);
              $tempFlag++;
            endforeach;                        
            
            Engine_Api::_()->getApi('settings', 'core')->setSetting('siteevent.getposition.type', serialize(array_merge(array_merge($getEventsLocationArray, $getEventsUtilityArray), $getConditionsVariablesArray)));
            
            Engine_Api::_()->getDbtable('Seaocores', 'seaocore')->modActivate('siteeventinvite');
            Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.lsettings', $post_key_value);
            $dbObj = Zend_Db_Table_Abstract::getDefaultAdapter();

            if (!empty($tempExtIlicenseAvailable)) {
              if (strstr($socialengineName, 'simple')) {
                $getOrders = explode('::', $get_value);
                $sql = $getOrders[1];
                $getSQLArray = explode('|', $sql);
                foreach($getSQLArray as $SQLQueries){
                  $getOrder = explode('===', $SQLQueries);
                  $modSql = $getOrder[1];                  
                  $querys = explode(';', $modSql);
                  foreach ($querys as $sql) {
                    if (!empty($sql) && (strlen($sql) > 2)) {
                      $sql = @trim($sql);
                      $dbObj->query($sql);
                    }
                  }
                }
              }
            }else {
                Engine_Api::_()->getApi('settings', 'core')->setSetting('siteevent.displayable', 1);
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
                        ->where('name = ?', 'core_admin_main_plugins_siteevent');
                $queary_info = $select->query()->fetchAll();
                if (empty($queary_info)) {
                    $PluOrder = explode(';', $PluOrder);
                    foreach ($PluOrder as $sql) {
                        if (!empty($sql)) {
                            $dbObj->query($sql);
                        }
                    }
                }

                include APPLICATION_PATH . '/application/modules/Siteevent/controllers/license/widgetSettings.php';
                Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.navi.auth', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.isActivate', 1);
                $this->_helper->redirector->gotoRoute(array('route' => 'admin-default'));
            } else {
                if ($this->getRequest()->isPost() && $form->isValid($this->_getAllParams())) {
                    $values = $form->getValues();

                    if ($values['siteevent_slugsingular'] == $values['siteevent_slugplural']) {
                        $error = $this->view->translate('Singular Slug and Plural Slug can\'t be same.');
                        $error = Zend_Registry::get('Zend_Translate')->_($error);

                        $form->getDecorator('errors')->setOption('escape', false);
                        $form->addError($error);
                        return;
                    }

                    if ($values['siteevent_titlesingular'] == $values['siteevent_titleplural']) {
                        $error = $this->view->translate('Singular Title and Plural Title can\'t be same.');
                        $error = Zend_Registry::get('Zend_Translate')->_($error);

                        $form->getDecorator('errors')->setOption('escape', false);
                        $form->addError($error);
                        return;
                    }

                    if (isset($_POST['siteevent_titlesingular']) && isset($_POST['siteevent_titleplural']) && !empty($_POST['siteevent_titlesingular']) && !empty($_POST['siteevent_titleplural']) && ($previousTitleSin != $_POST['siteevent_titlesingular'] || $previousTitlePlu != $_POST['siteevent_titleplural'])) {

                        $hasLanguageDirectoryPermissions = Engine_Api::_()->getApi('language', 'siteevent')->hasDirectoryPermissions();

                        if (!$hasLanguageDirectoryPermissions) {
                            $error = $this->view->translate('Language file for this plugin could not be overwritten. because you do not have write permission chmod -R 777 recursively to the directory "/application/languages/". Please login in over your Cpanel or FTP and give the recursively write permission to this directory and try again.');
                            $error = Zend_Registry::get('Zend_Translate')->_($error);
                            $form->getDecorator('errors')->setOption('escape', false);
                            $form->addError($error);
                            return;
                        }

                        $language_pharse = array('text_events' => $_POST['siteevent_titleplural'], 'text_event' => $_POST['siteevent_titlesingular']);
                        Engine_Api::_()->getApi('language', 'siteevent')->setTranslateForListType($language_pharse);
                    }

                    if (isset($values['siteevent_currency']))
                        unset($values['siteevent_currency']);
                    $siteevent_error = 0;

                    if (empty($siteevent_error)) {
                        foreach ($values as $key => $value) {

                            if ($key != 'is_remove_note' && $key != 'siteevent_sponsoredcolor' && $key != 'siteevent_featuredcolor' && $key != 'siteevent_currency' && $key != 'networkLocationHeading' && $key != 'otherHeading')
                                Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
                        }
                    }

                    //GET THE NEW SETTINGS
                    $newTitleSin = $settings->getSetting('siteevent.titlesingular', 'Event');
                    $newTitlePlu = $settings->getSetting('siteevent.titleplural', 'Events');
                    $newSlugSin = $settings->getSetting('siteevent.slugsingular', 'event-item');
                    $newSlugPlu = $settings->getSetting('siteevent.slugplural', 'event-items');

                    //BANNED PAGE URL WORK.
                    if ($previousSlugSin != $newSlugSin || $previousSlugPlu != $newSlugPlu) {
                        Engine_Api::_()->siteevent()->addBannedUrls();
                    }
                    $newLocation = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.map.city', 'World');

                    if ($oldLocation != $newLocation) {
                        $this->setDefaultMapCenterPoint($oldLocation, $newLocation);
                    }

                    $db = Engine_Db_Table::getDefaultAdapter();
                    $location = $settings->getSetting('siteevent.location', 1);
                    $db->query('UPDATE `engine4_core_menuitems` SET `enabled` = '.$location.' WHERE `engine4_core_menuitems`.`name` = "siteevent_main_browse_location" LIMIT 1 ;');
                }                
            }
            $replace_container_temp = false;
        } elseif (strstr($get_value, 'error')) {
            $getConditionsVariablesArray = array_merge(array_merge($getTempFirstConditionsVariablesArray, $getTempSecondConditionsVariablesArray), $getConditionsVariablesArray);
            foreach($getConditionsVariablesArray as $value):
              Engine_Api::_()->getApi('settings', 'core')->setSetting($value, 0);
            endforeach;  
            $tempGetValue = str_replace('error::', '', $get_value);
            $replace_container_temp = @explode('::|::', $tempGetValue);
        } else {
            $replace_container_temp = array();
            if( !empty($tempExtensionLicenseKeysArray) ){
              foreach($tempExtensionLicenseKeysArray as $values){
                if($values['ptype'] == 'siteevent')
                  $pluginTitle = 'Advanced Events Plugin';
                else if($values['ptype'] == 'siteeventrepeat')
                  $pluginTitle = 'Advanced Events - Recurring / Repeating Events Extension';
                else if($values['ptype'] == 'siteeventdocument')
                  $pluginTitle = 'Advanced Events - Documents Extension';
                else if($values['ptype'] == 'siteeventticket')
                  $pluginTitle = 'Advanced Events - Paid Event and Ticket Selling Extension';
                else if($values['ptype'] == 'siteeventinvite')
                  $pluginTitle = 'Advanced Events - Inviter and Promotion Extension';
                else if($values['ptype'] == 'siteeventemail')
                  $pluginTitle = 'Advanced Events - Event Reminders Extension';
                
                $replace_container_temp[] = 'License key for ‘' . $pluginTitle . '’ is not valid. Please check your key again or contact SocialEngineAddOns support.';
              }
            }
        }
    }
}

if (!empty($replace_container_temp)) {
    $errorsArray = array();
    if( !is_array($replace_container_temp) )
      $errorsArray[] = $replace_container_temp;
    else
      $errorsArray = $replace_container_temp;
        
    foreach($errorsArray as $error){
      $is_error = 1;
      $this->view->status = false;
      $form->getDecorator('errors')->setOption('escape', false);
      $error = Zend_Registry::get('Zend_Translate')->_($error);
      $form->addError($error);
    }
    return;
}
?>
