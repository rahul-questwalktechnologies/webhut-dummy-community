<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Gameapi
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: Usergameinfos.php 9747 2012-07-26 02:08:08Z john $
 * @author     John
 */

/**
 * @category   Application_Extensions
 * @package    Gameapi
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 */
class Gameapi_Model_DbTable_Usergameinfos extends Core_Model_Item_DbTable_Abstract
{
    protected $_rowClass = 'Gameapi_Model_Usergameinfo';

    public function getPlayerData($user_id){
        $select = $this->select()->where('user_id=?',$user_id);
        $result = $this->fetchRow($select);
        
        return $result;
    }

    public function getGameIdByUserId($user_id){
        $select = $this->select()->from($this, 'in_game_id');
        $select->where('user_id = ?', $user_id);

        $gameid = $this->fetchAll($select)[0]['in_game_id'];
        return $gameid;
    }
}
