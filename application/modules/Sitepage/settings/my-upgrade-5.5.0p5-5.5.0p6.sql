ALTER TABLE `engine4_sitepage_transactions` ADD `file_id` INT(11) NULL DEFAULT NULL;

ALTER TABLE `engine4_sitepage_pages` CHANGE `expiration_date` `expiration_date` DATETIME NULL DEFAULT '2250-01-01 00:00:00';

INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES 
('sitepage_payment_package_pending', 'sitepage', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[package_title],[package_description],[object_link]'),
('sitepage_payment_subscription_active', 'sitepage', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[package_title],[package_description],[object_link]'),
('sitepage_payment_subscription_cancelled', 'sitepage', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[package_title],[package_description],[object_link]');