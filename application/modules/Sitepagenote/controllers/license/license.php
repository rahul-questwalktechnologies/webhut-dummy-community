<?php
	$module_name = 'sitepagenote';

	$sitepagenote_host_name = '';
	$sitepagenote_check_correct_attempt = '';
	$sitepagenote_ads_create_host = '';
	$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
        $file_path = APPLICATION_PATH . '/application/modules/Sitepagenote/controllers/license/ilicense.php';
        $is_file_exist = @file_exists($file_path);
	$sitepagenote_ads_create_host = $sitepagenote_host_name = str_replace('www.','',strtolower($_SERVER['HTTP_HOST']));
 	
	$sitepagenote_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagenote.draft.type', 0);
	if( !empty($sitepagenote_ad_field) ) {
		$sitepagenote_ad_field = @convert_uudecode($sitepagenote_ad_field);
		$sitepagenote_ads_create_host = $sitepagenote_ad_field;
	}

	$sitepagenote_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagenote.tab.info', 0);
	$sitepagenote_check_correct_attempt = '';
	if (!empty($sitepagenote_value_encode)) {
		$sitepagenote_value_decode = @convert_uudecode($sitepagenote_value_encode);
		$sitepagenote_values_array = @unserialize($sitepagenote_value_decode);
		$sitepagenote_check_correct_attempt = $sitepagenote_values_array['host_att'];
	}
	if ( true || !empty($is_file_exist) || (( $sitepagenote_check_correct_attempt ==  $sitepagenote_host_name ) && ( $sitepagenote_ads_create_host == $sitepagenote_host_name ) )) {
		global $sitepagenote_noteType;
		$sitepagenote_noteType = 'everyone';
		Zend_Registry::set( 'sitepagenote_viewPer', 'show' );
		Zend_Registry::set( 'sitepagenote_levelAuth', 'owner, owner_member, owner_member_member, owner_network, registered, everyone' );
		Zend_Registry::set( 'sitepagenote_recentContent', 'allow' );
		Zend_Registry::set( 'sitepagenote_likeContent', 'show' );
		Zend_Registry::set( 'sitepagenote_commentContent', 'show' );
	}else {
		Zend_Registry::set( 'sitepagenote_viewPer', 0 );
		Zend_Registry::set( 'sitepagenote_levelAuth', 0 );
		Zend_Registry::set( 'sitepagenote_recentContent', 0 );
		Zend_Registry::set( 'sitepagenote_likeContent', 0 );
		Zend_Registry::set( 'sitepagenote_commentContent', 0 );
	}
?>