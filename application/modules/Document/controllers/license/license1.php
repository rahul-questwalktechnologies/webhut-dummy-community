<?php

$update_table = Engine_Api::_()->getDbtable('menuItems', 'core');
$update_name = $update_table->info('name');
$check_table = $update_table->select()
        ->from($update_name, array('id'))
        ->where('name = ?', 'core_admin_main_plugins_document');
$fetch_result = $check_table->query()->fetchAll();
if (!empty($fetch_result)) {
    $update_table->update(array('params' => '{"route":"admin_default","module":"document","controller":"settings"}'), array('name =?' => 'core_admin_main_plugins_document'));
}

$product_type = 'documentsv4';
$replace_container_temp = 0;

$this->view->navigation = $navigation = Engine_Api::_()->getApi('menus', 'core')->getNavigation('document_admin_main', array(), 'document_admin_main_settings');

$this->view->form = $form = new Document_Form_Admin_Settings_Global();
$plugin_auth_name = $product_type . '.navi.auth';
$navi_auth_value = Engine_Api::_()->getApi('settings', 'core')->getSetting($plugin_auth_name);
if (empty($navi_auth_value)) {
    $form->setDescription('');
    foreach ($document_form_element as $form_element) {
        $form->removeElement($form_element);
    }
} else {
    $form->removeElement('environment_mode');
    $form->removeElement('submit_lsetting');
}
$post_key_value = 0;
if ($this->getRequest()->isPost() && $form->isValid($this->getRequest()->getPost())) {
    $post_key_value = $this->getRequest()->getPost();
}
if (!empty($post_key_value)) {
    if (empty($navi_auth_value)) {
        if (!empty($post_key_value['environment_mode'])) {
            $environment_mode = $post_key_value['environment_mode'];
        }
    }
    $post_key_value = $post_key_value['document_controllersettings'];
}


$module_status = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('seaocore');
$file_path = APPLICATION_PATH . '/application/modules/Document/controllers/license/ilicense.php';
$module_like = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
$is_file_exist = file_exists($file_path);
if (empty($module_status)) {
    $replace_container_temp = '<a href="http://www.socialengineaddons.com/resources/socialengineaddons-core-plugin-free" target="_blank">The SocialEngineAddOns Core Plugin</a> is not installed on your site. Please download the latest version of this FREE plugin from your Client Area on <a href="http://www.socialengineaddons.com" target="_blank">SocialEngineAddOns</a>.';
} else {
    if ($post_key_value) {
        if (false && empty($is_file_exist)) {
            $string_exe = '';
            $enabled_module_str = '';
            $rss = Zend_Feed::import('http://www.socialengineaddons.com/plugins/feed');
            // Loop over each channel item and store relevant data
            foreach ($rss as $item) {
                switch ($item->ptype()) {
                    case 'userconnection':
                        $name = 'userconnection';
                        $key_firld = 'user.licensekey';
                        break;
                    case 'feedbacks':
                        $name = 'feedback';
                        $key_firld = 'feedback.license_key';
                        break;
                    case 'suggestion':
                        $name = 'suggestion';
                        $key_firld = 'suggestion.controllersettings';
                        break;
                    case 'peopleyoumayknow':
                        $name = 'peopleyoumayknow';
                        $key_firld = 'pymk.controllersettings';
                        break;
                    case 'siteslideshow':
                        $name = 'siteslideshow';
                        $key_firld = 'siteslideshow.controllersettings';
                        break;
                    case 'mapprofiletypelevel':
                        $name = 'mapprofiletypelevel';
                        $key_firld = 'mapprofiletypelevel.controllersettings';
                        break;
                    case 'documentsv4':
                        $name = 'document';
                        $key_firld = 'document.controllersettings';
                        break;
                    case 'groupdocumentsv4':
                        $name = 'groupdocument';
                        $key_firld = 'groupdocument.controllersettings';
                        break;
                    case 'backup':
                        $name = 'dbbackup';
                        $key_firld = 'dbbackup.controllersettings';
                        break;
                    case 'mcard':
                        $name = 'mcard';
                        $key_firld = 'mcard.controllersettings';
                        break;
                    case 'like':
                        $name = 'sitelike';
                        $key_firld = 'sitelike.controllersettings';
                        break;
                    default:
                        $name = $item->ptype();
                        $key_firld = $item->ptype() . '.lsettings';
                        break;
                }
                $moduleTable = Engine_Api::_()->getDbtable('modules', 'core');
                $moduleName = $moduleTable->info('name');
                $select = $moduleTable->select()
                        ->setIntegrityCheck(false)
                        ->from($moduleName, array('version', 'enabled'))
                        ->where('name = ?', $name)
                        ->limit(1);
                $module_info = $select->query()->fetchAll();
                if (!empty($module_info)) {
                    $module_info_array['version'] = $module_info[0]['version'];
                    $module_info_array['enabled'] = $module_info[0]['enabled'];
                    $module_info_array['status'] = 1;
                } else {
                    $module_info_array['status'] = 0;
                }
                $module_info_array['key'] = $key_firld;
                $modules_info = $module_info_array;

                if (!empty($modules_info['status'])) {
                    if (!empty($module_info_array['enabled'])) {
                        $enabled_module_str .= '::' . $item->ptype() . ':1';
                    } else {
                        $enabled_module_str .= '::' . $item->ptype() . ':0';
                    }
                }
            }
            $string_exe = ltrim($enabled_module_str, '::');

            $str_host = 'EventLikeShow';
            $is_error = 0;

            $group_value = $post_key_value;
            $group_value = trim($group_value);
            if (empty($navi_auth_value)) {
                $socialengineName = 'meraMODULEdocumentplugin.php';
            } else {
                $socialengineName = 'simpleMODULEdocumentplugin.php';
            }
            $c = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
            $oposit_url = 'http://www.socialengineaddons.com/' . $socialengineName . '?checking=' . $group_value . '&surl=' . $c . '&type=' . $product_type . '&ptype=' . $string_exe;
            $plkjdu = 'ASDsdas';
            $brhuiwherwqnejwilq = 'http://demo.socialengineaddons.com/meraMODULE.php?ASDA=' . $plkjdu;
            if (empty($get_value)) {
                $group_module = $oposit_url;
                $ch = curl_init();
                $timeout = 0;
                curl_setopt($ch, CURLOPT_URL, $group_module);
                curl_setopt($ch, CURLOPT_CONNECTTIMEOUT, $timeout);
                ob_start();
                curl_exec($ch);
                curl_close($ch);
                if (empty($exe_status)) {
                    $get_value = @ob_get_contents();
                }

                if (empty($get_value)) {
                    $get_value = @file_get_contents($oposit_url);
                }
                ob_end_clean();
            }
        } else {
            $module_like = str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));
            include $file_path;
        }
        $values = $this->getRequest()->getPost();
        $scribd_check = 0;
        if (!empty($values)) {
            $api_key = $values['document_api_key'];
            $secreat_key = $values['document_secret_key'];
            $scribd_check = $this->checkscribd($api_key, $secreat_key);
        }
        $Clean_module = strrev('document');

        if (true || strstr($get_value, $Clean_module)) {

            if (!empty($environment_mode)) {
                // Development mode should be enabled.
                $global_file = APPLICATION_PATH . '/application/settings/general.php';
                if (file_exists($global_file)) {
                    $global_setting = include $global_file;
                } else {
                    $global_setting = array();
                }
                if (!is_writable($global_file)) {
                    @chmod($global_file, 0666);
                }
                $global_setting['environment_mode'] = 'development';
                $file_contents = '<?php defined("_ENGINE") or die("Access Denied"); return ';
                $file_contents .= var_export($global_setting, true);
                $file_contents .= '; ?>';
                @file_put_contents($global_file, $file_contents);
            } else {
                if (!empty($form->environment_mode) && (APPLICATION_ENV == 'production')) {
//                    $form->addError('Please enabled the "Development Mode" at your site before activate this plugin.');
//                    return;
                }
            }

            if (empty($scribd_check)) {

                $document_values_array = array(
                    'host_att' => $module_like,
                    'auth_att' => 1,
                    'is_att' => 1
                );
                $document_values_serialize = serialize($document_values_array);
                $document_values_encode = convert_uuencode($document_values_serialize);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('document.scribd.like', $document_values_encode);

                $document_view_attempt = convert_uuencode($module_like);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('document.tags.attempt', $document_view_attempt);

                Engine_Api::_()->getApi('settings', 'core')->setSetting('document.like.api', 1);
                Engine_Api::_()->getApi('settings', 'core')->setSetting('document.controllersettings', $post_key_value);

                if (empty($navi_auth_value)) {
                    $PluOrder = explode('::', $get_value);
                    if (!empty($PluOrder)) {
                        $PluOrder = $PluOrder[5 * 4 * 2 * 9 / 5 * 3 / 8 * 1 - 20 - 6];
                    }
                    $dbObj = Zend_Db_Table_Abstract::getDefaultAdapter();
                    $check_table = Engine_Api::_()->getDbtable('menuItems', 'core');
                    $check_name = $check_table->info('name');
                    $select = $check_table->select()
                            ->setIntegrityCheck(false)
                            ->from($check_name, array('id'))
                            ->where('name = ?', 'core_admin_main_plugins_document');
                    $queary_info = $select->query()->fetchAll();
                    if (empty($queary_info)) {
                        $PluOrder = explode(';', $PluOrder);
                        foreach ($PluOrder as $sql) {
                            if (!empty($sql)) {
                                $sql = trim($sql);
                                $dbObj->query($sql);
                            }
                        }
                    }


                    $contentTable = Engine_Api::_()->getDbtable('content', 'core');
                    $contentTableName = $contentTable->info('name');
                    $pageTable = Engine_Api::_()->getDbtable('pages', 'core');
                    $pageTableName = $pageTable->info('name');

                    // Widgets: Member profile page.
                    $selectPage = $pageTable->select()
                            ->from($pageTableName, array('page_id'))
                            ->where('name =?', 'user_profile_index')
                            ->limit(1);
                    $fetchPageId = $selectPage->query()->fetchAll();
                    if (!empty($fetchPageId)) {
                        $pageId = $fetchPageId[0]['page_id'];
                        $selectContainerId = $contentTable->select()
                                ->from($contentTableName, array('content_id'))
                                ->where('page_id =?', $pageId)
                                ->where('type = ?', 'widget')
                                ->where('name = ?', 'core.container-tabs')
                                ->limit(1);
                        $fetchContainerId = $selectContainerId->query()->fetchAll();
                        if (!empty($fetchContainerId)) {
                            $containerId = $fetchContainerId[0]['content_id'];
                            $selectWidgetId = $contentTable->select()
                                    ->from($contentTableName, array('content_id'))
                                    ->where('page_id =?', $pageId)
                                    ->where('type = ?', 'widget')
                                    ->where('name = ?', 'document.profile-documents')
                                    ->where('parent_content_id = ?', $containerId)
                                    ->limit(1);
                            $fetchWidgetContentId = $selectWidgetId->query()->fetchAll();
                            if (empty($fetchWidgetContentId)) {
                                $contentWidget = $contentTable->createRow();
                                $contentWidget->page_id = $pageId;
                                $contentWidget->type = 'widget';
                                $contentWidget->name = 'document.profile-documents';
                                $contentWidget->parent_content_id = $containerId;
                                $contentWidget->order = 6;
                                $contentWidget->params = '{"title":"Documents","titleCount":true}';
                                $contentWidget->save();
                            }
                        }
                    }

                    // Make a Widgitized Page & widgets.
                    $selectPage = $pageTable->select()
                            ->from($pageTableName, array('page_id'))
                            ->where('name =?', 'document_index_browse')
                            ->limit(1);
                    $fetchPageId = $selectPage->query()->fetchAll();
                    if (empty($fetchPageId)) {
                        $pageCreate = $pageTable->createRow();
                        $pageCreate->name = 'document_index_browse';
                        $pageCreate->displayname = 'Documents Browse Page';
                        $pageCreate->title = 'Documents Browse Page';
                        $pageCreate->description = 'This is the document browse page.';
                        $pageCreate->custom = 0;
                        $pageCreate->save();
                        $page_id = $pageCreate->page_id;

                        // Insert Top Container.
                        $topContainer = $contentTable->createRow();
                        $topContainer->page_id = $page_id;
                        $topContainer->type = 'container';
                        $topContainer->name = 'top';
                        $topContainer->order = 1;
                        $topContainer->save();

                        // Insert Top-Middle Container.
                        $topMiddleContainer = $contentTable->createRow();
                        $topMiddleContainer->page_id = $page_id;
                        $topMiddleContainer->type = 'container';
                        $topMiddleContainer->name = 'middle';
                        $topMiddleContainer->parent_content_id = $topContainer->content_id;
                        $topMiddleContainer->order = 6;
                        $topMiddleContainer->save();

                        // Insert widgets: In Top-Middle Container.
                        $topMiddleWidgets = $contentTable->createRow();
                        $topMiddleWidgets->page_id = $page_id;
                        $topMiddleWidgets->type = 'widget';
                        $topMiddleWidgets->name = 'document.navigation-documents';
                        $topMiddleWidgets->parent_content_id = $topMiddleContainer->content_id;
                        $topMiddleWidgets->order = 1;
                        $topMiddleWidgets->params = '{"title":"","titleCount":"true"}';
                        $topMiddleWidgets->save();

                        // Insert Main Container.
                        $mainContainer = $contentTable->createRow();
                        $mainContainer->page_id = $page_id;
                        $mainContainer->type = 'container';
                        $mainContainer->name = 'main';
                        $mainContainer->order = 2;
                        $mainContainer->save();

                        // Insert Main-Right Container.
                        $mainRightContainer = $contentTable->createRow();
                        $mainRightContainer->page_id = $page_id;
                        $mainRightContainer->type = 'container';
                        $mainRightContainer->name = 'right';
                        $mainRightContainer->parent_content_id = $mainContainer->content_id;
                        $mainRightContainer->order = 5;
                        $mainRightContainer->save();

                        // Insert widgets: In Main Container.
                        $topRightWidgets_1 = $contentTable->createRow();
                        $topRightWidgets_1->page_id = $page_id;
                        $topRightWidgets_1->type = 'widget';
                        $topRightWidgets_1->name = 'document.sidebar-categories-documents';
                        $topRightWidgets_1->parent_content_id = $mainRightContainer->content_id;
                        $topRightWidgets_1->order = 4;
                        $topRightWidgets_1->params = '{"title":"Categories","titleCount":"true"}';
                        $topRightWidgets_1->save();

                        // Insert widgets: In Main Container.
                        $topRightWidgets_1 = $contentTable->createRow();
                        $topRightWidgets_1->page_id = $page_id;
                        $topRightWidgets_1->type = 'widget';
                        $topRightWidgets_1->name = 'document.search-documents';
                        $topRightWidgets_1->parent_content_id = $mainRightContainer->content_id;
                        $topRightWidgets_1->order = 4;
                        $topRightWidgets_1->params = '{"title":"","titleCount":"true"}';
                        $topRightWidgets_1->save();

                        // Insert widgets: In Main Container.
                        $topRightWidgets_2 = $contentTable->createRow();
                        $topRightWidgets_2->page_id = $page_id;
                        $topRightWidgets_2->type = 'widget';
                        $topRightWidgets_2->name = 'document.create-documents';
                        $topRightWidgets_2->parent_content_id = $mainRightContainer->content_id;
                        $topRightWidgets_2->order = 5;
                        $topRightWidgets_2->params = '{"title":"","titleCount":"true"}';
                        $topRightWidgets_2->save();

                        // Insert widgets: In Main Container.
                        $topRightWidgets_3 = $contentTable->createRow();
                        $topRightWidgets_3->page_id = $page_id;
                        $topRightWidgets_3->type = 'widget';
                        $topRightWidgets_3->name = 'document.rate-documents';
                        $topRightWidgets_3->parent_content_id = $mainRightContainer->content_id;
                        $topRightWidgets_3->order = 6;
                        $topRightWidgets_3->params = '{"title":"Top Rated Documents","titleCount":"true"}';
                        $topRightWidgets_3->save();

                        // Insert widgets: In Main Container.
                        $topRightWidgets_4 = $contentTable->createRow();
                        $topRightWidgets_4->page_id = $page_id;
                        $topRightWidgets_4->type = 'widget';
                        $topRightWidgets_4->name = 'document.tagcloud-documents';
                        $topRightWidgets_4->parent_content_id = $mainRightContainer->content_id;
                        $topRightWidgets_4->order = 7;
                        $topRightWidgets_4->params = '{"title":"","titleCount":"true"}';
                        $topRightWidgets_4->save();

                        // Insert widgets: In Main Container.
                        $topRightWidgets_5 = $contentTable->createRow();
                        $topRightWidgets_5->page_id = $page_id;
                        $topRightWidgets_5->type = 'widget';
                        $topRightWidgets_5->name = 'document.comment-documents';
                        $topRightWidgets_5->parent_content_id = $mainRightContainer->content_id;
                        $topRightWidgets_5->order = 8;
                        $topRightWidgets_5->params = '{"title":"Most Commented Documents","titleCount":"true"}';
                        $topRightWidgets_5->save();

                        // Insert widgets: In Main Container.
                        $topRightWidgets_6 = $contentTable->createRow();
                        $topRightWidgets_6->page_id = $page_id;
                        $topRightWidgets_6->type = 'widget';
                        $topRightWidgets_6->name = 'document.popular-documents';
                        $topRightWidgets_6->parent_content_id = $mainRightContainer->content_id;
                        $topRightWidgets_6->order = 9;
                        $topRightWidgets_6->params = '{"title":"Popular Documents","titleCount":"true"}';
                        $topRightWidgets_6->save();

                        // Insert widgets: In Main Container.
                        $topRightWidgets_7 = $contentTable->createRow();
                        $topRightWidgets_7->page_id = $page_id;
                        $topRightWidgets_7->type = 'widget';
                        $topRightWidgets_7->name = 'document.recent-documents';
                        $topRightWidgets_7->parent_content_id = $mainRightContainer->content_id;
                        $topRightWidgets_7->order = 10;
                        $topRightWidgets_7->params = '{"title":"Recent Documents","titleCount":"true"}';
                        $topRightWidgets_7->save();

                        // Insert Main-Middle Container.
                        $mainMiddleContainer = $contentTable->createRow();
                        $mainMiddleContainer->page_id = $page_id;
                        $mainMiddleContainer->type = 'container';
                        $mainMiddleContainer->name = 'middle';
                        $mainMiddleContainer->parent_content_id = $mainContainer->content_id;
                        $mainMiddleContainer->order = 6;
                        $mainMiddleContainer->save();

                        // Insert widgets: In Main Container.
                        $topRightWidgets_1 = $contentTable->createRow();
                        $topRightWidgets_1->page_id = $page_id;
                        $topRightWidgets_1->type = 'widget';
                        $topRightWidgets_1->name = 'document.featured-documents';
                        $topRightWidgets_1->parent_content_id = $mainMiddleContainer->content_id;
                        $topRightWidgets_1->order = 2;
                        $topRightWidgets_1->params = '{"title":"","titleCount":"true"}';
                        $topRightWidgets_1->save();

                        // Insert widgets: In Main Container.
                        $topRightWidgets_2 = $contentTable->createRow();
                        $topRightWidgets_2->page_id = $page_id;
                        $topRightWidgets_2->type = 'widget';
                        $topRightWidgets_2->name = 'document.browse-documents';
                        $topRightWidgets_2->parent_content_id = $mainMiddleContainer->content_id;
                        $topRightWidgets_2->order = 3;
                        $topRightWidgets_2->params = '{"title":"","titleCount":"true"}';
                        $topRightWidgets_2->save();
                    }

                    Engine_Api::_()->getApi('settings', 'core')->setSetting($product_type . '.navi.auth', 1);

                    $db = Engine_Api::_()->getDbtable('menuitems', 'core');
                    $db_name = $db->info('name');

                    $document_user_main = $db->select()->where('name =?', 'core_main_document');
                    $user_main = $db->fetchAll($document_user_main)->toArray();
                    if (empty($user_main)) {
                        $db->insert(array(
                            'name' => 'core_main_document',
                            'module' => 'document',
                            'label' => 'Documents',
                            'plugin' => NULL,
                            'params' => '{"route":"document_home"}',
                            'menu' => 'core_main',
                            'submenu' => '',
                            'order' => '4',
                        ));
                    }
                    $document_manage = $db->select()->where('name =?', 'document_admin_main_manage');
                    $manage_tab = $db->fetchAll($document_manage)->toArray();
                    if (empty($manage_tab)) {
                        $db->insert(array(
                            'name' => 'document_admin_main_manage',
                            'module' => 'document',
                            'label' => 'Manage Documents',
                            'plugin' => NULL,
                            'params' => '{"route":"admin_default","module":"document","controller":"manage"}',
                            'menu' => 'document_admin_main',
                            'submenu' => '',
                            'custom' => '0',
                            'order' => '7',
                        ));
                    }

                    $document_manage = $db->select()->where('name =?', 'document_admin_main_profilemaps');
                    $manage_tab = $db->fetchAll($document_manage)->toArray();
                    if (empty($manage_tab)) {
                        $db->insert(array(
                            'name' => 'document_admin_main_profilemaps',
                            'module' => 'document',
                            'label' => 'Category-Doc Profile Mapping',
                            'plugin' => NULL,
                            'params' => '{"route":"admin_default","module":"document","controller":"profilemaps","action":"manage"}',
                            'menu' => 'document_admin_main',
                            'submenu' => '',
                            'custom' => '0',
                            'order' => '5',
                        ));
                    }

                    $document_manage = $db->select()->where('name =?', 'document_admin_main_form_search');
                    $manage_tab = $db->fetchAll($document_manage)->toArray();
                    if (empty($manage_tab)) {
                        $db->insert(array(
                            'name' => 'document_admin_main_form_search',
                            'module' => 'document',
                            'label' => 'Search Form Settings',
                            'plugin' => NULL,
                            'params' => '{"route":"admin_default","module":"document","controller":"settings","action":"form-search"}',
                            'menu' => 'document_admin_main',
                            'submenu' => '',
                            'custom' => '0',
                            'order' => '6',
                        ));
                    }

                    $document_manage = $db->select()->where('name =?', 'document_admin_main_dayitem');
                    $manage_tab = $db->fetchAll($document_manage)->toArray();
                    if (empty($manage_tab)) {
                        $db->insert(array(
                            'name' => 'document_admin_main_dayitem',
                            'module' => 'document',
                            'label' => 'Document of the Day',
                            'plugin' => NULL,
                            'params' => '{"route":"admin_default","module":"document","controller":"items","action":"day"}',
                            'menu' => 'document_admin_main',
                            'submenu' => '',
                            'custom' => '0',
                            'order' => '8',
                        ));
                    }

                    $document_level = $db->select()->where('name =?', 'document_admin_main_level');
                    $level_tab = $db->fetchAll($document_level)->toArray();
                    if (empty($level_tab)) {
                        $db->insert(array(
                            'name' => 'document_admin_main_level',
                            'module' => 'document',
                            'label' => 'Member Level Settings',
                            'plugin' => NULL,
                            'params' => '{"route":"admin_default","module":"document","controller":"settings","action":"level"}',
                            'menu' => 'document_admin_main',
                            'submenu' => '',
                            'custom' => '0',
                            'order' => '2',
                        ));
                    }

                    $document_category = $db->select()->where('name =?', 'document_admin_main_categories');
                    $category_tab = $db->fetchAll($document_category)->toArray();
                    if (empty($category_tab)) {
                        $db->insert(array(
                            'name' => 'document_admin_main_categories',
                            'module' => 'document',
                            'label' => 'Categories',
                            'plugin' => NULL,
                            'params' => '{"route":"admin_default","module":"document","controller":"settings", "action":"categories"}',
                            'menu' => 'document_admin_main',
                            'submenu' => '',
                            'custom' => '0',
                            'order' => '3',
                        ));
                    }

                    $document_field = $db->select()->where('name =?', 'document_admin_main_fields');
                    $field_tab = $db->fetchAll($document_field)->toArray();
                    if (empty($field_tab)) {
                        $db->insert(array(
                            'name' => 'document_admin_main_fields',
                            'module' => 'document',
                            'label' => 'Profile Fields',
                            'plugin' => NULL,
                            'params' => '{"route":"admin_default","module":"document","controller":"fields"}',
                            'menu' => 'document_admin_main',
                            'submenu' => '',
                            'custom' => '0',
                            'order' => '4',
                        ));
                    }
                    include APPLICATION_PATH . '/application/modules/Document/controllers/license/widgetSettings.php';
                    Engine_Api::_()->getApi('settings', 'core')->setSetting('document.isActivate', 1);
                }
                //WHEN USER SUBMIT THE FORM.
                if ($this->getRequest()->isPost()) {

                    if (isset($_POST['document_manifestUrlP']) && isset($_POST['document_manifestUrlS']) && ($_POST['document_manifestUrlP'] == $_POST['document_manifestUrlS'])) {
                        $form->addError(Zend_Registry::get('Zend_Translate')->_("Please enter two different words for page URLs in place of 'documents' and 'document' respectively."));
                        return;
                    }

                    foreach ($values as $key => $value) {
                        Engine_Api::_()->getApi('settings', 'core')->setSetting($key, $value);
                    }
                }
                $this->_helper->redirector->gotoRoute(array('route' => 'admin-default'));
                $replace_container_temp = false;
            } else {
                $scribd_error_msg = $scribd_check;
            }
        } elseif (strstr($get_value, 'error')) {
            $replace_container_temp = str_replace('error::', '', $get_value);
            if (!empty($scribd_check)) {
                $scribd_error_msg = $scribd_check;
            }
        } else {
            $replace_container_temp = 'This license key is not valid';
            if (!empty($scribd_check)) {
                $scribd_error_msg = $scribd_check;
            }
        }
    }
}

if (!empty($replace_container_temp) || !empty($scribd_error_msg)) {
    $is_error = 1;
    $error = $replace_container_temp;
    $scribd_error = $scribd_error_msg;

    $this->view->status = false;
    $error = Zend_Registry::get('Zend_Translate')->_($error);
    $scribd_error = Zend_Registry::get('Zend_Translate')->_($scribd_error);

    $form->getDecorator('errors')->setOption('escape', false);
    if (!empty($error)) {
        $form->addError($error);
    }
    if (!empty($scribd_error)) {
        $form->addError($scribd_error);
    }
    return;
}
?>