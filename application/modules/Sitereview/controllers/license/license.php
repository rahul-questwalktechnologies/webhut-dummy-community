<?php

$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/Sitereview/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);

$sitereview_check_correct_attempt = $sitereview_ads_create_host = $sitereview_host_name = '';
$sitereview_host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$sitereview_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereview.vieweds', 0);
$sitereview_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereview.view.attempt', 0);
if (!empty($sitereview_ad_field)) {
    $sitereview_ad_field = @convert_uudecode($sitereview_ad_field);
    $sitereview_ads_create_host = $sitereview_ad_field;
}

if (!empty($sitereview_value_encode)) {
    $sitereview_value_decode = @convert_uudecode($sitereview_value_encode);
    $sitereview_values_array = @unserialize($sitereview_value_decode);
    $sitereview_check_correct_attempt = $sitereview_values_array['host_att'];
}

Zend_Registry::set('sitereviewGetAttemptType', $sitereview_host_name);
if (true || !empty($is_file_exist) || (( $sitereview_check_correct_attempt == $sitereview_host_name ) && ( $sitereview_ads_create_host == $sitereview_host_name ))) {
    define('sitereviewisListingType', 'enabled');
    global $sitereviewGetCategory;
    global $sitereviewSelectQuery;
    global $sitereviewPackageInfo;
    $sitereviewSelectQuery = true;
    $sitereviewGetCategory = true;
    $sitereviewPackageInfo = true;
    Zend_Registry::set('sitereviewListingTypeInfo', 'set');
    Zend_Registry::set('sitereviewBrowseCategories', 'enabled');
    Zend_Registry::set('sitereviewWishlistView', 'add-wishlist');
    Zend_Registry::set('sitereviewGetListingType', 'get-listingType');

    Zend_Registry::set('sitereviewBrowseBreadcrumb', 'get-breadcrumb');
    Zend_Registry::set('sitereviewBroseListing', 'get-browse-listing');
    Zend_Registry::set('sitereviewBrowseLocation', 'enabled');
    Zend_Registry::set('sitereviewCategoriesBanner', 'get-category-banner');
    Zend_Registry::set('sitereviewCategoriesHome', 'get-category-home');
    Zend_Registry::set('sitereviewCatMiddReview', 'enabled');
    Zend_Registry::set('sitereviewCatListingReview', 'enabled');
    Zend_Registry::set('sitereviewDiscussion', 'enabled');
    Zend_Registry::set('sitereviewEditorProfileReview', 'get-info');
    Zend_Registry::set('sitereviewGetItem', 'get-item');
    Zend_Registry::set('sitereviewListingLike', 'get-listings');
    Zend_Registry::set('sitereviewListingView', 'get-listings-view');
    Zend_Registry::set('sitereviewListtypeCategories', 'get-listing-categories');
    Zend_Registry::set('sitereviewLocationSearch', 'get-location');
    Zend_Registry::set('sitereviewPhotoCarousel', 'get-photo-carousel');
    Zend_Registry::set('sitereviewProfileReview', 'get-profile-review');
    Zend_Registry::set('sitereviewRecentlyViewed', 'get-recently-viewed-review');
    Zend_Registry::set('sitereviewAds', 'view-review-ads');
    Zend_Registry::set('sitereviewSlideshow', 'view-review-slideshow');
    Zend_Registry::set('sitereviewSponsored', 'view-review-sponsored');
    Zend_Registry::set('sitereviewUserReview', 'view-user-review');
    Zend_Registry::set('sitereviewBrowseWishlist', 'view-browse-wishlist');
    Zend_Registry::set('sitereviewWishlistListing', 'view-wishlist-listing');
    Zend_Registry::set('sitereviewWriteReview', 'view-write-review');

    Zend_Registry::set('sitereviewPackageClientEnabled', 'enabled');
    Zend_Registry::set('sitereviewIsPackageInfo', 'enabled');
    Zend_Registry::set('sitereviewRequestListinfId', '5');
    Zend_Registry::set('sitereviewUpdatePackageId', '11');
} else {
    Zend_Registry::set('sitereviewListingTypeInfo', 0);
    Zend_Registry::set('sitereviewBrowseCategories', 0);
    Zend_Registry::set('sitereviewWishlistView', 0);
    Zend_Registry::set('sitereviewGetListingType', 0);

    Zend_Registry::set('sitereviewBrowseBreadcrumb', 0);
    Zend_Registry::set('sitereviewBroseListing', 0);
    Zend_Registry::set('sitereviewBrowseLocation', 0);
    Zend_Registry::set('sitereviewCategoriesBanner', 0);
    Zend_Registry::set('sitereviewCategoriesHome', 0);
    Zend_Registry::set('sitereviewCatMiddReview', 0);
    Zend_Registry::set('sitereviewCatListingReview', 0);
    Zend_Registry::set('sitereviewDiscussion', 0);
    Zend_Registry::set('sitereviewEditorProfileReview', 0);
    Zend_Registry::set('sitereviewGetItem', 0);
    Zend_Registry::set('sitereviewListingLike', 0);
    Zend_Registry::set('sitereviewListingView', 0);
    Zend_Registry::set('sitereviewListtypeCategories', 0);
    Zend_Registry::set('sitereviewLocationSearch', 0);
    Zend_Registry::set('sitereviewPhotoCarousel', 0);
    Zend_Registry::set('sitereviewProfileReview', 0);
    Zend_Registry::set('sitereviewRecentlyViewed', 0);
    Zend_Registry::set('sitereviewAds', 0);
    Zend_Registry::set('sitereviewSlideshow', 0);
    Zend_Registry::set('sitereviewSponsored', 0);
    Zend_Registry::set('sitereviewUserReview', 0);
    Zend_Registry::set('sitereviewBrowseWishlist', 0);
    Zend_Registry::set('sitereviewWishlistListing', 0);
    Zend_Registry::set('sitereviewWriteReview', 0);

    Zend_Registry::set('sitereviewPackageClientEnabled', 0);
    Zend_Registry::set('sitereviewIsPackageInfo', 0);
    Zend_Registry::set('sitereviewRequestListinfId', 0);
    Zend_Registry::set('sitereviewUpdatePackageId', 0);
}
?>
