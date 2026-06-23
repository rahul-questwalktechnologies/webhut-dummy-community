<?php

/**
 * @version     $Id: engineFunctions.php 2018-06-20 00:04:31Z $
 * @copyright   Copyright (c) 2006-2020 Webligo Developments
 * @license     http://www.socialengine.com/license/
 */



function engine_array_filter($array = array(), $callback = null, int $mode = 0) {
  if(is_countable($array) && count($array) > 0)
    return array_filter($array,$callback,$mod);
  else 
    return array();
}

function engine_array_intersect($array1 = array(), $array2 = array()) {
  if(is_countable($array1) && count($array1) > 0 && is_countable($array2) && count($array2) > 0)
    return array_intersect($array1, $array2);
  elseif(is_countable($array1) && count($array1) > 0) 
    return array_intersect($array1);
  elseif(is_countable($array2) && count($array2) > 0)
    return array_intersect($array2);
  else
    return array();
}

function engine_array_diff($array1 = array(), $array2 = array()) {
  if(is_countable($array1) && count($array1) > 0 && is_countable($array2) && count($array2) > 0)
    return array_diff($array1, $array2);
  elseif(is_countable($array1) && count($array1) > 0) 
    return array_diff($array1);
  elseif(is_countable($array2) && count($array2) > 0)
    return array_diff($array2);
  else
    return array();
}

function engine_array_key_exists($array1 = array(), $array2 = array()) {
  if(is_countable($array1) && count($array1) > 0 && is_countable($array2) && count($array2) > 0)
    return array_key_exists($array1, $array2);
  else
    return array();
}

function engine_array_chunk($array1 = array(), $length = 0, $preserve_keys = false) {
  if(is_countable($array1) && count($array1) >= 1 && $length != 0)
    return array_chunk($array1, $length, $preserve_keys);
  elseif(is_countable($array1) && count($array1) > 0)
    return $array1;
  else
    return array();
}

function engine_array_diff_key($array1 = array(), $array2 = array()) {
  if(is_countable($array1) && count($array1) > 0 && is_countable($array2) && count($array2) > 0)
    return array_diff_key($array1, $array2);
  elseif(is_countable($array1) && count($array1) > 0) 
    return array_diff_key($array1);
  elseif(is_countable($array2) && count($array2) > 0)
    return array_diff_key($array2);
  else
    return array();
}

function engine_array_intersect_key($array1 = array(), $array2 = array()) {
  if(is_countable($array1) && count($array1) > 0 && is_countable($array2) && count($array2) > 0)
    return array_intersect_key($array1, $array2);
  elseif(is_countable($array1) && count($array1) > 0) 
    return array_intersect_key($array1);
  elseif(is_countable($array2) && count($array2) > 0)
    return array_intersect_key($array2);
  else
    return array();
}

function engine_array_combine($keys = array(), $values = array()) {
  if(is_countable($keys) && count($keys) > 0 && is_countable($values) && count($values) > 0)
    if (count($keys) == count($values))
      return array_combine($keys, $values);
    else
      return array();
  else
    return array();
}

function engine_array_map($key = "", $array = array()) {
  return array_map($key, $array);
}

function engine_array_merge($array1 = array(), $array2 = array()) {
  if(is_countable($array1) && count($array1) > 0 && is_countable($array2) && count($array2) > 0)
    return array_merge($array1, $array2);
  elseif(is_countable($array1) && count($array1) > 0) 
    return $array1;
  elseif(is_countable($array2) && count($array2) > 0)
    return $array2;
  else
    return array();
}