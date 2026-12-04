<?php defined('_ENGINE') or die('Access Denied');
return array(
  'adapter' => 'mysqli',
  'params' =>
  array(
    'host' => 'localhost',
    'username' => 'root',
    'password' => '',
    'dbname' => 'webhut96_dummy_community_new',
    'charset' => 'UTF8',
    'adapterNamespace' => 'Zend_Db_Adapter',
    'showhidepassword' => NULL,
    'port' => NULL,
  ),
  'isDefaultTableAdapter' => true,
  'tablePrefix' => 'engine4_',
  'tableAdapterClass' => 'Engine_Db_Table',
);
