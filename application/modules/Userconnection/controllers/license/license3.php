<?php

$product_type = 'userconnection';
$modules_host_array = 'userconnection.dis.path';
$modules_host_name_key = 'userconnection.path.name';

$db = $this->getDb();
$file_path = APPLICATION_PATH . '/application/modules/Userconnection/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
$select = new Zend_Db_Select($db);
$select
		->from('engine4_core_settings')
		->where('name = ?', 'user.licensekey');

$list_key_check = $select->query()->fetchObject();
if (!empty($list_key_check) || !empty($is_file_exist)) {
  if (false && empty($is_file_exist)) {
	$key = $list_key_check->value;
	$keyValue = trim($key);
	$c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
	$module_file_name = 'finalmodule' . $product_type . 'newplugin.php';
	$oposit_url = 'http://www.socialengineaddons.com/' . $module_file_name . '?checking=' . $keyValue . '&surl=' . $c . '&type=' . $product_type;
	if (empty($get_value)) {
	  $getModule = $oposit_url;
	  $ch = curl_init();
	  $timeout = 0;
	  curl_setopt($ch, CURLOPT_URL, $getModule);
	  curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, $timeout);
	  ob_start();
	  curl_exec($ch);
	  curl_close($ch);
	  $get_value = ob_get_contents();
	  if (empty($get_value)) {
		$get_value = @file_get_contents($getModule);
	  }
	  ob_end_clean();
	}
  } else {
	include $file_path;
  }
  $Clean_module = strrev($product_type);
  if (true || strstr($get_value, $Clean_module)) {

	$module_like = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

	$select = new Zend_Db_Select($db);
	$select
			->from('engine4_core_modules')
			->where('name = ?', $product_type);
	$sugg_module_check = $select->query()->fetchObject();
	if (!empty($sugg_module_check)) {
	  $suggestion_version = $sugg_module_check->version;
	  if ($suggestion_version < '4.1.0') {
		$select = new Zend_Db_Select($db);
		$select
				->from('engine4_core_settings')
				->where('name = ?', $product_type . '.navi.auth');
		$sugg_variable_check = $select->query()->fetchObject();
		if (empty($sugg_variable_check)) {
		  $db->insert('engine4_core_settings', array(
			  'name' => $product_type . '.navi.auth',
			  'value' => 1,
		  ));
		}
	  }
	}

	$product_values_array = array(
		'host_att' => $module_like,
		'auth_att' => 1,
		'is_att' => 1
	);
	$product_values_serialize = serialize($product_values_array);
	$product_values_encode = convert_uuencode($product_values_serialize);

	$select = new Zend_Db_Select($db);
	$select
			->from('engine4_core_settings')
			->where('name = ?', $modules_host_array);
	$list_host_check = $select->query()->fetchObject();
	if (empty($list_host_check)) {
	  $db->insert('engine4_core_settings', array(
		  'name' => $modules_host_array,
		  'value' => $product_values_encode,
	  ));
	} else {
	  $db->update('engine4_core_settings', array(
		  'value' => $product_values_encode
			  ), array('name =?' => $modules_host_array));
	}

	$modules_host_name_value = convert_uuencode($module_like);
	$select = new Zend_Db_Select($db);
	$select
			->from('engine4_core_settings')
			->where('name = ?', $modules_host_name_key);
	$userconnection_set_host = $select->query()->fetchObject();
	if (empty($userconnection_set_host)) {
	  $db->insert('engine4_core_settings', array(
		  'name' => $modules_host_name_key,
		  'value' => $modules_host_name_value,
	  ));
	} else {
	  $db->update('engine4_core_settings', array(
		  'value' => $modules_host_name_value
			  ), array('name =?' => $modules_host_name_key));
	}

	$select = new Zend_Db_Select($db);
	$select
			->from('engine4_core_settings')
			->where('name = ?', 'core.yueuc');
	$userconnection_set_host = $select->query()->fetchObject();
	if (empty($userconnection_set_host)) {
	  $db->insert('engine4_core_settings', array(
		  'name' => 'core.yueuc',
		  'value' => 5,
	  ));
	} else {
	  $db->update('engine4_core_settings', array(
		  'value' => 5
			  ), array('name =?' => 'core.yueuc'));
	}

	$select = new Zend_Db_Select($db);
	$select
			->from('engine4_core_settings')
			->where('name = ?', 'userconnection.path.info');
	$userconnection_set_host = $select->query()->fetchObject();
	if (empty($userconnection_set_host)) {
	  $db->insert('engine4_core_settings', array(
		  'name' => 'userconnection.path.info',
		  'value' => time(),
	  ));
	}

	$select = new Zend_Db_Select($db);
	$select
			->from('engine4_core_settings')
			->where('name = ?', 'userconnection.path.type');
	$userconnection_set_host = $select->query()->fetchObject();
	if (empty($userconnection_set_host)) {
	  $db->insert('engine4_core_settings', array(
		  'name' => 'userconnection.path.type',
		  'value' => 'curl',
	  ));
	}

	$base_encoded = base64_encode('/Userconnection/controllers/license/license2.php');
	$select = new Zend_Db_Select($db);
	$select
			->from('engine4_core_settings')
			->where('name = ?', 'userconnection.path.dir');
	$userconnection_set_host = $select->query()->fetchObject();
	if (empty($userconnection_set_host)) {
	  $db->insert('engine4_core_settings', array(
		  'name' => 'userconnection.path.dir',
		  'value' => $base_encoded,
	  ));
	}

	$select = new Zend_Db_Select($db);
	$select
			->from('engine4_core_settings')
			->where('name = ?', 'userconnection.path.limit');
	$userconnection_set_host = $select->query()->fetchObject();
	if (empty($userconnection_set_host)) {
	  $db->insert('engine4_core_settings', array(
		  'name' => 'userconnection.path.limit',
		  'value' => 3888000,
	  ));
	}
  }
}
?>