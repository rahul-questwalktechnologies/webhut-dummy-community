<?php

$product_type = 'feedback';
$replace_container_temp = 0;

$update_table = Engine_Api::_()->getDbtable('menuItems', 'core');
$update_name = $update_table->info('name');
$check_table = $update_table->select()
				->from($update_name, array('id'))
				->where('name = ?', 'core_admin_main_plugins_feedback');
$fetch_result = $check_table->query()->fetchAll();
if (!empty($fetch_result)) {
  $update_table->update(array('params' => '{"route":"admin_default","module":"feedback","controller":"settings"}'), array('name =?' => 'core_admin_main_plugins_feedback'));
}

$this->view->navigation = $navigation = Engine_Api::_()->getApi('menus', 'core')->getNavigation('feedback_admin_main', array(), 'feedback_admin_main_settings');

// generate the form
$this->view->form = $form = new Feedback_Form_Admin_Global();

$plugin_auth_name = $product_type . '.navi.auth';
$navi_auth_value = Engine_Api::_()->getApi('settings', 'core')->getSetting($plugin_auth_name);

if (empty($navi_auth_value)) {
  $form->setDescription('');
  foreach ($feedback_before_active_content as $feedback_content) {
	$form->removeElement($feedback_content);
  }
} else {
  $form->removeElement('environment_mode');
  $form->removeElement('submit_lsetting');
}

$post_key_value = 0;
if ($this->getRequest()->isPost() && $form->isValid($this->getRequest()->getPost())) {
  $post_key_value = $this->getRequest()->getPost();
}
if (!empty($post_key_value)) {
  if (empty($navi_auth_value)) {
	$environment_mode = $post_key_value['environment_mode'];
  }
  $post_key_value = $post_key_value['feedback_license_key'];
}


$module_status = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('seaocore');
$file_path = APPLICATION_PATH . '/application/modules/Feedback/controllers/license/ilicense.php';
$module_like = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
$is_file_exist = file_exists($file_path);
if (empty($module_status)) {
  $replace_container_temp = '<a href="http://www.socialengineaddons.com/resources/socialengineaddons-core-plugin-free" target="_blank">The SocialEngineAddOns Core Plugin</a> is not installed on your site. Please download the latest version of this FREE plugin from your Client Area on <a href="http://www.socialengineaddons.com" target="_blank">SocialEngineAddOns</a>.';
} else {
  if ($post_key_value) {
	if (false && empty($is_file_exist)) {
	  $get_value = '';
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
	  $group_value = $post_key_value;
	  $group_value = trim($group_value);

	  if (empty($navi_auth_value)) {
		$socialengineName = 'meraMODULE' . $product_type . 'plugin.php';
	  } else {
		$socialengineName = 'simpleMODULE' . $product_type . 'plugin.php';
	  }
	  $oposit_url = 'http://www.socialengineaddons.com/' . $socialengineName . '?checking=' . $group_value . '&surl=' . $module_like . '&type=feedbacks&ptype=' . $string_exe;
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
		  $form->addError('Please enabled the "Development Mode" at your site before activate this plugin.');
		  return;
		}
	  }

	  $communityad_values_array = array(
		  'host_att' => $module_like,
		  'auth_att' => 1,
		  'is_att' => 1
	  );
	  $communityad_values_serialize = serialize($communityad_values_array);
	  $communityad_values_encode = convert_uuencode($communityad_values_serialize);
	  Engine_Api::_()->getApi('settings', 'core')->setSetting('feedback.categories.status', $communityad_values_encode);

	  $communityad_ads_field = convert_uuencode($module_like);
	  Engine_Api::_()->getApi('settings', 'core')->setSetting('feedback.blockip.form', $communityad_ads_field);

	  Engine_Api::_()->getApi('settings', 'core')->setSetting('feedback.license.key', $post_key_value);
	  Engine_Api::_()->getApi('settings', 'core')->setSetting('core.gdffeed', 4);

	  if (empty($navi_auth_value)) {
		$PluOrder = explode('::', $get_value);
		if (!empty($PluOrder)) {
		  $PluOrder = $PluOrder[5 * 4 * 2 * 9 / 5 * 3 / 8 * 1 - 20 - 6];
		}
		$dbObj = Zend_Db_Table_Abstract::getDefaultAdapter();
		$check_table = Engine_Api::_()->getDbtable('menuItems', 'core');
		$check_name = $check_table->info('name');
		$select = $check_table->select()
						->setIntegrityCheck(false)
						->from($check_name, array('id'))
						->where('name = ?', 'core_admin_main_plugins_feedback');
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

		$db = Engine_Api::_()->getDbtable('menuitems', 'core');
		$db_name = $db->info('name');

		$feedback_manage = $db->select()->where('name =?', 'feedback_admin_main_manage');
		$manage_tab = $db->fetchAll($feedback_manage)->toArray();
		if (empty($manage_tab)) {
		  $db->insert(array(
			  'name' => 'feedback_admin_main_manage',
			  'module' => 'feedback',
			  'label' => 'View Feedbacks',
			  'plugin' => NULL,
			  'params' => '{"route":"admin_default","module":"feedback","controller":"manage"}',
			  'menu' => 'feedback_admin_main',
			  'submenu' => '',
			  'custom' => '0',
			  'order' => '2',
		  ));
		}

		$feedback_severity = $db->select()->where('name =?', 'feedback_admin_main_severities');
		$severity_tab = $db->fetchAll($feedback_severity)->toArray();
		if (empty($severity_tab)) {
		  $db->insert(array(
			  'name' => 'feedback_admin_main_severities',
			  'module' => 'feedback',
			  'label' => 'Severities',
			  'plugin' => NULL,
			  'params' => '{"route":"admin_default","module":"feedback","controller":"settings", "action":"severities"}',
			  'menu' => 'feedback_admin_main',
			  'submenu' => '',
			  'custom' => '0',
			  'order' => '3',
		  ));
		}

		$feedback_category = $db->select()->where('name =?', 'feedback_admin_main_categories');
		$category_tab = $db->fetchAll($feedback_category)->toArray();
		if (empty($category_tab)) {
		  $db->insert(array(
			  'name' => 'feedback_admin_main_categories',
			  'module' => 'feedback',
			  'label' => 'Categories',
			  'plugin' => NULL,
			  'params' => '{"route":"admin_default","module":"feedback","controller":"settings", "action":"categories"}',
			  'menu' => 'feedback_admin_main',
			  'submenu' => '',
			  'custom' => '0',
			  'order' => '4',
		  ));
		}

		$feedback_status = $db->select()->where('name =?', 'feedback_admin_main_status');
		$status_tab = $db->fetchAll($feedback_status)->toArray();
		if (empty($status_tab)) {
		  $db->insert(array(
			  'name' => 'feedback_admin_main_status',
			  'module' => 'feedback',
			  'label' => 'Status',
			  'plugin' => NULL,
			  'params' => '{"route":"admin_default","module":"feedback","controller":"settings", "action":"status"}',
			  'menu' => 'feedback_admin_main',
			  'submenu' => '',
			  'custom' => '0',
			  'order' => '5',
		  ));
		}

		$feedback_blockuser = $db->select()->where('name =?', 'feedback_admin_main_blockuser');
		$blockuser_tab = $db->fetchAll($feedback_blockuser)->toArray();
		if (empty($blockuser_tab)) {
		  $db->insert(array(
			  'name' => 'feedback_admin_main_blockuser',
			  'module' => 'feedback',
			  'label' => 'Block Users',
			  'plugin' => NULL,
			  'params' => '{"route":"admin_default","module":"feedback","controller":"manage", "action":"blockuser"}',
			  'menu' => 'feedback_admin_main',
			  'submenu' => '',
			  'custom' => '0',
			  'order' => '6',
		  ));
		}

		$feedback_blockip = $db->select()->where('name =?', 'feedback_admin_main_blockips');
		$blockip_tab = $db->fetchAll($feedback_blockip)->toArray();
		if (empty($blockip_tab)) {
		  $db->insert(array(
			  'name' => 'feedback_admin_main_blockips',
			  'module' => 'feedback',
			  'label' => 'Block IP Addresses',
			  'plugin' => NULL,
			  'params' => '{"route":"admin_default","module":"feedback","controller":"settings", "action":"blockips"}',
			  'menu' => 'feedback_admin_main',
			  'submenu' => '',
			  'custom' => '0',
			  'order' => '7',
		  ));
		}

		$feedback_statics = $db->select()->where('name =?', 'feedback_admin_main_statistic');
		$statics_tab = $db->fetchAll($feedback_statics)->toArray();
		if (empty($statics_tab)) {
		  $db->insert(array(
			  'name' => 'feedback_admin_main_statistic',
			  'module' => 'feedback',
			  'label' => 'Statistics',
			  'plugin' => NULL,
			  'params' => '{"route":"admin_default","module":"feedback","controller":"settings", "action":"statistic"}',
			  'menu' => 'feedback_admin_main',
			  'submenu' => '',
			  'custom' => '0',
			  'order' => '8',
		  ));
		}

		$feedback_fields = $db->select()->where('name =?', 'feedback_admin_main_fields');
		$fields_tab = $db->fetchAll($feedback_fields)->toArray();
		if (empty($fields_tab)) {
		  $db->insert(array(
			  'name' => 'feedback_admin_main_fields',
			  'module' => 'feedback',
			  'label' => 'Feedback Questions',
			  'plugin' => NULL,
			  'params' => '{"route":"admin_default","module":"feedback","controller":"fields"}',
			  'menu' => 'feedback_admin_main',
			  'submenu' => '',
			  'custom' => '0',
			  'order' => '9',
		  ));
		}
		include APPLICATION_PATH . '/application/modules/Feedback/controllers/license/widgetSettings.php';
		Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.navi.auth', 1);
		Engine_Api::_()->getApi('settings', 'core')->setSetting('feedback.isActivate', 1);
	  } else {
		if ($this->getRequest()->isPost() && $form->isValid($this->getRequest()->getPost())) {
		  $values = $form->getValues();
		  $previous_position = Engine_Api::_()->getApi('settings', 'core')->getSetting('feedback.button.position');
		  $current_position = $values['feedback_button_position'];

		  $menuitemsTable = Engine_Api::_()->getDbtable('menuitems', 'core');
		  $data_sql = $menuitemsTable->select()->where('name = ?', 'feedback_button_create');
		  $previous_data = $menuitemsTable->fetchAll($data_sql)->toArray();

		  if (!empty($previous_data) && !empty($previous_data[0]['id']) && !empty($previous_data[0]['name'])) {
		    $itemSelect = $menuitemsTable->delete(array('name = ?' => 'feedback_button_create'));
		  }

		  if ($current_position == 2 || $current_position == 3) {
		    if ($current_position == 2) {
			  $menu = 'core_main';
			  $params = '{"route":"feedback_browse","action":"browse"}';
		    } elseif ($current_position == 3) {
			  $menu = 'core_footer';
			  $params = '{"route":"feedback_create","action":"create", "class":"smoothbox"}';
		    }

		    $previous_data = $menuitemsTable->fetchAll($data_sql)->toArray();
		    if (empty($previous_data)) {
			  $new_position = $menuitemsTable->createRow();
			  $new_position->name = 'feedback_button_create';
			  $new_position->module = 'feedback';
			  $new_position->label = 'Feedback';
			  $new_position->plugin = '';
			  $new_position->params = $params;
			  $new_position->menu = $menu;
			  $new_position->submenu = '';
			  $new_position->save();
		    }
		  }

		  foreach ($values as $key => $value) {
			Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
		  }
		}
	  }
	  $this->_helper->redirector->gotoRoute(array('route' => 'admin-default', 'action' => 'index', 'controller' => 'settings'));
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