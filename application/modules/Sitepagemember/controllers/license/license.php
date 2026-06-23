<?php

$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/Sitepagemember/controllers/license/ilicense.php';
$is_file_exist = @file_exists($file_path);
$module_name = 'sitepagemember';

$sitepagemember_host_name = '';
$sitepagemember_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$sitepagemember_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagemember.local.type', 0);
$sitepagemember_ads_create_host = '';
if (!empty($sitepagemember_ad_field)) {
    $sitepagemember_ad_field = @convert_uudecode($sitepagemember_ad_field);
    $sitepagemember_ads_create_host = $sitepagemember_ad_field;
}

$sitepagemember_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagemember.import.info', 0);
$sitepagemember_check_correct_attempt = '';
if (!empty($sitepagemember_value_encode)) {
    $sitepagemember_value_decode = @convert_uudecode($sitepagemember_value_encode);
    $sitepagemember_values_array = @unserialize($sitepagemember_value_decode);
    $sitepagemember_check_correct_attempt = $sitepagemember_values_array['host_att'];
}

if (true || !empty($is_file_exist) || (( $sitepagemember_check_correct_attempt == $sitepagemember_host_name ) && ( $sitepagemember_ads_create_host == $sitepagemember_host_name ))) {
    Zend_Registry::set('sitepagememberMenuActive', 'active');
    Zend_Registry::set('sitepagememberBaseDir', 'base_dir');
    Zend_Registry::set('sitepagememberSearchType', 'search');
    Zend_Registry::set('sitepagememberGetAnnouncement', 'active');
    Zend_Registry::set('sitepagememberProfile', 'member_profile');
    Zend_Registry::set('sitepagememberBrowse', 'enabled');
    Zend_Registry::set('sitepagememberGetAnnouucement', 'get_annouucement');
} else {
    Zend_Registry::set('sitepagememberMenuActive', 0);
    Zend_Registry::set('sitepagememberBaseDir', 0);
    Zend_Registry::set('sitepagememberSearchType', 0);
    Zend_Registry::set('sitepagememberGetAnnouncement', 0);
    Zend_Registry::set('sitepagememberProfile', 0);
    Zend_Registry::set('sitepagememberBrowse', 0);
    Zend_Registry::set('sitepagememberGetAnnouucement', 0);
}
?>