<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventemail
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Core.php 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Siteeventemail_Api_Core extends Core_Api_Abstract {

    // For SE4.1.1
    public function canRunTask($module, $taskPlugin, $old_started_last) {
        $taskTable = Engine_Api::_()->getDbtable('tasks', 'core');
        $task = $taskTable->fetchRow(array('module = ?' => $module, 'plugin = ?' => $taskPlugin));
        if ($task) {
            if (time() >= ($task->timeout + $old_started_last)) {
                return 1;
            }
            return 0;
        }
        return 0;
    }

}