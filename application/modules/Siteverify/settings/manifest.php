<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteverify
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: manifest.php 2014-09-11 00:00:00 SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

return array(
    'package' =>
    array(
        'type' => 'module',
        'name' => 'siteverify',
        'version' => '6.5.0',
        'seao-seao-sku' => 'seao-siteverify',
        'path' => 'application/modules/Siteverify',
        'title' => 'Members Verification Plugin',
        'description' => 'Members Verification Plugin',
        'author' => '<a href="http://www.socialapps.tech" style="text-decoration:underline;" target="_blank">SocialApps.tech</a>',
        'thumb' => 'application/modules/Siteverify/externals/images/thumb.png',
        'copyright' => 'Copyright 2015-2016 BigStep Technologies Pvt. Ltd.',
        'actions' => array(
            'install',
            'upgrade',
            'refresh',
            'enable',
            'disable',
        ),
        'dependencies' => array(
          array(
            'type' => 'module',
            'name' => 'core',
            'minVersion' => '4.10.3p1',
          ),
        ),
        'callback' => array(
            'path' => 'application/modules/Siteverify/settings/install.php',
            'class' => 'Siteverify_Installer',
        ),
        'directories' => array(
            'application/modules/Siteverify',
        ),
        'files' => array(
            'application/languages/en/siteverify.csv',
        ),
    ),
    // Items ---------------------------------------------------------------------
    'items' => array(
        'siteverify_verify',
    ),
     // Hooks ---------------------------------------------------------------------
  'hooks' => array(
    array(
      'event' => 'onUserDeleteAfter',
      'resource' => 'Siteverify_Plugin_Core'
    )
  ),
);
?>
