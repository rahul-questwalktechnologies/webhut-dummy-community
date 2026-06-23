<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepwa
 * @copyright  Copyright 2018-2019 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2018-11-20 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$title = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepwa.site.title', $this->settings('core_general_site_title', $this->translate('_SITE_TITLE')));
$title = '<div class="sitepwa_logo_title">' . $this->translate($title) . '</div>';
$logo  = $this->logo;
$route = $this->viewer()->getIdentity()
             ? array('route'=>'user_general', 'action'=>'home')
             : array('route'=>'default');

echo ($logo)
     ? $this->htmlLink($route, $this->htmlImage(Engine_Api::_()->core()->getFileUrl($logo), array('alt'=>$title)))
     : $this->htmlLink($route, $title);

