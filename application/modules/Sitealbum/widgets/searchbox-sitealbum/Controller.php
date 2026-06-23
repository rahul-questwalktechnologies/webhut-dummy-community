<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitealbum
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Controller.php 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitealbum_Widget_SearchboxSitealbumController extends Engine_Content_Widget_Abstract {

    public function indexAction() {

        $widgetSettings = array();
        $widgetSettings['formElements'] = $this->_getParam('formElements', array("textElement", "categoryElement"));
        $widgetSettings['showAllCategories'] = $this->_getParam('showAllCategories', 0);
        $widgetSettings['textWidth'] = $this->_getParam('textWidth', 500);
        $widgetSettings['locationWidth'] = $this->_getParam('locationWidth', 250);
        $widgetSettings['locationmilesWidth'] = $this->_getParam('locationmilesWidth', 125);
        $widgetSettings['categoryWidth'] = $this->_getParam('categoryWidth', 150);
        $this->view->categoriesLevel = $widgetSettings['categoriesLevel'] = $this->_getParam('categoriesLevel', array("category"));
        $this->view->locationDetection = $widgetSettings['locationDetection'] = $this->_getParam('locationDetection', 0);
        
        $this->view->categoryElementExist = 0;
        if (Engine_Api::_()->getApi('settings', 'core')->getSetting('sitealbum.category.enabled', 1) && !empty($widgetSettings['formElements']) && engine_in_array("categoryElement", $widgetSettings['formElements']) && !empty($widgetSettings['categoriesLevel'])) {
            $this->view->categoryElementExist = 1;
        }

        if (empty($widgetSettings['formElements']) || (!engine_in_array("textElement", $widgetSettings['formElements']) && !Engine_Api::_()->getApi('settings', 'core')->getSetting('sitealbum.category.enabled', 1) && !engine_in_array("categoryElement", $widgetSettings['formElements']))) {
            return $this->setNoRender();
        }

        $this->view->locationFieldEnabled = 1;
        if (empty($widgetSettings['formElements']) || (!engine_in_array("locationElement", $widgetSettings['formElements']))) {
            $this->view->locationFieldEnabled = 0;
        }

        //PREPARE FORM
        $this->view->form = $form = new Sitealbum_Form_Searchbox(array('widgetSettings' => $widgetSettings));
        $request = Zend_Controller_Front::getInstance()->getRequest();
        $params = $request->getParams();
        $form->populate($params);

        if (!empty($params) && isset($params['category_id']) && isset($params['subcategory_id'])) {
          $this->view->category_id = $category_id = $params['category_id'];
          $this->view->subcategory_id = $subcategory_id = $params['subcategory_id'];
        }

        $categories = Engine_Api::_()->getDbTable('categories', 'sitealbum')->getCategories(array('fetchColumns' => array('category_id', 'category_name', 'category_slug'), 'sponsored' => 0, 'cat_depandancy' => 1));
        $categories_slug[0] = "";
        if (engine_count($categories) != 0) {
          foreach ($categories as $category) {
            $categories_slug[$category->category_id] = $category->getCategorySlug();
          }
        }
        $this->view->categories_slug = $categories_slug;
    }

}
