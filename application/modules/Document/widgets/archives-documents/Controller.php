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
class Document_Widget_ArchivesDocumentsController extends Engine_Content_Widget_Abstract {

    public function indexAction() {
        //DON'T RENDER IF SUBJECT IS NOT SET
        if (!Engine_Api::_()->core()->hasSubject()) {
            return $this->setNoRender();
        }

        //GET SUBJECT
        $document = Engine_Api::_()->core()->getSubject();
        $owner = $document->getOwner();

        $document_archivesDocuments = Zend_Registry::isRegistered('document_archivesDocuments') ? Zend_Registry::get('document_archivesDocuments') : null;
        if(empty($document_archivesDocuments))
            return $this->setNoRender();
        
        //SHOW ARCHIVES        
        $this->view->archive_list = Engine_Api::_()->getDbtable('documents', 'document')->getArchiveList($owner);

        if (engine_count($this->view->archive_list) <= 0) {
            return $this->setNoRender();
        }
    }

}