<?php
$nestedcomment_host_name = '';
$nestedcomment_check_correct_attempt = '';
$nestedcomment_ads_create_host = '';
$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$is_file_exist = Engine_Api::_()->getApi('settings', 'core')->getSetting('nestedcomment.global.type', 0);
$nestedcomment_ads_create_host = $nestedcomment_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$nestedcomment_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('nestedcomment.viewtypeinfo.settings', 0);
if (!empty($nestedcomment_ad_field)) {
    $nestedcomment_ad_field = @convert_uudecode($nestedcomment_ad_field);
    $nestedcomment_ads_create_host = $nestedcomment_ad_field;
}

$nestedcomment_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('nestedcomment.viewtypeinfo.type', 0);
$nestedcomment_check_correct_attempt = '';
if (!empty($nestedcomment_value_encode)) {
    $nestedcomment_value_decode = @convert_uudecode($nestedcomment_value_encode);
    $nestedcomment_values_array = @unserialize($nestedcomment_value_decode);
    $nestedcomment_check_correct_attempt = $nestedcomment_values_array['host_att'];
}

if (true || !empty($is_file_exist) || (( $nestedcomment_check_correct_attempt == $nestedcomment_host_name ) && ( $nestedcomment_ads_create_host == $nestedcomment_host_name ))) {
    Zend_Registry::set('nestedcomment_verfications', 'enable');
    Zend_Registry::set('nestedcomment_commentlist', 'enable');
    Zend_Registry::set('nestedcomment_commentcreate', 'enable');
    Zend_Registry::set('nestedcomment_commentdelete', 'enable');
    Zend_Registry::set('nestedcomment_commentlike', 'enable');
    Zend_Registry::set('nestedcomment_commentunlike', 'enable');
    Zend_Registry::set('nestedcomment_commentgetlike', 'enable');
    Zend_Registry::set('nestedcomment_commentgetsubject', 'enable');
    Zend_Registry::set('nestedcomment_commentedit', 'enable');
    Zend_Registry::set('nestedcomment_commentupdate', 'enable');
    Zend_Registry::set('nestedcomment_like', 'enable');
    Zend_Registry::set('nestedcomment_likelist', 'enable');
    Zend_Registry::set('nestedcomment_dislikelist', 'enable');
    Zend_Registry::set('nestedcomment_friendssuggesttag', 'enable');
    Zend_Registry::set('nestedcomment_albumcomposeuploade', 'enable');
    Zend_Registry::set('nestedcomment_albumgetspecial', 'enable');
} else {
    Zend_Registry::set('nestedcomment_verfications', '0');
    Zend_Registry::set('nestedcomment_commentlist', '0');
    Zend_Registry::set('nestedcomment_commentcreate', '0');
    Zend_Registry::set('nestedcomment_commentdelete', '0');
    Zend_Registry::set('nestedcomment_commentlike', '0');
    Zend_Registry::set('nestedcomment_commentunlike', '0');
    Zend_Registry::set('nestedcomment_commentgetlike', '0');
    Zend_Registry::set('nestedcomment_commentgetsubject', '0');
    Zend_Registry::set('nestedcomment_commentedit', '0');
    Zend_Registry::set('nestedcomment_commentupdate', '0');
    Zend_Registry::set('nestedcomment_like', '0');
    Zend_Registry::set('nestedcomment_likelist', '0');
    Zend_Registry::set('nestedcomment_dislikelist', '0');
    Zend_Registry::set('nestedcomment_friendssuggesttag', '0');
    Zend_Registry::set('nestedcomment_albumcomposeuploade', '0');
    Zend_Registry::set('nestedcomment_albumgetspecial', '0');
}