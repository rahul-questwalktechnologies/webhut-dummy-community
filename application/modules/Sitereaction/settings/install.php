<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereaction
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: install.php 6590 2016-07-07 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

class Sitereaction_Installer extends Engine_Package_Installer_Module
{
  function onPreinstall() {
    $db = $this->getDb();
    //SE 6.2.0 Version check
    $select = new Zend_Db_Select($db);
    $select->from('engine4_core_modules')->where( "name = 'core'" )->where('enabled = ?', 1);
    $coreModule = $select->query()->fetchObject();
    if ( !empty($coreModule) && isset($coreModule->version) ) {
      $result = $this->checkVersion(  $coreModule->version, '6.5.0' );
      if ( $result == 0 ) {
       return $this->_error('<div class="global_form"><div><div>The version is not compatiable with versions lower than 6.5.0 of Social Engine please contact support.</div></div></div>');
     }
    }
    parent::onPreinstall();
  }

  function onInstall()
  {
    $this->addReactionColumn();
    $db = $this->getDb();
    parent::onInstall();
  }

  private function addReactionColumn()
  {
    $db = $this->getDb();
    $hasReactionColumn = $db->query("SHOW COLUMNS FROM engine4_activity_likes LIKE 'reaction'")->fetch();
    if( empty($hasReactionColumn) ) {
      $db->query("ALTER TABLE `engine4_activity_likes` ADD `reaction` VARCHAR(64) NULL DEFAULT 'like' , ADD INDEX (`reaction`)");
    }
    $hasReactionColumn = $db->query("SHOW COLUMNS FROM engine4_core_likes LIKE 'reaction'")->fetch();
    if( empty($hasReactionColumn) ) {
      $db->query("ALTER TABLE `engine4_core_likes` ADD `reaction` VARCHAR(64) NULL DEFAULT 'like' , ADD INDEX (`reaction`)");
    }
  }

  private function checkVersion($databaseVersion, $checkDependancyVersion) {
    $f = $databaseVersion;
    $s = $checkDependancyVersion;
    if (strcasecmp($f, $s) == 0)
        return -1;

    $fArr = explode(".", $f);
    $sArr = explode('.', $s);
    if (count($fArr) <= count($sArr))
        $count = count($fArr);
    else
        $count = count($sArr);

    for ($i = 0; $i < $count; $i++) {
        $fValue = $fArr[$i];
        $sValue = $sArr[$i];
        if (is_numeric($fValue) && is_numeric($sValue)) {
            if ($fValue > $sValue)
                return 1;
            elseif ($fValue < $sValue)
                return 0;
            else {
                if (($i + 1) == $count) {
                    return -1;
                } else
                    continue;
            }
        }
        elseif (is_string($fValue) && is_numeric($sValue)) {
            $fsArr = explode("p", $fValue);

            if ($fsArr[0] > $sValue)
                return 1;
            elseif ($fsArr[0] < $sValue)
                return 0;
            else {
                return 1;
            }
        } elseif (is_numeric($fValue) && is_string($sValue)) {
            $ssArr = explode("p", $sValue);

            if ($fValue > $ssArr[0])
                return 1;
            elseif ($fValue < $ssArr[0])
                return 0;
            else {
                return 0;
            }
        } elseif (is_string($fValue) && is_string($sValue)) {
            $fsArr = explode("p", $fValue);
            $ssArr = explode("p", $sValue);
            if ($fsArr[0] > $ssArr[0])
                return 1;
            elseif ($fsArr[0] < $ssArr[0])
                return 0;
            else {
                if ($fsArr[1] > $ssArr[1])
                    return 1;
                elseif ($fsArr[1] < $ssArr[1])
                    return 0;
                else {
                    return -1;
                }
            }
        }
    }
  }
}
