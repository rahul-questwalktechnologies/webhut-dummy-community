<?php

$product_type = 'documentsv4';
$get_value = '';

$db = $this->getDb();

$file_path = APPLICATION_PATH . '/application/modules/Document/controllers/license/ilicense.php';
$is_file_exist = file_exists($file_path);

$select = new Zend_Db_Select($db);
$select
        ->from('engine4_core_settings')
        ->where('name = ?', 'document.controllersettings');
$list_key_check = $select->query()->fetchObject();
if (!empty($list_key_check) || !empty($is_file_exist)) {
    $key = $list_key_check->value;
    if (empty($is_file_exist)) {
        $keyValue = trim($key);
        $module_file_name = 'finalmoduledocumentplugin.php';
        $c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
        $oposit_url = 'http://www.socialengineaddons.com/' . $module_file_name . '?checking=' . $keyValue . '&surl=' . $c . '&type=' . $product_type;
        if (empty($get_value)) {
            $getModule = $oposit_url;
            $ch = curl_init();
            $timeout = 0;
            curl_setopt($ch, CURLOPT_URL, $getModule);
            curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, $timeout);
            ob_start();
            curl_exec($ch);
            curl_close($ch);
            $get_value = ob_get_contents();
            ob_end_clean();
        }
    } else {
        include $file_path;
    }

    $Clean_module = strrev('document');

    if (strstr($get_value, $Clean_module)) {

        $host_name = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_settings')
                ->where('name = ?', 'document.like.api');
        $list_host_check = $select->query()->fetchObject();
        if (empty($list_host_check)) {
            $db->insert('engine4_core_settings', array(
                'name' => 'document.like.api',
                'value' => 1,
            ));
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_modules')
                ->where('name = ?', 'document');
        $doc_module_check = $select->query()->fetchObject();
        if (!empty($doc_module_check)) {
            $suggestion_version = $doc_module_check->version;
            if ($suggestion_version < '4.1.0') {
                $select = new Zend_Db_Select($db);
                $select
                        ->from('engine4_core_settings')
                        ->where('name = ?', 'documentsv4.navi.auth');
                $doc_variable_check = $select->query()->fetchObject();
                if (empty($doc_variable_check)) {
                    $db->insert('engine4_core_settings', array(
                        'name' => 'documentsv4.navi.auth',
                        'value' => 1,
                    ));
                }
            }
        }

        $product_values_array = array(
            'host_att' => $host_name,
            'auth_att' => 1,
            'is_att' => 1
        );
        $product_values_serialize = serialize($product_values_array);
        $product_values_encode = convert_uuencode($product_values_serialize);

        if (empty($is_file_exist)) {
            $select = new Zend_Db_Select($db);
            $select
                    ->from('engine4_seaocores')
                    ->where('module_name = ?', 'document');
            $check_module = $select->query()->fetchObject();
            if (empty($check_module)) {
                $db->insert('engine4_seaocores', array(
                    'module_name' => $PRODUCT_TYPE,
                    'title' => $PLUGIN_TITLE,
                    'description' => $PRODUCT_DESCRIPTION,
                    'version' => $PLUGIN_VERSION,
                    'is_installed' => 1,
                    'category' => $PLUGIN_CATEGORY,
                    'ptype' => $PRODUCT_TYPE,
                ));
                $module_auth = 0;
            } else {
                $db->update('engine4_seaocores', array(
                    'is_installed' => 1
                        ), array('module_name =?' => $PRODUCT_TYPE));
            }
        }

        $select = new Zend_Db_Select($db);
        $select
                ->from('engine4_core_settings')
                ->where('name = ?', 'document.scribd.like');
        $list_host_check = $select->query()->fetchObject();
        if (empty($list_host_check)) {
            $db->insert('engine4_core_settings', array(
                'name' => 'document.scribd.like',
                'value' => $product_values_encode,
            ));
        } else {
            $db->update('engine4_core_settings', array(
                'value' => $product_values_encode
                    ), array('name =?' => 'document.scribd.like'));
        }
    }
}
?>