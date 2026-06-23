/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: my.sql 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

-- --------------------------------------------------------

--
-- Dumping data for table `engine4_core_modules`
--

INSERT IGNORE INTO `engine4_core_modules` (`name`, `title`, `description`, `version`, `enabled`, `type`) VALUES
('sitepage', 'Pages', 'Pages', '6.5.0', 1, 'extra');


-- --------------------------------------------------------

--
-- Dumping data for table `engine4_core_menuitems`
--

INSERT IGNORE INTO `engine4_core_menuitems` ( `name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `enabled`, `custom`, `order`) VALUES
('mobi_browse_sitepage', 'sitepage', 'Pages', 'Sitepage_Plugin_Menus::canViewSitepages', '{"route":"sitepage_general","action":"home","icon":"fa fa fa-id-card"}', 'mobi_browse', '', 1, 0, 5),
('core_main_sitepage', 'sitepage', 'Pages', 'Sitepage_Plugin_Menus::canViewSitepages', '{"route":"sitepage_general","action":"home","icon":"fa fa fa-id-card"}', 'core_main', '', 1, 0, 4);

-- --------------------------------------------------------
--
-- Dumping data for table `engine4_activity_actiontypes`
--
INSERT IGNORE INTO `engine4_activity_actiontypes` (`type`, `module`, `body`, `enabled`, `displayable`, `attachable`, `commentable`, `shareable`, `is_generated`, `is_object_thumb`) VALUES
('sitepage_post_self', 'sitepage', '{item:$object}\n{body:$body}', 1, 6, 1, 1, 1, 0, 1);

-- --------------------------------------------------------

--
-- Dumping data for table `engine4_activity_notificationtypes`
--

INSERT IGNORE INTO `engine4_activity_notificationtypes` (`type`, `module`, `body`, `is_request`, `handler`, `default`) VALUES
('sitepage_tagged', 'sitepage', '{item:$subject} tagged your page in a {item:$object:$label}.', 0, '', 1);

-- --------------------------------------------------------

--
-- Dumping data for table `engine4_activity_actiontypes`
--

INSERT IGNORE INTO `engine4_activity_actiontypes` (`type`, `module`, `body`, `enabled`, `displayable`, `attachable`, `commentable`, `shareable`, `is_generated`, `is_object_thumb`) VALUES
('sitepage_post', 'sitepage', '{actors:$subject:$object}:\r\n{body:$body}', 1, 3, 1, 1, 1, 0, 0);

-- --------------------------------------------------------

--
-- Dumping data for table `engine4_core_mailtemplates`
--
 INSERT IGNORE INTO `engine4_core_mailtemplates` ( `type`, `module`, `vars`) VALUES
("sitepage_page_recurrence", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[page_title],[page_description],[object_link]");



INSERT IGNORE INTO `engine4_seaocore_searchformsetting` (`module`, `name`, `display`, `order`, `label`) VALUES
('sitepage', 'show', 1, 1, 'Show'),
('sitepage', 'closed', 1, 2, 'Status'),
('sitepage', 'orderby', 1, 3, 'Browse By'),
('sitepage', 'badge_id', 1, 4, 'Badge'),
('sitepage', 'search', 1, 5, 'Search Pages'),
('sitepage', 'location', 1, 6, 'Location'),
('sitepage', 'street', 1, 7, 'Street'),
('sitepage', 'city', 1, 8, 'City'),
('sitepage', 'state', 1, 9, 'State'),
('Sitepage', 'country', 1, 10, 'Country'),
('sitepage', 'locationmiles', 1, 11, 'Within Miles / Within Kilometers'),
('sitepage', 'price', 1, 12, 'Price'),
-- ('sitepage', 'profile_type', 1, 13, 'Page Profile Type'),
('sitepage', 'category_id', 0, 14, 'Category'),
('sitepage', 'has_photo', 1, 10000009, 'Only Pages With Photos');



INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES
("SITEPAGE_POSTNOTIFICATION_EMAIL", "sitepage", "[host],[email],[recipient_title],[subject],[message],[template_header],[site_title],[template_footer]");

INSERT IGNORE INTO `engine4_activity_notificationtypes` (`type`, `module`, `body`, `is_request`, `handler`) VALUES
('sitepage_notificationpost', 'sitepage', '{item:$subject} posted in {item:$object}.', 0, '');

INSERT IGNORE INTO `engine4_activity_notificationtypes` (`type`, `module`, `body`, `is_request`, `handler`) VALUES
('sitepage_activitycomment', 'sitepage', '{item:$subject} has commented on {var:$eventname}.', 0, '');

INSERT IGNORE INTO `engine4_activity_notificationtypes` (`type`, `module`, `body`, `is_request`, `handler`) VALUES
('sitepage_activitylike', 'sitepage', '{item:$subject} has liked {var:$eventname}.', 0, '');

INSERT IGNORE INTO `engine4_activity_notificationtypes` (`type`, `module`, `body`, `is_request`, `handler`) VALUES
('sitepage_contentlike', 'sitepage', '{item:$subject} has liked {item:$object}.', 0, '');

INSERT IGNORE INTO `engine4_activity_notificationtypes` (`type`, `module`, `body`, `is_request`, `handler`) VALUES
('sitepage_contentcomment', 'sitepage', '{item:$subject} has commented on {item:$object}.', 0, '');

INSERT IGNORE INTO `engine4_activity_notificationtypes` (`type`, `module`, `body`, `is_request`, `handler`) VALUES
('follow_sitepage_page', 'sitepage', '{item:$subject} is following {item:$object}:', '0', '');

INSERT IGNORE INTO `engine4_activity_actiontypes` (`type`, `module`, `body`, `enabled`, `displayable`, `attachable`, `commentable`, `shareable`, `is_generated`) VALUES
('sitepage_cover_update', 'sitepage', '{item:$subject} updated cover photo of the page {item:$object}:', 1, 3, 2, 1, 1, 1);
INSERT IGNORE INTO `engine4_activity_actiontypes` (`type`, `module`, `body`, `enabled`, `displayable`, `attachable`, `commentable`, `shareable`, `is_generated`,`is_object_thumb`) VALUES
('sitepage_admin_cover_update', 'sitepage', '{item:$object} updated a new cover photo.', 1, 3, 2, 1, 1, 1, 1);

INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `enabled`, `custom`, `order`) VALUES ("sitepage_subpage_gutter_create", "sitepage", "Create New Sub Page", "Sitepage_Plugin_Menus", "", "sitepage_gutter", "", 1, 0, 999);

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    'sitepage_page' as `type`,
    'auth_sspcreate' as `name`,
    5 as `value`,
    '["registered","owner_network","owner_member_member","owner_member","owner", "member", "like_member"]' as `params`
  FROM `engine4_authorization_levels` WHERE `type` NOT IN('public');

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    'sitepage_page' as `type`,
    'sspcreate' as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` NOT IN('public');
  
INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES
("SITEPAGE_EMAILME_EMAIL", "sitepage", "[host],[sender_email],[sender_name],[page_title],[message],[object_link]");



INSERT IGNORE INTO `engine4_core_menus` (`name`, `type`, `title`, `order`) VALUES
('sitepage_dashboard', 'standard', 'Page Dashboard Menu', '999');

INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `enabled`, `custom`, `order`) VALUES
('sitepage_dashboard_getstarted', 'sitepage', 'Get Started', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard","action":"get-started"}', 'sitepage_dashboard_content', '', 1, 0, 1),
('sitepage_dashboard_editinfo', 'sitepage', 'Edit Info', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_edit"}', 'sitepage_dashboard_content', '', 1, 0, 2),
('sitepage_dashboard_profilepicture', 'sitepage', 'Profile Picture', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"profile-picture"}', 'sitepage_dashboard_content', '', 1, 0, 3),
('sitepage_dashboard_overview', 'sitepage', 'Overview', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"overview"}', 'sitepage_dashboard_promotion', '', 1, 0, 4),
('sitepage_dashboard_contact', 'sitepage', 'Contact Details', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"contact"}', 'sitepage_dashboard_admin', '', 1, 0, 5),
('sitepage_dashboard_managememberroles', 'sitepage', 'Manage Member Roles', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"manage-member-category"}', 'sitepage_dashboard_admin', '', 1, 0, 6),
('sitepage_dashboard_announcements', 'sitepage', 'Manage Announcements', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"announcements"}', 'sitepage_dashboard_promotion', '', 1, 0, 7),
('sitepage_dashboard_alllocation', 'sitepage', 'Location', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"all-location"}', 'sitepage_dashboard_content', '', 1, 0, 8),
('sitepage_dashboard_editlocation', 'sitepage', 'Location', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"edit-location"}', 'sitepage_dashboard_content', '', 1, 0, 9),
('sitepage_dashboard_profiletype', 'sitepage', 'Profile Info', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"profile-type"}', 'sitepage_dashboard_content', '', 1, 0, 10),
('sitepage_dashboard_apps', 'sitepage', 'Apps', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"app"}', 'sitepage_dashboard_admin', '', 1, 0, 11),
('sitepage_dashboard_marketing', 'sitepage', 'Marketing', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"marketing"}', 'sitepage_dashboard_promotion', '', 1, 0, 12),
('sitepage_dashboard_badge', 'sitepage', 'Badge', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepagebadge_request"}', 'sitepage_dashboard_content', '', 1, 0, 13),
('sitepage_dashboard_notificationsettings', 'sitepage', 'Manage Notifications', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"notification-settings"}', 'sitepage_dashboard_admin', '', 1, 0, 14),
('sitepage_dashboard_insights', 'sitepage', 'Insights', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_insights"}', 'sitepage_dashboard_admin', '', 1, 0, 15),
('sitepage_dashboard_reports', 'sitepage', 'Reports', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_reports"}', 'sitepage_dashboard_admin', '', 1, 0, 16),
('sitepage_dashboard_manageadmins', 'sitepage', 'Manage Admins', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_manageadmins", "action":"index"}', 'sitepage_dashboard_admin', '', 1, 0, 17),
('sitepage_dashboard_featuredowners', 'sitepage', 'Featured Admins', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"featured-owners"}', 'sitepage_dashboard_admin', '', 1, 0, 18),
('sitepage_dashboard_editstyle', 'sitepage', 'Edit Style', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_dashboard", "action":"edit-style"}', 'sitepage_dashboard_content', '', 1, 0, 19),
('sitepage_dashboard_editlayout', 'sitepage', 'Edit Layout', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_layout"}', 'sitepage_dashboard_content', '', 1, 0, 20),
('sitepage_dashboard_updatepackages', 'sitepage', 'Packages', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_packages", "action":"update-package"}', 'sitepage_dashboard_content', '', 1, 0, 21),
('sitepage_dashboard_services', 'sitepage', 'Services', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_services","action":"services"}', 'sitepage_dashboard_content', '', 1, 0, 22),
('sitepage_dashboard_linkpages', 'sitepage', 'Linked Pages', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_linkpages","action":"linkpages"}', 'sitepage_dashboard_promotion', '', 1, 0, 23),
('sitepage_dashboard_timing', 'sitepage', 'Operating Hours', 'Sitepage_Plugin_Dashboardmenus', '{"route":"sitepage_timing","action":"timing"}', 'sitepage_dashboard_content', '', 1, 0, 24);
-- ------------------------------------------------------
--
--
-- Change the Commentable & Shareable values
--
UPDATE engine4_activity_actiontypes SET commentable=3,shareable=3 WHERE type='comment_sitepage_page' and module='sitepage';


INSERT IGNORE INTO `engine4_core_settings` (`name`, `value`) VALUES ('sitepage.is.active', '1');

DROP TABLE IF EXISTS `subsubcategory_id`;

CREATE TABLE IF NOT EXISTS `engine4_sitepage_pages` (
  `page_id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `page_url` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `body` longtext COLLATE utf8_unicode_ci NOT NULL,
  `overview` text COLLATE utf8_unicode_ci,
  `owner_id` int(11) unsigned NOT NULL,
  `package_id` int(11) unsigned NOT NULL,
  `category_id` int(11) unsigned NOT NULL,
  `profile_type` int(11) NOT NULL DEFAULT "0",
  `photo_id` int(10) unsigned NOT NULL DEFAULT "0",
  `price` int(11) NOT NULL DEFAULT "0",
  `location` text COLLATE utf8_unicode_ci,
  `creation_date` datetime NOT NULL,
  `modified_date` datetime NOT NULL,
  `approved` tinyint(1) NOT NULL,
  `featured` tinyint(1) NOT NULL,
  `sponsored` tinyint(1) NOT NULL DEFAULT "0",
  `view_count` int(11) unsigned NOT NULL DEFAULT "1",
  `comment_count` int(11) unsigned NOT NULL DEFAULT "0",
  `like_count` int(11) unsigned NOT NULL DEFAULT "0",
  `foursquare_text` text COLLATE utf8_unicode_ci,
  `search` tinyint(1) NOT NULL DEFAULT "1",
  `closed` tinyint(4) NOT NULL DEFAULT "0",
  `declined` tinyint(1) NOT NULL DEFAULT "0",
  `pending` tinyint(1) NOT NULL DEFAULT "1",
  `aprrove_date` datetime DEFAULT NULL,
  `draft` tinyint(1) unsigned NOT NULL DEFAULT "1",
  `subcategory_id` int(11) NOT NULL DEFAULT "0",
  `userclaim` tinyint(1) NOT NULL DEFAULT "1",
  `offer` tinyint(1) NOT NULL,
  `email` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `website` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `status` enum("initial","trial","pending","active","cancelled","expired","overdue","refunded") NOT NULL default "initial",
  `all_post` BOOL NOT NULL DEFAULT "1",
  `show_name`  TINYINT(1) NOT NULL DEFAULT '1',
  `join_enable`  TINYINT(1) NOT NULL DEFAULT '1',
  `days` TINYINT(1) NOT NULL DEFAULT '1',
  `layout_id` INT NOT NULL,
  `payment_date` datetime default NULL,
  `expiration_date` datetime default NULL,
  `notes` text NULL,
  `gateway_id` int(10) unsigned default NULL,
  `gateway_profile_id` varchar(128) CHARACTER SET latin1 COLLATE latin1_general_ci default NULL,
  `networks_privacy` mediumtext COLLATE utf8_unicode_ci,
  `subsubcategory_id` INT( 11 ) NOT NULL,
  PRIMARY KEY (`page_id`),
  UNIQUE KEY `gateway_id` (`gateway_id`, `gateway_profile_id`),
  KEY `owner_id` (`owner_id`),
  KEY `package_id` (`package_id`),
  KEY `status` (`status`),
  KEY `search` (`search`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitepage_itemofthedays`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_itemofthedays` (
  `itemoftheday_id` int(11) NOT NULL AUTO_INCREMENT,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `resource_type` varchar(64) COLLATE utf8_unicode_ci NOT NULL,
  `resource_id` int(11) NOT NULL,
  PRIMARY KEY (`itemoftheday_id`),
  KEY `date` (`start_date`),
  KEY `endtime` (`end_date`),
  KEY `resource_type` (`resource_type`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitepage_albums`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_albums` (
  `album_id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `page_id` int(11) unsigned NOT NULL,
  `owner_id` int(11) unsigned NOT NULL,
  `order` int(11) NOT NULL,
  `title` varchar(128) COLLATE utf8_unicode_ci NOT NULL,
  `description` mediumtext COLLATE utf8_unicode_ci NOT NULL,
  `creation_date` datetime NOT NULL,
  `modified_date` datetime NOT NULL,
  `search` tinyint(1) NOT NULL DEFAULT "1",
  `photo_id` int(11) unsigned NOT NULL DEFAULT "0",
  `view_count` int(11) unsigned NOT NULL DEFAULT "0",
  `comment_count` int(11) unsigned NOT NULL DEFAULT "0",
  `collectible_count` int(11) unsigned NOT NULL DEFAULT "0",
  `default_value` int(11) unsigned NOT NULL DEFAULT "1",
  `like_count` int(11) unsigned NOT NULL DEFAULT "0",
  `type` enum("note", "overview","wall", "announcements", "discussions","cover'") COLLATE utf8_unicode_ci DEFAULT NULL,
  `featured` tinyint(1) NOT NULL DEFAULT "0",
  PRIMARY KEY (`album_id`),
  KEY `page_id` (`page_id`),
  KEY `owner_id` (`owner_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitepage_photos`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_photos` (
  `photo_id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `album_id` int(11) unsigned NOT NULL,
  `page_id` int(11) unsigned NOT NULL,
  `user_id` int(11) unsigned NOT NULL,
  `order` int(11) NOT NULL,
  `title` varchar(128) COLLATE utf8_unicode_ci NOT NULL,
  `description` MEDIUMTEXT CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL,
  `collection_id` int(11) unsigned NOT NULL,
  `file_id` int(11) unsigned NOT NULL,
  `creation_date` datetime NOT NULL,
  `modified_date` datetime NOT NULL,
  `comment_count` int(11) unsigned NOT NULL,
  `like_count` int(11) unsigned NOT NULL,
  `photo_hide` tinyint(1) NOT NULL DEFAULT "0",
  `featured` tinyint(1) NOT NULL DEFAULT "0",
  `view_count` int(11) NOT NULL DEFAULT "0",
  PRIMARY KEY (`photo_id`),
  KEY `album_id` (`album_id`),
  KEY `page_id` (`page_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitepage_categories`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_categories` (
  `category_id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `category_name` varchar(128) COLLATE utf8_unicode_ci NOT NULL,
  `cat_order` int(2) NOT NULL DEFAULT "0",
  `cat_dependency` int(11) NOT NULL DEFAULT "0",
  `subcat_dependency` INT( 11 ) NOT NULL DEFAULT "0",
  `file_id` int(11) NOT NULL DEFAULT "0",
  `category_slug` VARCHAR(128) NOT NULL,
  `photo_id` INT NOT NULL DEFAULT '0',
  `banner_id` INT NOT NULL DEFAULT '0',
  `banner_title` VARCHAR(64) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `banner_url` VARCHAR(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `banner_url_window` TINYINT NOT NULL DEFAULT '0',
  `sponsored` TINYINT NOT NULL DEFAULT '0',
  `profile_type` INT NOT NULL DEFAULT '0',
  `profile_type_review` INT NOT NULL DEFAULT '0',
  `meta_title` TEXT CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `meta_description` TEXT CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `meta_keywords` TEXT CHARACTER SET utf8 COLLATE utf8_unicode_ci NULL DEFAULT NULL,
  `top_content` TEXT NOT NULL,
  `bottom_content` TEXT NULL DEFAULT NULL,
  `allow_guestreview` TINYINT NOT NULL DEFAULT '0',
  `userreview` TINYINT NOT NULL DEFAULT '0',
  `layout_id` INT NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitepage_importfiles`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_importfiles` (
  `importfile_id` int(11) unsigned NOT NULL auto_increment,
  `filename` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `status` varchar(128) COLLATE utf8_unicode_ci NOT NULL,
  `first_import_id` int(11) unsigned NOT NULL,
  `last_import_id` int(11) unsigned NOT NULL,
  `current_import_id` int(11) unsigned NOT NULL,
  `first_page_id` int(11) unsigned NOT NULL,
  `last_page_id` int(11) unsigned NOT NULL,
  `creation_date` datetime NOT NULL,
  `view_privacy` varchar(128) COLLATE utf8_unicode_ci NOT NULL,
  `comment_privacy` varchar(128) COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY  (`importfile_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitepage_imports`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_imports` (
  `import_id` int(11) unsigned NOT NULL auto_increment,
  `title` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `page_url` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `category` varchar(128) COLLATE utf8_unicode_ci NOT NULL,
  `sub_category` varchar(128) COLLATE utf8_unicode_ci NOT NULL,
  `body` longtext COLLATE utf8_unicode_ci NOT NULL,
  `price` int(11) NOT NULL DEFAULT "0",
  `location` text COLLATE utf8_unicode_ci,
  `overview` text COLLATE utf8_unicode_ci,
  `tags` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `website` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `userclaim` TINYINT( 1 ) NOT NULL DEFAULT "0",
  PRIMARY KEY  (`import_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitepage_favourites`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_favourites` (
  `favourite_id` int(11) NOT NULL AUTO_INCREMENT,
  `page_id` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `page_id_for` int(11) NOT NULL,
  PRIMARY KEY (`favourite_id`),
  KEY `page_id` (`page_id`),
  KEY `owner_id` (`owner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitepage_hideprofilewidgets`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_hideprofilewidgets` (
  `hideprofilewidgets_id` int(11) NOT NULL AUTO_INCREMENT,
  `widgetname` varchar(64) NOT NULL,
  PRIMARY KEY (`hideprofilewidgets_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitepage_admincontent`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_admincontent` (
  `admincontent_id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `page_id` int(11) unsigned NOT NULL,
  `type` varchar(32) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL DEFAULT "widget",
  `name` varchar(64) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `parent_content_id` int(11) unsigned DEFAULT NULL,
  `order` int(11) NOT NULL DEFAULT "1",
  `params` text COLLATE utf8_unicode_ci,
  `attribs` text COLLATE utf8_unicode_ci,
  PRIMARY KEY (`admincontent_id`),
  KEY `page_id` (`page_id`,`order`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

INSERT IGNORE INTO `engine4_seaocore_searchformsetting` (`module`, `name`, `display`, `order`, `label`) VALUES
("sitepage", "show", 1, 1, "Show"),
("sitepage", "closed", 1, 2, "Status"),
("sitepage", "orderby", 1, 3, "Browse By"),
("sitepage", "badge_id", 1, 4, "Badge"),
("sitepage", "search", 1, 5, "Search Pages"),
("sitepage", "location", 1, 6, "Location"),
("sitepage", "locationmiles", 1, 7, "Within Miles / Within Kilometers"),
("sitepage", "price", 1, 8, "Price"),
("sitepage", "profile_type", 1, 9, "Page Profile Type"),
("sitepage", "category_id", 0, 11, "Category"),
("sitepage", "has_photo", 1, 10000009, "Only Pages With Photos");

INSERT IGNORE INTO `engine4_sitepage_categories` (`category_id`, `category_name`, `cat_order`, `cat_dependency`,`layout_id`) VALUES
(1, "Automobile", 1, 0, 1),
(2, "Bikes", 2, 1, 0),
(3, "Buses", 3, 1, 0),
(4, "Cars", 4, 1, 0),
(5, "Trucks", 5, 1,0),
(6, "Jobs", 6, 0,1),
(7, "Accounting", 7, 6,0),
(8, "Advertising", 8, 6,0),
(9, "Banking", 9, 6,0),
(10, "Engineering", 10, 6,0),
(11, "Law", 11, 6,0),
(12, "Movies - TV", 12, 0,1),
(13, "Movie", 13, 12,0),
(14, "Theater Show", 14, 12,0),
(15, "TV Channel", 15, 12,0),
(16, "TV Show", 16, 12,0),
(17, "Fashion", 17, 0,2),
(18, "Accessories", 18, 17,0),
(19, "Apparels", 19, 17,0),
(20, "Jewelery", 20, 17,0),
(21, "Shoes", 21, 17,0),
(22, "Watches", 22, 17,0),
(23, "Real Estate", 23, 0,2),
(24, "Apartments", 24, 23,0),
(25, "Bungalows", 25, 23,0),
(26, "Commercial", 26, 23,0),
(27, "Penthouses", 27, 23,0),
(28, "Plots", 28, 23,0),
(29, "Sports", 29, 0,2),
(30, "Athlete", 30, 29,0),
(31, "Coach", 31, 29,0),
(32, "League", 32, 29,0),
(33, "Team", 33, 29,0),
(34, "Travel", 34, 0,3),
(35, "Destinations", 35, 34,0),
(36, "Guides", 36, 34,0),
(37, "Hotels", 37, 34,0),
(38, "Operators", 38, 34,0),
(39, "Electronics", 39, 0,3),
(40, "Air Conditioners", 40, 39,0),
(41, "Cameras", 41, 39,0),
(42, "Mobile Phones", 42, 39,0),
(43, "Music Players", 43, 39,0),
(44, "Refrigerators", 44, 39,0),
(45, "Televisions", 45, 39,0),
(46, "Places", 46, 0,3),
(47, "Restaurants", 47, 46,0),
(48, "Theatres", 48, 46,0),
(49, "Schools", 49, 46,0),
(50, "Hospitals", 50, 46,0),
(51, "Malls", 51, 46,0);

DROP TABLE IF EXISTS `engine4_sitepage_page_fields_maps`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_page_fields_maps` (
  `field_id` int(11) NOT NULL,
  `option_id` int(11) NOT NULL,
  `child_id` int(11) NOT NULL,
  `order` smallint(6) NOT NULL,
  PRIMARY KEY (`field_id`,`option_id`,`child_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

INSERT IGNORE INTO `engine4_sitepage_page_fields_maps` (`field_id`, `option_id`, `child_id`, `order`) VALUES
(0, 0, 1, 1),
(1, 1, 40, 9999),
(1, 1, 41, 9999),
(1, 4, 14, 9999),
(1, 4, 15, 9999),
(1, 4, 16, 9999),
(1, 4, 17, 9999),
(1, 4, 18, 9999),
(1, 4, 19, 9999),
(1, 4, 20, 9999),
(1, 4, 21, 9999),
(1, 5, 37, 9999),
(1, 5, 38, 9999),
(1, 6, 35, 9999),
(1, 6, 39, 9999),
(1, 7, 33, 9999),
(1, 7, 34, 9999),
(1, 8, 30, 9999),
(1, 8, 31, 9999),
(1, 8, 32, 9999),
(1, 9, 28, 9999),
(1, 9, 29, 9999),
(1, 10, 27, 9999),
(1, 11, 22, 9999),
(1, 11, 23, 9999),
(1, 11, 24, 9999),
(1, 12, 25, 9999),
(1, 12, 26, 9999);

DROP TABLE IF EXISTS `engine4_sitepage_page_fields_meta`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_page_fields_meta` (
  `field_id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(24) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `label` varchar(64) COLLATE utf8_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8_unicode_ci NOT NULL DEFAULT "",
  `alias` varchar(32) COLLATE utf8_unicode_ci NOT NULL DEFAULT "",
  `required` tinyint(1) NOT NULL DEFAULT "0",
  `display` tinyint(1) unsigned NOT NULL,
  `search` tinyint(1) unsigned NOT NULL DEFAULT "0",
  `show` tinyint(1) unsigned DEFAULT "0",
  `order` smallint(3) unsigned NOT NULL DEFAULT "999",
  `config` text COLLATE utf8_unicode_ci NOT NULL,
  `validators` text COLLATE utf8_unicode_ci,
  `filters` text COLLATE utf8_unicode_ci,
  `style` text COLLATE utf8_unicode_ci,
  `error` text COLLATE utf8_unicode_ci,
  PRIMARY KEY (`field_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

INSERT IGNORE INTO `engine4_sitepage_page_fields_meta` (`field_id`, `type`, `label`, `description`, `alias`, `required`, `display`, `search`, `show`, `order`, `config`, `validators`, `filters`, `style`, `error`) VALUES
(1, "profile_type", "Profile Type", "", "profile_type", 1, 0, 2, 0, 999, "", NULL, NULL, NULL, NULL),
(14, "text", "Overall Length (mm)", "", "", 0, 1, 1, 0, 999, "[]", NULL, NULL, "", ""),
(15, "text", "Overall Width (mm)", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(16, "text", "Overall Height (mm)", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(17, "text", "Mileage Highway (km/liter)", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(18, "text", "Mileage City (km/liter)", "", "", 0, 1, 1, 0, 999, "[]", NULL, NULL, "", ""),
(19, "text", "Mileage Overall (km/liter)", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(20, "text", "Maximum Speed (kmph)", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(21, "select", "Wheel Type", "", "", 0, 1, 1, 0, 999, "[]", NULL, NULL, "", ""),
(22, "text", "Dimensions", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(23, "text", "Power", "", "", 0, 1, 1, 0, 999, "[]", NULL, NULL, "", ""),
(24, "text", "Colors Available", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(25, "text", "Opening Hours", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(26, "select", "Parking", "", "", 0, 1, 1, 0, 999, "[]", NULL, NULL, "", ""),
(27, "text", "Specialty", "", "", 0, 1, 1, 0, 999, "[]", NULL, NULL, "", ""),
(28, "text", "Affiliation", "", "", 0, 1, 1, 0, 999, "[]", NULL, NULL, "", ""),
(29, "text", "Awards", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(30, "text", "Unit Area", "", "", 0, 1, 1, 0, 999, "[]", NULL, NULL, "", ""),
(31, "text", "Basic Sale Price", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(32, "textarea", "Facilities", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(33, "text", "Color", "", "", 0, 1, 1, 0, 999, "[]", NULL, NULL, "", ""),
(34, "textarea", "Care Instructions", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(35, "select", "Genre", "", "", 0, 1, 1, 0, 999, "[]", NULL, NULL, "", ""),
(37, "text", "Designation", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(38, "text", "Salary", "", "", 0, 1, 1, 0, 999, "[]", NULL, NULL, "", ""),
(39, "text", "Duration (mins)", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(40, "text", "Specialties", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", ""),
(41, "text", "Colors Available", "", "", 0, 1, 0, 0, 999, "[]", NULL, NULL, "", "");


DROP TABLE IF EXISTS `engine4_sitepage_locations`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_locations` (
  `location_id` int(11) NOT NULL AUTO_INCREMENT,
`page_id` int(11) NOT NULL,
  `location` text,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `formatted_address` text,
  `country` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `zipcode` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `zoom` int(11) NOT NULL,
  PRIMARY KEY (`location_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE utf8_unicode_ci AUTO_INCREMENT=1 ;


DROP TABLE IF EXISTS `engine4_sitepage_page_fields_options`;
CREATE TABLE IF NOT EXISTS  `engine4_sitepage_page_fields_options` (
  `option_id` int(11) NOT NULL AUTO_INCREMENT,
  `field_id` int(11) NOT NULL,
  `label` varchar(255) NOT NULL,
  `order` smallint(6) NOT NULL default "999",
  `type` TINYINT NOT NULL DEFAULT '0',
  PRIMARY KEY  (`option_id`),
  KEY `field_id` (`field_id`)
)  ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1;

INSERT IGNORE INTO `engine4_sitepage_page_fields_options` (`option_id`, `field_id`, `label`, `order`) VALUES
(1, 1, "Default Type", 1),
(4, 1, "Automobile", 999),
(5, 1, "Jobs", 999),
(6, 1, "Movies - TV", 999),
(7, 1, "Fashion", 999),
(8, 1, "Real Estate", 999),
(9, 1, "Sports", 999),
(10, 1, "Travel", 999),
(11, 1, "Electronics", 999),
(12, 1, "Places", 999),
(13, 21, "Tube-less", 999),
(14, 21, "Normal", 999),
(15, 26, "Available", 999),
(16, 26, "Not-available", 999),
(17, 35, "Action", 999),
(18, 35, "Comedy", 999),
(19, 35, "Crime", 999),
(20, 35, "Documentary", 999),
(21, 35, "Drama", 999),
(22, 35, "Family", 999),
(23, 35, "Foreign", 999),
(24, 35, "Horror", 999),
(25, 35, "Romance", 999),
(26, 35, "Sci-Fi", 999),
(27, 35, "Sports", 999),
(28, 35, "Suspense", 999),
(29, 35, "Teen", 999),
(30, 35, "War", 999);


DROP TABLE IF EXISTS `engine4_sitepage_page_fields_values`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_page_fields_values` (
  `item_id` int(11) NOT NULL,
  `field_id` int(11) NOT NULL,
  `index` smallint(3) NOT NULL DEFAULT "0",
  `value` text COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`item_id`,`field_id`,`index`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;


DROP TABLE IF EXISTS `engine4_sitepage_page_fields_search`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_page_fields_search` (
  `item_id` int(11) unsigned NOT NULL,
  `profile_type` enum("1","4","5","6","7","8","9","10","11","12") DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `gender` smallint(6) unsigned DEFAULT NULL,
  `birthdate` date DEFAULT NULL,
  `field_14` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL,
  `field_18` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL,
  `field_21` enum("13","14") DEFAULT NULL,
  `field_23` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL,
  `field_26` enum("15","16") DEFAULT NULL,
  `field_27` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL,
  `field_28` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL,
  `field_30` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL,
  `field_33` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL,
  `field_35` enum("18","19","20","21","22","23","24","25","26","27","28","17","29","30") DEFAULT NULL,
  `field_38` varchar(255) CHARACTER SET utf8 COLLATE utf8_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`item_id`),
  KEY `first_name` (`first_name`),
  KEY `last_name` (`last_name`),
  KEY `gender` (`gender`),
  KEY `birthdate` (`birthdate`),
  KEY `profile_type` (`profile_type`),
  KEY `field_14` (`field_14`),
  KEY `field_18` (`field_18`),
  KEY `field_21` (`field_21`),
  KEY `field_23` (`field_23`),
  KEY `field_26` (`field_26`),
  KEY `field_27` (`field_27`),
  KEY `field_28` (`field_28`),
  KEY `field_30` (`field_30`),
  KEY `field_33` (`field_33`),
  KEY `field_35` (`field_35`),
  KEY `field_38` (`field_38`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE utf8_unicode_ci;

INSERT IGNORE INTO `engine4_core_menus` (`name`, `type`, `title`) VALUES
("sitepage_main", "standard", "Page Main Navigation Menu"),
("sitepage_quick", "standard", "Page Quick Navigation Menu"),
("sitepage_gutter", "standard", "Page Profile Options Menu");

INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `enabled`, `order`) VALUES
("sitepage_gutter_favourite", "sitepage", "Link to your Page", "Sitepage_Plugin_Menus", '{"route":"sitepage_dashboard","class":"buttonlink smoothbox", "action": "favourite"}', "sitepage_gutter", "", 1, 999),
("sitepage_gutter_favouritedelete", "sitepage", "Unlink from your Page", "Sitepage_Plugin_Menus", '{"route":"sitepage_dashboard","class":"buttonlink icon_sitepage_delete smoothbox", "action": "favourite-delete"}', "sitepage_gutter", "", 1, 999);

INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `enabled`, `order`) VALUES
("core_admin_main_plugins_sitepage", "sitepage", "SEAO -  Directory/Pages", "", '{"route":"admin_default","module":"sitepage","controller":"settings"}', "core_admin_main_plugins", "", 1, 999),
("sitepage_admin_main_settings", "sitepage", "Global Settings", "", '{"route":"admin_default","module":"sitepage","controller":"settings"}', "sitepage_admin_main", "", 1, 1),
('sitepage_admin_main_predefinedlayout', 'sitepage', 'Pre-defined Layouts', '', '{"route":"admin_default","module":"sitepage","controller":"predefinedlayout"}', 'sitepage_admin_main', '',1,26),
("sitepage_admin_main_faq", "sitepage", "FAQ","", '{"route":"admin_default","module":"sitepage","controller":"settings","action":"faq"}', "sitepage_admin_main", "", 1,  999),
("sitepage_gutter_editdetail", "sitepage", "Edit Page Details", "Sitepage_Plugin_Menus", '{"route":"sitepage_edit","class":"buttonlink icon_sitepages_edit"}', "sitepage_gutter", "", 1, 1),
("sitepage_gutter_editoverview", "sitepage", "Edit Page Overview", "Sitepage_Plugin_Menus", '{"route":"sitepage_dashboard","action":"overview","class":"buttonlink icon_sitepages_edit"}', "sitepage_gutter", "", 0, 2),
("sitepage_gutter_editstyle", "sitepage", "Edit Page Style", "Sitepage_Plugin_Menus", '{"route":"sitepage_dashboard","action":"edit-style","class":"buttonlink icon_sitepages_edit"}', "sitepage_gutter", "", 0, 3),
("sitepage_gutter_editlayout", "sitepage", "Edit Page Layout", "Sitepage_Plugin_Menus", '{"route":"sitepage_layout","class":"buttonlink"}', "sitepage_gutter", "", 0, 4),
("sitepage_gutter_share", "sitepage", "Share Page", "Sitepage_Plugin_Menus", "", "sitepage_gutter", "", 1, 5),
("sitepage_gutter_messageowner", "sitepage", "Message Owner", "Sitepage_Plugin_Menus", "", "sitepage_gutter", "", 1, 6),
("sitepage_gutter_tfriend", "sitepage", "Tell a friend", "Sitepage_Plugin_Menus", "", "sitepage_gutter", "", 1, 7),
("sitepage_gutter_print", "sitepage", "Print Page", "Sitepage_Plugin_Menus", "", "sitepage_gutter", "", 1, 9),
("sitepage_gutter_publish", "sitepage", "Publish Page", "Sitepage_Plugin_Menus", "", "sitepage_gutter", "", 1, 10),
("sitepage_gutter_claim", "sitepage", "Claim this Page", "Sitepage_Plugin_Menus", "", "sitepage_gutter", "", 1, 13),
("sitepage_gutter_close", "sitepage", "Close Page", "Sitepage_Plugin_Menus", "", "sitepage_gutter", "", 1, 14),
("sitepage_gutter_open", "sitepage", "Open Page", "Sitepage_Plugin_Menus", "", "sitepage_gutter", "", 1, 14),
("sitepage_gutter_delete", "sitepage", "Delete Page", "Sitepage_Plugin_Menus", "", "sitepage_gutter", "", 1, 15),
("sitepage_gutter_report", "sitepage", "Report Page", "Sitepage_Plugin_Menus", "", "sitepage_gutter", "", 1, 16),
("sitepage_gutter_promotead", "sitepage", "Promote with an Ad", "Sitepage_Plugin_Menus", '{"route":"communityad_listpackage", "class":"buttonlink icon_sitepage_promotead"}', "sitepage_gutter", "", 1, 17);

INSERT IGNORE INTO `engine4_core_settings` (`name`, `value`) VALUES
("sitepage.package.enable", 1),
("sitepage.manageadmin", 1),
("sitepage.report", 1),
("sitepage.share", 1),
("sitepage.socialshare", 1),
("sitepage.captcha.post", 1),
("sitepage.requried.description", 1),
("sitepage.status.show", 1),
("sitepage.price.field", 1),
("sitepage.locationfield", 1),
("sitepage.location", 1),
("sitepage.proximitysearch", 1),
("sitepage.proximity.search.kilometer", 0),
("sitepage.checkcomment.widgets", 1),
("sitepage.sponsored.image", 1),
("sitepage.feature.image", 1),
("sitepage.showmore", 8),
("sitepage.page", 24),
("sitepage.layoutcreate", 0),
("sitepage.category.edit", 1),
("sitepage.claimlink", 1),
("sitepage.claim.show.menu", 2),
("sitepage.title.turncationsponsored", 18),
("sitepage.title.turncation", 18),
("sitepage.layout.setting", 1),
("sitepage.feature.widgets", 10),
("sitepage.sponserdsitepage.widgets", 4),
("sitepage.sponsored.interval", 300),
("sitepage.comment.widgets", 3),
("sitepage.likes.widgets", 3),
("sitepage.usersitepage.widgets", 3),
("sitepage.popular.widgets", 10),
("sitepage.popular.thumbs", 15),
("sitepage.recent.widgets", 10),
("sitepage.recent.thumbs", 15),
("sitepage.random.widgets", 10),
("sitepage.random.thumbs", 15),
("sitepage.suggest.sitepages", 5),
("sitepage.recently.view", 3),
("sitepage.recentlyfriend_view", 3),
("sitepage.pagelike.view", 3),
("sitepage.mostdiscussed.widgets", 3),
("sitepage.popular.locations", 10),
("sitepage.currency", "$"),
("sitepage.communityads", 1),
("sitepage.adnotewidget", 3),
("sitepage.adnoteview", 3),
("sitepage.adnotecreate", 3),
("sitepage.adnoteedit", 3),
("sitepage.adnotedelete", 1),
("sitepage.adnoteaddphoto", 1),
("sitepage.adnoteeditphoto", 5),
("sitepage.adnotesuccess", 1),
("sitepage.adeventwidget", 3),
("sitepage.adeventview", 2),
("sitepage.adeventcreate", 2),
("sitepage.adeventedit", 2),
("sitepage.adeventdelete", 1),
("sitepage.adalbumwidget", 3),
("sitepage.adalbumview", 3),
("sitepage.adalbumcreate", 2),
("sitepage.adalbumeditphoto", 3),
("sitepage.addicussionwidget", 3),
("sitepage.addiscussionview", 2),
("sitepage.addiscussioncreate", 2),
("sitepage.addiscussionreply", 2),
("sitepage.addocumentwidget", 3),
("sitepage.addocumentview", 2),
("sitepage.addocumentcreate", 4),
("sitepage.addocumentedit", 4),
("sitepage.addocumentdelete", 1),
("sitepage.advideowidget", 3),
("sitepage.advideoview", 2),
("sitepage.advideocreate", 2),
("sitepage.advideoedit", 2),
("sitepage.advideodelete", 1),
("sitepage.adpollwidget", 3),
("sitepage.adpollview", 2),
("sitepage.adpollcreate", 2),
("sitepage.adpolldelete", 1),
("sitepage.adreviewwidget", 3),
("sitepage.adreviewcreate", 2),
("sitepage.adreviewedit", 2),
("sitepage.adreviewdelete", 1),
("sitepage.adreviewview", 2),
("sitepage.adofferwidget", 3),
("sitepage.adofferpage", 3),
("sitepage.adformwidget", 2),
("sitepage.adformcreate", 3),
("sitepage.adinvite", 1),
("sitepage.adbadgeview", 2),
("sitepage.adlocationwidget", 3),
("sitepage.adoverviewwidget", 0),
("sitepage.adinfowidget", 3),
("sitepage.adclaimview", 2),
("sitepage.adtagview", 1),
("sitepage.widget.link", 5),
("sitepage.addfavourite.show", "1"),
("sitepage.requried.photo", 0),
("sitepage.categorywithslug", "1");

INSERT IGNORE INTO `engine4_activity_actiontypes` (`type`, `module`, `body`, `enabled`, `displayable`, `attachable`, `commentable`, `shareable`, `is_generated`) VALUES
("sitepage_new", "sitepage", "{item:$subject} created a new page:", 1, 5, 1, 3, 1, 1),
("sitepage_profile_photo_update", "sitepage", "{item:$subject} changed their Page profile photo.", 1, 3, 2, 1, 1, 1),
("comment_sitepage_page", "sitepage", "{item:$subject} commented on the page: {item:$object:$title} {body:$body}", 1, 1, 1 , 1, 1, 0);

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "style" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

  INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "style" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user");

DROP TABLE IF EXISTS `engine4_sitepage_profilemaps`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_profilemaps` (
  `profilemap_id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int(11) NOT NULL,
  `profile_type` longtext COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`profilemap_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1;

INSERT IGNORE INTO `engine4_sitepage_profilemaps` (`profilemap_id`, `category_id`, `profile_type`) VALUES
(1, 1, "4"),
(2, 6, "5"),
(3, 12, "6"),
(4, 17, "7"),
(5, 23, "8"),
(6, 29, "9"),
(7, 34, "10"),
(8, 39, "11"),
(9, 46, "12");


INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "auth_view" as `name`,
    5 as `value`,
    '["everyone", "registered", "owner_network","owner_member_member","owner_member","owner"]' as `params`
  FROM `engine4_authorization_levels` WHERE `type` NOT IN("public");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "auth_spcreate" as `name`,
    5 as `value`,
    '["registered","owner_network","owner_member_member","owner_member","owner", "member", "like_member"]' as `params`
  FROM `engine4_authorization_levels` WHERE `type` NOT IN("public");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "spcreate" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "auth_comment" as `name`,
    5 as `value`,
    '["everyone", "registered", "owner_network","owner_member_member","owner_member","owner"]' as `params`
  FROM `engine4_authorization_levels` WHERE `type` NOT IN("public");


INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "auth_html" as `name`,
    3 as `value`,
    "strong, b, em, i, u, strike, sub, sup, p, div, pre, address, h1, h2, h3, h4, h5, h6, span, ol, li, ul, a, img, embed, br, hr" as `params`
  FROM `engine4_authorization_levels` WHERE `type` NOT IN("public");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "contact_detail" as `name`,
    5 as `value`,
    '["phone", "website", "email"]' as `params`
  FROM `engine4_authorization_levels` WHERE `type` NOT IN("public");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "create" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "delete" as `name`,
    2 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "edit" as `name`,
    2 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "view" as `name`,
    2 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "comment" as `name`,
    2 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "max" as `name`,
    3 as `value`,
    1000 as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "delete" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "edit" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "view" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "comment" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "max" as `name`,
    3 as `value`,
    50 as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "view" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("public");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "claim" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels`;

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "tfriend" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels`;

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "print" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels`;

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "overview" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "map" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");


INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "insight" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "contact" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "foursquare" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "sendupdate" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "approved" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "featured" as `name`,
    0 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "sponsored" as `name`,
    0 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");


INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitepage_page" as `type`,
    "profile" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES
("SITEPAGE_MANAGEADMIN_EMAIL", "sitepage", "[sender], [page_title_with_link], [page_url]"),
("SITEPAGE_TELLAFRIEND_EMAIL", "sitepage", "[host],[sender_email],[sender_name],[page_title],[message],[object_link]"),
("SITEPAGE_CLAIM_APPROVED_EMAIL", "sitepage", "[host],[email],[page_title],[object_link],[page_title_with_link],[comments],[my_claim_pages_link]"),
("SITEPAGE_CLAIM_DECLINED_EMAIL", "sitepage", "[host],[email],[page_title],[object_link],[page_title_with_link],[comments]"),
("SITEPAGE_CLAIM_HOLDING_EMAIL", "sitepage", "[host],[email],[page_title],[object_link],[page_title_with_link],[comments]"),
( "SITEPAGE_CHANGEOWNER_EMAIL", "sitepage", "[host],[email],[page_title],[object_link],[page_title_with_link],[site_contact_us_link]"),
("SITEPAGE_INSIGHTS_EMAIL_NOTIFICATION", "sitepage", "[host],[email],[recipient_title],[days],[message],[template_header],[site_title],[template_footer]"),
( "SITEPAGE_BECOMEOWNER_EMAIL", "sitepage", "[host],[email],[page_title],[object_link],[page_title_with_link], [site_contact_us_link]");

INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES
("sitepage_page_active", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[site_title][page_title],[page_description],[object_link]"),
("sitepage_page_cancelled", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[page_title],[page_title_with_link],[object_link]"),
("sitepage_page_expired", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[page_title],[page_title_with_link],[object_link]"),
("sitepage_page_renew", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[page_title],[page_title_with_link],[object_link]"),
("sitepage_page_overdue", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[page_title],[page_title_with_link],[object_link]"),
("sitepage_page_pending", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[page_title],[page_description],[object_link]"),
("sitepage_page_refunded", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[page_title],[page_description],[object_link]"),
("sitepage_page_approved", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[page_title],[page_description],[object_link]"),
("sitepage_page_disapproved", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[page_title],[page_description],[object_link]"),
("sitepage_page_approval_pending", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[page_title],[page_description],[object_link]"),
("sitepage_page_declined", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[page_title],[page_description]");

DROP TABLE IF EXISTS `engine4_sitepage_writes`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_writes` (
  `write_id` int(11) NOT NULL AUTO_INCREMENT,
  `page_id` int(11) NOT NULL,
  `text` text NOT NULL,
  PRIMARY KEY (`write_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1;


DROP TABLE IF EXISTS `engine4_sitepage_manageadmins`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_manageadmins` (
  `manageadmin_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `page_id` int(11) NOT NULL,
  `featured` tinyint(1) NOT NULL DEFAULT "0",
  PRIMARY KEY (`manageadmin_id`),
  UNIQUE KEY (`user_id`, `page_id`),
  KEY `page_id` (`page_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitepage_pagestatistics`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_pagestatistics` (
  `pagestatistic_id` int(11) NOT NULL AUTO_INCREMENT,
  `page_id` int(11) NOT NULL,
  `viewer_id` int(11) NOT NULL,
  `response_date` datetime NOT NULL,
  `value_view` int(11)NOT NULL DEFAULT "1",
  PRIMARY KEY (`pagestatistic_id`),
  KEY `page_id` (`page_id`),
  KEY `viewer_id` (`viewer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitepage_claims`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_claims` (
  `claim_id` int(11) NOT NULL AUTO_INCREMENT,
  `page_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `nickname` varchar(63) NOT NULL,
  `about` text NOT NULL,
  `email` varchar(63) NOT NULL,
  `contactno` varchar(63) NOT NULL,
  `creation_date` datetime NOT NULL,
  `modified_date` datetime NOT NULL,
  `status` int(11) NOT NULL,
  `comments` text NOT NULL,
  `usercomments` text NOT NULL,
  PRIMARY KEY (`claim_id`),
  KEY `page_id` (`page_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;


DROP TABLE IF EXISTS `engine4_sitepage_listmemberclaims`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_listmemberclaims` (
  `listmemberclaim_id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  PRIMARY KEY (`listmemberclaim_id`),
  KEY `user_id` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitepage_contentpages`;
CREATE TABLE IF NOT EXISTS  `engine4_sitepage_contentpages` (
  `contentpage_id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) unsigned NOT NULL,
  `page_id` int(11) unsigned NOT NULL,
  `name` varchar(128) CHARACTER SET latin1 COLLATE latin1_general_ci DEFAULT NULL,
  `displayname` varchar(128) COLLATE utf8_unicode_ci NOT NULL DEFAULT "",
  `url` varchar(128) COLLATE utf8_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `description` text COLLATE utf8_unicode_ci NOT NULL,
  `keywords` text COLLATE utf8_unicode_ci NOT NULL,
  `custom` tinyint(1) NOT NULL DEFAULT "1",
  `fragment` tinyint(1) NOT NULL DEFAULT "0",
  `layout` varchar(32) COLLATE utf8_unicode_ci NOT NULL DEFAULT "",
  `view_count` int(11) unsigned NOT NULL DEFAULT "1",
  PRIMARY KEY (`contentpage_id`),
  KEY `page_id` (`page_id`),
  KEY `user_id` (`user_id`),
  KEY `name` (`name`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1;


DROP TABLE IF EXISTS `engine4_sitepage_content`;
CREATE TABLE IF NOT EXISTS  `engine4_sitepage_content` (
  `content_id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `contentpage_id` int(11) unsigned NOT NULL,
  `type` varchar(32) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL DEFAULT "widget",
  `name` varchar(64) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `parent_content_id` int(11) unsigned DEFAULT NULL,
  `order` int(11) NOT NULL DEFAULT "1",
  `params` text COLLATE utf8_unicode_ci,
  `attribs` text COLLATE utf8_unicode_ci,
  PRIMARY KEY (`content_id`),
  KEY `contentpage_id` (`contentpage_id`,`order`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1;

DROP TABLE IF EXISTS `engine4_sitepage_packages`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_packages` (
  `package_id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(128) COLLATE utf8_unicode_ci NOT NULL,
  `description` text COLLATE utf8_unicode_ci NOT NULL,
  `level_id` VARCHAR( 255 ) CHARACTER SET utf8 COLLATE utf8_unicode_ci NOT NULL DEFAULT "0",
  `price` decimal(16,2) NOT NULL DEFAULT "0.00",
  `recurrence` int(11) unsigned NOT NULL,
  `recurrence_type` enum("day","week","month","year","forever") COLLATE utf8_unicode_ci NOT NULL,
  `duration` int(11) unsigned NOT NULL,
  `duration_type` enum("day","week","month","year","forever") COLLATE utf8_unicode_ci NOT NULL,
  `sponsored` tinyint(1) unsigned NOT NULL DEFAULT "0",
  `featured` tinyint(1) unsigned NOT NULL DEFAULT "0",
  `tellafriend` tinyint(1) NOT NULL DEFAULT "0",
  `print` tinyint(1) NOT NULL DEFAULT "0",
  `overview` tinyint(1) NOT NULL DEFAULT "0",
  `map` tinyint(1) NOT NULL DEFAULT "0",
  `insights` tinyint(1) NOT NULL DEFAULT "0",
  `contact_details` tinyint(1) NOT NULL DEFAULT "0",
  `foursquare` tinyint(1) NOT NULL DEFAULT "0",
  `sendupdate` tinyint(1) NOT NULL DEFAULT "0",
  `modules` text COLLATE utf8_unicode_ci,
  `approved` tinyint(1) unsigned NOT NULL DEFAULT "1",
  `enabled` tinyint(1) unsigned NOT NULL DEFAULT "1",
  `defaultpackage` tinyint(1) NOT NULL DEFAULT "0",
  `renew` tinyint(1) NOT NULL DEFAULT "0",
  `renew_before` int(11) NOT NULL DEFAULT "0",
  `profile` int(11) NOT NULL DEFAULT "1",
  `profilefields` text COLLATE utf8_unicode_ci,
  `order` int(10) NOT NULL DEFAULT "0",
  `update_list` BOOL NOT NULL DEFAULT "1",
  `ads` BOOL NOT NULL DEFAULT "1",
  `service` TINYINT(1) NOT NULL DEFAULT '1',
  `layout_id` INT NOT NULL,
  PRIMARY KEY (`package_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

INSERT IGNORE INTO `engine4_sitepage_packages` (`title`, `description`, `price`, `recurrence`, `recurrence_type`, `duration`, `duration_type`, `sponsored`, `featured`, `tellafriend`, `print`, `overview`, `map`, `insights`,`contact_details`,  `foursquare`,`sendupdate` , `modules`, `approved`, `enabled`, `defaultpackage`, `service`) VALUES
("Free Page Package", "This is a free page package. One does not need to pay for creating a page of this package.", "0.00", 0, "forever", 0, "forever", 0, 0, 1, 1, 1, 1, 1,1,1,1, "", 1, 1, 1,1);

DROP TABLE IF EXISTS `engine4_sitepage_transactions`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_transactions` (
  `transaction_id` int(10) unsigned NOT NULL auto_increment,
  `user_id` int(10) unsigned NOT NULL default "0",
  `gateway_id` int(10) unsigned NOT NULL,
  `timestamp` datetime NOT NULL,
  `order_id` int(10) unsigned NOT NULL default "0",
  `type` varchar(64) CHARACTER SET latin1 COLLATE latin1_general_ci NULL,
  `state` varchar(64) CHARACTER SET latin1 COLLATE latin1_general_ci NULL,
  `gateway_transaction_id` varchar(128) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `gateway_parent_transaction_id` varchar(128) CHARACTER SET latin1 COLLATE latin1_general_ci NULL,
  `gateway_order_id` varchar(128) CHARACTER SET latin1 COLLATE latin1_general_ci NULL,
  `amount` decimal(16,2) NOT NULL,
  `currency` char(3) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL default "",
  `file_id` INT(11) NULL DEFAULT NULL,
  PRIMARY KEY  (`transaction_id`),
  KEY `user_id` (`user_id`),
  KEY `gateway_id` (`gateway_id`),
  KEY `type` (`type`),
  KEY `state` (`state`),
  KEY `gateway_transaction_id` (`gateway_transaction_id`),
  KEY `gateway_parent_transaction_id` (`gateway_parent_transaction_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1;

DROP TABLE IF EXISTS `engine4_sitepage_services`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_services` (
  `service_id` INT NOT NULL AUTO_INCREMENT ,
  `page_id` INT NOT NULL ,
  `title` VARCHAR(50) NOT NULL ,
  `body` VARCHAR(150) NOT NULL ,
  `photo_id` VARCHAR(300) NOT NULL ,
  `duration` INT NOT NULL ,
  `duration_type` ENUM('hours','minutes','days') NOT NULL,
  PRIMARY KEY (`service_id`)) ENGINE = InnoDB;

DROP TABLE IF EXISTS `engine4_sitepage_timings`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_timings` (
  `timing_id` INT NOT NULL AUTO_INCREMENT ,
  `page_id` INT NOT NULL ,
  `day` ENUM('sunday','monday','tuesday','wednesday','thursday','friday','saturday') NULL DEFAULT NULL,
  `start` TIME NOT NULL ,
  `end` TIME NOT NULL ,
  PRIMARY KEY (`timing_id`)) ENGINE = InnoDB;

DROP TABLE IF EXISTS `engine4_sitepage_buttons`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_buttons` (
  `button_id` INT NOT NULL AUTO_INCREMENT ,
  `page_id` INT NOT NULL ,
  `label` VARCHAR(65) NOT NULL ,
  `url` VARCHAR(2083) NOT NULL ,
  PRIMARY KEY (`button_id`)) ENGINE = InnoDB;

DROP TABLE IF EXISTS `engine4_sitepage_definedlayouts`;
CREATE TABLE IF NOT EXISTS `engine4_sitepage_definedlayouts` (
  `definedlayout_id` INT NOT NULL AUTO_INCREMENT ,
  `page_id` INT NOT NULL ,
  `title` VARCHAR(180) NOT NULL ,
  `photo_id` VARCHAR(250) NOT NULL ,
  `status` TINYINT(1) NOT NULL ,
  `style` TEXT NOT NULL ,
  PRIMARY KEY (`definedlayout_id`)) ENGINE = InnoDB;

INSERT IGNORE INTO `engine4_core_tasks` (`title`, `module`, `plugin`, `timeout`) VALUES
("Sitepage Insight Mail", "sitepage", "Sitepage_Plugin_Task_InsightNotification", "86400"),
("Sitepage Maintenance", "sitepage", "Sitepage_Plugin_Task_Cleanup", "600");

INSERT IGNORE INTO `engine4_core_mailtemplates` ( `type`, `module`, `vars`) VALUES
("sitepage_page_recurrence", "sitepage", "[host],[email],[recipient_title],[recipient_link],[recipient_photo],[page_title],[page_description],[object_link]");

INSERT IGNORE INTO `engine4_core_settings` (`name`, `value`) VALUES
("sitepage.feed.type", "1");

INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES ("SITEPAGE_CLAIMOWNER_EMAIL", "sitepage", "[host],[email],[page_title],[object_link],[page_title_with_link]");

-- set default values for installation

INSERT IGNORE INTO `engine4_core_settings` (`name`, `value`) VALUES ('sitepage.operating.hours.enable', '1'),
('sitepage.layout.enable',1),
('sitepage.category.enable',1),
('sitepage.tips.enable',1),
('sitepage.layout.enable',1);

INSERT IGNORE INTO `engine4_authorization_permissions` (`level_id`, `type`, `name`, `value`) VALUES ('4', 'sitepage_page', 'service', '1');

INSERT INTO `engine4_core_jobtypes` (`title`, `type`, `module`, `plugin`, `form`, `enabled`, `priority`, `multi`) VALUES ('Page Notifications', 'sitepage_page_notifications', 'sitepage', 'Sitepage_Plugin_Job_PageNotifications', NULL, '1', '100', '1');
