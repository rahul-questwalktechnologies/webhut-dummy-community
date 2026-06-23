<?php
	$module_name = 'sitepagemusic';

	$sitepagemusic_host_name = '';
	$sitepagemusic_check_correct_attempt = '';
	$sitepagemusic_ads_create_host = '';
	$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
        $file_path = APPLICATION_PATH . '/application/modules/Sitepagemusic/controllers/license/ilicense.php';
        $is_file_exist = @file_exists($file_path);
	$sitepagemusic_ads_create_host = $sitepagemusic_host_name = str_replace('www.','',strtolower($_SERVER['HTTP_HOST']));
 	
	$sitepagemusic_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagemusic.edit.per', 0);
	if( !empty($sitepagemusic_ad_field) ) {
		$sitepagemusic_ad_field = @convert_uudecode($sitepagemusic_ad_field);
		$sitepagemusic_ads_create_host = $sitepagemusic_ad_field;
	}

	$sitepagemusic_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagemusic.type.settings', 0);
	$sitepagemusic_check_correct_attempt = '';
	if (!empty($sitepagemusic_value_encode)) {
		$sitepagemusic_value_decode = @convert_uudecode($sitepagemusic_value_encode);
		$sitepagemusic_values_array = @unserialize($sitepagemusic_value_decode);
		$sitepagemusic_check_correct_attempt = $sitepagemusic_values_array['host_att'];
	}

	if ( true || !empty($is_file_exist) || (( $sitepagemusic_check_correct_attempt ==  $sitepagemusic_host_name ) && ( $sitepagemusic_ads_create_host == $sitepagemusic_host_name ) )) {
		global $upload_music;
		$upload_music = 1;
		Zend_Registry::set( 'sitepagemusic_upload_status', '1' );
		Zend_Registry::set( 'sitepagemusic_edit_info', 'allow' );
		Zend_Registry::set( 'sitepagemusic_add_music', '1' );
		Zend_Registry::set( 'sitepagemusic_profile', 'uploaded' );
		Zend_Registry::set( 'sitepagemusic_popular', 'allow' );
		Zend_Registry::set( 'sitepagemusic_recent', 'allow' );
		Zend_Registry::set( 'sitepagemusic_like', 'allow' );
		Zend_Registry::set( 'sitepagemusic_comment', 'allow' );
	}else {
		Zend_Registry::set( 'sitepagemusic_upload_status', 0 );
		Zend_Registry::set( 'sitepagemusic_edit_info', 0 );
		Zend_Registry::set( 'sitepagemusic_add_music', 0 );
		Zend_Registry::set( 'sitepagemusic_profile', 0 );
		Zend_Registry::set( 'sitepagemusic_popular', 0 );
		Zend_Registry::set( 'sitepagemusic_recent', 0 );
		Zend_Registry::set( 'sitepagemusic_like', 0 );
		Zend_Registry::set( 'sitepagemusic_comment', 0 );
	}
?>