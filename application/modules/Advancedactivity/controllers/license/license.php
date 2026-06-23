<?php

$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/Advancedactivity/controllers/license/ilicense.php';
$is_file_exist = @file_exists($file_path);

$advancedactivity_host_name = '';
$advancedactivity_check_correct_attempt = '';
$advancedactivity_ads_create_host = '';
$advancedactivity_ads_create_host = $advancedactivity_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$advancedactivity_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('advancedactivity.post.active', 0);

$advancedactivity_check_correct_attempt = '';
if (!empty($advancedactivity_value_encode)) {
  $advancedactivity_value_decode = @convert_uudecode($advancedactivity_value_encode);
  $advancedactivity_values_array = @unserialize($advancedactivity_value_decode);
  $advancedactivity_check_correct_attempt = $advancedactivity_values_array['host_att'];
}

$advancedactivitys_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('advancedactivity.view.attempt', 0);
if (!empty($advancedactivitys_ad_field)) {
  $advancedactivitys_ad_field = @convert_uudecode($advancedactivitys_ad_field);
  $advancedactivity_ads_create_host = $advancedactivitys_ad_field;
}
if (true || !empty($is_file_exist) || (( $advancedactivity_check_correct_attempt == $advancedactivity_host_name ) && ( $advancedactivity_ads_create_host == $advancedactivity_host_name ))) {
  global $welcomeTab_post;
  $welcomeTab_post = 'set';
  Zend_Registry::set('advancedactivity_feedEnabled', 'enabled');
  Zend_Registry::set('advancedactivity_facebookType', 'enabled');
  Zend_Registry::set('advancedactivity_twitterType', 'enabled');
  Zend_Registry::set('advancedactivity_infotooltip_post', 'enabled');
} else {
  Zend_Registry::set('advancedactivity_feedEnabled', 0);
  Zend_Registry::set('advancedactivity_facebookType', 0);
  Zend_Registry::set('advancedactivity_twitterType', 0);
  Zend_Registry::set('advancedactivity_infotooltip_post', 0);
}
?>