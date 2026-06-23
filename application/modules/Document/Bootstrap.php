<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Bootstrap.php 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Document_Bootstrap extends Engine_Application_Bootstrap_Abstract {

    protected function _initFrontController() {
        $this->initViewHelperPath();
        $this->initActionHelperPath();
        $front = Zend_Controller_Front::getInstance();
        $front->registerPlugin(new Document_Plugin_Core);
        if ((Engine_Api::_()->getDbtable('modules', 'document')->getIntegratedModules(array('enabled' => 1, 'item_type' => 'event', 'item_module' => 'event', 'checked' => 'enabled')))) {
            Zend_Controller_Action_HelperBroker::addHelper(new Document_Controller_Action_Helper_EventDocuments());
        }

        if ((Engine_Api::_()->getDbtable('modules', 'document')->getIntegratedModules(array('enabled' => 1, 'item_type' => 'group', 'item_module' => 'group', 'checked' => 'enabled')))) {
            Zend_Controller_Action_HelperBroker::addHelper(new Document_Controller_Action_Helper_GroupDocuments());
        }
    }

    public function __construct($application) {
        parent::__construct($application);
        include APPLICATION_PATH . '/application/modules/Document/controllers/license/license.php';
    }

}
