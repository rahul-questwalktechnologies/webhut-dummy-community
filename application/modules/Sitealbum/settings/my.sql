--
-- Dumping data for table `engine4_core_modules`
--




INSERT IGNORE INTO `engine4_core_modules` (`name`, `title`, `description`, `version`, `enabled`, `type`) VALUES  ('sitealbum', 'Advanced Photo Albums', 'Advanced Photo Albums Plugin', '6.5.0', 1, 'extra') ;




--
-- Change the Commentable & Shareable values
--

UPDATE engine4_activity_actiontypes SET commentable=3,shareable=3 WHERE (type='comment_album' or type = 'comment_album_photo') and module='sitealbum';

ALTER TABLE `engine4_album_fields_options` ADD `type` TINYINT NOT NULL DEFAULT '0' AFTER `order`;
