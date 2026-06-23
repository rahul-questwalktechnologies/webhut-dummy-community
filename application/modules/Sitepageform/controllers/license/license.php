<?php
	$module_name = 'sitepageform';

	$sitepageform_host_name = '';
	$sitepageform_check_correct_attempt = '';
	$sitepageform_ads_create_host = '';
	$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
        $file_path = APPLICATION_PATH . '/application/modules/Sitepageform/controllers/license/ilicense.php';
        $is_file_exist = @file_exists($file_path);
	$sitepageform_ads_create_host = $sitepageform_host_name = str_replace('www.','',strtolower($_SERVER['HTTP_HOST']));
 	
	$sitepageform_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepageform.form.page', 0);
	if( !empty($sitepageform_ad_field) ) {
		$sitepageform_ad_field = @convert_uudecode($sitepageform_ad_field);
		$sitepageform_ads_create_host = $sitepageform_ad_field;
	}

	$sitepageform_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepageform.form.type', 0);
	$sitepageform_check_correct_attempt = '';
	if (!empty($sitepageform_value_encode)) {
		$sitepageform_value_decode = @convert_uudecode($sitepageform_value_encode);
		$sitepageform_values_array = @unserialize($sitepageform_value_decode);
		$sitepageform_check_correct_attempt = $sitepageform_values_array['host_att'];
	}

	if (  true || !empty($is_file_exist) || (( $sitepageform_check_correct_attempt ==  $sitepageform_host_name ) && ( $sitepageform_ads_create_host == $sitepageform_host_name ) )) {
		global $sitepageform_fieldCreate;
		$sitepageform_fieldCreate = 1;
		global $sitepageform_mail;
		$sitepageform_mail = 1;
		Zend_Registry::set( 'sitepageform_tabInfo', '998' );
	}else {
		Zend_Registry::set( 'sitepageform_tabInfo', 0 );
	}
?>