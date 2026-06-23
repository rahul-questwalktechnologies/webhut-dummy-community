<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitemenu
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 2014-05-26 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php echo $this->form->render($this); ?>

<script type="text/javascript">
    var parent_view_type = <?php echo $this->parent_view_type; ?>;
<?php if (!empty($this->countStandardNavigation)): ?>
        showMenuCheckbox();
<?php endif; ?>


    if (scriptJquery('#is_submenu-wrapper').length) {
        isSubMenuItem(<?php echo $this->depth ?>);
        if (<?php echo $this->depth ?> == 3) {
            scriptJquery('#is_submenu-wrapper').css('display','none');
        }
        getParentSubMenuItems();
    }

    var isViewByList = false;

    // SHOW/HIDE STANDARD NAVIGATION MENUS
    function showMenuCheckbox() {
        if (scriptJquery('#is_submenu-0').is(":checked")) {
            if (scriptJquery('#menu_item_view_type-1').is(":checked")) {
                if (scriptJquery('#is_sub_navigation-wrapper').length) {
                    scriptJquery('#is_sub_navigation-wrapper').css('display','block');
                    if (scriptJquery('#is_sub_navigation-1').is(":checked")) {
                        scriptJquery('#select_sub_navigation-wrapper').css('display','block');
                    } else {
                        scriptJquery('#select_sub_navigation-wrapper').css('display','none');
                    }
                }
            } else {
                if (scriptJquery('#is_sub_navigation-wrapper').length) {
                    scriptJquery('#is_sub_navigation-wrapper').css('display','none');
                    scriptJquery('#select_sub_navigation-wrapper').css('display','none');
                }
            }
        } else {
            if (scriptJquery('#is_sub_navigation-wrapper').length) {
                scriptJquery('#is_sub_navigation-wrapper').css('display','block');
                if (scriptJquery('#is_sub_navigation-1').is(":checked")) {
                    scriptJquery('#select_sub_navigation-wrapper').css('display','block');
                } else {
                    scriptJquery('#select_sub_navigation-wrapper').css('display','none');
                }
            }
        }
    }
    // SHOW/HIDE THE PARENT AND ROOT MENUS
    // DEPTH -> 1 = 3RD LEVEL, 2 = 2ND LEVEL, 3 = 1ST LEVEL

    function isSubMenuItem(depth)
    {
        if (scriptJquery('#is_submenu-1').is(":checked")) {
            if (depth == 1) {
                scriptJquery('#root_id-wrapper').css('display','block');
                scriptJquery('#parent_id-wrapper').css('display','block');
                scriptJquery('#message-wrapper').css('display','none');
                scriptJquery('#menu_item_view_type-wrapper').css('display','none');
                if (scriptJquery('#luminous_enabled_message')[0])
                    scriptJquery('#luminous_enabled_message').css('display','none');
            } else if (depth == 2) {
                scriptJquery('#root_id-wrapper').css('display','block');
                scriptJquery('#parent_id-wrapper').css('display','none');
                scriptJquery('#parent_id').val(0) ;
                scriptJquery('#message-wrapper').css('display','block');
                scriptJquery('#menu_item_view_type-wrapper').css('display','none');
                if (scriptJquery('#luminous_enabled_message').length)
                    scriptJquery('#luminous_enabled_message').css('display','none');
            } else if (depth == 3) {
                scriptJquery('#root_id-wrapper').css('display','none');
                scriptJquery('#parent_id-wrapper').css('display','none');
                scriptJquery('#root_id').val(0);
                scriptJquery('#parent_id').val(0);
                scriptJquery('#is_submenu-0').is(":checked");
                scriptJquery('#message-wrapper').css('display','block');
                scriptJquery('#menu_item_view_type-wrapper').css('display','block');
                if (scriptJquery('#luminous_enabled_message').length)
                    scriptJquery('#luminous_enabled_message').css('display','block');
            }

            // TO HIDE CONTENT AND CATEGORY WRAPPER
            scriptJquery('#content-wrapper').css('display','none');
            scriptJquery('#content_height-wrapper').css('display','none');
            scriptJquery('#content_limit-wrapper').css('display','none');
            scriptJquery('#is_title_inside-wrapper').css('display','none');
            scriptJquery('#is_category-wrapper').css('display','none');
            scriptJquery('#category_limit-wrapper').css('display','none');
            scriptJquery('#category_id-wrapper').css('display','none');
            scriptJquery('#viewby-wrapper').css('display','none');
        } else {
            scriptJquery('#root_id-wrapper').css('display','none');
            scriptJquery('#parent_id-wrapper').css('display','none');
            scriptJquery('#message-wrapper').css('display','none');
            scriptJquery('#noSubMenuMessage-wrapper').css('display','none');
            scriptJquery('#menu_item_view_type-wrapper').css('display','block');
            if (scriptJquery('#luminous_enabled_message').length)
                scriptJquery('#luminous_enabled_message').css('display','block');
            showMenuCheckbox();
        }
        isMenuItemContent();
    }

    // SHOW/HIDE THE CONTENT FIELDS
    function isMenuItemContent(flag)
    {
        if (!scriptJquery('#menu_item_view_type-1').is(":checked") && !scriptJquery('#menu_item_view_type-2').is(":checked"))
        {
            if (scriptJquery('#content-wrapper').length)
                scriptJquery('#content-wrapper').css('display','block');
            if (scriptJquery('#content_height-wrapper').length && scriptJquery('#is_submenu-0').is(":checked"))
                scriptJquery('#content_height-wrapper').css('display','block');

            if (scriptJquery('#category_id-wrapper').length) {
                if (scriptJquery("#category_id").length != 0) {
                    scriptJquery('#category_id-wrapper').css('display','block');
                    scriptJquery('#is_category-wrapper').css('display','block');
                }
            }

            if (!isViewByList) {
                viewByList(1);
            } else {
                scriptJquery('#viewby-wrapper').css('display','block');
            }
            scriptJquery('#content_limit-wrapper').css('display','block');
            scriptJquery('#is_title_inside-wrapper').css('display','block');

        } else {
            scriptJquery('#content-wrapper').css('display','none');
            scriptJquery('#content_height-wrapper').css('display','none');
            scriptJquery('#viewby-wrapper').css('display','none');
            scriptJquery('#content_limit-wrapper').css('display','none');
            scriptJquery('#is_title_inside-wrapper').css('display','none');
            scriptJquery('#is_category-wrapper').css('display','none');
            scriptJquery('#category_limit-wrapper').css('display','none');
            scriptJquery('#category_id-wrapper').css('display','none');
        }

        if (scriptJquery('#is_submenu-0').is(":checked"))
        {
            showMenuCheckbox();
        } else {
            if (parent_view_type != 0) {
                if (parent_view_type == 1 || parent_view_type == 2) {
                    scriptJquery('#content-wrapper').css('display','none');
                    scriptJquery('#content_height-wrapper').css('display','none');
                    scriptJquery('#viewby-wrapper').css('display','none');
                    scriptJquery('#content_limit-wrapper').css('display','none');
                    scriptJquery('#is_title_inside-wrapper').css('display','none');
                    scriptJquery('#is_category-wrapper').css('display','none');
                    scriptJquery('#category_limit-wrapper').css('display','none');
                    scriptJquery('#category_id-wrapper').css('display','none');
                } else {
                    scriptJquery('#content-wrapper').css('display','block');
                    if (scriptJquery('#is_submenu-0').is(":checked"))
                        scriptJquery('#content_height-wrapper').css('display','block');
                    scriptJquery('#viewby-wrapper').css('display','block');
                    scriptJquery('#content_limit-wrapper').css('display','block');
                    scriptJquery('#is_title_inside-wrapper').css('display','block');
                    viewByList(1);
                }
                if (parent_view_type == 1) {
                    if (scriptJquery('#is_sub_navigation-wrapper').length) {
                        scriptJquery('#is_sub_navigation-wrapper').css('display','block');
                        if (scriptJquery('#is_sub_navigation-1').is(":checked")) {
                            scriptJquery('#select_sub_navigation-wrapper').css('display','block');
                        } else {
                            scriptJquery('#select_sub_navigation-wrapper').css('display','none');
                        }
                    }
                } else {
                    if (scriptJquery('#is_sub_navigation-wrapper').length) {
                        scriptJquery('#is_sub_navigation-wrapper').css('display','none');
                        scriptJquery('#select_sub_navigation-wrapper').css('display','none');
                    }
                }
            }
        }

    }

    // SHOW/HIDE CONTENT CATEGORY LIMIT 
    function showCategoryLimit() {
        if (scriptJquery('#is_category-1').is(":checked") && scriptJquery('#is_category-wrapper').attr('style','display:block')) {
            scriptJquery('#category_limit-wrapper').css('display','block');
        } else {
            scriptJquery('#category_limit-wrapper').css('display','none');
        }
        if (scriptJquery('#is_category-wrapper').css('display','block')) {
            scriptJquery('#category_id-wrapper').css('display','block');
        }
    }
    //GET ALL CHILD MENUS OF PARENT MENU        
    function getParentSubMenuItems()
    {
        var parentId = scriptJquery('#root_id').val();
        var temp_depth =<?php echo $this->depth ?>;
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'admin/sitemenu/menu-settings/get-sub-menus',
            beforeSend: function () {
                scriptJquery('#noSubMenuMessage-wrapper').css('display','none');
                scriptJquery('#parent_id_backgroundimage').css('display','block');
                scriptJquery('#parent_id-wrapper').css('display','none');
            },
            data: {
                format: 'json',
                parent_id: parentId,
                main_tab_id: <?php echo $this->menuItem->id; ?>
            },
            success: function (responseJSON) {
                scriptJquery('#parent_id_backgroundimage').css('display','none');
                if (scriptJquery('#is_submenu-1').is(":checked") && temp_depth != 2) {
                    scriptJquery('#parent_id-wrapper').css('display','block');
                }
                var submenus = responseJSON.submenus;
                clear('parent_id');
                addOption(scriptJquery('#parent_id'), " ", '0');

                if (responseJSON.submenus)
                {
                    for (i = 0; i < submenus.length; i++) {
                        addOption(scriptJquery('#parent_id'), submenus[i]['label'], submenus[i]['id']);
                    }

                }
                if (scriptJquery('#parent_id-wrapper').css('display') == 'none' && scriptJquery('#is_submenu-1').is(":checked") && scriptJquery('#message-wrapper').css('display') == 'none') {
                    scriptJquery('#noSubMenuMessage-wrapper').css('display','block');
                }

<?php if (empty($this->submenu_id)) : ?>
                    scriptJquery('#parent_id').val(0);
<?php else: ?>
                    scriptJquery('#parent_id').val('<?php echo $this->submenu_id; ?>');
<?php endif; ?>

                if (scriptJquery('#is_submenu-1').is(":checked") && responseJSON.parentViewType) {
                    parent_view_type = responseJSON.parentViewType;
                    if (responseJSON.parentViewType == 1 || responseJSON.parentViewType == 2) {
                        scriptJquery('#content-wrapper').css('display','none');
                        scriptJquery('#content_height-wrapper').css('display','none');
                        scriptJquery('#viewby-wrapper').css('display','none');
                        scriptJquery('#content_limit-wrapper').css('display','none');
                        scriptJquery('#is_title_inside-wrapper').css('display','none');
                        scriptJquery('#is_category-wrapper').css('display','none');
                        scriptJquery('#category_limit-wrapper').css('display','none');
                        scriptJquery('#category_id-wrapper').css('display','none');
                    } else {
                        scriptJquery('#content-wrapper').css('display','block');
                        if (scriptJquery('#is_submenu-0').is(":checked"))
                            scriptJquery('#content_height-wrapper').css('display','block');
                        scriptJquery('#viewby-wrapper').css('display','block');
                        scriptJquery('#content_limit-wrapper').css('display','block');
                        scriptJquery('#is_title_inside-wrapper').css('display','block');
                        viewByList(1);
                    }
                    if (responseJSON.parentViewType == 1) {
                        if (scriptJquery('#is_sub_navigation-wrapper').length) {
                            scriptJquery('#is_sub_navigation-wrapper').css('display','block');
                            if (scriptJquery('#is_sub_navigation-1').is(":checked")) {
                                scriptJquery('#select_sub_navigation-wrapper').css('display','block');
                            } else {
                                scriptJquery('#select_sub_navigation-wrapper').css('display','none');
                            }
                        }
                    } else {
                        if (scriptJquery('#is_sub_navigation-wrapper').length) {
                            scriptJquery('#is_sub_navigation-wrapper').css('display','none');
                            scriptJquery('#select_sub_navigation-wrapper').css('display','none');
                        }
                    }
                }
            }
        }));

    }

    // ADD OPTIONS IN SELECTBOX PARENT SUB MENU
    function addOption(selectbox, text, value)
    {
        var optn = document.createElement("OPTION");
        optn.text = text;
        optn.value = value;
        if (optn.text != '' && optn.value != '') {
            scriptJquery('#parent_id').css('display','block');
            scriptJquery('#parent_id-label').css('display','block');
            selectbox.get(0).options.add(optn);
            // selectbox.add(optn, undefined);
        } else {
            scriptJquery('#parent_id').css('display','none');
            scriptJquery('#parent_id-label').css('display','none');
            selectbox.get(0).options.add(optn);
            // selectbox.add(optn, undefined);
        }
    }

    // REMOVE ALL THE OPTIONS FROM THE SELECTBOX        
    function clear(ddName)
    {
        for (var i = (document.getElementById(ddName).options.length - 1); i >= 0; i--)
        {
            document.getElementById(ddName).options[ i ] = null;
        }
    }

    // SHOW/HIDE MESSAGE FOR SUB MENUS
    function show_message(childCount)
    {
        if (childCount > 1)
        {
            scriptJquery('#parent_id-wrapper').css('display','none');
            scriptJquery('#message-wrapper').css('display','block');
        }
        else
        {
            scriptJquery('#message-wrapper').css('display','none');
            scriptJquery('#parent_id-wrapper').css('display','block');
        }
    }

    // GET POPULARITY CRITERIA
    function viewByList(flag)
    {
        isViewByList = true;
        var request = scriptJquery.ajax({
            url: en4.core.baseUrl + 'admin/sitemenu/menu-settings/get-option-list',
            beforeSend: function () {
                scriptJquery('#viewby-wrapper').css('display','none');
                scriptJquery('#viewby_backgroundimage').css('display','block');
                scriptJquery('#is_category-wrapper').css('display','none');
                scriptJquery('#category_id-wrapper').css('display','none');
            },
            data: {
                format: 'json',
                moduleId: scriptJquery('#content').val()
            },
            success: function (responseJSON) {
                scriptJquery('#viewby_backgroundimage').css('display','none');
                var modules = responseJSON.modules;
                if (modules != 'null') {
                    //clear('viewby');
                    scriptJquery('#viewby').empty()
                    addViewBy(scriptJquery('#viewby'), " ", '0');
                    if (!scriptJquery('#menu_item_view_type-1').is(":checked") && !scriptJquery('#menu_item_view_type-2').is(":checked")) {
                        if (scriptJquery('#content-wrapper').length)
                            scriptJquery('#content-wrapper').css('display','block');
                        if (scriptJquery('#content_height-wrapper').length && (scriptJquery('#is_submenu-0').is(":checked")))
                            scriptJquery('#content_height-wrapper').css('display','block');

                        scriptJquery('#is_category-wrapper').css('display','none');
                        scriptJquery('#category_limit-wrapper').css('display','none');
                        scriptJquery('#category_id-wrapper').css('display','none');
                        scriptJquery('#content_limit-wrapper').css('display','block');
                        scriptJquery('#is_title_inside-wrapper').css('display','block');
                    }

                    scriptJquery('#viewby-wrapper').css('display','block');
                    scriptJquery('#viewby-label').css('display','block');
                    for (var key in modules) {
                        if (modules.hasOwnProperty(key))
                        {
                            addViewBy(scriptJquery('#viewby'), modules[key], key);
                        }
                    }
                }

<?php if (empty($this->viewby_value)) : ?>
                    scriptJquery('#viewby').val(0);
<?php else: ?>
                    scriptJquery('#viewby').val('<?php echo $this->viewby_value; ?>');
<?php endif; ?>
                var is_category = responseJSON.is_category;
                if (is_category == 1) {
                    scriptJquery('#is_category-wrapper').css('display','block');
                    showCategoryLimit();
                    if (responseJSON.categoryArray) {
                        var categoryArray = responseJSON.categoryArray;
                        scriptJquery('#category_id-wrapper').css('display','block');
                        //clear('category_id');
                        scriptJquery('#category_id').empty();
                        addCategory(scriptJquery('#category_id'), "", '0');
                        categoryArray.forEach(function (item, index) {
                            addCategory(scriptJquery('#category_id'), item['category_name'], item['category_id']);
                        });
                    }
                } else {
                    scriptJquery('#is_category-wrapper').css('display','none');
                    showCategoryLimit();
                }

<?php if (empty($this->category_id)) : ?>
                    scriptJquery('#category_id').val(0);
<?php else: ?>
                    scriptJquery('#category_id').val('<?php echo $this->category_id; ?>');
<?php endif; ?>
            }
        });
    }

    // SHOW/HIDE THE POPULARITY CRITERIA CHECKBOXES
    function addViewBy(selectbox, text, value)
    {
//            scriptJquery('#viewByCheck'+text).style.display='block';
        var optn = document.createElement("OPTION");
        optn.text = text;
        optn.value = value;

        if (optn.text != '' && optn.value != '') {
            scriptJquery('#viewby').css('display','block');
            scriptJquery('#viewby-label').css('display','block');
            selectbox.get(0).options.add(optn);
            // scriptJquery('#viewby').append(optn);
        } else {
            scriptJquery('#viewby').css('display','none');
            scriptJquery('#viewby-label').css('display','none');
            selectbox.get(0).options.add(optn);
            // scriptJquery('#viewby').append(optn);
        }
    }

    // ADD OPTIONS IN THE CATEGORY SELECT BOX
    function addCategory(selectbox, text, value) {
        var optn = document.createElement("OPTION");
        optn.text = text;
        optn.value = value;

        if (optn.text != '' && optn.value != '') {
            scriptJquery('#category_id').css('display','block');
            scriptJquery('#category_id-label').css('display','block');
            selectbox.get(0).options.add(optn);
            // scriptJquery('#category_id').append(optn);
        } else {
            scriptJquery('#category_id').css('display','none');
            scriptJquery('#category_id-label').css('display','none');
            selectbox.get(0).options.add(optn);
            // scriptJquery('#category_id').append(optn);
        }
    }
</script>
