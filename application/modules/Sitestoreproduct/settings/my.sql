/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: my.sql 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

ALTER TABLE `engine4_sitestoreproduct_orders` ADD `file_id` INT(11) NULL DEFAULT NULL;

ALTER TABLE `engine4_sitestoreproduct_review_fields_options` ADD `type` TINYINT NOT NULL DEFAULT '0' AFTER `order`;