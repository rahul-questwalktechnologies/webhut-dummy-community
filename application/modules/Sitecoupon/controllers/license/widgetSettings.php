<?php
  $db = Zend_Db_Table_Abstract::getDefaultAdapter() ;

	$db->query('
		INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`,
		`submenu`,`order`) VALUES
		("sitecoupon_admin_create_coupon", "sitecoupon", "Create New Coupon", "", \'{"route":"admin_default","module":"sitecoupon","controller":"coupon","action":"create"}\', "sitecoupon_admin_main", "", 2),
		("sitecoupon_admin_manage_coupon", "sitecoupon", "Manage Coupons", "", \'{"route":"admin_default","module":"sitecoupon","controller":"manage","action":"index"}\', "sitecoupon_admin_main", "", 3),
		("sitecoupon_admin_message_mail", "sitecoupon", "Email Coupon", "", \'{"route":"admin_default","module":"sitecoupon","controller":"message","action":"mail"}\', "sitecoupon_admin_main", "", 4),
		("sitecoupon_admin_usagereport_coupon", "sitecoupon", "Coupon Reports", "", \'{"route":"admin_default","module":"sitecoupon","controller":"usagereport","action":"index"}\', "sitecoupon_admin_main", "", 5),
		("core_main_sitecoupon", "sitecoupon", "Coupons", "", \'{"route":"sitecoupon_browse","icon":"fa-tag"}\', "core_main", "", 999);
	');

		//START THE WORK FOR MAKE WIDGETIZE PAGE OF Locatio or map.
		$select = new Zend_Db_Select($db);
		$select
						->from('engine4_core_pages')
						->where('name = ?', 'sitecoupon_index_browse')
						->limit(1);
		$info = $select->query()->fetch(); 
		if ( empty($info) ) {
			$db->insert('engine4_core_pages', array(
					'name' => 'sitecoupon_index_browse',
					'displayname' => 'Coupons Browse Page',
					'title' => 'Coupons Browse Page',
					'description' => 'Coupons Browse Page',
					'custom' => 0,
			));
			$page_id = $db->lastInsertId('engine4_core_pages');
			
			//CONTAINERS
			$db->insert('engine4_core_content', array(
					'page_id' => $page_id,
					'type' => 'container',
					'name' => 'main',
					'parent_content_id' => Null,
					'order' => 1,
					'params' => '',
			));
			$container_id = $db->lastInsertId('engine4_core_content');
			
			$db->insert('engine4_core_content', array(
					'page_id' => $page_id,
					'type' => 'container',
					'name' => 'left',
					'parent_content_id' => $container_id,
					'order' => 1,
					'params' => '',
			));
			$left_id = $db->lastInsertId('engine4_core_content');
			
			//INSERT MAIN - MIDDLE CONTAINER
			$db->insert('engine4_core_content', array(
					'page_id' => $page_id,
					'type' => 'container',
					'name' => 'middle',
					'parent_content_id' => $container_id,
					'order' => 2,
					'params' => '',
			));
			$middle_id = $db->lastInsertId('engine4_core_content');

			$db->insert('engine4_core_content', array(
				'page_id' => $page_id,
				'type' => 'widget',
				'name' => 'sitecoupon.all-coupon',
				'parent_content_id' => $middle_id,
				'order' => 2,
				'params' => '{"title":"Coupons","titleCount":"true"}',
			));
			
			// left column
			$db->insert('engine4_core_content', array(
				'page_id' => $page_id,
				'type' => 'widget',
				'name' => 'sitecoupon.coupon-day',
				'parent_content_id' => $left_id,
				'order' => 1,
				'params' => '{"title":"Special Offer","titleCount":"true"}',
			));

			$select = new Zend_Db_Select($db);
			$select
				->from('engine4_core_modules')
				->where('name = ?', 'sitepage')
				->where('enabled = ?', 1);
			$checkPage = $select->query()->fetchAll();
			
			if (!empty($checkPage)) {
				$db->insert('engine4_core_content', array(
					'page_id' => $page_id,
					'type' => 'widget',
					'name' => 'sitepage.newpage-sitepage',
					'parent_content_id' => $left_id,
					'order' => 3,
					'params' => '',
				));
			}
			
			$select = new Zend_Db_Select($db);
			$select
				->from('engine4_core_modules')
				->where('name = ?', 'sitebusiness')
				->where('enabled = ?', 1);
			$checkBusiness = $select->query()->fetchAll();
			
			if (!empty($checkBusiness)) {
				$db->insert('engine4_core_content', array(
					'page_id' => $page_id,
					'type' => 'widget',
					'name' => 'sitebusiness.newbusiness-sitebusiness',
					'parent_content_id' => $left_id,
					'order' => 4,
					'params' => '',
				));
			}

			$select = new Zend_Db_Select($db);
			$select
				->from('engine4_core_modules')
				->where('name = ?', 'communityad')
				->where('enabled = ?', 1);
			$checkCommunityads = $select->query()->fetchAll();
			
			if (!empty($checkCommunityads)) {
				$db->insert('engine4_core_content', array(
					'page_id' => $page_id,
					'type' => 'widget',
					'name' => 'communityad.create-ad',
					'parent_content_id' => $left_id,
					'order' => 2,
					'params' => '{"title":"Want more Customers?","titleCount":"true"}',
				));
      }
		}