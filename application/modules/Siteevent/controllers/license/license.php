<?php
$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/Siteevent/controllers/license/ilicense.php';
$is_file_exist = @file_exists($file_path);

$siteevent_check_correct_attempt = $siteevent_ads_create_host = $siteevent_host_name = '';
$siteevent_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$siteevent_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.getdefault.view', 0);
$siteevent_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.getlocation.type', 0);
if (!empty($siteevent_ad_field)) {
  $siteevent_ad_field = @convert_uudecode($siteevent_ad_field);
  $siteevent_ads_create_host = $siteevent_ad_field;
}

if (!empty($siteevent_value_encode)) {
  $siteevent_value_decode = @convert_uudecode($siteevent_value_encode);
  $siteevent_values_array = @unserialize($siteevent_value_decode);
  $siteevent_check_correct_attempt = $siteevent_values_array['host_att'];
}

if (true || !empty($is_file_exist) || (( $siteevent_check_correct_attempt == $siteevent_host_name ) && ( $siteevent_ads_create_host == $siteevent_host_name ))) {
  global $siteeventGetParentPrivacy;
  $siteeventGetParentPrivacy = 1;
  Zend_Registry::set('siteeventGetCreatePrivacy', 'default_member');
  Zend_Registry::set('siteeventGetCategoryType', 'art');
  Zend_Registry::set('siteeventGetEventSearchSetting', 'set');
  Zend_Registry::set('siteeventGetEditPrivacy', 'default_member');
  Zend_Registry::set('siteeventGetPopulateArray', 'Array');  
  Zend_Registry::set('siteeventGetDashboardNavigation', 'siteevent_dashboard');  
  Zend_Registry::set('siteeventOverviewFormPost', 'enabled');  
  Zend_Registry::set('siteeventAboutEditor', 'set');
  Zend_Registry::set('siteeventBrowseBreadcrumb', 'set');
  Zend_Registry::set('siteeventBrowseEvents', 'set');
  Zend_Registry::set('siteeventBrowseLocation', 'set');
  Zend_Registry::set('siteeventCalenderView', 'set');
  Zend_Registry::set('siteeventCategoryGridView', 'set');
  Zend_Registry::set('siteeventCategoryHome', 'set');
  Zend_Registry::set('siteeventCategoriesMiddEvents', 'set');
  Zend_Registry::set('siteeventCategoriesEvents', 'set');
  Zend_Registry::set('siteeventCategoriesName', 'set');
  Zend_Registry::set('siteeventDiaryAddLink', 'set');
  Zend_Registry::set('siteeventDiaryBrowse', 'set');
  Zend_Registry::set('siteeventDiaryCreateLink', 'set');
  Zend_Registry::set('siteeventDiaryEvents', 'set');
  Zend_Registry::set('siteeventEditorFeatured', 'set');
  Zend_Registry::set('siteeventEditorReplies', 'set');
  Zend_Registry::set('siteeventEditorReviews', 'set');
  Zend_Registry::set('siteeventEditorHome', 'set');
  Zend_Registry::set('siteeventEditorEvents', 'set');
  Zend_Registry::set('siteeventEvents', 'set');
  Zend_Registry::set('siteeventLocationSearch', 'set');
  Zend_Registry::set('siteeventLocationEvents', 'set');
  Zend_Registry::set('siteeventManageEvents', 'set');
  Zend_Registry::set('siteeventOrganizerInfo', 'set');
  Zend_Registry::set('siteeventOverallRatings', 'set');
  Zend_Registry::set('siteeventPhotosCarousel', 'set');
  Zend_Registry::set('siteeventPinboardBrowse', 'set');
  Zend_Registry::set('siteeventPinboardEvents', 'set');
  Zend_Registry::set('siteeventProfileMembers', 'set');
  Zend_Registry::set('siteeventProfileRSVP', 'set');
  Zend_Registry::set('siteeventProfileEvents', 'set');
  Zend_Registry::set('siteeventSlideshowEvents', 'set');
  Zend_Registry::set('siteeventSocialshareEvents', 'set');
  Zend_Registry::set('siteeventSpecialEvents', 'set');
  Zend_Registry::set('siteeventSponsoredEvents', 'set');
  Zend_Registry::set('siteeventUserRatings', 'set');
  Zend_Registry::set('siteeventUserEvents', 'set');
  Zend_Registry::set('siteeventUserNavigation', 'siteevent_main');
  Zend_Registry::set('siteeventUserView', 'siteadmin');
} else {
  Zend_Registry::set('siteeventGetCreatePrivacy', 0);
  Zend_Registry::set('siteeventGetCategoryType', 0);
  Zend_Registry::set('siteeventGetEventSearchSetting', 0);
  Zend_Registry::set('siteeventGetEditPrivacy', 0);
  Zend_Registry::set('siteeventGetPopulateArray', 0);
  Zend_Registry::set('siteeventGetDashboardNavigation', 0);
  Zend_Registry::set('siteeventOverviewFormPost', 0);
  Zend_Registry::set('siteeventAboutEditor', 0);
  Zend_Registry::set('siteeventBrowseBreadcrumb', 0);
  Zend_Registry::set('siteeventBrowseEvents', 0);
  Zend_Registry::set('siteeventBrowseLocation', 0);
  Zend_Registry::set('siteeventCalenderView', 0);
  Zend_Registry::set('siteeventCategoryGridView', 0);
  Zend_Registry::set('siteeventCategoryHome', 0);
  Zend_Registry::set('siteeventCategoriesMiddEvents', 0);
  Zend_Registry::set('siteeventCategoriesEvents', 0);
  Zend_Registry::set('siteeventCategoriesName', 0);
  Zend_Registry::set('siteeventDiaryAddLink', 0);
  Zend_Registry::set('siteeventDiaryBrowse', 0);
  Zend_Registry::set('siteeventDiaryCreateLink', 0);
  Zend_Registry::set('siteeventDiaryEvents', 0);
  Zend_Registry::set('siteeventEditorFeatured', 0);
  Zend_Registry::set('siteeventEditorReplies', 0);
  Zend_Registry::set('siteeventEditorReviews', 0);
  Zend_Registry::set('siteeventEditorHome', 0);
  Zend_Registry::set('siteeventEditorEvents', 0);
  Zend_Registry::set('siteeventEvents', 0);
  Zend_Registry::set('siteeventLocationSearch', 0);
  Zend_Registry::set('siteeventLocationEvents', 0);
  Zend_Registry::set('siteeventManageEvents', 0);
  Zend_Registry::set('siteeventOrganizerInfo', 0);
  Zend_Registry::set('siteeventOverallRatings', 0);
  Zend_Registry::set('siteeventPhotosCarousel', 0);
  Zend_Registry::set('siteeventPinboardBrowse', 0);
  Zend_Registry::set('siteeventPinboardEvents', 0);
  Zend_Registry::set('siteeventProfileMembers', 0);
  Zend_Registry::set('siteeventProfileRSVP', 0);
  Zend_Registry::set('siteeventProfileEvents', 0);
  Zend_Registry::set('siteeventSlideshowEvents', 0);
  Zend_Registry::set('siteeventSocialshareEvents', 0);
  Zend_Registry::set('siteeventSpecialEvents', 0);
  Zend_Registry::set('siteeventSponsoredEvents', 0);
  Zend_Registry::set('siteeventUserRatings', 0);
  Zend_Registry::set('siteeventUserEvents', 0);
  Zend_Registry::set('siteeventUserNavigation', 0);
  Zend_Registry::set('siteeventUserView', 0);
}
?>
