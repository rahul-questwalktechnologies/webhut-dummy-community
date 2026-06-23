<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Gameapi
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: Managemysteryboxs.php 9747 2012-07-26 02:08:08Z john $
 * @author     John
 */

/**
 * @category   Application_Extensions
 * @package    Gameapi
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 */
class Gameapi_Model_DbTable_Managemysteryboxs extends Core_Model_Item_DbTable_Abstract
{
    protected $_rowClass = 'Gameapi_Model_Managemysterybox';

    public function getMysterybox(){
        $select = $this->select();
        $result = $this->fetchAll($select);
        
        return $result;
    }
}
