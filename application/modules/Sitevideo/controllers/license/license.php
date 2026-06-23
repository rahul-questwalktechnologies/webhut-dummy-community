<?php
$sitevideo_host_name = '';
$sitevideo_check_correct_attempt = '';
$sitevideo_ads_create_host = '';
$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$is_file_exist = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.global.type', 0);
$sitevideo_ads_create_host = $sitevideo_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$sitevideo_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.viewtypeinfo.settings', 0);
if (!empty($sitevideo_ad_field)) {
    $sitevideo_ad_field = @convert_uudecode($sitevideo_ad_field);
    $sitevideo_ads_create_host = $sitevideo_ad_field;
}

$sitevideo_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.viewtypeinfo.type', 0);
$sitevideo_check_correct_attempt = '';
if (!empty($sitevideo_value_encode)) {
    $sitevideo_value_decode = @convert_uudecode($sitevideo_value_encode);
    $sitevideo_values_array = @unserialize($sitevideo_value_decode);
    $sitevideo_check_correct_attempt = $sitevideo_values_array['host_att'];
}

if (true || !empty($is_file_exist) || (( $sitevideo_check_correct_attempt == $sitevideo_host_name ) && ( $sitevideo_ads_create_host == $sitevideo_host_name ))) {
    Zend_Registry::set('sitevideo_getlightbox', 'enabled');
    Zend_Registry::set('sitevideo_getview', 'enabled');
    Zend_Registry::set('sitevideo_getajaxview', 'enabled');
    Zend_Registry::set('sitevideo_countview', 'enabled');
    Zend_Registry::set('sitevideo_featuredview', 'enabled');
    Zend_Registry::set('sitevideoBestChannel', 'enabled');
    Zend_Registry::set('sitevideoBestVideo', 'enabled');
    Zend_Registry::set('sitevideoBrowseChannel', 'enabled');
    Zend_Registry::set('sitevideoBrowseLocation', 'enabled');
    Zend_Registry::set('sitevideoBrowsePlaylist', 'enabled');
    Zend_Registry::set('sitevideoCategoryBanner', 'enabled');
    Zend_Registry::set('sitevideoCategoryView', 'enabled');
    Zend_Registry::set('sitevideoCategorySponsored', 'enabled');
    Zend_Registry::set('sitevideoChannelCarousel', 'enabled');
    Zend_Registry::set('sitevideoChannelPhotos', 'enabled');
    Zend_Registry::set('sitevideoChannelVideo', 'enabled');
    Zend_Registry::set('sitevideoChannelSlideshow', 'enabled');
    Zend_Registry::set('sitevideoChannelView', 'enabled');
    Zend_Registry::set('sitevideoCreateChannel', 'enabled');
    Zend_Registry::set('sitevideoFeaturedChannel', 'enabled');
    Zend_Registry::set('sitevideoBlockVideo', 'enabled');
    Zend_Registry::set('sitevideoLikeButton', 'enabled');
    Zend_Registry::set('sitevideoChannelList', 'enabled');
    Zend_Registry::set('sitevideoVideosList', 'enabled');
    Zend_Registry::set('sitevideoMyChannelVideo', 'enabled');
    Zend_Registry::set('sitevideoPlaylist', 'enabled');
    Zend_Registry::set('sitevideoProfile', 'enabled');
    Zend_Registry::set('sitevideoSpecificationVideos', 'enabled');
    Zend_Registry::set('sitevideoRating', 'enabled');
    Zend_Registry::set('sitevideoCreateVideo', 'enabled');
    Zend_Registry::set('sitevideoSubscription', 'enabled');
    Zend_Registry::set('sitevideoBadges', 'enabled');
    Zend_Registry::set('sitevideoComment', 'enabled');
    Zend_Registry::set('sitevideoDashboard', 'enabled');
} else {
    Zend_Registry::set('sitevideo_getlightbox', 0);
    Zend_Registry::set('sitevideo_getview', 0);
    Zend_Registry::set('sitevideo_getajaxview', 0);
    Zend_Registry::set('sitevideo_countview', 0);
    Zend_Registry::set('sitevideo_featuredview', 0);
    Zend_Registry::set('sitevideoBestChannel', 0);
    Zend_Registry::set('sitevideoBestVideo', 0);
    Zend_Registry::set('sitevideoBrowseChannel', 0);
    Zend_Registry::set('sitevideoBrowseLocation', 0);
    Zend_Registry::set('sitevideoBrowsePlaylist', 0);
    Zend_Registry::set('sitevideoCategoryBanner', 0);
    Zend_Registry::set('sitevideoCategoryView', 0);
    Zend_Registry::set('sitevideoCategorySponsored', 0);
    Zend_Registry::set('sitevideoChannelCarousel', 0);
    Zend_Registry::set('sitevideoChannelPhotos', 0);
    Zend_Registry::set('sitevideoChannelVideo', 0);
    Zend_Registry::set('sitevideoChannelSlideshow', 0);
    Zend_Registry::set('sitevideoChannelView', 0);
    Zend_Registry::set('sitevideoCreateChannel', 0);
    Zend_Registry::set('sitevideoFeaturedChannel', 0);
    Zend_Registry::set('sitevideoBlockVideo', 0);
    Zend_Registry::set('sitevideoLikeButton', 0);
    Zend_Registry::set('sitevideoChannelList', 0);
    Zend_Registry::set('sitevideoVideosList', 0);
    Zend_Registry::set('sitevideoMyChannelVideo', 0);
    Zend_Registry::set('sitevideoPlaylist', 0);
    Zend_Registry::set('sitevideoProfile', 0);
    Zend_Registry::set('sitevideoSpecificationVideos', 0);
    Zend_Registry::set('sitevideoRating', 0);
    Zend_Registry::set('sitevideoCreateVideo', 0);
    Zend_Registry::set('sitevideoSubscription', 0);
    Zend_Registry::set('sitevideoBadges', 0);
    Zend_Registry::set('sitevideoComment', 0);
    Zend_Registry::set('sitevideoDashboard', 0);
}

// Zend_Registry::isRegistered('sitevideo_getlightbox') ? Zend_Registry::get('sitevideo_getlightbox') : null;
?>
