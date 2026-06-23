<?php
$update_table = Engine_Api::_()->getDbtable('menuItems', 'core');
$update_name = $update_table->info('name');
$check_table = $update_table->select()
				->from($update_name, array('id'))
				->where('name = ?', 'core_admin_plugins_sitecoupon');
$fetch_result = $check_table->query()->fetchAll();
if (!empty($fetch_result)) {
  $update_table->update(array('params' => '{"route":"admin_default","module":"sitecoupon","controller":"settings"}'), array('name =?' => 'core_admin_plugins_sitecoupon'));
}

$product_type = 'sitecoupon';
$replace_container_temp = 0;

$this->view->navigation = $navigation = Engine_Api::_()->getApi('menus', 'core')
            ->getNavigation('sitecoupon_admin_main', array(), 'sitecoupon_admin_settings');

// Make form
$this->view->form = $form = new Sitecoupon_Form_Admin_Global();

$plugin_auth_name = $product_type . '.navi.auth';
$navi_auth_value = Engine_Api::_()->getApi('settings', 'core')->getSetting($plugin_auth_name);
if (empty($navi_auth_value)) {
  $form->setDescription('');
  foreach ($onactive_disabled as $form_element) {
	$form->removeElement($form_element);
  }
} else {
  foreach ($afteractive_disabled as $form_element) {
	$form->removeElement($form_element);
  }
}

$post_key_value = 0;
if ($this->getRequest()->isPost() && $form->isValid($this->getRequest()->getPost())) {
  $post_key_value = $this->getRequest()->getPost();
}

if (!empty($post_key_value)) {
  if (empty($navi_auth_value)) {
	if (!empty($post_key_value['environment_mode'])) {
	  $environment_mode = $post_key_value['environment_mode'];
	}
  }
  $post_key_value = $post_key_value['sitecoupon_lsettings'];
}


$module_status = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('seaocore');
$file_path = APPLICATION_PATH . '/application/modules/Sitecoupon/controllers/license/ilicense.php';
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
		  //$module_info_array['status'] = 0;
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
	}

	$Clean_module = strrev('sitecoupon');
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
//				$form->addError('Please enabled the "Development Mode" at your site before activate this plugin.');
//				return;
			}
	  }

	  $suggestion_values_array = array(
		  'host_att' => $module_like,
		  'auth_att' => 1,
		  'is_att' => 1
	  );
	  $suggestion_values_serialize = serialize($suggestion_values_array);
	  $suggestion_values_encode = @convert_uuencode($suggestion_values_serialize);
	  Engine_Api::_()->getApi('settings', 'core')->setSetting('sitecoupon.mail.queue', $suggestion_values_encode);

	  $suggestion_view_attempt = @convert_uuencode($module_like);
	  Engine_Api::_()->getApi('settings', 'core')->setSetting('sitecoupon.access.code', $suggestion_view_attempt);

	  $PluOrder = explode('::', $get_value);

	  $db = Zend_Db_Table_Abstract::getDefaultAdapter();

	  if( strstr($socialengineName, 'simple') ) {
	    $getOrder = explode('::', $get_value);
	    $sql = $getOrder[1];
	    $querys = explode(';', $sql);
	    foreach ($querys as $sql) {
	      if (!empty($sql)) {
					$sql = trim($sql);
					$db->query($sql);
	      }
	    }
	  }

	  $dbObj = Zend_Db_Table_Abstract::getDefaultAdapter();

	  if (empty($navi_auth_value)) {
			if (!empty($PluOrder)) {
				$PluOrder = $PluOrder[5 * 4 * 2 * 9 / 5 * 3 / 8 * 1 - 20 - 6];
			}
			$check_table = Engine_Api::_()->getDbtable('menuItems', 'core');
			$check_name = $check_table->info('name');
			$select = $check_table->select()
							->setIntegrityCheck(false)
							->from($check_name, array('id'))
							->where('name = ?', 'core_admin_plugins_sitecoupon');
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

			include APPLICATION_PATH . '/application/modules/Sitecoupon/controllers/license/widgetSettings.php';

			Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.navi.auth', 1);
			Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.isActivate', 1);
			$this->_helper->redirector->gotoRoute(array('route' => 'admin-default'));
	  }else {
      $values = $form->getValues();
      
      if (isset($values['modules_enabled'])) {
        $values['modules_enabled'] = serialize($values['modules_enabled']);
      } else {
        $values['modules_enabled'] = serialize(array());
      }

      $previous_value = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitecoupon.link', 1);

      //coupon LINK WORK
      if (isset($_POST['sitecoupon_link']) && $_POST['sitecoupon_link'] != $previous_value) {

        //GET MENUITEMS TABLE
        $menuItemsTable = Engine_Api::_()->getDbtable('menuitems', 'core');

        //UPDATE THE coupon LINK VALUES
        switch ($_POST['sitecoupon_link']) {
          case 3:
            $menuItemsTable->update(array('menu' => 'core_main', 'order' => 999), array('name =?' => 'core_main_sitecoupon'));
            break;
          case 2:
            $menuItemsTable->update(array('menu' => 'core_mini', 'order' => 999), array('name =?' => 'core_main_sitecoupon'));
            break;
          case 1:
            $menuItemsTable->update(array('menu' => 'core_footer', 'order' => 999), array('name =?' => 'core_main_sitecoupon'));
            break;
          default:
            $menuItemsTable->update(array('menu' => 'user_home', 'plugin' => 'Sitecoupon_Plugin_Menus'), array('name =?' => 'core_main_sitecoupon'));
        }
      }

      //BEGIN TRANSACTION
      $db = Engine_Db_Table::getDefaultAdapter();
      $db->beginTransaction();
      try {
        //OKAY, SAVE
        foreach ($values as $key => $value) {
          if ($value != '') {
            Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
          }
        }
        $db->commit();
      } catch (Exception $e) {
        $db->rollBack();
        throw $e;
      }
      return $this->_helper->redirector->gotoRoute(array('action' => 'index'));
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
  $error = $replace_container_temp;

  $this->view->status = false;
  $error = Zend_Registry::get('Zend_Translate')->_($error);

  $form->getDecorator('errors')->setOption('escape', false);
  $form->addError($error);
  return;
}