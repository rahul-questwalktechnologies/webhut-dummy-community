--
-- Dumping data for table `engine4_core_modules`
--

INSERT IGNORE INTO `engine4_core_modules` (`name`, `title`, `description`, `version`, `enabled`, `type`) VALUES
('document', 'Documents Sharing Plugin - Google Docs Viewer', 'Documents Sharing Plugin - Google Docs Viewer ', '6.5.0p1', 1, 'extra');


-- --------------------------------------------------------

--
-- Dumping data for table `engine4_core_menuitems`
--
INSERT IGNORE INTO `engine4_core_menuitems` (`name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `enabled`, `custom`, `order`) VALUES
('document_main_home', 'document', 'Documents Home', 'Document_Plugin_Menus::canViewDocuments', '{"route":"document_home","icon":"fa fa fa-files"}', 'document_main', '', 1, 0, 1),
('document_main_browse', 'document', 'Browse Documents', 'Document_Plugin_Menus::canViewDocuments', '{"route":"document_browse"}', 'document_main', '', 1, 0, 2),
('document_main_manage', 'document', 'My Documents', '', '{"route":"document_manage"}', 'document_main', '', 1, 0, 3),
('document_main_create', 'document', 'Upload New Document', 'Document_Plugin_Menus::canCreateDocuments', '{"route":"document_create"}', 'document_main', '', 1, 0, 5),
('mobi_home_document', 'document', 'Document', '', '{"route":"document_home"}', 'mobi_home', '', 1, 0, 998),
('mobi_browse_document', 'document', 'Document', '', '{"route":"document_home"}', 'mobi_browse', '', 1, 0, 999),
('document_gutter_list', 'document', 'Owner’s Documents', 'Document_Plugin_Menus', '', 'document_gutter', '', 1, 0, 0),
('document_gutter_publish', 'document', 'Publish Document', 'Document_Plugin_Menus', '', 'document_gutter', '', 1, 0, 1),
('document_gutter_edit', 'document', 'Edit Document', 'Document_Plugin_Menus', '', 'document_gutter', '', 1, 0, 2),
('document_gutter_share', 'document', 'Share Document', 'Document_Plugin_Menus', '', 'document_gutter', '', 1, 0, 3),
('document_gutter_download', 'document', 'Download Document', 'Document_Plugin_Menus', '', 'document_gutter', '', 1, 0, 4),
('document_gutter_email', 'document', 'Email Document', 'Document_Plugin_Menus', '', 'document_gutter', '', 1, 0, 5),
('document_gutter_report', 'document', 'Report Document', 'Document_Plugin_Menus', '', 'document_gutter', '', 1, 0, 7),
('document_gutter_delete', 'document', 'Delete Document', 'Document_Plugin_Menus', '', 'document_gutter', '', 1, 0, 8);

-- --------------------------------------------------------

--
-- Dumping data for table `engine4_activity_actiontypes`
--

INSERT IGNORE INTO `engine4_activity_actiontypes` (`type`, `module`, `body`, `enabled`, `displayable`, `attachable`, `commentable`, `shareable`, `is_generated`) VALUES 
('document_new', 'document', '{item:$subject} created a new document:', 1, 5, 1, 3, 1, 1), 
('comment_document', 'document', '{item:$subject} commented on {item:$owner}''s {item:$object:document}: {body:$body}', 1, 1, 1, 1, 1, 0);


-- --------------------------------------------------------

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "document" as `type`,
    "profile_doc_show" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

-- --------------------------------------------------------

INSERT IGNORE INTO `engine4_core_menus` (`name`, `type`, `title`) VALUES
('document_main', 'standard', 'Documents - Document Main Navigation Menu'),
('document_gutter', 'standard', 'Documents - Document View Page Options Menu');

UPDATE `engine4_authorization_permissions`
SET params = replace(params, 'everyone', 'registered')
WHERE type = 'document' AND name = 'auth_comment';

UPDATE `engine4_authorization_allow`
SET `role` = replace(`role`, 'everyone', 'registered')
WHERE resource_type = 'document' AND action = 'comment';

UPDATE `engine4_authorization_permissions`
SET params = replace(params, '["', '["registered","')
WHERE type = 'document' AND name = 'auth_view';

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "document" as `type`,
    "sponsored" as `name`,
    0 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "document" as `type`,
    "profile_doc" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "document" as `type`,
    "profile_doc_show" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "document" as `type`,
    "view_download" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_authorization_permissions`
  SELECT
    level_id as `level_id`,
    "document" as `type`,
    "view_email" as `name`,
    1 as `value`,
    NULL as `params`
  FROM `engine4_authorization_levels` WHERE `type` IN("moderator", "admin", "user");

INSERT IGNORE INTO `engine4_seaocore_searchformsetting` (`module`, `name`, `display`, `order`, `label`) VALUES
("document", "search", 1, 1, "Search Documents"),
("document", "orderby", 1, 2, "Browse By"),
("document", "draft", 1, 3, "Show (For ‘My Documents’ page)"),
("document", "show", 1, 4, "Show (For ‘Documents Home’ and ‘Browse Documents’ pages)"),
("document", "content_type", 1, 5, "Content Type"),
("document", "category_id", 1, 6, "Category");

INSERT IGNORE INTO `engine4_core_settings` (`name`, `value`) VALUES ('document.hide.old.fields', '1');
