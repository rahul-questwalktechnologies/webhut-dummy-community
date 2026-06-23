<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitegifplayer
 * @copyright  Copyright 2006-2010 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: AjaxController.php 9747 2012-07-26 02:08:08Z john $
 * @author     John
 */

/**
 * @category   Application_Extensions
 * @package    Sitegifplayer
 * @copyright  Copyright 2006-2010 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @author     John
 */
class Sitegifplayer_AjaxController extends Core_Controller_Action_Standard
{
  public function searchAction()
  {
    $search = $this->_getParam('search', '');
    if( empty($search) ) {
      $this->view->body = array();
      return;
    }
    Engine_Loader::loadClass('Sitegifplayer_Service_GiphyAPI');
    try {
      $gifAPi = new Sitegifplayer_Service_GiphyAPI();
      $this->view->body = $gifAPi->search($search);
    } catch( Exception $e ) {
      
    }
  }

}
