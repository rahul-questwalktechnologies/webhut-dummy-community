<?php return array (
  'package' => 
  array (
    'type' => 'module',
    'name' => 'gameapi',
    'version' => '4.0.0',
    'path' => 'application/modules/Gameapi',
    'title' => 'Gameapi',
    'description' => 'Game Api',
    'author' => 'Echoit',
    'callback' => 
    array (
      'class' => 'Engine_Package_Installer_Module',
    ),
    'actions' => 
    array (
      0 => 'install',
      1 => 'upgrade',
      2 => 'refresh',
      3 => 'enable',
      4 => 'disable',
    ),
    'directories' => 
    array (
      0 => 'application/modules/Gameapi',
    ),
    'files' => 
    array (
      0 => 'application/languages/en/gameapi.csv',
    ),
  ),
  'items' => array(
    'gameapi_admininfo',
    'gameapi_stockinfo',
    'gameapi_usergameinfo',
  ),
); ?>