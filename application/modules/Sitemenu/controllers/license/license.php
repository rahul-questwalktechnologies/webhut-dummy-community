<?php

$module_name = 'sitemenu';

$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$is_file_exist = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitemenu.global.type', 0);

$sitemenu_host_name = '';
$sitemenu_check_correct_attempt = '';
$sitemenu_ads_create_host = '';
$sitemenu_ads_create_host = $sitemenu_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$sitemenu_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitemenu.viewmenu.settings', 0);
if (!empty($sitemenu_ad_field)) {
    $sitemenu_ad_field = convert_uudecode($sitemenu_ad_field);
    $sitemenu_ads_create_host = $sitemenu_ad_field;
}

$sitemenu_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitemenu.viewmenu.type', 0);
$sitemenu_check_correct_attempt = '';
if (!empty($sitemenu_value_encode)) {
    $sitemenu_value_decode = convert_uudecode($sitemenu_value_encode);
    $sitemenu_values_array = unserialize($sitemenu_value_decode);
    $sitemenu_check_correct_attempt = $sitemenu_values_array['host_att'];
}

//if (!empty($is_file_exist) || (( $sitemenu_check_correct_attempt == $sitemenu_host_name ) && ( $sitemenu_ads_create_host == $sitemenu_host_name ))) {
if(true){
    Zend_Registry::set('sitemenu_check_main_menu', 'enable');
    Zend_Registry::set('sitemenu_check_mini_menu', 'enable');
    Zend_Registry::set('sitemenu_check_footer_menu', 'enable');
    Zend_Registry::set('sitemenu_login_and_signup', 'enable');
    Zend_Registry::set('sitemenu_searchbox', 'enable');
    
    Zend_Registry::set('sitemenu_main_menu_list_standard_navigation', 'core_main');
    Zend_Registry::set('sitemenu_mainmenu_listtabview', 'core_main');
    Zend_Registry::set('sitemenu_mainmenu_singleColumnContent', 'core_main');
    Zend_Registry::set('sitemenu_mainmenu_doubleColumnContent', 'core_main');
} else {
    Zend_Registry::set('sitemenu_check_main_menu', 0);
    Zend_Registry::set('sitemenu_check_mini_menu', 0);
    Zend_Registry::set('sitemenu_check_footer_menu', 0);
    Zend_Registry::set('sitemenu_login_and_signup', 0);
    Zend_Registry::set('sitemenu_searchbox', 0);
    
    Zend_Registry::set('sitemenu_main_menu_list_standard_navigation', 0);
    Zend_Registry::set('sitemenu_mainmenu_listtabview', 0);
    Zend_Registry::set('sitemenu_mainmenu_singleColumnContent', 0);
    Zend_Registry::set('sitemenu_mainmenu_doubleColumnContent', 0);
}
?>
