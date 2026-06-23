

-- added projects tab in the dashboard tabs for donation type backing


INSERT IGNORE INTO `engine4_core_menuitems` (`id`, `name`, `module`, `label`, `plugin`, `params`, `menu`, `submenu`, `enabled`, `custom`, `order`) VALUES 
(NULL, 'siteevent_dashboard_projects', 'siteevent', 'Projects', 'Siteevent_Plugin_Dashboardmenus', '{\"route\":\"siteevent_dashboard\", \"action\":\"choose-project\"}', 'siteevent_dashboard_content', NULL, '1', '0', '81');