<?php
defined('_ENGINE') or die('Access Denied');
require_once APPLICATION_PATH . '/application/libraries/Engine/Cache/Directory.php';
return array (
  'default_backend' => 'File',
  'frontend' => 
  array (
    'core' => 
    array (
      'automatic_serialization' => true,
      'cache_id_prefix' => 'Engine4_',
      'lifetime' => '300',
      'caching' => true,
      'gzip' => true,
    ),
  ),
  'backend' => 
  array (
    'File' => 
    array (
      'file_locking' => true,
      'cache_dir' => Engine_Cache_Directory::resolve(),
    ),
  ),
  'default_file_path' => Engine_Cache_Directory::resolve(),
); ?>
