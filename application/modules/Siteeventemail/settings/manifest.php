<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventemail
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: manifest.php 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
return array(
    'package' =>
    array(
        'type' => 'module',
        'name' => 'siteeventemail',
        'version' => '6.5.0p1',
        'path' => 'application/modules/Siteeventemail',
        'title' => 'Advanced Events - Event Reminders Extension',
        'description' => 'Advanced Events - Event Reminders Extension',
        'author' => '<a href="http://www.socialapps.tech" style="text-decoration:underline;" target="_blank">SocialApps.tech</a>',
        'date' => 'Thursday, 2014-01-02 00:00:00Z',
        'callback' =>
        array(
            'path' => 'application/modules/Siteeventemail/settings/install.php',
            'class' => 'Siteeventemail_Installer',
        ),
        'actions' =>
        array(
            0 => 'install',
            1 => 'upgrade',
            2 => 'refresh',
            3 => 'enable',
            4 => 'disable',
        ),
        'directories' =>
        array(
            0 => 'application/modules/Siteeventemail',
        ),
        'files' =>
        array(
            0 => 'application/languages/en/siteeventemail.csv',
        ),
    ),
);
