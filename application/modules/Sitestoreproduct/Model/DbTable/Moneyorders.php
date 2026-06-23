<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Moneyorders.php 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitestoreproduct_Model_DbTable_Moneyorders extends Engine_Db_Table
{
	protected $_name = 'sitestoreproduct_moneyorders';
	protected $_rowClass = 'Sitestoreproduct_Model_Moneyorder';

	public function getMoneyorderDetail($moneyorder_id)
	{
		$select = $this->select()
               ->from($this->info('name'))
               ->where("moneyorder_id =?", $moneyorder_id);

		return $select->query()->fetch();
	}	
}