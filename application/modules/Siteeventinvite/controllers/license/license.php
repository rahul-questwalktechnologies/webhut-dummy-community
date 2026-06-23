<?php

$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/siteeventinvite/controllers/license/ilicense.php';
$is_file_exist = @file_exists($file_path);
$module_name = 'siteeventinvite';

$siteeventinvite_host_name = '';
$siteeventinvite_check_correct_attempt = '';
$siteeventinvite_ads_create_host = '';
$siteeventinvite_ads_create_host = $siteeventinvite_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$siteeventinvite_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteeventinvite.getutility.type', 0);
if (!empty($siteeventinvite_ad_field)) {
    $siteeventinvite_ad_field = @convert_uudecode($siteeventinvite_ad_field);
    $siteeventinvite_ads_create_host = $siteeventinvite_ad_field;
}

$siteeventinvite_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteeventinvite.getrating.info', 0);
if (!empty($siteeventinvite_value_encode)) {
    $siteeventinvite_value_decode = @convert_uudecode($siteeventinvite_value_encode);
    $siteeventinvite_values_array = @unserialize($siteeventinvite_value_decode);
    $siteeventinvite_check_correct_attempt = $siteeventinvite_values_array['host_att'];
}

if (true || !empty($is_file_exist) || (( $siteeventinvite_check_correct_attempt == $siteeventinvite_host_name ) && ( $siteeventinvite_ads_create_host == $siteeventinvite_host_name ))) {
    Zend_Registry::set('siteeventinviteUsercontacts', 'allow');
    Zend_Registry::set('siteeventinviteFriendEventInvite', 'fb_friend_invite');
    Zend_Registry::set('siteeventinviteFbFriendEnabled', '1');
    Zend_Registry::set('siteeventinviteGutterLink', '1');
} else {
    Zend_Registry::set('siteeventinviteUsercontacts', 0);
    Zend_Registry::set('siteeventinviteFriendEventInvite', 0);
    Zend_Registry::set('siteeventinviteFbFriendEnabled', 0);
    Zend_Registry::set('siteeventinviteGutterLink', 0);
}
?>