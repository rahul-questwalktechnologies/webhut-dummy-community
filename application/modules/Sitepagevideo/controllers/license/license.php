<?php
	$module_name = 'sitepagevideo';
	$sitepagevideo_host_name = '';
	$sitepagevideo_check_correct_attempt = '';
	$sitepagevideo_ads_create_host = '';
	$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
        $file_path = APPLICATION_PATH . '/application/modules/Sitepagevideo/controllers/license/ilicense.php';
        $is_file_exist = @file_exists($file_path);
	$sitepagevideo_ads_create_host = $sitepagevideo_host_name = str_replace('www.','',strtolower($_SERVER['HTTP_HOST']));
 	
	$sitepagevideo_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagevideo.utility.type', 0);
	if( !empty($sitepagevideo_ad_field) ) {
		$sitepagevideo_ad_field = @convert_uudecode($sitepagevideo_ad_field);
		$sitepagevideo_ads_create_host = $sitepagevideo_ad_field;
	}

	$sitepagevideo_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagevideo.rating.info', 0);
	$sitepagevideo_check_correct_attempt = '';
	if (!empty($sitepagevideo_value_encode)) {
		$sitepagevideo_value_decode = @convert_uudecode($sitepagevideo_value_encode);
		$sitepagevideo_values_array = @unserialize($sitepagevideo_value_decode);
		$sitepagevideo_check_correct_attempt = $sitepagevideo_values_array['host_att'];
	}
	if ( true || !empty($is_file_exist) || (( $sitepagevideo_check_correct_attempt ==  $sitepagevideo_host_name ) && ( $sitepagevideo_ads_create_host == $sitepagevideo_host_name ) )) {
		Zend_Registry::set( 'sitepagevideo_imageUpload', 'allow' );
		global $sitepagevideo_validation;
		$sitepagevideo_validation = 1;
		Zend_Registry::set( 'sitepagevideo_isProfile', 'show' );
		Zend_Registry::set( 'sitepagevideo_getRate', 'allow' );
		Zend_Registry::set( 'sitepagevideo_getRecent', 'allow' );
		Zend_Registry::set( 'sitepagevideo_getFeatured', 'allow' );
		Zend_Registry::set( 'sitepagevideo_getlike', 'allow' );
	}else {
		Zend_Registry::set( 'sitepagevideo_imageUpload', 0 );
		Zend_Registry::set( 'sitepagevideo_isProfile', 0 );
		Zend_Registry::set( 'sitepagevideo_getRate', 0 );
		Zend_Registry::set( 'sitepagevideo_getRecent', 0 );
		Zend_Registry::set( 'sitepagevideo_getFeatured', 0 );
		Zend_Registry::set( 'sitepagevideo_getlike', 0);
	}
?>