<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Gameapi
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: Prizeinfos.php 9747 2012-07-26 02:08:08Z john $
 * @author     John
 */

/**
 * @category   Application_Extensions
 * @package    Gameapi
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 */
class Gameapi_Model_DbTable_Prizeinfos extends Core_Model_Item_DbTable_Abstract
{
    protected $_rowClass = 'Gameapi_Model_Prizeinfo';

    public function getPrizeInfos($in_game_id){
        $select = $this->select($this, 'prize_id', 'prize_count', 'piece_count')->where('in_game_id=?',$in_game_id);
        $result = $this->fetchAll($select);
        
        return $result;
    }
}
