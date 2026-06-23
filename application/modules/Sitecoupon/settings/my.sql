
INSERT IGNORE INTO `engine4_core_modules` (`name`, `title`, `description`, `version`, `enabled`, `type`) VALUES
('sitecoupon', 'Discount Coupons', 'Discount Coupons', '6.5.0', 1, 'extra');

INSERT IGNORE INTO `engine4_core_settings` (`name`, `value`) VALUES
('modules.enabled','a:1:{i:0;s:15:"payment_package";}');
