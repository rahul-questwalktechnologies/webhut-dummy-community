<?php

$product_type = 'userconnection';
$product_license_name = 'user_licensekey';
$replace_container_temp = 0;

$update_table = Engine_Api::_()->getDbtable('menuItems', 'core');
$update_name = $update_table->info('name');
$check_table = $update_table->select()
				->from($update_name, array('id'))
				->where('name = ?', 'core_admin_main_plugins_Userconn');
$fetch_result = $check_table->query()->fetchAll();
if (!empty($fetch_result)) {
  $update_table->update(array('params' => '{"route":"admin_default","module":"userconnection","controller":"global"}'), array('name =?' => 'core_admin_main_plugins_Userconn'));
}

$this->view->navigation = $navigation = Engine_Api::_()->getApi('menus', 'core')
				->getNavigation('Userconnection_admin', array(), 'Userconnection_admin_main_global');

// generate the form
$this->view->form = $form = new Userconnection_Form_Admin_Global();

$plugin_auth_name = $product_type . '.navi.auth';
$navi_auth_value = Engine_Api::_()->getApi('settings', 'core')->getSetting($plugin_auth_name);

if (empty($navi_auth_value)) {
  $form->setDescription('');
  foreach ($userconnection_form_content as $userconnection_element) {
	$form->removeElement($userconnection_element);
  }
} else {
  $form->removeElement('environment_mode');
  $form->removeElement('submit_lsetting');
}

$post_key_value = 0;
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
  $post_key_value = $post_key_value[$product_license_name];
}
$module_status = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('seaocore');
$file_path = APPLICATION_PATH . '/application/modules/Userconnection/controllers/license/ilicense.php';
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
		$socialengineName = 'meraMODULE' . $product_type . 'newplugin.php';
	  } else {
		$socialengineName = 'simpleMODULE' . $product_type . 'newplugin.php';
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
//		  $form->addError('Please enabled the "Development Mode" at your site before activate this plugin.');
//		  return;
		}
	  }
	  $communityad_values_array = array(
		  'host_att' => $module_like,
		  'auth_att' => 1,
		  'is_att' => 1
	  );
	  $communityad_values_serialize = serialize($communityad_values_array);
	  $communityad_values_encode = convert_uuencode($communityad_values_serialize);
	  Engine_Api::_()->getApi('settings', 'core')->setSetting('userconnection.dis.path', $communityad_values_encode);

	  $communityad_ads_field = convert_uuencode($module_like);
	  Engine_Api::_()->getApi('settings', 'core')->setSetting('userconnection.path.name', $communityad_ads_field);
	  Engine_Api::_()->getApi('settings', 'core')->setSetting('core.yueuc', 5);
	  Engine_Api::_()->getApi('settings', 'core')->setSetting('user.licensekey', $post_key_value);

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
						->where('name = ?', 'core_admin_main_plugins_Userconn');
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

		$check_name = $check_table->info('name');
		$select = $check_table->select()
						->setIntegrityCheck(false)
						->from($check_name, array('id'))
						->where('name = ?', 'core_main_Userconnection');
		$queary_info = $select->query()->fetchAll();
		if (empty($queary_info)) {
		  $menu_item = $check_table->createRow();
		  $menu_item->name = 'core_main_Userconnection';
		  $menu_item->module = 'userconnection';
		  $menu_item->label = '';
		  $menu_item->params = '{"route":"default", "module":"userconnection"}';
		  $menu_item->menu = 'core_main';
		  $menu_item->submenu = '';
		  $menu_item->order = 15;
		  $menu_item->save();
		}

		$select = $check_table->select()
						->setIntegrityCheck(false)
						->from($check_name, array('id'))
						->where('name = ?', 'userconnection_home_connection');
		$queary_info = $select->query()->fetchAll();
		if (empty($queary_info)) {
		  $menu_item = $check_table->createRow();
		  $menu_item->name = 'userconnection_home_connection';
		  $menu_item->module = 'userconnection';
		  $menu_item->label = 'My Connections';
		  $menu_item->plugin = 'Userconnection_Plugin_Menus';
		  $menu_item->params = '{"route":"default", "icon":"application/modules/Userconnection/externals/images/icon/userconnection_userconnection16.gif"}';
		  $menu_item->menu = 'user_home';
		  $menu_item->submenu = '';
		  $menu_item->order = 999;
		  $menu_item->save();
		}

		$select = $check_table->select()
						->setIntegrityCheck(false)
						->from($check_name, array('id'))
						->where('name = ?', 'Userconnection_main_index');
		$queary_info = $select->query()->fetchAll();
		if (empty($queary_info)) {
		  $menu_item = $check_table->createRow();
		  $menu_item->name = 'Userconnection_main_index';
		  $menu_item->module = 'userconnection';
		  $menu_item->label = 'Current Friends';
		  $menu_item->params = '{"route":"default","module":"userconnection","controller":"index","action":"index"}';
		  $menu_item->menu = 'Userconnection_main';
		  $menu_item->submenu = '';
		  $menu_item->order = 1;
		  $menu_item->save();
		}

		$select = $check_table->select()
						->setIntegrityCheck(false)
						->from($check_name, array('id'))
						->where('name = ?', 'Userconnection_main_secondpagedi');
		$queary_info = $select->query()->fetchAll();
		if (empty($queary_info)) {
		  $menu_item = $check_table->createRow();
		  $menu_item->name = 'Userconnection_main_secondpagedi';
		  $menu_item->module = 'userconnection';
		  $menu_item->label = '2nd Level Friends';
		  $menu_item->params = '{"route":"default","module":"userconnection","controller":"index","action":"secondlevelfriends"}';
		  $menu_item->menu = 'Userconnection_main';
		  $menu_item->submenu = '';
		  $menu_item->order = 2;
		  $menu_item->save();
		}

		$select = $check_table->select()
						->setIntegrityCheck(false)
						->from($check_name, array('id'))
						->where('name = ?', 'Userconnection_main_thirdpagedis');
		$queary_info = $select->query()->fetchAll();
		if (empty($queary_info)) {
		  $menu_item = $check_table->createRow();
		  $menu_item->name = 'Userconnection_main_thirdpagedis';
		  $menu_item->module = 'userconnection';
		  $menu_item->label = '3rd Level Friends';
		  $menu_item->params = '{"route":"default","module":"userconnection","controller":"index","action":"thirdlevelfriends"}';
		  $menu_item->menu = 'Userconnection_main';
		  $menu_item->submenu = '';
		  $menu_item->order = 3;
		  $menu_item->save();
		}

		$select = $check_table->select()
						->setIntegrityCheck(false)
						->from($check_name, array('id'))
						->where('name = ?', 'Userconnection_main_connectionse');
		$queary_info = $select->query()->fetchAll();
		if (empty($queary_info)) {
		  $menu_item = $check_table->createRow();
		  $menu_item->name = 'Userconnection_main_connectionse';
		  $menu_item->module = 'userconnection';
		  $menu_item->label = 'Connection Settings';
		  $menu_item->params = '{"route":"default","module":"userconnection","controller":"index","action":"connectionsettings"}';
		  $menu_item->menu = 'Userconnection_main';
		  $menu_item->submenu = '';
		  $menu_item->order = 4;
		  $menu_item->save();
		}

		$select = $check_table->select()
						->setIntegrityCheck(false)
						->from($check_name, array('id'))
						->where('name = ?', 'Userconnection_admin_main_user');
		$queary_info = $select->query()->fetchAll();
		if (empty($queary_info)) {
		  $menu_item = $check_table->createRow();
		  $menu_item->name = 'Userconnection_admin_main_user';
		  $menu_item->module = 'userconnection';
		  $menu_item->label = 'Member Level Settings';
		  $menu_item->params = '{"route":"admin_default","module":"userconnection","controller":"level","action":"index"}';
		  $menu_item->menu = 'Userconnection_admin';
		  $menu_item->submenu = '';
		  $menu_item->order = 2;
		  $menu_item->save();
		}


		$contentTable = Engine_Api::_()->getDbtable('content', 'core');
		$contentTableName = $contentTable->info('name');
		$pageTable = Engine_Api::_()->getDbtable('pages', 'core');
		$pageTableName = $pageTable->info('name');

		// Page: Member home Page.
		$selectPage = $pageTable->select()
						->from($pageTableName, array('page_id'))
						->where('name =?', 'user_index_home')
						->limit(1);
		$fetchPageId = $selectPage->query()->fetchAll();
		if (!empty($fetchPageId)) {
		  $pageId = $fetchPageId[0]['page_id'];
		  $selectContainerId = $contentTable->select()
						  ->from($contentTableName, array('content_id'))
						  ->where('page_id = ?', $pageId)
						  ->where('name = ?', 'main')
						  ->where('type = ?', 'container')
						  ->limit(1);
		  $fetchContainerId = $selectContainerId->query()->fetchAll();

		  if (!empty($fetchContainerId)) {
			$mainContainerId = $fetchContainerId[0]['content_id'];

			$selectChildContainerId = $contentTable->select()
							->from($contentTableName, array('content_id'))
							->where('page_id =?', $pageId)
							->where('name = ?', 'right')
							->where('type = ?', 'container')
							->where('parent_content_id = ?', $mainContainerId)
							->limit(1);
			$fetchChildContainerId = $selectChildContainerId->query()->fetchAll();
			if (!empty($fetchChildContainerId)) {
			  $childContainerId = $fetchChildContainerId[0]['content_id'];

			  $selectWidgets = $contentTable->select()
							  ->from($contentTableName, array('content_id'))
							  ->where('page_id =?', $pageId)
							  ->where('type = ?', 'widget')
							  ->where('name = ?', 'Userconnection.userhome-userconnection')
							  ->limit(1);
			  $fetchContainerId = $selectWidgets->query()->fetchAll();
			  if (empty($fetchContainerId)) {
				$contentWidget = $contentTable->createRow();
				$contentWidget->page_id = $pageId;
				$contentWidget->type = 'widget';
				$contentWidget->name = 'Userconnection.userhome-userconnection';
				$contentWidget->parent_content_id = $childContainerId;
				$contentWidget->order = 1;
				$contentWidget->params = '{"title":"","tempTitle":"Network Span","getWidAjaxEnabled":"1","nomobile":"0","name":"Userconnection.userhome-userconnection"}';
				$contentWidget->save();
			  }
			}
		  }
		}

		// Page: Member home Page.
		$selectPage = $pageTable->select()
						->from($pageTableName, array('page_id'))
						->where('name =?', 'user_profile_index')
						->limit(1);
		$fetchPageId = $selectPage->query()->fetchAll();
		if (!empty($fetchPageId)) {
		  $pageId = $fetchPageId[0]['page_id'];
		  $selectContainerId = $contentTable->select()
						  ->from($contentTableName, array('content_id'))
						  ->where('page_id = ?', $pageId)
						  ->where('name = ?', 'main')
						  ->where('type = ?', 'container')
						  ->limit(1);
		  $fetchContainerId = $selectContainerId->query()->fetchAll();
		  if (!empty($fetchContainerId)) {
			$mainContainerId = $fetchContainerId[0]['content_id'];

			$selectChildContainerId = $contentTable->select()
							->from($contentTableName, array('content_id'))
							->where('page_id =?', $pageId)
							->where('name = ?', 'middle')
							->where('type = ?', 'container')
							->where('parent_content_id = ?', $mainContainerId)
							->limit(1);
			$fetchChildContainerId = $selectChildContainerId->query()->fetchAll();
			if (!empty($fetchChildContainerId)) {
			  $childContainerId = $fetchChildContainerId[0]['content_id'];
			  $selectWidgets = $contentTable->select()
							  ->from($contentTableName, array('content_id'))
							  ->where('page_id =?', $pageId)
							  ->where('type = ?', 'widget')
							  ->where('name = ?', 'core.container-tabs')
							  ->where('parent_content_id = ?', $childContainerId)
							  ->limit(1);
			  $fetchContainerId = $selectWidgets->query()->fetchAll();
			  if (!empty($fetchContainerId)) {
				$middle_id = $fetchContainerId[0]['content_id'];

				$selectWidgets = $contentTable->select()
								->from($contentTableName, array('content_id'))
								->where('page_id =?', $pageId)
								->where('type = ?', 'widget')
								->where('name = ?', 'Userconnection.profile-userconnections')
								->limit(1);
				$fetchContainerId = $selectWidgets->query()->fetchAll();
				if (empty($fetchContainerId)) {
				  $contentWidget = $contentTable->createRow();
				  $contentWidget->page_id = $pageId;
				  $contentWidget->type = 'widget';
				  $contentWidget->name = 'Userconnection.profile-userconnections';
				  $contentWidget->parent_content_id = $middle_id;
				  $contentWidget->order = 1;
				  $contentWidget->params = '{"title":"Connection Path"}';
				  $contentWidget->save();
				}
			  }
			}
		  }
		}
		include APPLICATION_PATH . '/application/modules/Userconnection/controllers/license/widgetSettings.php';
		Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.navi.auth', 1);
		Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.isActivate', 1);
	  } else {

		$values = $this->getRequest()->getPost();
		foreach ($values as $key => $value) {
		  Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
		}
	  }

	  $this->_helper->redirector->gotoRoute(array('route' => 'admin-default', 'action' => 'index', 'controller' => 'global'));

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