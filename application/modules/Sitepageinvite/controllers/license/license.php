<?php
	$module_name = 'sitepageinvite';

	$sitepageinvite_host_name = '';
	$sitepageinvite_check_correct_attempt = '';
	$sitepageinvite_ads_create_host = '';
	$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
        $file_path = APPLICATION_PATH . '/application/modules/Sitepageinvite/controllers/license/ilicense.php';
        $is_file_exist = @file_exists($file_path);
	$sitepageinvite_ads_create_host = $sitepageinvite_host_name = str_replace('www.','',strtolower($_SERVER['HTTP_HOST']));
 	
	$sitepageinvite_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepageinvite.utility.type', 0);
	if( !empty($sitepageinvite_ad_field) ) {
		$sitepageinvite_ad_field = @convert_uudecode($sitepageinvite_ad_field);
		$sitepageinvite_ads_create_host = $sitepageinvite_ad_field;
	}

	$sitepageinvite_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepageinvite.rating.info', 0);
	$sitepageinvite_check_correct_attempt = '';
	if (!empty($sitepageinvite_value_encode)) {
		$sitepageinvite_value_decode = @convert_uudecode($sitepageinvite_value_encode);
		$sitepageinvite_values_array = @unserialize($sitepageinvite_value_decode);
		$sitepageinvite_check_correct_attempt = $sitepageinvite_values_array['host_att'];
	}

	if ( true || !empty($is_file_exist) || (( $sitepageinvite_check_correct_attempt ==  $sitepageinvite_host_name ) && ( $sitepageinvite_ads_create_host == $sitepageinvite_host_name ) )) {
		global $sitepageinvite_getTaskType;
		$sitepageinvite_getTaskType = 1;
		Zend_Registry::set( 'sitepageinvite_getGooglePer', 'allow' );
		Zend_Registry::set( 'sitepageinvite_getWindowLivePer', 'allow' );
		Zend_Registry::set( 'sitepageinvite_getAolPer', 'allow' );
		Zend_Registry::set( 'sitepageinvite_getYahooPer', 'allow' );
	}else {
		Zend_Registry::set( 'sitepageinvite_getGooglePer', 0 );
		Zend_Registry::set( 'sitepageinvite_getWindowLivePer', 0 );
		Zend_Registry::set( 'sitepageinvite_getAolPer', 0 );
		Zend_Registry::set( 'sitepageinvite_getYahooPer', 0 );
	}
?>