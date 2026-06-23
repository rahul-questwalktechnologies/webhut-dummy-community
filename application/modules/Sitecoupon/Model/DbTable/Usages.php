<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Usages.php 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitecoupon_Model_DbTable_Usages extends Engine_Db_Table {

  protected $_name = 'sitecoupon_usages';

  /**
   * Get coupon usages count.
   *
   * @param string $code
   * @param int $values
   */
	public function getOneTimeUsages($couponId, $userId = NULL) {
	
    //CHECK FOR COUPONS USED ONE TIME OR NOT.
		$usagesTableName = $this->info('name');
		$select = $this->select()
									->from($usagesTableName, new Zend_Db_Expr('COUNT(*)'))
									->where('coupon_id = ?', $couponId);

    if (!empty($userId)) {
			$select->where('user_id = ?', $userId);
		}
		
		return	(integer) $select->query()->fetchColumn();
	}
	
	/**
   * Get coupon usages count accroding to the user id.
   *
   * @param string $code
   * @param int $values
   */
/*	public function getUsgesCount($userId) {
	
    //GET USAGES COUNT ACCORDING TO THE USER ID.
		$usagesTableName = $this->info('name');
		return (integer) $this->select()
					->from($usagesTableName, array('count( * ) AS count'))
					->where('user_id = ?', $userId)->query()->fetchColumn();
	}*/	
}
?>