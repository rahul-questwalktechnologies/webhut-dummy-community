<?php

$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/Suggestion/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);

$suggestion_host_name = '';
$suggestion_check_correct_attempt = '';
$suggestion_ads_create_host = '';
$suggestion_ads_create_host = $suggestion_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$suggestion_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('suggestion.queue.create', 0);

$suggestion_check_correct_attempt = '';
if (!empty($suggestion_value_encode)) {
    $suggestion_value_decode = convert_uudecode($suggestion_value_encode);
    $suggestion_values_array = unserialize($suggestion_value_decode);
    $suggestion_check_correct_attempt = $suggestion_values_array['host_att'];
}

$suggestions_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('suggestion.view.attempt', 0);
if (!empty($suggestions_ad_field)) {
    $suggestions_ad_field = convert_uudecode($suggestions_ad_field);
    $suggestion_ads_create_host = $suggestions_ad_field;
}
if (true || !empty($is_file_exist) || (( $suggestion_check_correct_attempt == $suggestion_host_name ) && ( $suggestion_ads_create_host == $suggestion_host_name ))) {
    global $suggestion_friend_path;
    $suggestion_friend_path = 1;
    global $suggestion_mod_type;
    $suggestion_mod_type = 1;
    Zend_Registry::set('suggestion_explore_friend', 'enabled');
    Zend_Registry::set('suggestion_mix_info', 'enabled');
    Zend_Registry::set('suggestion_friend_wid', 'enabled');
} else {
    Zend_Registry::set('suggestion_explore_friend', 0);
    Zend_Registry::set('suggestion_mix_info', 0);
    Zend_Registry::set('suggestion_friend_wid', 0);
}
?>