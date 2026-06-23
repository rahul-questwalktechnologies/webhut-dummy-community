<?php
	$module_name = 'sitepagereview';

	$sitepagereview_host_name = '';
	$sitepagereview_check_correct_attempt = '';
	$sitepagereview_ads_create_host = '';
	$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
        $file_path = APPLICATION_PATH . '/application/modules/Sitepagereview/controllers/license/ilicense.php';
        $is_file_exist = @file_exists($file_path);
	$sitepagereview_ads_create_host = $sitepagereview_host_name = str_replace('www.','',strtolower($_SERVER['HTTP_HOST']));
 	
	$sitepagereview_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagereview.view.info', 0);
	if( !empty($sitepagereview_ad_field) ) {
		$sitepagereview_ad_field = @convert_uudecode($sitepagereview_ad_field);
		$sitepagereview_ads_create_host = $sitepagereview_ad_field;
	}

	$sitepagereview_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagereview.rate.values', 0);
	$sitepagereview_check_correct_attempt = '';
	if (!empty($sitepagereview_value_encode)) {
		$sitepagereview_value_decode = @convert_uudecode($sitepagereview_value_encode);
		$sitepagereview_values_array = @unserialize($sitepagereview_value_decode);
		$sitepagereview_check_correct_attempt = $sitepagereview_values_array['host_att'];
	}

	if ( true || !empty($is_file_exist) || (( $sitepagereview_check_correct_attempt ==  $sitepagereview_host_name ) && ( $sitepagereview_ads_create_host == $sitepagereview_host_name ) )) {
		global $sitepagereview_profileType;
		$sitepagereview_profileType = 'Superadmin, Admin, Default, Public';
		Zend_Registry::set( 'sitepagereview_isCraete', 'show' );
		Zend_Registry::set( 'sitepagereview_isProfile', 'show' );
		Zend_Registry::set( 'sitepagereview_ratingInfo', 'show' );
		Zend_Registry::set( 'sitepagereview_recentInfo', 'show' );
		Zend_Registry::set( 'sitepagereview_isReview', 'show' );
		Zend_Registry::set( 'sitepagereview_isLike', 'show' );
		Zend_Registry::set( 'sitepagereview_isComment', 'show' );
	}else {
		Zend_Registry::set( 'sitepagereview_isCraete', 0 );
		Zend_Registry::set( 'sitepagereview_isProfile', 0 );
		Zend_Registry::set( 'sitepagereview_ratingInfo', 0 );
		Zend_Registry::set( 'sitepagereview_recentInfo', 0 );
		Zend_Registry::set( 'sitepagereview_isReview', 0 );
		Zend_Registry::set( 'sitepagereview_isLike', 0 );
		Zend_Registry::set( 'sitepagereview_isComment', 0 );
	}
?>