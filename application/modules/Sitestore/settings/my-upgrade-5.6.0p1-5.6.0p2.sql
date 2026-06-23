ALTER TABLE `engine4_sitestore_transactions` ADD `file_id` INT(11) NULL DEFAULT NULL;

ALTER TABLE `engine4_sitestoreproduct_orders` ADD `file_id` INT(11) NULL DEFAULT NULL; 

INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES 
('sitestore_payment_package_pending', 'sitestore', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[package_title],[package_description],[object_link]'),
('sitestore_payment_subscription_active', 'sitestore', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[package_title],[package_description],[object_link]'),
('sitestore_payment_subscription_cancelled', 'sitestore', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[package_title],[package_description],[object_link]');