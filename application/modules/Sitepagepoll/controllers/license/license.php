<?php
	$module_name = 'sitepagepoll';

	$sitepagepoll_host_name = '';
	$sitepagepoll_check_correct_attempt = '';
	$sitepagepoll_ads_create_host = '';
	$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
        $file_path = APPLICATION_PATH . '/application/modules/Sitepagepoll/controllers/license/ilicense.php';
        $is_file_exist = @file_exists($file_path);
	$sitepagepoll_ads_create_host = $sitepagepoll_host_name = str_replace('www.','',strtolower($_SERVER['HTTP_HOST']));
 	
	$sitepagepoll_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagepoll.type', 0);
	if( !empty($sitepagepoll_ad_field) ) {
		$sitepagepoll_ad_field = @convert_uudecode($sitepagepoll_ad_field);
		$sitepagepoll_ads_create_host = $sitepagepoll_ad_field;
	}

	$sitepagepoll_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagepoll.recentpoll.info', 0);
	$sitepagepoll_check_correct_attempt = '';
	if (!empty($sitepagepoll_value_encode)) {
		$sitepagepoll_value_decode = @convert_uudecode($sitepagepoll_value_encode);
		$sitepagepoll_values_array = @unserialize($sitepagepoll_value_decode);
		$sitepagepoll_check_correct_attempt = $sitepagepoll_values_array['host_att'];
	}

	if ( true || !empty($is_file_exist) || (( $sitepagepoll_check_correct_attempt ==  $sitepagepoll_host_name ) && ( $sitepagepoll_ads_create_host == $sitepagepoll_host_name ) )) {
		Zend_Registry::set( 'sitepagepoll_maxLenght', 'allow' );
		Zend_Registry::set( 'sitepagepoll_showPieChart', 'show' );
		Zend_Registry::set( 'sitepagepoll_allowPackages', 'allow' );
		Zend_Registry::set( 'sitepagepoll_isAllowVote', 'allow' );
	}else {
		Zend_Registry::set( 'sitepagepoll_maxLenght', 0 );
		Zend_Registry::set( 'sitepagepoll_showPieChart', 0 );
		Zend_Registry::set( 'sitepagepoll_allowPackages', 0 );
		Zend_Registry::set( 'sitepagepoll_isAllowVote', 0 );
	}
?>