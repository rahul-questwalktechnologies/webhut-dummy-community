<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Gameapi
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: Activeusers.php 9747 2012-07-26 02:08:08Z john $
 * @author     John
 */

/**
 * @category   Application_Extensions
 * @package    Gameapi
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 */
class Gameapi_Model_DbTable_Activeusers extends Core_Model_Item_DbTable_Abstract
{
    protected $_rowClass = 'Gameapi_Model_Activeuser';

    public function getActiveUser($game_id,$machine_id){
        $select = $this->select()
            ->where('game_id=?',$game_id)
            ->where('machine_id=?',$machine_id)
            ->where('status=?',1);

        $result = $this->fetchAll($select);
        return $result;
    }
}
