<?php

/**
* SocialEngine
*
* @category   Application_Extensions
* @package    Birthday
* @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
* @license    http://www.socialengineaddons.com/license/
* @version    $Id: manifest.php 6590 2010-17-11 9:40:21Z SocialEngineAddOns $
* @author     SocialEngineAddOns
*/
return array (
    'package' => array(
    'type' => 'module',
    'name' => 'birthday',
    'version' => '6.5.0',
    'seao-seao-sku' => 'seao-birthday',
    'path' => 'application/modules/Birthday',
    'title' => 'Birthdays',
    'description' => 'Birthdays Plugin - Listing, Wishes, Reminder Emails and Widgets',
    'author' => '<a href="http://www.socialapps.tech" style="text-decoration:underline;" target="_blank">SocialApps.tech</a>',
    'thumb' => 'application/modules/Birthday/externals/images/thumb.png',
    'actions' => array(
    	'install',
      'upgrade',
      'refresh',
      'enable',
      'disable',
    ),
    'callback' => array(
      'path' => 'application/modules/Birthday/settings/install.php',
      'class' => 'Birthday_Installer',
    ),
    'dependencies' => array(
      array(
        'type' => 'module',
        'name' => 'core',
        'minVersion' => '4.10.3',
      ),
    ),
    'directories' => array(
    	'application/modules/Birthday',
    ),
    'files' => array(
      'application/languages/en/birthday.csv'
    ),
  ),
   // Items ---------------------------------------------------------------------
  'items' => array(
    'meta', 'value', 'search'
  ),

 'routes' => array(
    // Public
       'birthday_extended' => array(
      'route' => 'birthdays/:action/*',
      'defaults' => array(
        'module' => 'birthday',
        'controller' => 'index',
        'action' => 'index',
      ),
    ),

    'birthday_general' => array(
      'route' => 'birthdays/:action/*',
      'defaults' => array(
        'module' => 'birthday',
        'controller' => 'index',
        'action' => 'index',
      ),
      'reqs' => array(
        'action' => '(index|create|manage|style|tag)',
      ),
    ),
  ),
); ?>
