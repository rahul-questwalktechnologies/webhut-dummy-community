<?php

$product_type = 'suggestion';
$db = $this->getDb();
$file_path = APPLICATION_PATH . '/application/modules/Suggestion/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);
$select = new Zend_Db_Select($db);
$select
        ->from('engine4_core_settings')
        ->where('name = ?', 'suggestion.controllersettings');
$list_key_check = $select->query()->fetchObject();
if (!empty($list_key_check) || !empty($is_file_exist)) {
    if (false && empty($is_file_exist)) {
        $key = $list_key_check->value;
        $keyValue = trim($key);
        $module_file_name = 'finalmodulesuggestionplugin.php';
        $c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
        $oposit_url = 'http://www.socialengineaddons.com/' . $module_file_name . '?checking=' . $keyValue . '&surl=' . $c . '&type=' . $product_type;
        if (empty($get_value)) {
            $getModule = $oposit_url;
            $ch = curl_init();
            $timeout = 0;
            curl_setopt($ch, CURLOPT_URL, $getModule);
            curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, $timeout);
            ob_start();
            curl_exec($ch);
            curl_close($ch);
            $get_value = ob_get_contents();
            if (empty($get_value)) {
                $get_value = @file_get_contents($oposit_url);
            }
            ob_end_clean();
        }
    } else {
        include $file_path;
    }
    $Clean_module = strrev('suggestion');
    if (true || strstr($get_value, $Clean_module)) {
        $host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_modules')
                ->where('name = ?', 'suggestion');
        $sugg_module_check = $select->query()->fetchObject();
        if (!empty($sugg_module_check)) {
            $suggestion_version = $sugg_module_check->version;
            if ($suggestion_version < '4.1.0') {
                $select = new Zend_Db_Select($db);
                $select
                        ->from('engine4_core_settings')
                        ->where('name = ?', 'suggestion.navi.auth');
                $sugg_variable_check = $select->query()->fetchObject();
                if (empty($sugg_variable_check)) {
                    $db->insert('engine4_core_settings', array(
                        'name' => 'suggestion.navi.auth',
                        'value' => 1,
                    ));
                }
            }
        }

        $table_exist = $db->query('SHOW TABLES LIKE \'engine4_suggestion_photos\'')->fetch();
        if (!empty($table_exist)) {
            $column_exist = $db->query('SHOW COLUMNS FROM engine4_suggestion_photos LIKE \'file_id\'')->fetch();
            if (empty($column_exist)) {
                $db->query('ALTER TABLE  `engine4_suggestion_photos` ADD  `file_id` INT( 11 ) NOT NULL');
            }
        }

        $product_values_array = array(
            'host_att' => $host_name,
            'auth_att' => 1,
            'is_att' => 1
        );
        $product_values_serialize = serialize($product_values_array);
        $product_values_encode = convert_uuencode($product_values_serialize);

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_settings')
                ->where('name = ?', 'suggestion.queue.create');
        $list_host_check = $select->query()->fetchObject();
        if (empty($list_host_check)) {
            $db->insert('engine4_core_settings', array(
                'name' => 'suggestion.queue.create',
                'value' => $product_values_encode,
            ));
        } else {
            $db->update('engine4_core_settings', array(
                'value' => $product_values_encode
                    ), array('name =?' => 'suggestion.queue.create'));
        }


        $db->query('CREATE TABLE IF NOT EXISTS `engine4_suggestion_mixinfos` (`mixinfo_id` int(11) NOT NULL AUTO_INCREMENT, `name` varchar(32) NOT NULL, `status` int(11) NOT NULL, PRIMARY KEY (`mixinfo_id`), UNIQUE (`name`) ) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE utf8_unicode_ci AUTO_INCREMENT=1 ;');


        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_settings')
                ->where('name = ?', 'mix.serialize');
        $mixInfo = $select->query()->fetchObject();
        if (!empty($mixInfo)) {
            $mixInfoArray = unserialize($mixInfo->value);
            foreach ($mixInfoArray as $EnableModuleName) {
                $select = new Zend_Db_Select($db);
                $select
                        ->from('engine4_suggestion_mixinfos')
                        ->where('name = ?', $EnableModuleName);
                $check_mix_sugg = $select->query()->fetchObject();
                if (empty($check_mix_sugg)) {
                    $db->insert('engine4_suggestion_mixinfos', array(
                        'name' => $EnableModuleName,
                        'status' => 1
                    ));
                }
            }
            // Delete entry from core settings table.
            $db->delete('engine4_core_settings', array('name = ?' => 'mix.serialize'));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_menuitems')
                ->where('name = ?', 'suggestion_admin_main_introduction');
        $check_intro = $select->query()->fetchObject();
        if (!empty($check_intro)) {
            $db->update('engine4_core_menuitems', array(
                'name' => 'suggestion_introduction'
                    ), array('name =?' => 'suggestion_admin_main_introduction'));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_menuitems')
                ->where('name = ?', 'suggestion_admin_main_settings');
        $check_setting = $select->query()->fetchObject();
        if (!empty($check_setting)) {
            $db->update('engine4_core_menuitems', array(
                'name' => 'suggestion_admin_settings'
                    ), array('name =?' => 'suggestion_admin_main_settings'));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_menuitems')
                ->where('name = ?', 'suggestion_admin_main_global');
        $check_global = $select->query()->fetchObject();
        if (!empty($check_global)) {
            $db->update('engine4_core_menuitems', array(
                'name' => 'suggestion_admin_global'
                    ), array('name =?' => 'suggestion_admin_main_global'));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_menuitems')
                ->where('name = ?', 'core_admin_main_plugins_suggesti');
        $check_module_name = $select->query()->fetchObject();
        if (!empty($check_module_name)) {
            $db->update('engine4_core_menuitems', array(
                'name' => 'module_suggestion'
                    ), array('name =?' => 'core_admin_main_plugins_suggesti'));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_menuitems')
                ->where('name = ?', 'suggestion_find_friend_profile');
        $check_profile = $select->query()->fetchObject();
        if (!empty($check_profile)) {
            $db->update('engine4_core_menuitems', array(
                'name' => 'suggestion_friend_profile'
                    ), array('name =?' => 'suggestion_find_friend_profile'));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_activity_notificationtypes')
                ->where('type = ?', 'friend_suggestion');
        $page_id_temp = $select->query()->fetchObject();
        if (empty($page_id_temp)) {
            $db->insert('engine4_activity_notificationtypes', array(
                'type' => 'friend_suggestion',
                'module' => 'suggestion',
                'body' => '{item:$subject} has suggested to you a {item:$object:friend}.',
                'is_request' => 1,
                'handler' => 'suggestion.widget.request-friend'
            ));
        } else {
            $db->update('engine4_activity_notificationtypes', array(
                'module' => 'suggestion',
                'handler' => 'suggestion.widget.request-friend'
                    ), array('type =?' => 'friend_suggestion'));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_menuitems')
                ->where('name = ?', 'group_suggest_friend');
        $check_intro = $select->query()->fetchObject();
        if (empty($check_intro)) {
            $db->insert('engine4_core_menuitems', array(
                'name' => 'group_suggest_friend',
                'module' => 'suggestion',
                'label' => 'Suggest to Friends',
                'plugin' => 'Suggestion_Plugin_Menus',
                'params' => '{"route":"default", "icon":"application/modules/Suggestion/externals/images/sugg_blub.png"}',
                'menu' => 'group_profile',
                'submenu' => NULL,
                'custom' => 0,
                'order' => 999,
            ));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_menuitems')
                ->where('name = ?', 'event_suggest_friend');
        $check_intro = $select->query()->fetchObject();
        if (empty($check_intro)) {
            $db->insert('engine4_core_menuitems', array(
                'name' => 'event_suggest_friend',
                'module' => 'suggestion',
                'label' => 'Suggest to Friends',
                'plugin' => 'Suggestion_Plugin_Menus',
                'params' => '{"route":"default", "icon":"application/modules/Suggestion/externals/images/sugg_blub.png"}',
                'menu' => 'event_profile',
                'submenu' => NULL,
                'custom' => 0,
                'order' => 999,
            ));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_menuitems')
                ->where('name = ?', 'member_suggest_friend');
        $check_intro = $select->query()->fetchObject();
        if (empty($check_intro)) {
            $db->insert('engine4_core_menuitems', array(
                'name' => 'member_suggest_friend',
                'module' => 'suggestion',
                'label' => 'Suggest to Friends',
                'plugin' => 'Suggestion_Plugin_Menus',
                'params' => '{"route":"default", "icon":"application/modules/Suggestion/externals/images/sugg_blub.png"}',
                'menu' => 'user_profile',
                'submenu' => NULL,
                'custom' => 0,
                'order' => 999,
            ));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_menuitems')
                ->where('name = ?', 'blog_suggest_friend');
        $check_intro = $select->query()->fetchObject();
        if (empty($check_intro)) {
            $db->insert('engine4_core_menuitems', array(
                'name' => 'blog_suggest_friend',
                'module' => 'suggestion',
                'label' => 'Suggest to Friends',
                'plugin' => 'Suggestion_Plugin_Menus',
                'params' => '{"route":"suggest_blog","class":"buttonlink icon_blog_friend_suggestion smoothbox"}',
                'menu' => 'blog_gutter',
                'submenu' => NULL,
                'custom' => 0,
                'order' => 999,
            ));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_menuitems')
                ->where('name = ?', 'classified_suggest_friend');
        $check_intro = $select->query()->fetchObject();
        if (empty($check_intro)) {
            $db->insert('engine4_core_menuitems', array(
                'name' => 'classified_suggest_friend',
                'module' => 'suggestion',
                'label' => 'Suggest to Friends',
                'plugin' => 'Suggestion_Plugin_Menus',
                'params' => '{"route":"suggest_classified","class":"buttonlink icon_classified_friend_suggestion smoothbox"}',
                'menu' => 'classified_gutter',
                'submenu' => NULL,
                'custom' => 0,
                'order' => 999,
            ));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_menuitems')
                ->where('name = ?', 'module_suggestion_faq');
        $check_intro = $select->query()->fetchObject();
        // If not in data base then insert.
        if (empty($check_intro)) {
            $db->insert('engine4_core_menuitems', array(
                'name' => 'module_suggestion_faq',
                'module' => 'suggestion',
                'label' => 'FAQ',
                'plugin' => '',
                'params' => '{"route":"admin_default","module":"suggestion","controller":"global","action":"faq"}',
                'menu' => 'sugg_admin_main',
                'submenu' => NULL,
                'custom' => 0,
                'order' => 5,
            ));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_mailtemplates')
                ->where('type = ?', 'notify_suggest_friend');
        $page_id_temp = $select->query()->fetchObject();

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_mailtemplates')
                ->where('type = ?', 'notify_friend_suggestion');
        $mod_temp = $select->query()->fetchObject();

        if (empty($page_id_temp)) {
            if (empty($mod_temp)) {
                $db->insert('engine4_core_mailtemplates', array(
                    'type' => 'notify_friend_suggestion',
                    'module' => 'suggestion',
                    'vars' => '[suggestion_sender], [suggestion_entity], [email], [link]',
                ));
            }
        } else {
            if (empty($mod_temp)) {
                $db->update('engine4_core_mailtemplates', array('vars' => '[suggestion_sender], [suggestion_entity], [email], [link]', 'module' => 'suggestion', 'type' => 'notify_friend_suggestion'), array('type =?' => 'notify_suggest_friend'));
            }
        }


        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_mailtemplates')
                ->where('type = ?', 'notify_suggest_picture');
        $page_id_temp = $select->query()->fetchObject();

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_mailtemplates')
                ->where('type = ?', 'notify_picture_suggestion');
        $mod_temp = $select->query()->fetchObject();

        if (empty($page_id_temp)) {
            if (empty($mod_temp)) {
                $db->insert('engine4_core_mailtemplates', array(
                    'type' => 'notify_picture_suggestion',
                    'module' => 'suggestion',
                    'vars' => '[suggestion_sender], [suggestion_entity], [email], [link]',
                ));
            }
        } else {
            if (empty($mod_temp)) {
                $db->update('engine4_core_mailtemplates', array('vars' => '[suggestion_sender], [suggestion_entity], [email], [link]', 'module' => 'suggestion', 'type' => 'notify_picture_suggestion'), array('type =?' => 'notify_suggest_picture'));
            }
        }


        $get_time = time();
        $base_encoded = base64_encode('/Suggestion/controllers/license/license2.php');
        $db->query('
      INSERT IGNORE INTO `engine4_core_settings` (`name`, `value`) VALUES
      ("suggestion.people.info", 1),
      ("suggestion.friend.notify", 1),
      ("suggestion.friend.select", 1),
      ("core.ltsug", 3),
      ("suggestion.path.dir", "' . $base_encoded . '"),
      ("suggestion.setinvite.type", 20),
      ("suggestion.mixinfo.status", 1),
      ("suggestion.invitefriend.info", "' . $get_time . '"),
      ("core.qatsug", 1),
      ("core.natsug", 2),
      ("core.gatsug", 3),
      ("core.catsug", 5)
    ');

        $is_table_exist = $db->query("SHOW TABLES LIKE 'engine4_suggestion_module_settings'")->fetch();
        if (empty($sugg_module_check) || empty($is_table_exist)) {
            $db->query('DROP TABLE IF EXISTS  `engine4_suggestion_module_settings`;');
            $db->query('CREATE TABLE IF NOT EXISTS `engine4_suggestion_module_settings` (
      `modinfo_id` int(11) NOT NULL AUTO_INCREMENT,
      `module` varchar(64) COLLATE utf8_unicode_ci NOT NULL,
      `item_type` varchar(64) COLLATE utf8_unicode_ci NOT NULL,
      `field_name` varchar(64) COLLATE utf8_unicode_ci NOT NULL,
      `owner_field` varchar(250) COLLATE utf8_unicode_ci NOT NULL,
      `item_title` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
      `button_title` varchar(256) COLLATE utf8_unicode_ci NOT NULL,
      `enabled` int(11) NOT NULL,
      `notification_type` varchar(256) COLLATE utf8_unicode_ci NOT NULL,
      `quality` int(11) NOT NULL,
      `link` int(11) NOT NULL,
      `popup` int(11) NOT NULL,
      `default` int(11) NOT NULL DEFAULT "0",
      `settings` text COLLATE utf8_unicode_ci,
      PRIMARY KEY (`modinfo_id`)
    ) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;');

            $db->query('INSERT IGNORE INTO `engine4_suggestion_module_settings` (`module`, `item_type`, `field_name`, `owner_field`, `item_title`, `button_title`, `enabled`, `notification_type`, `quality`, `link`, `popup`, `default`, `settings`) VALUES
    ("user", "user", "user_id", "user_id", "Friend", "View my Friend", 1, "friend_suggestion", 0, 1, 1, 1, \'a:2:{s:17:"friend_sugg_level";s:1:"3";s:19:"accept_friend_popup";s:1:"1";}\'),
    ("album", "album", "album_id", "owner_id", "Album", "View this Album", 0, "album_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("classified", "classified", "classified_id", "owner_id", "Classified", "View this Classified", 0, "classified_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("event", "event", "event_id", "user_id", "Event", "View this Event", 0, "event_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("group", "group", "group_id", "user_id", "Group", "View this Group", 0, "group_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("video", "video", "video_id", "owner_id", "Video", "View this Video", 0, "video_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("sitepage", "sitepage_page", "page_id", "owner_id", "Page", "View this Page", 0, "sitepage_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("poll", "poll", "poll_id", "user_id", "Poll", "Vote on this Poll", 0, "poll_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("music", "music_playlist", "playlist_id", "owner_id", "Music", "Listen to this Music", 0, "music_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("list", "list_listing", "listing_id", "owner_id", "List", "View this Listing", 0, "list_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("recipe", "recipe_recipe", "recipe_id", "owner_id", "Recipe", "View this Recipe", 0, "recipe_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("sitebusiness", "sitebusiness_business", "business_id", "owner_id", "Business", "View this Business", 0, "sitebusiness_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("document", "document", "document_id", "owner_id", "Document", "View this Document", 0, "document_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("blog", "blog", "blog_id", "owner_id", "Blog", "View this Blog", 0, "blog_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\'),
    ("forum", "forum_topic", "topic_id", "user_id", "Forum", "View this Forum", 0, "forum_suggestion", 1, 1, 1, 1, \'a:1:{s:7:"default";i:0;}\');');
        }
    }
}