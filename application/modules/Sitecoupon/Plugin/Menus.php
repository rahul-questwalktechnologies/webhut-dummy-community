<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Menus.php 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitecoupon_Plugin_Menus {

  public function onMenuInitialize_CoreMainSitecoupon( $row ) {

    $viewer = Engine_Api::_()->user()->getViewer()->getIdentity() ;
    if ( !empty( $viewer ) ) {
      return array (
        'label' => $row->label ,
        'icon' => 'application/modules/Sitecoupon/externals/images/coupon.png' ,
        'route' => 'sitecoupon_browse' ,
      );
    }
    return false ;
  }
}