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
class Document_Widget_SlideshowFeaturedDocumentsController extends Engine_Content_Widget_Abstract {

    public function indexAction() {
        $this->view->id = $this->view->identity;
        $this->view->widgetSettings = $this->view->allParams = $this->_getAllParams();
        //engine_in_array function gives warning if we document option do not come form settings, so used default params
        $this->view->widgetSettings['documentOption'] = $this->_getParam('documentOption', array('title', 'owner', 'featured', 'sponsored', 'view', 'like', 'comment', 'rating', 'likeButton', 'facebook', 'twitter', 'linkedin', 'googleplus'));
        //FETCH DOCUMENTS
        $params = array();
        $params['orderby'] = 'featured DESC';
        $params['featured'] = 1;
        $params['featured_slideshow'] = 1;
        $params['limit'] = $this->_getParam('itemCount', 10);
        $params['category_id'] = $this->_getParam('category_id', 0);
        $request = Zend_Controller_Front::getInstance()->getRequest();
        $params['documentType'] = $contentType = $request->getParam('documentType', null);
        if (empty($contentType)) {
            $params['documentType'] = $this->_getParam('documentType', 'All');
        }
        $this->view->documentType = $params['documentType'];
        $this->view->show_slideshow_object = Engine_Api::_()->getDbtable('documents', 'document')->widgetDocumentsData($params);

        //SET NO RENDER IF DATA IS EMPTY
        if (engine_count($this->view->show_slideshow_object) <= 0) {
            return $this->setNoRender();
        }
    }

}

?>