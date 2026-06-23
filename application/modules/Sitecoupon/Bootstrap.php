<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Bootstrap.php 2013-11-22 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

class Sitecoupon_Bootstrap extends Engine_Application_Bootstrap_Abstract
{    
  protected function _initFrontController() {
    $this->initActionHelperPath();
    $front = Zend_Controller_Front::getInstance();
    $front->registerPlugin(new Sitecoupon_Plugin_Core);
  }
  
  public function __construct($application) {
    parent::__construct($application);
    include APPLICATION_PATH . '/application/modules/Sitecoupon/controllers/license/license.php';
  }
}
