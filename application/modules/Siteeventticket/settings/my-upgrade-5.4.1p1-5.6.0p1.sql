ALTER TABLE `engine4_siteeventpaid_transactions` ADD `file_id` INT(11) NULL DEFAULT NULL;

ALTER TABLE `engine4_siteeventticket_orders` ADD `file_id` INT(11) NOT NULL DEFAULT '0';

INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES 
('siteeventpaid_payment_package_pending', 'payment', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[package_title],[package_description],[object_link]'),
('siteeventpaid_payment_subscription_active', 'payment', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[package_title],[package_description],[object_link]'),
('siteeventpaid_payment_subscription_cancelled', 'payment', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[package_title],[package_description],[object_link]');

