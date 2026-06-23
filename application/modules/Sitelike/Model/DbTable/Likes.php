<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitelike
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Mysettings.php 6590 2010-11-04 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitelike_Model_DbTable_Likes extends Engine_Db_Table {

 	public function selectdata(){

 		$sitelikeTableName = $this->info('name');

  		$coreTable = Engine_Api::_()->getDbtable('likes', 'core');
  		$coreTableName = $coreTable->info('name');
  		$select = $this->select()->setIntegrityCheck(false);
  		$select->from($sitelikeTableName , array($sitelikeTableName.'.creation_date',))
  		->joinRight($coreTableName, $coreTableName . '.like_id = ' . $sitelikeTableName . '.like_id',array("$coreTableName.*"));  

  		return $select;
 	} 
}
?>