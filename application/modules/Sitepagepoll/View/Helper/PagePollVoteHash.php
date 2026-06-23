<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagepoll
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: VoteHash.php 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitepagepoll_View_Helper_PagePollVoteHash extends Zend_View_Helper_Abstract
{
    private $element = array();

    public function pagePollVoteHash(Sitepagepoll_Model_Poll $poll = null)
    {
        $this->element = new Engine_Form_Element_Hash('token_sitepagepoll_' . $poll->getIdentity(), array(
          'timeout' => 3600
        ));
        return $this;
    }

    public function getElement()
    {
        return $this->element;
    }

    public function generateHash()
    {
        $this->element->initCsrfToken();
        return $this->element->getHash();
    }

}
