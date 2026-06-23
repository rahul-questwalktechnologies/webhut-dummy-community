<?php

$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/Siteusercoverphoto/controllers/license/ilicense.php';
$is_file_exist = @file_exists($file_path);

$sitemobile_check_correct_attempt = $sitemobile_ads_create_host = $sitemobile_host_name = '';
$sitemobile_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$sitemobile_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteusercoverphoto.album.set', 0);
$sitemobile_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteusercoverphoto.view.attempt', 0);
if (!empty($sitemobile_ad_field)) {
    $sitemobile_ad_field = @convert_uudecode($sitemobile_ad_field);
    $sitemobile_ads_create_host = $sitemobile_ad_field;
}

if (!empty($sitemobile_value_encode)) {
    $sitemobile_value_decode = @convert_uudecode($sitemobile_value_encode);
    $sitemobile_values_array = @unserialize($sitemobile_value_decode);
    $sitemobile_check_correct_attempt = $sitemobile_values_array['host_att'];
}

if (true || !empty($is_file_exist) || (( $sitemobile_check_correct_attempt == $sitemobile_host_name ) && ( $sitemobile_ads_create_host == $sitemobile_host_name ))) {
    Zend_Registry::set('siteuserCoverPhotoInfo', 'set');
    Zend_Registry::set('siteuserCoverPhotoMobile', 'set');
    Zend_Registry::set('siteuserCoverPhotoFields', 'set');
} else {
    Zend_Registry::set('siteuserCoverPhotoInfo', 0);
    Zend_Registry::set('siteuserCoverPhotoMobile', 0);
    Zend_Registry::set('siteuserCoverPhotoFields', 0);
}
?>
