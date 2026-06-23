<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereaction
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: IndexController.php 6590 2016-07-07 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitegifplayer_IndexController extends Core_Controller_Action_Standard
{
  public function loadGifAction()
  {
    $this->view->paginator = Engine_Api::_()->getItemTable('sitegifplayer_photo')->getPaginator(array(
      'limit' => 100,
      'enabled' => 1
    ));
    $this->view->giphyImages = array();
    $settings = Engine_Api::_()->getApi('settings', 'core');
    $settings->getSetting('sitegifplayer.giphy.apikey', '');

    if( $settings->getSetting('sitegifplayer.giphy.apikey', '') && $settings->getSetting('sitegifplayer.giphy.search', 1) > 0 ) {
      try {
        Engine_Loader::loadClass('Sitegifplayer_Service_GiphyAPI');
        $gifAPi = new Sitegifplayer_Service_GiphyAPI();
        $this->view->giphyImages = $gifAPi->trending();
      } catch( Exception $e ) {
        
      }
    }
  }

}
