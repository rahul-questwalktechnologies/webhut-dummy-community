<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Controller.php 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Document_Widget_SearchBoxDocumentsController extends Engine_Content_Widget_Abstract {

    public function indexAction() {

        // Prepare form
        $this->view->form = $form = new Document_Form_Searchbox();

        $this->view->category_id = $category_id = $this->_getParam('category_id', 0);
    }

}

?>