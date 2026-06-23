<?php

$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/Sitecoupon/controllers/license/ilicense.php';
$is_file_exist = @file_exists($file_path);

$sitecoupon_host_name = '';
$sitecoupon_check_correct_attempt = '';
$sitecoupon_ads_create_host = '';
$sitecoupon_ads_create_host = $sitecoupon_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$sitecoupon_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitecoupon.mail.queue', 0);

$sitecoupon_check_correct_attempt = '';
if (!empty($sitecoupon_value_encode)) {
  $sitecoupon_value_decode = @convert_uudecode($sitecoupon_value_encode);
  $sitecoupon_values_array = @unserialize($sitecoupon_value_decode);
  $sitecoupon_check_correct_attempt = $sitecoupon_values_array['host_att'];
}

$sitecoupons_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitecoupon.access.code', 0);
if (!empty($sitecoupons_ad_field)) {
  $sitecoupons_ad_field = @convert_uudecode($sitecoupons_ad_field);
  $sitecoupon_ads_create_host = $sitecoupons_ad_field;
}

if (true || !empty($is_file_exist) || (( $sitecoupon_check_correct_attempt == $sitecoupon_host_name ) && ( $sitecoupon_ads_create_host == $sitecoupon_host_name ))) {
	global $getpaymentField;
	$getpaymentField = $is_file_exist;
  Zend_Registry::set('sitecoupon_allusages', 'enabled');
  Zend_Registry::set('sitecoupon_id_flag', 'enabled');
  Zend_Registry::set('sitecoupon_view_flag', 'enabled');
} else {
  Zend_Registry::set('sitecoupon_allusages', 0);
  Zend_Registry::set('sitecoupon_id_flag', 0);
  Zend_Registry::set('sitecoupon_view_flag', 0);
}
?>