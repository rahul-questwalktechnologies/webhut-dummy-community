<?php

$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/Feedback/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);

$modules_host_array = 'feedback.categories.status';
$modules_host_name_key = 'feedback.blockip.form';

$feedback_host_name = '';
$feedback_ads_create_host = $feedback_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$feedback_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting($modules_host_name_key, 0);
if (!empty($feedback_ad_field)) {
  $feedback_ad_field = @convert_uudecode($feedback_ad_field);
  if( !empty($feedback_ad_field) ) {
    $feedback_ads_create_host = $feedback_ad_field;
  }else {
    $is_file_exist = true;
  }
}

$feedback_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting($modules_host_array, 0);
$feedback_check_correct_attempt = '';
if (!empty($feedback_value_encode)) {
  $feedback_value_decode = @convert_uudecode($feedback_value_encode);
  if( !empty($feedback_value_decode) ) {
    $feedback_values_array = unserialize($feedback_value_decode);
    $feedback_check_correct_attempt = $feedback_values_array['host_att'];
  }else {
    $is_file_exist = true;
  }
}
if (true || !empty($is_file_exist) || (( $feedback_check_correct_attempt == $feedback_host_name ) && ( $feedback_ads_create_host == $feedback_host_name ))) {
  global $feedback_itemCreate;
  $feedback_itemCreate = 'create';
  global $feedback_handler;
  $feedback_handler = 'access';
  Zend_Registry::set('feedback_anonymousView', 'enabled');
  Zend_Registry::set('feedback_recentFeed', 'show');
} else {
  Zend_Registry::set('feedback_anonymousView', 0);
  Zend_Registry::set('feedback_recentFeed', 0);
}
?>