<?php

$module_name = 'userconnection';
$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/Userconnection/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);

$userconnection_host_name = '';
$userconnection_check_correct_attempt = '';
$userconnection_ads_create_host = '';
$userconnection_ads_create_host = $userconnection_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$userconnection_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('userconnection.path.name', 0);
if (!empty($userconnection_ad_field)) {
  $userconnection_ad_field = convert_uudecode($userconnection_ad_field);
  $userconnection_ads_create_host = $userconnection_ad_field;
}

$userconnection_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('userconnection.dis.path', 0);
$userconnection_check_correct_attempt = '';
if (!empty($userconnection_value_encode)) {
  $userconnection_value_decode = convert_uudecode($userconnection_value_encode);
  $userconnection_values_array = unserialize($userconnection_value_decode);
  $userconnection_check_correct_attempt = $userconnection_values_array['host_att'];
}

if (true || !empty($is_file_exist) || (( $userconnection_check_correct_attempt == $userconnection_host_name ) && ( $userconnection_ads_create_host == $userconnection_host_name ))) {
  global $userconnection_path_type;
  $userconnection_path_type = 'userconnection';
  global $userconnection_user_info;
  $userconnection_user_info = '5';
  Zend_Registry::set('userconnection_profile_type', 'set');
  Zend_Registry::set('userconnection_userhome_path', 'community');
} else {
  Zend_Registry::set('userconnection_profile_type', 0);
  Zend_Registry::set('userconnection_userhome_path', 0);
}
?>