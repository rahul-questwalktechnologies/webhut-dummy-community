<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitelogin
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: install.php 6590 2017-03-07 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitelogin_Installer extends Engine_Package_Installer_Module {

    private $_signupPorcess = array(
        'User_Plugin_Signup_Fields' => 'Sitelogin_Plugin_Signup_Fields',
        'User_Plugin_Signup_Photo' => 'Sitelogin_Plugin_Signup_Photo',
    );
    
    function onPreinstall() {
        $db = $this->getDb();
        $select = new Zend_Db_Select($db);
        $select->from('engine4_core_modules')->where( "name = 'core'" )->where('enabled = ?', 1);
        $coreModule = $select->query()->fetchObject();
        if ( !empty($coreModule) && isset($coreModule->version) ) {
          $result = $this->checkVersion(  $coreModule->version, '6.5.0' );
          if ( $result == 0 ) {
             return $this->_error('<div class="global_form"><div><div>THe version is not compatiable with versions lower than 6.5.0 of Social Engine please contact support.</div></div></div>');
         }
     }
     parent::onPreinstall();
 }
 function onInstall() {
    $db = $this->getDb();
    $db->query("DELETE FROM `engine4_core_menuitems` WHERE `name` = 'sitelogin_admin_main_google'");
    $db->query("DELETE FROM `engine4_core_menuitems` WHERE `name` = 'sitelogin_admin_main_linkedin'");
    $db->query("UPDATE  `engine4_core_menuitems` SET  `label` =  'SEAO - Social Login and Sign-up Plugin' WHERE  `engine4_core_menuitems`.`name` ='core_admin_main_plugins_sitelogin';");
    $this->enableSignupProcess();
    parent::onInstall();
}

public function onEnable() {
    $this->enableSignupProcess();
    parent::onEnable();
}

public function onDisable() {
    $db = $this->getDb();
    try {
        $db->beginTransaction();
        foreach ($this->_signupPorcess as $coreProccess => $loginProcess) {
            $db->update('engine4_user_signup', array('class' => $coreProccess), array('class = ?' => $loginProcess));
        }
        $isMod = $db->query("SELECT * FROM  `engine4_core_modules` WHERE  `name` LIKE  'sitesubscription'")->fetch();
        if( !empty($isMod) && !empty($isMod['enabled']) ) {
          $db->update('engine4_user_signup', array('class' => 'Sitesubscription_Plugin_Signup_Fields'), array('class = ?' => 'User_Plugin_Signup_Fields'));
      }
      parent::onDisable();
      $db->commit();
  } catch (Exception $e) {
    $db->rollback();
    $errorMsg .= '<div class="tip"><span>Error: ' . $e->getMessage() . '</span></div>';
    $this->_error($errorMsg);
}
}
private function enableSignupProcess() {
    $db = $this->getDb();
    try {
        $db->beginTransaction();
        $isMod = $db->query("SELECT * FROM  `engine4_core_modules` WHERE  `name` LIKE  'sitesubscription'")->fetch();
        foreach ($this->_signupPorcess as $coreProccess => $loginProcess) {
            $db->update('engine4_user_signup', array('class' => $loginProcess), array('class = ?' => $coreProccess));
        }
        $db->update('engine4_user_signup', array('class' => 'Sitelogin_Plugin_Signup_Fields'), array('class = ?' => 'Sitesubscription_Plugin_Signup_Fields'));
        $db->update('engine4_user_signup', array('class' => 'User_Plugin_Signup_Account'), array('class = ?' => 'Sitelogin_Plugin_Signup_Account'));
        $db->query("INSERT IGNORE INTO `engine4_user_signup` (`class`, `order`, `enable`) VALUES ('Sitelogin_Plugin_Signup_Fields', 2, 1) ");
        $db->query("INSERT IGNORE INTO `engine4_user_signup` (`class`, `order`, `enable`) VALUES ('Sitelogin_Plugin_Signup_Photo', 3, 1) ");
        $db->commit();
    } catch (Exception $e) {
        $db->rollback();
    }
}
private function checkVersion($databaseVersion, $checkDependancyVersion) {
    $f = $databaseVersion;
    $s = $checkDependancyVersion;
    if( strcasecmp($f, $s) == 0 )
      return -1;

  $fArr = explode(".", $f);
  $sArr = explode('.', $s);
  if( count($fArr) <= count($sArr) )
      $count = count($fArr);
  else
      $count = count($sArr);

  for( $i = 0; $i < $count; $i++ ) {
      $fValue = $fArr[$i];
      $sValue = $sArr[$i];
      if( is_numeric($fValue) && is_numeric($sValue) ) {
        if( $fValue > $sValue )
          return 1;
      elseif( $fValue < $sValue )
          return 0;
      else {
          if( ($i + 1) == $count ) {
            return -1;
        } else
        continue;
    }
}
elseif( is_string($fValue) && is_numeric($sValue) ) {
    $fsArr = explode("p", $fValue);

    if( $fsArr[0] > $sValue )
      return 1;
  elseif( $fsArr[0] < $sValue )
      return 0;
  else {
      return 1;
  }
} elseif( is_numeric($fValue) && is_string($sValue) ) {
    $ssArr = explode("p", $sValue);

    if( $fValue > $ssArr[0] )
      return 1;
  elseif( $fValue < $ssArr[0] )
      return 0;
  else {
      return 0;
  }
} elseif( is_string($fValue) && is_string($sValue) ) {
    $fsArr = explode("p", $fValue);
    $ssArr = explode("p", $sValue);
    if( $fsArr[0] > $ssArr[0] )
      return 1;
  elseif( $fsArr[0] < $ssArr[0] )
      return 0;
  else {
      if( $fsArr[1] > $ssArr[1] )
        return 1;
    elseif( $fsArr[1] < $ssArr[1] )
        return 0;
    else {
        return -1;
    }
}
}
}
}
}
