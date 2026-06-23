<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Controller.php 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Document_Widget_FeaturedDocumentsController extends Engine_Content_Widget_Abstract {

    public function indexAction() {
        //GET VIEWER DETAILS
        $viewer = Engine_Api::_()->user()->getViewer();
        $viewer_id = $viewer->getIdentity();
        $this->view->widgetSettings = $this->view->allParams = $this->_getAllParams();
        //engine_in_array function gives warning if we document option do not come form settings, so used default params
        $this->view->widgetSettings['documentOption'] = $this->_getParam('documentOption', array('title', 'owner', 'featured', 'sponsored', 'view', 'like', 'comment', 'rating', 'likeButton', 'facebook', 'twitter', 'linkedin', 'googleplus'));
        //GET LEVEL ID
        if (!empty($viewer_id)) {
            $level_id = $viewer->level_id;
        } else {
            $level_id = Engine_Api::_()->getDbtable('levels', 'authorization')->fetchRow(array('type = ?' => "public"))->level_id;
        }

        //WHO CAN VIEW THE DOCUMENTS
        $can_view = Engine_Api::_()->authorization()->getPermission($level_id, 'document', 'view');
        if (empty($can_view)) {
            return $this->setNoRender();
        }

        //CHECK THAT RATING IS VIEABLE OR NOT
        $documentFeaturedDocument = Zend_Registry::isRegistered('documentFeaturedDocument') ? Zend_Registry::get('documentFeaturedDocument') : null;
        $this->view->show_rate = Engine_Api::_()->getApi('settings', 'core')->getSetting('document.rating', 1);
        if(empty($documentFeaturedDocument))
            return $this->setNoRender();

        //FETCH DOCUMENTS
        $params = array();
        $params['orderby'] = 'featured DESC';
        $params['featured'] = 1;
        $params['category_id'] = $this->_getParam('category_id');
        $params['limit'] = $this->_getParam('itemCount', 15);
        $request = Zend_Controller_Front::getInstance()->getRequest();
        $params['documentType'] = $contentType = $request->getParam('documentType', null);
        if (empty($contentType)) {
            $params['documentType'] = $this->_getParam('documentType', 'All');
        }
        $this->view->paginator = Engine_Api::_()->getDbtable('documents', 'document')->widgetDocumentsData($params);

        //SET NO RENDER IF DATA IS EMPTY
        if (engine_count($this->view->paginator) <= 0) {
            return $this->setNoRender();
        }
    }

}

?>