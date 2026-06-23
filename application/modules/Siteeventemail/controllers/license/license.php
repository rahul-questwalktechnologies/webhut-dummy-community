<?php

$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/siteeventemail/controllers/license/ilicense.php';
$is_file_exist = @file_exists($file_path);
$module_name = 'siteeventemail';

$siteeventemail_host_name = '';
$siteeventemail_check_correct_attempt = '';
$siteeventemail_ads_create_host = '';
$siteeventemail_ads_create_host = $siteeventemail_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$siteeventemail_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteeventemail.gettype.info', 0);
if (!empty($siteeventemail_ad_field)) {
    $siteeventemail_ad_field = @convert_uudecode($siteeventemail_ad_field);
    $siteeventemail_ads_create_host = $siteeventemail_ad_field;
}

$siteeventemail_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteeventemail.getsetting.type', 0);
if (!empty($siteeventemail_value_encode)) {
    $siteeventemail_value_decode = @convert_uudecode($siteeventemail_value_encode);
    $siteeventemail_values_array = @unserialize($siteeventemail_value_decode);
    $siteeventemail_check_correct_attempt = $siteeventemail_values_array['host_att'];
}

if (true || !empty($is_file_exist) || (( $siteeventemail_check_correct_attempt == $siteeventemail_host_name ) && ( $siteeventemail_ads_create_host == $siteeventemail_host_name ))) {
    Zend_Registry::set('siteeventemailFinishEvents', 'send_email');
    Zend_Registry::set('siteeventemailReminderEvents', 'send_email');
} else {
    Zend_Registry::set('siteeventemailFinishEvents', 0);
    Zend_Registry::set('siteeventemailReminderEvents', 0);
}
?>