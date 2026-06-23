<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Install.php 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
class Sitecoupon_Installer extends Engine_Package_Installer_Module {

  function onPreinstall() {
           $db = $this->getDb();
        $coreModuleSelect = new Zend_Db_Select($db);
        $coreModuleSelect->from('engine4_core_modules')->where( "name = 'core'" )->where('enabled = ?', 1);
        $coreModule = $coreModuleSelect->query()->fetchObject();
        if ( !empty($coreModule) && isset($coreModule->version) ) {
            $result = $this->checkVersion( $coreModule->version, '6.0.0');
            if ( $result == 0 ) {
                return $this->_error('<div class="global_form"><div><div>THe version is not compatiable with versions greater than 6.0.0 of Social Engine please contact support.</div></div></div>');
            }
        }
    $db = $this->getDb();
    $PRODUCT_TYPE = 'sitecoupon';
    $PLUGIN_TITLE = 'Sitecoupon';
    $PLUGIN_VERSION = '6.2.2';
    $PLUGIN_CATEGORY = 'plugin';
    $PRODUCT_DESCRIPTION = 'Discount Coupons Plugin';
    $_PRODUCT_FINAL_FILE = 0;
    $SocialEngineAddOns_version = '4.8.9p12';
    $PRODUCT_TITLE = 'Discount Coupons Plugin';
    $file_path = APPLICATION_PATH . "/application/modules/$PLUGIN_TITLE/controllers/license/ilicense.php";
    $is_file = file_exists($file_path);
    if (empty($is_file)) {
      include_once APPLICATION_PATH . "/application/modules/$PLUGIN_TITLE/controllers/license/license3.php";
    } else {
      $select = new Zend_Db_Select($db);
      $select->from('engine4_core_modules')->where('name = ?', $PRODUCT_TYPE);
      $is_Mod = $select->query()->fetchObject();
      if (empty($is_Mod)) {
        include_once $file_path;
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
  public function compareValues($firstVal, $secondVal) {
        $num = $firstVal - $secondVal;
        return ($num > 0) ? 1 : ($num < 0 ? 0 : -1);
    }

	function onInstall() {

		$db = $this->getDb() ;
		
		$db->query("INSERT IGNORE INTO `engine4_sitecoupon_types` (`module_name`, `package_type`, `title`) VALUES ('sitegroup', 'sitegroup_package', 'Group / Communities'), ('sitestore', 'sitestore_package', 'Stores / Marketplace - Ecommerce');");
		
		$db->query("UPDATE  `engine4_seaocores` SET  `is_activate` =  '1' WHERE  `engine4_seaocores`.`module_name` ='sitecoupon';");
        
        //START SITEGATEWAY RELATED WORK
        $sitegatewayEnabled = $db->select()
            ->from('engine4_core_modules')
            ->where('name = ?', 'sitegateway')
            ->where('enabled = ?', 1)                
            ->limit(1)
            ->query()
            ->fetchColumn();        
        
        $sitecouponTable = $db->query("SHOW TABLES LIKE 'engine4_sitecoupon_coupons'")->fetch();
        if (!empty($sitegatewayEnabled) && !empty($sitecouponTable)) {  
            
            $duration_column = $db->query("SHOW COLUMNS FROM engine4_sitecoupon_coupons LIKE 'duration'")->fetch();
            if(empty($duration_column)) {
                $db->query("ALTER TABLE `engine4_sitecoupon_coupons` ADD `duration` VARCHAR(32) NOT NULL DEFAULT 'once' , ADD `duration_in_months` INT(4) NOT NULL DEFAULT '0' ;");
            }
        }
        //END SITEGATEWAY RELATED WORK

		parent::onInstall() ;
	}
}
?>