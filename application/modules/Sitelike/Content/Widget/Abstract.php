<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitelike
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Abstract.php 6590 2010-11-04 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('seaocore')) {
	class Sitelike_Content_Widget_Abstract extends Seaocore_Content_Widget_Abstract {

	}
} else {
	class Sitelike_Content_Widget_Abstract extends Engine_Content_Widget_Abstract {

	}
}