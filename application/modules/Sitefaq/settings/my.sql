/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitefaq
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: my.sql 6590 2012-18-05 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

 
INSERT IGNORE INTO `engine4_core_modules` (`name`, `title`, `description`, `version`, `enabled`, `type`) VALUES  ('sitefaq', 'FAQs', 'FAQs', '6.5.0', 1, 'extra');

INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `enabled`, `custom`, `order`) VALUES
('sitefaq_main_home', 'sitefaq', 'FAQs Home', 'Sitefaq_Plugin_Menus::canViewSitefaqs', '{"route":"sitefaq_general","action":"home"}', 'sitefaq_main', '', 1, 0, 1),
('sitefaq_main_browse', 'sitefaq', 'Browse FAQs', 'Sitefaq_Plugin_Menus::canViewSitefaqs', '{"route":"sitefaq_general","action":"browse"}', 'sitefaq_main', '', 1, 0, 2),
('sitefaq_main_manage', 'sitefaq', 'My FAQs', 'Sitefaq_Plugin_Menus::canCreateSitefaqs', '{"route":"sitefaq_general","action":"manage"}', 'sitefaq_main', '', 1, 0, 3),
('sitefaq_main_create', 'sitefaq', 'Create New FAQ', 'Sitefaq_Plugin_Menus::canCreateSitefaqs', '{"route":"sitefaq_general","action":"create"}', 'sitefaq_main', '', 1, 0, 4),
('sitefaq_main_question', 'sitefaq', 'Ask Question', 'Sitefaq_Plugin_Menus::canAskQuestions', '{"class":"smoothbox", "route":"sitefaq_general","action":"question"}', 'sitefaq_main', '', 1, 0, 5);

INSERT IGNORE INTO `engine4_activity_actiontypes` (`type`, `module`, `body`, `enabled`, `displayable`, `attachable`, `commentable`, `shareable`, `is_generated`) VALUES
('sitefaq_new', 'sitefaq', '{item:$subject} created a new FAQ:', 0, 5, 1, 3, 1, 1),
('comment_sitefaq_faq', 'sitefaq', '{item:$subject} commented on {item:$owner}''s {item:$object:FAQ}: {body:$body}', 0, 1, 1, 1, 1, 1);
--
-- Change the Commentable & Shareable values
--
UPDATE engine4_activity_actiontypes SET commentable=3,shareable=3 WHERE type = 'comment_sitefaq_faq' and module='sitefaq';

-- Mail templates

INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES
  ('SITEFAQ_QUESTION_NOTIFICATION_EMAIL', 'sitefaq', '[host],[email],[site_title],[question]'),
('SITEFAQ_QUESTION_ANSWER_EMAIL', 'sitefaq', '[host],[email],[site_title],[question],[answer]');

-- Plugin Admin panel menus

INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `enabled`, `custom`, `order`) VALUES
("sitefaq_admin_main_level", "sitefaq", "Member Level Settings", "", '{"route":"admin_default","module":"sitefaq","controller":"settings", "action":"level"}', "sitefaq_admin_main", "", 1, 0, 2),
("sitefaq_admin_main_categories", "sitefaq", "Categories", "", '{"route":"admin_default","module":"sitefaq","controller":"settings", "action":"categories"}', "sitefaq_admin_main", "", 1, 0, 3),
("sitefaq_admin_main_fields", "sitefaq", "Custom Fields", "", '{"route":"admin_default","module":"sitefaq","controller":"fields"}', "sitefaq_admin_main", "", 1, 0, 4),
("sitefaq_admin_main_form_search", "sitefaq", "Search Form Settings", "", '{"route":"admin_default","module":"sitefaq","controller":"settings","action":"form-search"}', "sitefaq_admin_main", "", 1, 0, 5),
("sitefaq_admin_main_import", "sitefaq", "Import", "", '{"route":"admin_default","module":"sitefaq","controller":"import"}', "sitefaq_admin_main", "", 1, 0, 6),
("sitefaq_admin_main_helpful", "sitefaq", "Helpful Settings", "", '{"route":"admin_default","module":"sitefaq","controller":"settings","action":"helpful-report"}', "sitefaq_admin_main", "", 1, 0, 7),
("sitefaq_admin_main_sitefaq", "sitefaq", "Manage FAQs", "", '{"route":"admin_default","module":"sitefaq","controller":"site-faq", "action":"manage"}', "sitefaq_admin_main", "", 1, 0, 8),
("sitefaq_admin_main_question", "sitefaq", "User Questions", "", '{"route":"admin_default","module":"sitefaq","controller":"question", "action":"manage"}', "sitefaq_admin_main", "", 1, 0, 9),
("sitefaq_core_main", "sitefaq", "FAQs", 'Sitefaq_Plugin_Menus::canViewSitefaqs', '{"route":"sitefaq_general","action":"home","icon":"fa fa-question-circle-o"}', "core_footer", "", 1, 0, 3);

--
-- Table structure for table `engine4_sitefaq_searchformsetting`
--

DROP TABLE IF EXISTS `engine4_sitefaq_searchformsetting`;
CREATE TABLE IF NOT EXISTS `engine4_sitefaq_searchformsetting` (
  `searchformsetting_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(64) NOT NULL,
  `display` tinyint(1) NOT NULL DEFAULT '1',
  `order` int(11) NOT NULL DEFAULT '0',
  `label` varchar(100) NOT NULL,
  PRIMARY KEY (`searchformsetting_id`),
  UNIQUE KEY `Name` (`name`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1;


INSERT IGNORE INTO `engine4_sitefaq_searchformsetting` (`name`, `display`, `order`, `label`) VALUES
("search", 1, 1, "Search FAQs"),
("orderby", 1, 2, "Browse By"),
("category_id", 1, 3, "Category");

-- Related plugin tables & Authorization queries

DROP TABLE IF EXISTS `engine4_sitefaq_faqs`;
CREATE TABLE IF NOT EXISTS `engine4_sitefaq_faqs` (
  `faq_id` int(11) NOT NULL AUTO_INCREMENT,
  `owner_id` int(11) NOT NULL,
	`title` text NOT NULL,
	`body` text NOT NULL,
  `category_id` varchar(255) NOT NULL,
  `subcategory_id` varchar(255) NOT NULL,
  `subsubcategory_id` varchar(255) NOT NULL,
  `creation_date` datetime NOT NULL,
  `modified_date` datetime NOT NULL,
  `member_levels` varchar(255) NOT NULL,
  `profile_types` varchar(255) NOT NULL,
  `networks` varchar(255) NOT NULL,
  `weight` INT( 4 ) NOT NULL DEFAULT "0",
  `draft` TINYINT( 1 ) NOT NULL DEFAULT "0",
  `search` TINYINT( 1 ) NOT NULL DEFAULT "1",
  `approved` tinyint(1) NOT NULL DEFAULT "0",
  `featured` tinyint(1) NOT NULL DEFAULT "0",
  `comment_count` int(11) NOT NULL DEFAULT "0",
  `like_count` int(11) NOT NULL DEFAULT "0",
  `view_count` int(11) NOT NULL,
  `rating` float NOT NULL DEFAULT "0",
  `helpful` float NOT NULL DEFAULT "-1",
  PRIMARY KEY (`faq_id`),
  KEY `owner_id` (`owner_id`)
) ENGINE = InnoDB CHARSET=utf8 COLLATE utf8_unicode_ci AUTO_INCREMENT=1 ;


DROP TABLE IF EXISTS `engine4_sitefaq_categories`;
CREATE TABLE IF NOT EXISTS `engine4_sitefaq_categories` (
	`category_id` int(11) NOT NULL AUTO_INCREMENT,
	`category_name` varchar(128) NOT NULL,
	`cat_dependency` int(5) NOT NULL DEFAULT "0",
	`subcat_dependency` int(5) NOT NULL DEFAULT "0",
	`file_id` int(11) NOT NULL DEFAULT "0",
	`cat_order` int(5) NOT NULL DEFAULT "0",
	PRIMARY KEY (`category_id`)
) ENGINE = InnoDB CHARSET=utf8 COLLATE utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitefaq_questions`;
CREATE TABLE IF NOT EXISTS `engine4_sitefaq_questions` (
  `question_id` int(11) unsigned NOT NULL auto_increment,
	`title` text NOT NULL,
  `user_id` int(11) unsigned default "0",
  `admin_id` int(11) unsigned default "0",
  `anonymous_email` varchar(128) default NULL,
  `anonymous_name` varchar(128) default NULL,
  `creation_date` datetime NOT NULL,
  `modified_date` datetime NOT NULL,
  PRIMARY KEY  (`question_id`)
) ENGINE = InnoDB CHARSET=utf8 COLLATE utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitefaq_ratings`; 
CREATE TABLE IF NOT EXISTS `engine4_sitefaq_ratings` ( 
`faq_id` int(11) unsigned NOT NULL, 
`user_id` int(11) unsigned NOT NULL, 
`rating` tinyint(1) unsigned default NULL, 
PRIMARY KEY (`faq_id`,`user_id`), 
KEY `INDEX` (`faq_id`) 
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci ;

DROP TABLE IF EXISTS `engine4_sitefaq_helps`; 
CREATE TABLE IF NOT EXISTS `engine4_sitefaq_helps` (
  `faq_id` int(11) unsigned NOT NULL,
  `owner_id` int(11) unsigned NOT NULL,
  `helpful` tinyint(1) unsigned DEFAULT NULL,
  `option_id` int(1) DEFAULT "0",
  `modified_date` datetime NOT NULL,
  PRIMARY KEY (`faq_id`,`owner_id`),
  KEY `INDEX` (`faq_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

DROP TABLE IF EXISTS `engine4_sitefaq_options`; 
CREATE TABLE IF NOT EXISTS `engine4_sitefaq_options` (
  `option_id` int(1) unsigned NOT NULL AUTO_INCREMENT,
  `reason` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `enable` tinyint(1) unsigned DEFAULT "1",
  PRIMARY KEY (`option_id`),
  KEY `INDEX` (`option_id`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitefaq_faq_fields_maps`;
CREATE TABLE IF NOT EXISTS `engine4_sitefaq_faq_fields_maps` (
  `field_id` int(11) NOT NULL,
  `option_id` int(11) NOT NULL,
  `child_id` int(11) NOT NULL,
  `order` smallint(6) NOT NULL,
  PRIMARY KEY (`field_id`,`option_id`,`child_id`)
) ENGINE = InnoDB CHARSET=utf8 COLLATE utf8_unicode_ci;

DROP TABLE IF EXISTS `engine4_sitefaq_faq_fields_meta`;
CREATE TABLE IF NOT EXISTS `engine4_sitefaq_faq_fields_meta` (
  `field_id` int(11) NOT NULL AUTO_INCREMENT,
  `type` varchar(24) CHARACTER SET latin1 COLLATE latin1_general_ci NOT NULL,
  `label` varchar(64) COLLATE utf8_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8_unicode_ci NOT NULL DEFAULT "",
  `alias` varchar(32) COLLATE utf8_unicode_ci NOT NULL DEFAULT "",
  `required` tinyint(1) NOT NULL DEFAULT "0",
  `display` tinyint(1) unsigned NOT NULL,
  `search` tinyint(1) unsigned NOT NULL DEFAULT "0",
  `order` smallint(3) unsigned NOT NULL DEFAULT "999",
  `config` text COLLATE utf8_unicode_ci NOT NULL,
  `validators` text COLLATE utf8_unicode_ci,
  `filters` text COLLATE utf8_unicode_ci,
  `style` text COLLATE utf8_unicode_ci,
  `error` text COLLATE utf8_unicode_ci,
  PRIMARY KEY (`field_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitefaq_faq_fields_options`;
CREATE TABLE IF NOT EXISTS `engine4_sitefaq_faq_fields_options` (
  `option_id` int(11) NOT NULL AUTO_INCREMENT,
  `field_id` int(11) NOT NULL,
  `label` varchar(255) COLLATE utf8_unicode_ci NOT NULL,
  `order` smallint(6) NOT NULL DEFAULT "999",
  PRIMARY KEY (`option_id`),
  KEY `field_id` (`field_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci AUTO_INCREMENT=1 ;

DROP TABLE IF EXISTS `engine4_sitefaq_faq_fields_search`;
CREATE TABLE IF NOT EXISTS `engine4_sitefaq_faq_fields_search` (
  `item_id` int(11) NOT NULL,
  PRIMARY KEY (`item_id`)
) ENGINE = InnoDB CHARSET=utf8 COLLATE utf8_unicode_ci;

DROP TABLE IF EXISTS `engine4_sitefaq_faq_fields_values`;
CREATE TABLE IF NOT EXISTS `engine4_sitefaq_faq_fields_values` (
  `item_id` int(11) NOT NULL,
  `field_id` int(11) NOT NULL,
  `index` smallint(3) NOT NULL DEFAULT "0",
  `value` text COLLATE utf8_unicode_ci NOT NULL,
  PRIMARY KEY (`item_id`,`field_id`,`index`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

INSERT IGNORE INTO `engine4_sitefaq_options` (`reason`, `enable`) VALUES
("It doesn\'t answer my question","1"),
("It contains info that\'s incorrect","1"),
("It\'s too much to read","1"),
("It\'s confusing","1"),
("I don\'t like the answer","1"),
("Other","1");

INSERT IGNORE INTO `engine4_sitefaq_categories` (`category_id`, `category_name`, `cat_order`, `cat_dependency`, `subcat_dependency`) VALUES
(1, "My Community Basics", 1, 0, 0),
(2, "Learn About My Community", 2, 1, 0),
(3, "Manage Your Account", 3, 1, 0),
(4, "Explore Popular Features", 4, 1, 0),
(5, "Use Mobile", 5, 1, 0),
(6, "Something is Not Working", 6, 0, 0),
(7, "Get Help Logging In", 7, 6, 0),
(8, "Get Help with Account Settings", 8, 6, 0),
(9, "Report a Broken Feature", 9, 6, 0),
(10, "Report Abuse or Policy Violation", 10, 0, 0),
(11, "Learn How to Address Abuse", 11, 10, 0),
(12, "Report a Violation", 12, 10, 0),
(13, "Surface Safety and Privacy Concerns", 13, 10, 0),
(14, "Ads and Business Solutions", 14, 0, 0),
(15, "Ads and Sponsored Stories", 15, 14, 0),
(16, "Build Your Brand with Pages", 16, 14, 0),
(17, "Login with other services", 17, 0, 0),
(18, "Login with your Twitter Account", 18, 17, 0),
(19, "Login with your Facebook Account", 19, 17, 0),
(20, "Communication and Notification", 20, 0, 0),
(21, "Trouble Receiving Email Notifications", 21, 20, 0),
(22, "Stay connected with online friends", 22, 20, 0);

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "create" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "create" as `name`,
    0 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "edit" as `name`,
    2 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "edit" as `name`,
    0 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "delete" as `name`,
    2 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "delete" as `name`,
    0 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "approved" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "approved" as `name`,
    0 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "question" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user", "public");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "view" as `name`,
    2 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "view" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user", "public");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "rating" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "helpful" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user", "public");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "comment" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "share" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "profiletypes" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "profiletypes" as `name`,
    0 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "memberlevels" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "memberlevels" as `name`,
    0 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "sitefaq_faq" as `type`,
    "networks" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");


INSERT IGNORE INTO `engine4_core_menus` (`name`, `type`, `title`) VALUES
("sitefaq_main", "standard", "FAQs Main Navigation Menu"),
("sitefaq_gutter", "standard", "FAQ View Page Options Menu");


INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `enabled`, `custom`, `order`) VALUES
("mobi_home_sitefaq", "sitefaq", "FAQs", "", '{"route":"sitefaq_general","action":"home"}', "mobi_home", "", 1, 0, 998),
("mobi_browse_sitefaq", "sitefaq", "FAQs", "", '{"route":"sitefaq_general","action":"browse"}', "mobi_browse", "", 1, 0, 999),
("core_admin_main_plugins_sitefaq", "sitefaq", "SEAO - FAQs", "", '{"route":"admin_default","module":"sitefaq","controller":"settings"}', "core_admin_main_plugins", "", 1, 0, 999),
("sitefaq_admin_main_settings", "sitefaq", "Global Settings", "", '{"route":"admin_default","module":"sitefaq","controller":"settings"}', "sitefaq_admin_main", "", 1, 0, 1),
("sitefaq_admin_main_faq", "sitefaq", "FAQ", "", '{"route":"admin_default","module":"sitefaq","controller":"settings","action":"faq"}', "sitefaq_admin_main", "", 1, 0, 10),
("sitefaq_admin_submain_helpfulreport_tab", "sitefaq", "Not Helpful Reports", "", '{"route":"admin_default","module":"sitefaq","controller":"settings", "action": "helpful-report"}', "sitefaq_admin_submain", "", 1, 0, 1),
("sitefaq_admin_submain_option_tab", "sitefaq", "Reasons", "", '{"route":"admin_default","module":"sitefaq","controller":"settings", "action": "option"}', "sitefaq_admin_submain", "", 1, 0, 2),
("sitefaq_gutter_add", "sitefaq", "Add New FAQ", "Sitefaq_Plugin_Menus", "", "sitefaq_gutter", "", 1, 0, 1),
("sitefaq_gutter_edit", "sitefaq", "Edit FAQ", "Sitefaq_Plugin_Menus", "", "sitefaq_gutter", "", 1, 0, 2),
("sitefaq_gutter_publish", "sitefaq", "Publish FAQ", "Sitefaq_Plugin_Menus", "", "sitefaq_gutter", "", 1, 0, 3),
("sitefaq_gutter_delete", "sitefaq", "Delete FAQ", "Sitefaq_Plugin_Menus", "", "sitefaq_gutter", "", 1, 0, 4),
("sitefaq_gutter_share", "sitefaq", "Share FAQ", "Sitefaq_Plugin_Menus", "", "sitefaq_gutter", "", 1, 0, 5),
("sitefaq_gutter_print", "sitefaq", "Print FAQ", "Sitefaq_Plugin_Menus", "", "sitefaq_gutter", "", 1, 0, 6);


INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `order`) VALUES
('core_main_sitefaq', 'sitefaq', 'FAQs', '', '{"route":"sitefaq_general","action":"home"}', 'core_main', '', 9999);