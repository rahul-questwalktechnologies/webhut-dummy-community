<?php

$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/Sitealbum/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);

$sitealbum_host_name = '';
$sitealbum_ads_create_host = $sitealbum_host_name = str_replace("www.", "", strtolower($_SERVER['HTTP_HOST']));

$sitealbum_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitealbum.phototarget', 0);
$sitealbum_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitealbum.getname', 0);
if (!empty($sitealbum_ad_field)) {
    $sitealbum_ad_field = convert_uudecode($sitealbum_ad_field);
    $sitealbum_ads_create_host = $sitealbum_ad_field;
}

$sitealbum_check_correct_attempt = '';
if (!empty($sitealbum_value_encode)) {
    $sitealbum_value_decode = convert_uudecode($sitealbum_value_encode);
    $sitealbum_values_array = unserialize($sitealbum_value_decode);
    $sitealbum_check_correct_attempt = $sitealbum_values_array['host_att'];
}

if (true || !empty($is_file_exist) || (( $sitealbum_check_correct_attempt == $sitealbum_host_name ) && ( $sitealbum_ads_create_host == $sitealbum_host_name ))) {
    Zend_Registry::set('sitealbum_getlightbox', 'enabled');
    Zend_Registry::set('sitealbum_getview', 'enabled');
    Zend_Registry::set('sitealbum_getajaxview', 'enabled');
    Zend_Registry::set('sitealbum_countview', 'enabled');
    Zend_Registry::set('sitealbum_featuredview', 'enabled');
} else {
    Zend_Registry::set('sitealbum_getlightbox', 0);
    Zend_Registry::set('sitealbum_getview', 0);
    Zend_Registry::set('sitealbum_getajaxview', 0);
    Zend_Registry::set('sitealbum_countview', 0);
    Zend_Registry::set('sitealbum_featuredview', 0);
}
?>