INSERT IGNORE INTO `engine4_core_modules` (`name`, `title`, `description`, `version`, `enabled`, `type`) VALUES  ('sitegifplayer', 'GIF Player Plugin', 'GIF Player Plugin', '6.5.0', 1, 'extra') ;

-- --------------------------------------------------------

INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `enabled`, `custom`, `order`) VALUES
("sitegifplayer_admin_main_settings","sitegifplayer","Global Settings","", '{"route":"admin_default","module":"sitegifplayer","controller":"settings","action":"index"}', "sitegifplayer_admin_main","", "1", "0", "1"),
("sitegifplayer_admin_main_mange_photos","sitegifplayer","Manage GIF Images Collection","", '{"route":"admin_default","module":"sitegifplayer","controller":"gifphoto","action":"index"}', "sitegifplayer_admin_main","", "1", "0", "2"),
("sitegifplayer_admin_main_integration","sitegifplayer","GIPHY Integration","", '{"route":"admin_default","module":"sitegifplayer","controller":"settings","action":"integration"}', "sitegifplayer_admin_main","", "1", "0", "3"),
("sitegifplayer_admin_main_level","sitegifplayer","Member Level Settings","", '{"route":"admin_default","module":"sitegifplayer","controller":"level","action":"index"}', "sitegifplayer_admin_main","", "1", "0", "4"),
("sitegifplayer_admin_main_faq", "sitegifplayer","FAQ","",'{"route":"admin_default","module":"sitegifplayer","controller":"settings","action":"faq"}',"sitegifplayer_admin_main","", "1", "0", "5"),
("core_admin_main_plugins_sitegifplayer", "sitegifplayer", "GIF Player Plugin", "", '{"route":"admin_default","module":"sitegifplayer","controller":"settings"}', "core_admin_main_plugins","", "1", "0", "999");

-- --------------------------------------------------------

--
-- Table structure for table `engine4_sitegifplayer_photos`
--

DROP TABLE IF EXISTS `engine4_sitegifplayer_photos`;
CREATE TABLE `engine4_sitegifplayer_photos` (
  `photo_id` int(11) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(128) NOT NULL,
  `file_id` int(11) unsigned NOT NULL default '0',
  `enabled` TINYINT( 1 ) NOT NULL DEFAULT  '0',
  `used_count` INT( 11 ) NOT NULL DEFAULT  '0',
  `code` VARCHAR( 128 ) NULL DEFAULT NULL,
  `order` int(11) unsigned NOT NULL default '9999',
  `creation_date` datetime NOT NULL,
  `modified_date` datetime NOT NULL,
  PRIMARY KEY (`photo_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Dumping data for table `engine4_core_jobtypes`
--

INSERT IGNORE INTO `engine4_core_jobtypes` (`title`, `type`, `module`, `plugin`, `enabled`, `multi`, `priority`) VALUES
('GIPHY Import', 'giphy_import', 'sitegifplayer', 'Sitegifplayer_Plugin_Job_Import', 1, 2, 75);

-- --------------------------------------------------------

--
-- Dumping data for table `engine4_authorization_permissions`
--

-- ALL
-- allow_gif_feed, allow_gifcomment
INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    'sitegifplayer' as `type`,
    'allow_gif_feed' as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` NOT IN('public');

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    'sitegifplayer' as `type`,
    'allow_gifcomment' as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` NOT IN('public');

