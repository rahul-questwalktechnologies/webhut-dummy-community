INSERT IGNORE INTO `engine4_core_modules` (`name`, `title`, `description`, `version`, `enabled`, `type`) VALUES
('siteverify', 'Members Verification Plugin', 'Members Verification Plugin', '6.5.0', 1, 'extra');

 
 -- --------------------------------------------------------
 
 --
 -- Table structure for table `engine4_siteverify_verify`
 --
 
 DROP TABLE IF EXISTS `engine4_siteverify_verifies`;
 CREATE TABLE IF NOT EXISTS `engine4_siteverify_verifies` (
   `verify_id` int(11) unsigned NOT NULL AUTO_INCREMENT,
   `resource_type` varchar(32) NOT NULL,
   `resource_id` int(11) unsigned NOT NULL,
   `poster_type` varchar(32) NOT NULL,
   `poster_id` int(11) unsigned NOT NULL,
   `comments` text  NOT NULL,
   `status` tinyint(1) NOT NULL DEFAULT '1',
   `admin_approve` tinyint(1) NOT NULL DEFAULT '1',
   `creation_date` datetime NOT NULL,
   PRIMARY KEY (`verify_id`),
   KEY `resource_type` (`resource_type`,`resource_id`),
   KEY `poster_type` (`poster_type`,`poster_id`)
 ) ENGINE=InnoDB  DEFAULT CHARSET=utf8 AUTO_INCREMENT = 1 ;
 
 -- ------------------------------------------------------
 --
 -- Dumping data for table `engine4_core_menuitems`
 --
 
 INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `order`) VALUES
 ('core_admin_main_plugins_siteverify', 'siteverify', 'Members Verification Plugin', '', '{"route":"admin_default","module":"siteverify","controller":"settings"}', 'core_admin_main_plugins', '', 999),
 ('siteverify_admin_main_settings', 'siteverify', 'Global Settings', '', '{"route":"admin_default","module":"siteverify","controller":"settings"}', 'siteverify_admin_main', '', 1),
 ('siteverify_admin_main_level', 'siteverify', 'Member Level Settings', '', '{"route":"admin_default","module":"siteverify","controller":"level"}', 'siteverify_admin_main', '', 2),
 ('siteverify_admin_main_manage', 'siteverify', 'Manage Verifications', '', '{"route":"admin_default","module":"siteverify","controller":"manage"}', 'siteverify_admin_main', '', 3),
 ('siteverify_admin_main_approve', 'siteverify', 'Approve Verifications', '', '{"route":"admin_default","module":"siteverify","controller":"approve"}', 'siteverify_admin_main', '', 4),
 ('siteverify_admin_main_faq', 'siteverify', 'FAQ', '', '{"route":"admin_default","module":"siteverify","controller":"settings","action":"faq"}', 'siteverify_admin_main', '', 5);
 
 -- ------------------------------------------------------
 
 --
 -- Dumping data for table `engine4_activity_notificationtypes`
 --
 
 INSERT IGNORE INTO `engine4_activity_notificationtypes` (`type`, `module`, `body`, `is_request`, `handler`) VALUES ('siteverify_new', 'siteverify', 'You have been verified by {item:$subject}.', 0, '');
 
 INSERT IGNORE INTO `engine4_activity_notificationtypes` (`type`, `module`, `body`, `is_request`, `handler`) VALUES ('siteverify_admin_approve', 'siteverify', 'Site administrator has approved your verification to {item:$subject}.', 0, '');
 
 INSERT IGNORE INTO `engine4_activity_notificationtypes` (`type`, `module`, `body`, `is_request`, `handler`) VALUES ('siteverify_user_request', 'siteverify', '{item:$subject} has requested you to approve verification request.', 0, '');
 
 -- --------------------------------------------------------

 --
 -- Dumping data for table `engine4_activity_actiontypes`
 --
 
 
 INSERT IGNORE INTO `engine4_activity_actiontypes` (`type`, `module`, `body`, `enabled`, `displayable`, `attachable`, `commentable`, `shareable`, `is_generated`) VALUES
 ('siteverify_new', 'siteverify', '{item:$object} was verified by {item:$subject}.', 1, 5, 1, 1, 1, 1);
 
 -- --------------------------------------------------------
 
 --
 -- Dumping data for table `engine4_core_mailtemplates`
 --
 
 
 INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES
 ('notify_siteverify_new', 'siteverify', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[sender_title],[sender_link],[sender_photo],[object_title],[object_link],[object_photo],[object_description]');
 
 INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES
 ('notify_siteverify_admin_approve', 'siteverify', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[sender_title],[sender_link],[sender_photo],[object_title],[object_link],[object_photo],[object_description]');
 
 
 INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES
 ('notify_siteverify_user_request', 'siteverify', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[sender_title],[sender_link],[sender_photo],[object_title],[object_link],[object_photo],[object_description]');
 
 -- --------------------------------------------------------
 
 --
 -- Dumping data for table `engine4_authorization_permissions`
 --
 
 INSERT IGNORE INTO `engine4_authorization_permissions`
 SELECT
 	level_id as `level_id`,
 	'siteverify' as `type`,
 	'allow_verify' as `name`,
 	1 as `value`,
 	NULL as `params`
 FROM `engine4_authorization_levels` WHERE `type` NOT IN('public');
 
 INSERT IGNORE INTO `engine4_authorization_permissions`
 SELECT
 	level_id as `level_id`,
 	'siteverify' as `type`,
 	'auth_verify' as `name`,
 	5 as `value`,
 	'["1","2","3","4"]' as `params`
 FROM `engine4_authorization_levels` WHERE `type` NOT IN('public');
 
 INSERT IGNORE INTO `engine4_authorization_permissions`
   SELECT
     level_id as `level_id`,
     'siteverify' as `type`,
     'admin_approve' as `name`,
     0 as `value`,
     NULL as `params`
   FROM `engine4_authorization_levels` WHERE `type` NOT IN('public');
 
 INSERT IGNORE INTO `engine4_authorization_permissions`
   SELECT
     level_id as `level_id`,
     'siteverify' as `type`,
     'verify_limit' as `name`,
     5 as `value`,
     5 as `params`
   FROM `engine4_authorization_levels` WHERE `type` NOT IN('public');
   
 INSERT IGNORE INTO `engine4_authorization_permissions`
   SELECT
     level_id as `level_id`,
     'siteverify' as `type`,
     'allow_unverify' as `name`,
     1 as `value`,
     NULL as `params`
   FROM `engine4_authorization_levels` WHERE `type` NOT IN('public');
