<?php
return array(
  'package' => array(
    'type' => 'module',
    'name' => 'sitegifplayer',
    'seao-sku' => 'seao-sitegifplayer',
    'version' => '6.5.0',
    'path' => 'application/modules/Sitegifplayer',
    'title' => 'GIF Player Plugin',
    'description' => 'GIF Player Plugin',
    'author' => '<a href="http://www.socialapps.tech" style="text-decoration:underline;" target="_blank">SocialApps.tech</a>',
    'thumb' => 'application/modules/Sitegifplayer/externals/images/thumb.png',
    'callback' => array(
      'path' => 'application/modules/Sitegifplayer/settings/install.php',
      'class' => 'Sitegifplayer_Installer',
    ),
    'dependencies' => array(
      array(
        'type' => 'module',
        'name' => 'core',
        'minVersion' => '6.0.0',
      ),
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
      0 => 'application/modules/Sitegifplayer',
    ),
    'files' => array(
      0 => 'gif.php'
    ),
  ),
  // Hooks ---------------------------------------------------------------------
  'hooks' => array(
    array(
      'event' => 'onStorageFileCreateAfter',
      'resource' => 'Sitegifplayer_Plugin_Core',
    ),
    array(
      'event' => 'onStorageFileUpdateAfter',
      'resource' => 'Sitegifplayer_Plugin_Core',
    ),
    array(
      'event' => 'onRenderNestedcomment',
      'resource' => 'Sitegifplayer_Plugin_Core',
    ),
    array(
      'event' => 'onRenderNestedcommentFeeds',
      'resource' => 'Sitegifplayer_Plugin_Core',
    ),
  ),
  // Items ---------------------------------------------------------------------
  'items' => array(
    'sitegifplayer_photo',
  ),
//Composer--------------------------------------------------------------------------------
  'composer' => array(
    'gifPhoto' => array(
      'script' => array('_composeGif.tpl', 'sitegifplayer'),
      'plugin' => 'Sitegifplayer_Plugin_Composer_GifPhoto',
      'auth' => array('sitegifplayer', 'allow_gif_feed'),
    ),
  )
);
?>
