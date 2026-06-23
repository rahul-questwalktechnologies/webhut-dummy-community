<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: manifest.php 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
return array (
  'package' => array (
    'type' => 'module',
    'name' => 'sitecoupon',
    'version' => '6.5.0',
    'path' => 'application/modules/Sitecoupon',
    'title' => 'Discount Coupons Plugin',
    'description' => 'Discount Coupons Plugin',
    'author' => '<a href="http://www.socialapps.tech" style="text-decoration:underline;" target="_blank">SocialApps.tech</a>',
		'thumb' => 'application/modules/Sitecoupon/externals/images/thumb.png',
    'callback' => array(
			'path' => 'application/modules/Sitecoupon/settings/install.php',
			'class' => 'Sitecoupon_Installer',
    ),
    'actions' => array (
      0 => 'install',
      1 => 'upgrade',
      2 => 'refresh',
      3 => 'enable',
      4 => 'disable',
    ),
    'directories' => array (
      0 => 'application/modules/Sitecoupon',
    ),
    'files' =>array (
      0 => 'application/languages/en/sitecoupon.csv',
    ),
  ),
     'sitemobile_compatible' => true,
	// Hooks ---------------------------------------------------------------------
	'hooks' => array(
		array(
			'event' => 'onRenderLayoutDefault',
			'resource' => 'Sitecoupon_Plugin_Core'
		),
// 		array(
// 			'event' => 'onPaymentProductCreateAfter',
// 			'resource' => 'Sitecoupon_Plugin_Core'
//     ),
	),
  // Items ---------------------------------------------------------------------
  'items' => array (
    'sitecoupon_coupons',
    'sitecoupon_usages',
    'sitecoupon_types',
    'sitecoupon_album',
    'sitecoupon_photo'
  ) ,
  // Route--------------------------------------------------------------------
	'routes' => array(
		'sitecoupon_browse' => array(
				'route' => 'coupons/browse/',
				'defaults' => array(
					'module' => 'sitecoupon',
					'controller' => 'index',
					'action' => 'browse',
				),
		),
		'sitecoupon_print' => array(
			'route' =>  'coupons/index/:action/:coupon_id/*',
			'defaults' => array(
				'module' => 'sitecoupon',
				'controller' => 'index',
				'action' => 'print',
				'coupon_id' => '0',
			),
		),
	),
); ?>