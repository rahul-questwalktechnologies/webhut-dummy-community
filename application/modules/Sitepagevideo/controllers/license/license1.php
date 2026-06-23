<?php
	$update_table = Engine_Api::_()->getDbtable('menuItems', 'core');
	$update_name = $update_table->info('name');
	$check_table = $update_table->select()
		->from($update_name, array('id'))
		->where('params = ?', '{"route":"admin_default","module":"sitepagevideo","controller":"settings","action":"readme"}')
		->where('name = ?', 'core_admin_main_plugins_sitepagevideo');
	$fetch_result = $check_table->query()->fetchAll();
	if (!empty($fetch_result)) {
		$update_table->update(array('params' => '{"route":"admin_default","module":"sitepagevideo","controller":"settings"}'), array('name =?' => 'core_admin_main_plugins_sitepagevideo'));
	}
	$product_type = 'sitepagevideo';
	$replace_container_temp = 0;



	$this->view->navigation = $navigation = Engine_Api::_()->getApi('menus', 'core')->getNavigation('sitepagevideo_admin_main', array(), 'sitepagevideo_admin_main_settings');

	$this->view->form = $form = new Sitepagevideo_Form_Admin_Global();
	$sitepage_server_name = '';

	$plugin_auth_name = $product_type . '.navi.auth';
        $getClassName = @get_class($form);
	$navi_auth_value = Engine_Api::_()->getApi('settings', 'core')->getSetting($plugin_auth_name);
	$post_key_value = $this->getRequest()->getPost();
	if (!empty($post_key_value)) {
		if (empty($navi_auth_value)) {
			$environment_mode = $post_key_value['environment_mode'];
		}
		$post_key_value = $post_key_value[$product_type . '_lsettings'];
	}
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

	$file_path = APPLICATION_PATH . '/application/modules/' . ucfirst($product_type) . '/controllers/license/ilicense.php';
	$is_file_exist = file_exists($file_path);
 	$module_status = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('seaocore');
	if ( empty($module_status) && empty($is_file_exist) ) {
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

				$parentLicenseKey = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.lsettings');
				$Parenturl = 'http://www.socialengineaddons.com/simpleMODULEsitepageplugin.php?checking=' . $parentLicenseKey . '&surl=' . $module_like . '&type=sitepage&ptype=' . $string_exe;
				if (empty($parentValue)) {
					$parentInit = curl_init();
					$parentTimeout = 0;
					curl_setopt($parentInit, CURLOPT_URL, $Parenturl);
					curl_setopt($parentInit, CURLOPT_CONNECTTIMEOUT, $parentTimeout);
					ob_start();
					curl_exec($parentInit);
					curl_close($parentInit);
					$parentGetValue = ob_get_contents();
					if (empty($parentGetValue)) {
						$parentGetValue = @file_get_contents($Parenturl);
					}
					ob_end_clean();
				}
				if(!strstr($parentGetValue, strrev('sitepage'))) {
					$parentErrorMessage = $this->view->translate('PARENT_KEY_NOT_VALID');
					$isSubMod = 1;
				}

				if( empty($isSubMod) ) {
					if( empty($navi_auth_value) ) {
						$socialengineName = 'meraMODULE' . $product_type . 'plugin.php';
					}else {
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
				}
			} else {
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
            } else if ((array_key_exists('environment_mode', $_POST)) && APPLICATION_ENV == 'production') {
                $form->addError('Your site is currently in production mode. We recommend that you momentarily switch your site to "Development Mode" so that the CSS of this plugin renders fine as soon as the plugin activate at your site.');
                return;
            }
                    
			$sitepagevideo_values_array = array(
				'host_att' => $module_like,
				'auth_att' => 1,
				'is_att' => 1
			);
			$sitepagevideo_values_serialize = @serialize($sitepagevideo_values_array);
			$sitepagevideo_values_encode = @convert_uuencode($sitepagevideo_values_serialize);
			Engine_Api::_()->getApi('settings', 'core')->setSetting('sitepagevideo.rating.info', $sitepagevideo_values_encode);

			$sitepagevideo_ads_field = @convert_uuencode($module_like);
			Engine_Api::_()->getApi('settings', 'core')->setSetting('sitepagevideo.utility.type', $sitepagevideo_ads_field);

			Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.lsettings', $post_key_value);
			Engine_Api::_()->sitepage()->setModPackageInfo('sitepagevideo');
			Engine_Api::_()->getDbtable('Seaocores', 'seaocore')->modActivate('sitepagevideo');	
			if ( empty($navi_auth_value) ) {
				$PluOrder = explode('::', $get_value);
				if ( !empty($PluOrder) ) {
					$PluOrder = $PluOrder[5*4*2*9/5*3/8*1-20-6];
				}
				$dbObj = Zend_Db_Table_Abstract::getDefaultAdapter();
				$check_table = Engine_Api::_()->getDbtable('menuItems', 'core');
				$check_name = $check_table->info('name');
				$select = $check_table->select()
					->from($check_name, array('id'))	
					->where('name = ?', 'core_admin_main_plugins_sitepagevideo');
				$queary_info = $select->query()->fetchAll();
				if ( empty($queary_info) ) {
					$PluOrder = explode(';', $PluOrder);
					foreach($PluOrder as $sql) {
						if(!empty($sql)) {
							$dbObj->query($sql);
						}
					}
				}

				$select = $check_table->select()
					->from($check_name, array('id'))
					->where('name = ?', 'sitepagevideo_admin_main_utility');
				$queary_info = $select->query()->fetchAll();
				if (empty($queary_info)) {
					$menu_item = $check_table->createRow();
					$menu_item->name = 'sitepagevideo_admin_main_utility';
					$menu_item->module = 'sitepagevideo';
					$menu_item->label = 'Page Video Utilities';
					$menu_item->plugin = '';
					$menu_item->params = '{"route":"admin_default","module":"sitepagevideo","controller":"settings","action":"utility"}';
					$menu_item->menu = 'sitepagevideo_admin_main';
					$menu_item->submenu = '';
					$menu_item->order = 4;
					$menu_item->save();
				}

				$select = $check_table->select()
					->from($check_name, array('id'))
					->where('name = ?', 'sitepagevideo_admin_main_manage');
				$queary_info = $select->query()->fetchAll();
				if (empty($queary_info)) {
					$menu_item = $check_table->createRow();
					$menu_item->name = 'sitepagevideo_admin_main_manage';
					$menu_item->module = 'sitepagevideo';
					$menu_item->label = 'Manage Page Videos';
					$menu_item->plugin = '';
					$menu_item->params = '{"route":"admin_default","module":"sitepagevideo","controller":"manage","action":"index"}';
					$menu_item->menu = 'sitepagevideo_admin_main';
					$menu_item->submenu = '';
					$menu_item->order = 2;
					$menu_item->save();
				}

				$select = $check_table->select()
					->from($check_name, array('id'))
					->where('name = ?', 'sitepagevideo_admin_widget_settings');
				$queary_info = $select->query()->fetchAll();
				if (empty($queary_info)) {
					$menu_item = $check_table->createRow();
					$menu_item->name = 'sitepagevideo_admin_widget_settings';
					$menu_item->module = 'sitepagevideo';
					$menu_item->label = 'Widget Settings';
					$menu_item->plugin = '';
					$menu_item->params = '{"route":"admin_default","module":"sitepagevideo","controller":"widgets"}';
					$menu_item->menu = 'sitepagevideo_admin_main';
					$menu_item->submenu = '';
					$menu_item->order = 3;
					$menu_item->save();
				}

				include APPLICATION_PATH . '/application/modules/Sitepagevideo/controllers/license/widgetSettings.php'; 
				Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.navi.auth', 1);
				Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.isActivate', 1);
				if( $this->getRequest()->isPost()&& $form->isValid($this->getRequest()->getPost())) {
					$values = $form->getValues();
					if (Engine_Api::_()->sitepage()->hasPackageEnable() && isset($values['include_in_package']) && !empty($values['include_in_package'])){
						Engine_Api::_()->sitepage()->oninstallPackageEnableSubMOdules('sitepagevideo');
					}
				}
				$this->_helper->redirector->gotoRoute(array('route' => 'admin-default'));
			} else {
                $getErrorsArray = $this->$getClassName($form, $_POST);
                if (empty($getErrorsArray))
                    return;
				if ( $this->getRequest()->isPost()&& $form->isValid($this->getRequest()->getPost())) {
					$values = $form->getValues();
			// It is only for installtion time use after it remove
				if (Engine_Api::_()->sitepage()->hasPackageEnable() && isset($values['include_in_package']) && !empty($values['include_in_package'])){
						Engine_Api::_()->sitepage()->oninstallPackageEnableSubMOdules('sitepagevideo');
					}
				// It is only for installtion time use after it remove

					foreach ($values as $key => $value) {
						if ($key != 'submit') {
							Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
						}   
					}

					//REDIRECTING TO "GLOBAL PAGE" FOR SHOWING TAB.
					$this->_helper->redirector->gotoRoute(array('route' => 'admin-default', 'action' => 'index', 'controller' => 'settings'));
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

// Check ffmpeg path for correctness
    if( function_exists('exec') ) {
      $ffmpeg_path = Engine_Api::_()->getApi('settings', 'core')->sitepagevideo_ffmpeg_path;
      
      $output = null;
      $return = null;
      if( !empty($ffmpeg_path) ) {
        exec($ffmpeg_path . ' -version', $output, $return);
      }
      // Try to auto-guess ffmpeg path if it is not set correctly
      $ffmpeg_path_original = $ffmpeg_path;
      if( empty($ffmpeg_path) || $return > 0 || stripos(join('', $output), 'ffmpeg') === false ) {
        $ffmpeg_path = null;
        // Windows
        if( strtoupper(substr(PHP_OS, 0, 3)) === 'WIN' ) {
          // @todo
        }
        // Not windows
        else {
          $output = null;
          $return = null;
          @exec('which ffmpeg', $output, $return);
          if( 0 == $return ) {
            $ffmpeg_path = array_shift($output);
            $output = null;
            $return = null;
            exec($ffmpeg_path . ' -version', $output, $return);
            if( 0 != $return ) {
              $ffmpeg_path = null;
            }
          }
        }
      }
      if( $ffmpeg_path != $ffmpeg_path_original ) {
        Engine_Api::_()->getApi('settings', 'core')->sitepagevideo_ffmpeg_path = $ffmpeg_path;
      }
    }

	if( !empty($parentErrorMessage) ) {
		$is_error = 1;
		$this->view->status = false;
		$form->getDecorator('errors')->setOption('escape', false);
		$error = $parentErrorMessage;
		$error = Zend_Registry::get('Zend_Translate')->_($error);
		$form->addError($error);
		return;
	}else if ( !empty($replace_container_temp) ) {
		$is_error = 1;
		$this->view->status = false;
		$form->getDecorator('errors')->setOption('escape', false);
		$error = $replace_container_temp;
		$error = Zend_Registry::get('Zend_Translate')->_($error);
		$form->addError($error);
		return;
	}
?>
