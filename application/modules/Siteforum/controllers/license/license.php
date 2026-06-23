<?php
$siteforum_host_name = '';
$siteforum_check_correct_attempt = '';
$siteforum_ads_create_host = '';
$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$is_file_exist = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteforum.global.type', 0);
$siteforum_ads_create_host = $siteforum_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$siteforum_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteforum.viewtypeinfo.settings', 0);
if (!empty($siteforum_ad_field)) {
    $siteforum_ad_field = @convert_uudecode($siteforum_ad_field);
    $siteforum_ads_create_host = $siteforum_ad_field;
}

$siteforum_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteforum.viewtypeinfo.type', 0);
$siteforum_check_correct_attempt = '';
if (!empty($siteforum_value_encode)) {
    $siteforum_value_decode = @convert_uudecode($siteforum_value_encode);
    $siteforum_values_array = @unserialize($siteforum_value_decode);
    $siteforum_check_correct_attempt = $siteforum_values_array['host_att'];
}

if (true || !empty($is_file_exist) || (( $siteforum_check_correct_attempt == $siteforum_host_name ) && ( $siteforum_ads_create_host == $siteforum_host_name ))) {
    Zend_Registry::set('siteforumBreadcrumb', 'enable');
    Zend_Registry::set('siteforumSearch', 'enable');
    Zend_Registry::set('siteforumCategories', 'enable');
    Zend_Registry::set('siteforumStatistics', 'enable');
    Zend_Registry::set('siteforumTopics', 'enable');
    Zend_Registry::set('siteforumPopularPosts', 'enable');
    Zend_Registry::set('siteforumPopularTopic', 'enable');
    Zend_Registry::set('siteforumPopularTopic', 'enable');
    Zend_Registry::set('siteforumPopularUser', 'enable');
    Zend_Registry::set('siteforumProfileForum', 'enable');
    Zend_Registry::set('siteforumProfileForumTopics', 'enable');
    Zend_Registry::set('siteforumQuickNavigation', 'enable');
    Zend_Registry::set('siteforumTagsCloud', 'enable');
    Zend_Registry::set('siteforumTopicView', 'enable');
    Zend_Registry::set('siteforumRateToTopic', 'enable');
    Zend_Registry::set('siteforumUpdate', 'enable');
    Zend_Registry::set('siteforumCanView', 'enable');
    Zend_Registry::set('siteforumAdminType', 'enable');
} else {
    Zend_Registry::set('siteforumBreadcrumb', 0);
    Zend_Registry::set('siteforumSearch', 0);
    Zend_Registry::set('siteforumCategories', 0);
    Zend_Registry::set('siteforumStatistics', 0);
    Zend_Registry::set('siteforumTopics', 0);
    Zend_Registry::set('siteforumPopularPosts', 0);
    Zend_Registry::set('siteforumPopularTopic', 0);
    Zend_Registry::set('siteforumPopularUser', 0);
    Zend_Registry::set('siteforumProfileForum', 0);
    Zend_Registry::set('siteforumProfileForumTopics', 0);
    Zend_Registry::set('siteforumQuickNavigation', 0);
    Zend_Registry::set('siteforumTagsCloud', 0);
    Zend_Registry::set('siteforumTopicView', 0);
    Zend_Registry::set('siteforumRateToTopic', 0);
    Zend_Registry::set('siteforumUpdate', 0);
    Zend_Registry::set('siteforumCanView', 0);
    Zend_Registry::set('siteforumAdminType', 0);
}
?>
