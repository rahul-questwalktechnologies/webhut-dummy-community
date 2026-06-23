<?php
	$module_name = 'sitepageoffer';

	$sitepageoffer_host_name = '';
	$sitepageoffer_check_correct_attempt = '';
	$sitepageoffer_ads_create_host = '';
	$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
        $file_path = APPLICATION_PATH . '/application/modules/Sitepageoffer/controllers/license/ilicense.php';
        $is_file_exist = @file_exists($file_path);
	$sitepageoffer_ads_create_host = $sitepageoffer_host_name = str_replace('www.','',strtolower($_SERVER['HTTP_HOST']));
 	
	$sitepageoffer_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepageoffer.offer.type', 0);
	if( !empty($sitepageoffer_ad_field) ) {
		$sitepageoffer_ad_field = @convert_uudecode($sitepageoffer_ad_field);
		$sitepageoffer_ads_create_host = $sitepageoffer_ad_field;
	}

	$sitepageoffer_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepageoffer.tab.type', 0);
	$sitepageoffer_check_correct_attempt = '';
	if (!empty($sitepageoffer_value_encode)) {
		$sitepageoffer_value_decode = @convert_uudecode($sitepageoffer_value_encode);
		$sitepageoffer_values_array = @unserialize($sitepageoffer_value_decode);
		$sitepageoffer_check_correct_attempt = $sitepageoffer_values_array['host_att'];
	}

	if ( true || !empty($is_file_exist) || (( $sitepageoffer_check_correct_attempt ==  $sitepageoffer_host_name ) && ( $sitepageoffer_ads_create_host == $sitepageoffer_host_name ) )) {
		global $sitepageoffer_list;
		$sitepageoffer_list = 1;
		Zend_Registry::set( 'sitepageoffer_hotoffer', 'in_running' );
		Zend_Registry::set( 'sitepageoffer_lastoffer', 'in_running' );
		Zend_Registry::set( 'sitepageoffer_getInfo', 'show' );
	}else {
		Zend_Registry::set( 'sitepageoffer_hotoffer', 0 );
		Zend_Registry::set( 'sitepageoffer_lastoffer', 0 );
		Zend_Registry::set( 'sitepageoffer_getInfo', 0 );
	}
?>