<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: DocumentRatingInfo.php 6590 2016-07-12 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Document_View_Helper_DocumentRatingInfo extends Zend_View_Helper_Abstract {

    public function documentRatingInfo($subject, $params = array()) {

        if (!$subject)
            return;
        if (!Engine_Api::_()->getApi('settings', 'core')->getSetting('document.rating', 1))
            return;
        $resource_id = $subject->getIdentity();
        if (isset($params['widget_id']) && !empty($params['widget_id']))
            $resource_id .="_" . $params['widget_id'];

        return $this->view->partial(
                        '_ratingInfo.tpl', 'document', array('subject' => $subject, 'resource_id' => $resource_id)
        );
    }

}
