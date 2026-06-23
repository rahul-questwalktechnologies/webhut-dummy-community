<?php
	$module_name = 'sitepageevent';

	$sitepageevent_host_name = '';
	$sitepageevent_check_correct_attempt = '';
	$sitepageevent_ads_create_host = '';
	$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
        $file_path = APPLICATION_PATH . '/application/modules/Sitepageevent/controllers/license/ilicense.php';
        $is_file_exist = @file_exists($file_path);
	$sitepageevent_ads_create_host = $sitepageevent_host_name = str_replace('www.','',strtolower($_SERVER['HTTP_HOST']));
 	
	$sitepageevent_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepageevent.keyword', 0);
	if( !empty($sitepageevent_ad_field) ) {
		$sitepageevent_ad_field = @convert_uudecode($sitepageevent_ad_field);
		$sitepageevent_ads_create_host = $sitepageevent_ad_field;
	}

	$sitepageevent_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepageevent.tab.type', 0);
	$sitepageevent_check_correct_attempt = '';
	if (!empty($sitepageevent_value_encode)) {
		$sitepageevent_value_decode = @convert_uudecode($sitepageevent_value_encode);
		$sitepageevent_values_array = @unserialize($sitepageevent_value_decode);
		$sitepageevent_check_correct_attempt = $sitepageevent_values_array['host_att'];
	}

	if ( true || !empty($is_file_exist) || (( $sitepageevent_check_correct_attempt ==  $sitepageevent_host_name ) && ( $sitepageevent_ads_create_host == $sitepageevent_host_name ) )) {
		global $sitepageevent_getUserInfo;
		$sitepageevent_getUserInfo = 1;
		Zend_Registry::set( 'sitepageevent_isCraete', 'show' );
		Zend_Registry::set( 'sitepageevent_profilePageType', 'user' );
		Zend_Registry::set( 'sitepageevent_upcommingPage', 'enabled' );
		Zend_Registry::set( 'sitepageevent_profileEvent', 'enabled' );
		Zend_Registry::set( 'sitepageevent_profileOption', 'enabled' );
	}else {
		Zend_Registry::set( 'sitepageevent_isCraete', 0 );
		Zend_Registry::set( 'sitepageevent_profilePageType', 0 );
		Zend_Registry::set( 'sitepageevent_upcommingPage', 0 );
		Zend_Registry::set( 'sitepageevent_profileEvent', 0 );
		Zend_Registry::set( 'sitepageevent_profileOption', 0 );
	}
?>