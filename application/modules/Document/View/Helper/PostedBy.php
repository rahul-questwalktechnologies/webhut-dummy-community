<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: PostedBy.php 6590 2016-07-12 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Document_View_Helper_PostedBy extends Zend_View_Helper_Abstract {

    public function postedBy($document) {

        return $this->view->partial(
                        '_postedBy.tpl', 'document', array('document' => $document)
        );
    }

}
