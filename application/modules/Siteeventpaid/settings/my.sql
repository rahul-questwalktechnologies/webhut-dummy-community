/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventpaid
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: my.sql 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

 ALTER TABLE `engine4_siteeventpaid_transactions` ADD `file_id` INT(11) NULL DEFAULT NULL;

 INSERT IGNORE INTO `engine4_core_mailtemplates` (`type`, `module`, `vars`) VALUES 
 ('siteeventpaid_payment_package_pending', 'siteeventpaid', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[package_title],[package_description],[object_link]'),
 ('siteeventpaid_payment_subscription_active', 'siteeventpaid', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[package_title],[package_description],[object_link]'),
 ('siteeventpaid_payment_subscription_cancelled', 'siteeventpaid', '[host],[email],[recipient_title],[recipient_link],[recipient_photo],[package_title],[package_description],[object_link]');

