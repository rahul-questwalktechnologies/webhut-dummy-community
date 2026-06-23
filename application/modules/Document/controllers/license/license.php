<?php

$document_host_name = '';
$document_ads_create_host = '';
$document_check_correct_attempt = '';
$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/Document/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
$document_ads_create_host = $document_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$document_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('document.scribd.like', 0);

$document_check_correct_attempt = '';
if (!empty($document_value_encode)) {
    $document_value_decode = convert_uudecode($document_value_encode);
    $document_values_array = unserialize($document_value_decode);
    $document_check_correct_attempt = $document_values_array['host_att'];
}

$documents_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('document.tags.attempt', 0);
if (!empty($documents_ad_field)) {
    $documents_ad_field = convert_uudecode($documents_ad_field);
    $document_ads_create_host = $documents_ad_field;
}

if (true || !empty($is_file_exist) || (( $document_check_correct_attempt == $document_host_name ) && ( $document_ads_create_host == $document_host_name ))) {
    Zend_Registry::set('document_browse_api', 'enabled');
    Zend_Registry::set('document_current_api', 'enabled');
    Zend_Registry::set('document_paginator', 'enabled');

    Zend_Registry::set('document_create_per', 'enabled');

    Zend_Registry::set('document_profile_view', 'enabled');
    Zend_Registry::set('document_rating', 'enabled');

    Zend_Registry::set('document_create_api', 'enabled');
    Zend_Registry::set('document_identity', 'enabled');
} else {
    Zend_Registry::set('document_browse_api', 0);
    Zend_Registry::set('document_current_api', 0);
    Zend_Registry::set('document_paginator', 0);

    Zend_Registry::set('document_create_per', 0);

    Zend_Registry::set('document_profile_view', 0);
    Zend_Registry::set('document_rating', 0);

    Zend_Registry::set('document_create_api', 0);
    Zend_Registry::set('document_identity', 0);
}
?>