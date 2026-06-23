<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitefaq
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: install.php 6590 2012-18-05 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
require_once realpath(dirname(__FILE__)) . '/sitemodule_install.php';

class Sitefaq_Installer extends SiteModule_Installer
{
  public function onPreInstall()
  {
       $db = $this->getDb();
        $coreModuleSelect = new Zend_Db_Select($db);
        $coreModuleSelect->from('engine4_core_modules')->where( "name = 'core'" )->where('enabled = ?', 1);
        $coreModule = $coreModuleSelect->query()->fetchObject();
        if ( !empty($coreModule) && isset($coreModule->version) ) {
            $result = $this->checkVersion( $coreModule->version, '6.4.0');
            if ( $result == 0 ) {
                return $this->_error('<div class="global_form"><div><div>THe version is not compatiable with versions greater than 6.4.0 of Social Engine please contact support.</div></div></div>');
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

  public function onInstall()
  {
		$db = $this->getDb();

		//START MAKE CHANGES IN engine4_communityad_faqs TABLE
		$table_exist = $db->query("SHOW TABLES LIKE 'engine4_communityad_faqs'")->fetch();
		if (!empty($table_exist)) {

			$column_exist = $db->query("SHOW COLUMNS FROM engine4_communityad_faqs LIKE 'import'")->fetch();
			if (empty($column_exist)) {
				$db->query("ALTER TABLE `engine4_communityad_faqs` ADD `import` TINYINT( 1 ) NOT NULL DEFAULT '0'");
			}
		}
    
    $isTableExist = $db->query("SHOW TABLES LIKE 'engine4_sitefaq_categories'")->fetch();
    if (!empty($isTableExist)) {
      $isIndexed = $db->query("SHOW INDEX FROM `engine4_sitefaq_categories` WHERE Key_name = 'cat_dependency'")->fetch();
      if (empty($isIndexed)) {
        $db->query("ALTER TABLE `engine4_sitefaq_categories` ADD INDEX ( `cat_dependency` );");
      }
      
      $isIndexed = $db->query("SHOW INDEX FROM `engine4_sitefaq_categories` WHERE Key_name = 'subcat_dependency'")->fetch();
      if (empty($isIndexed)) {
        $db->query("ALTER TABLE `engine4_sitefaq_categories` ADD INDEX ( `subcat_dependency` );");
      }  
    }
    
    $categoriesTable = $db->query('SHOW TABLES LIKE \'engine4_sitefaq_categories\'')->fetch();
		if (!empty($categoriesTable)) {
 
			$catDependencyIndex = $db->query("SHOW INDEX FROM `engine4_sitefaq_categories` WHERE Key_name = 'cat_dependency'")->fetch();     
      if(empty($catDependencyIndex)) {
        $db->query("ALTER TABLE `engine4_sitefaq_categories` ADD INDEX ( `cat_dependency` )");
      }    
      
			$subcatDependencyIndex = $db->query("SHOW INDEX FROM `engine4_sitefaq_categories` WHERE Key_name = 'subcat_dependency'")->fetch();     
      if(empty($subcatDependencyIndex)) {
        $db->query("ALTER TABLE `engine4_sitefaq_categories` ADD INDEX ( `subcat_dependency` )");
      }       
    }

    $faqTable = $db->query('SHOW TABLES LIKE \'engine4_sitefaq_faqs\'')->fetch();
    if(!empty($faqTable)) {
        $featuredIndex = $db->query("SHOW INDEX FROM `engine4_sitefaq_faqs` WHERE Key_name = 'featured'")->fetch();   
        if(empty($featuredIndex)) {
          $db->query("ALTER TABLE `engine4_sitefaq_faqs` ADD INDEX ( `featured` )");
        }   

        $searchIndex = $db->query("SHOW INDEX FROM `engine4_sitefaq_faqs` WHERE Key_name = 'search'")->fetch();
        if(empty($searchIndex)) {
            $db->query("ALTER TABLE `engine4_sitefaq_faqs` ADD INDEX (`search`, `draft` , `approved`)");
        }
    }      
    
    parent::onInstall();
  }
}
