<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: install.php 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitestoreproduct_Installer extends Engine_Package_Installer_Module {

     public function onPreinstall() {

        $db = $this->getDb();
        $coreModuleSelect = new Zend_Db_Select($db);
        $coreModuleSelect->from('engine4_core_modules')->where( "name = 'core'" )->where('enabled = ?', 1);
        $coreModule = $coreModuleSelect->query()->fetchObject();
        if ( !empty($coreModule) && isset($coreModule->version) ) {
            $result = $this->checkVersion( $coreModule->version, '6.2.0');
            if ( $result == 0 ) {
                return $this->_error('<div class="global_form"><div><div>THe version is not compatiable with versions greater than 6.2.0 of Social Engine please contact support.</div></div></div>');
            }
        }

        parent::onPreinstall();
    }

    function checkVersion($databaseVersion, $checkDependancyVersion) {
        if (strcasecmp($databaseVersion, $checkDependancyVersion) == 0)
            return -1;
        $databaseVersionArr = explode(".", $databaseVersion);
        $checkDependancyVersionArr = explode('.', $checkDependancyVersion);
        $fValueCount = $count = count($databaseVersionArr);
        $sValueCount = count($checkDependancyVersionArr);
        if ($fValueCount > $sValueCount)
            $count = $sValueCount;
        for ($i = 0; $i < $count; $i++) {
            $fValue = $databaseVersionArr[$i];
            $sValue = $checkDependancyVersionArr[$i];
            if (is_numeric($fValue) && is_numeric($sValue)) {
                $result = $this->compareValues($fValue, $sValue);
                if ($result == -1) {
                    if (($i + 1) == $count) {
                        return $this->compareValues($fValueCount, $sValueCount);
                    } else
                        continue;
                }
                return $result;
            }
            elseif (is_string($fValue) && is_numeric($sValue)) {
                $fsArr = explode("p", $fValue);
                $result = $this->compareValues($fsArr[0], $sValue);
                return $result == -1 ? 1 : $result;
            } elseif (is_numeric($fValue) && is_string($sValue)) {
                $ssArr = explode("p", $sValue);
                $result = $this->compareValues($fValue, $ssArr[0]);
                return $result == -1 ? 0 : $result;
            } elseif (is_string($fValue) && is_string($sValue)) {
                $fsArr = explode("p", $fValue);
                $ssArr = explode("p", $sValue);
                $result = $this->compareValues($fsArr[0], $ssArr[0]);
                if ($result != -1)
                    return $result;
                $result = $this->compareValues($fsArr[1], $ssArr[1]);
                return $result;
            }
        }
    }

     //SITEMOBILE CODE TO CALL MY.SQL ON POST INSTALL
//    public function onPostInstall() {
//        $moduleName = 'sitestoreproduct';
//        $db = $this->getDb();
//        $select = new Zend_Db_Select($db);
//        $select
//                ->from('engine4_core_modules')
//                ->where('name = ?', 'sitemobile')
//                ->where('enabled = ?', 1);
//        $is_sitemobile_object = $select->query()->fetchObject();
//        if (!empty($is_sitemobile_object)) {
//            $db->query("INSERT IGNORE INTO `engine4_sitemobile_modules` (`name`, `visibility`) VALUES
//('$moduleName','1')");
//            $select = new Zend_Db_Select($db);
//            $select
//                    ->from('engine4_sitemobile_modules')
//                    ->where('name = ?', $moduleName)
//                    ->where('integrated = ?', 0);
//            $is_sitemobile_object = $select->query()->fetchObject();
//            if ($is_sitemobile_object) {
//                $actionName = Zend_Controller_Front::getInstance()->getRequest()->getActionName();
//                $controllerName = Zend_Controller_Front::getInstance()->getRequest()->getControllerName();
//                if ($controllerName == 'manage' && $actionName == 'install') {
//                    $view = new Zend_View();
//                    $baseUrl = (!empty($_ENV["HTTPS"]) && 'on' == strtolower($_ENV["HTTPS"]) ? 'https://' : 'http://') . $_SERVER['HTTP_HOST'] . str_replace('install/', '', $view->url(array(), 'default', true));
//                    $redirector = Zend_Controller_Action_HelperBroker::getStaticHelper('redirector');
//                    $redirector->gotoUrl($baseUrl . 'admin/sitemobile/module/enable-mobile/enable_mobile/1/name/' . $moduleName . '/integrated/0/redirect/install');
//                }
//            }
//        }
//    }
  
}