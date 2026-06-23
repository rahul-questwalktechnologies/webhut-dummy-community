<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitemenu
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2014-05-26 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php if ($this->form): ?>
    <?php echo $this->form->render($this) ?>
<?php endif; ?>

<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function(){
        isSubMenuItem();
    });
    var isViewByList = false;

// SHOW/HIDE PARENT MENU AND PARENT SUB MENU SELECT BOX 
    function isSubMenuItem()
    {

        if (document.getElementById('is_submenu-1').checked)
        {
            scriptJquery('#root_id-wrapper').css('display','block');
            scriptJquery('#menu_item_view_type-wrapper').css('display','none');
            scriptJquery('#content-wrapper').css('display','none');
            scriptJquery('#content_height-wrapper').css('display','none');
            scriptJquery('#viewby-wrapper').css('display','none');
            scriptJquery('#content_limit-wrapper').css('display','none');
            scriptJquery('#is_title_inside-wrapper').css('display','none');
            scriptJquery('#is_category-wrapper').css('display','none');
            scriptJquery('#category_limit-wrapper').css('display','none');
            scriptJquery('#category_id-wrapper').css('display','none');
            if (scriptJquery('#luminous_enabled_message').length)
                scriptJquery('#luminous_enabled_message').css('display','none');
            getParentSubMenuItems();
        } else {
            scriptJquery('#root_id-wrapper').css('display','none');
            scriptJquery('#parent_id-wrapper').css('display','none');
            scriptJquery('#noSubMenuMessage-wrapper').css('display','none');
            scriptJquery('#menu_item_view_type-wrapper').css('display','block');
            if (scriptJquery('#luminous_enabled_message').length)
                scriptJquery('#luminous_enabled_message').css('display','block');
        }
        isMenuItemContent();
    }

// GET ALL THE SUB MENUS OF THE PARENT MENU
    function getParentSubMenuItems()
    {
        scriptJquery('#noSubMenuMessage-wrapper').css('display','none');
        var parentId = scriptJquery('#root_id').val();
        var request = scriptJquery.ajax({
            url: en4.core.baseUrl + 'admin/sitemenu/menu-settings/get-sub-menus/',
            beforeSend: function () {
               scriptJquery('#parent_id_backgroundimage').css('display','block');
                scriptJquery('#parent_id-wrapper').css('display','none');
            },
            data: {
                format: 'json',
                parent_id: parentId
            },
            success: function (responseJSON) {
                var submenus = responseJSON.submenus;
                clear('parent_id');
                scriptJquery('#parent_id_backgroundimage').css('display','none');
                scriptJquery('#parent_id-wrapper').css('display','block');
                addOption(scriptJquery('#parent_id'), " ", '0');
                if (responseJSON.submenus) {
                    for (i = 0; i < submenus.length; i++) {
                        addOption(scriptJquery('#parent_id'), submenus[i]['label'], submenus[i]['id']);
                    }
                }
                if (scriptJquery('#parent_id').css('display') == 'none' && document.getElementById('is_submenu-1').checked) {
                    scriptJquery('#noSubMenuMessage-wrapper').css('display','block');
                }

                if (responseJSON.parentViewType) {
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
                        if (scriptJquery("#content-wrapper").css( 'display' ) ==  'none') {
                            viewByList(1);
                        }
                    }
                }

            }

        }); 

    }

// SHOW/HIDE THE CONTENT FIELDS
    function isMenuItemContent()
    {
        if (!document.getElementById('menu_item_view_type-1').checked && !document.getElementById('menu_item_view_type-2').checked)
        {
            scriptJquery('#content-wrapper').css('display','block');
            scriptJquery('#content_height-wrapper').css('display','block');
            scriptJquery('#viewby-wrapper').css('display','block');
            scriptJquery('#content_limit-wrapper').css('display','block');
            scriptJquery('#is_title_inside-wrapper').css('display','block');
            if (scriptJquery('#category_id-wrapper').length) {
                if (scriptJquery("#category_id").length != 0) {
                    scriptJquery('#category_id-wrapper').css('display','block');
                    scriptJquery('#is_category-wrapper').css('display','block');
                }
            }
            if (!isViewByList)
                viewByList(1);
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
    }

// GET THE POPULARITY CRITERIA
    function viewByList(flag)
    {
        isViewByList = true;

        var request = scriptJquery.ajax({
            url: en4.core.baseUrl + 'admin/sitemenu/menu-settings/get-option-list',
            method:'post',
            dataType:'json',
            beforeSend: function () {
                scriptJquery('#viewby-wrapper').css('display','none');
                scriptJquery('#viewby_backgroundimage').css('display','block');
                scriptJquery('#is_category-wrapper').css('display','none');
                scriptJquery('#category_limit-wrapper').css('display','none');
                if (scriptJquery('#category_id-wrapper').length) {
                    scriptJquery('#category_id-wrapper').css('display','none');
                    clear('category_id');
                }
            },
            data: {
                format: 'json',
                moduleId: scriptJquery('#content').val()
            },
            success: function (responseJSON) {
                    console.log(responseJSON,'dasdsd');
                scriptJquery('#content-wrapper').css('display','block');
                scriptJquery('#content_height-wrapper').css('display','block');
                scriptJquery('#content_limit-wrapper').css('display','block');
                scriptJquery('#is_title_inside-wrapper').css('display','block');
                scriptJquery('#viewby_backgroundimage').css('display','none');
                var modules = responseJSON.modules;
                if (modules != 'null') {
                    clear('viewby');
                    addViewBy(scriptJquery('#viewby'), " ", '0');
                    scriptJquery('#viewby-wrapper').css('display','block');
                    scriptJquery('#viewby-label').css('display','block');

                    for (var key in modules) {

                        if (modules.hasOwnProperty(key))
                        {
                            addViewBy(scriptJquery('#viewby'), modules[key], key);
                        }
                    }
                }
                var is_category = responseJSON.is_category;
                if (is_category == 1) {
                    //clear('category_id');
                    scriptJquery('#is_category-wrapper').css('display','block');
                    showCategoryLimit();
                    if (responseJSON.categoryArray) {
                        var categoryArray = responseJSON.categoryArray;
                        scriptJquery('#category_id-wrapper').css('display','block');
                        addCategory(scriptJquery('#category_id'), "", '0');
                        categoryArray.each(function (item, index) {
                            addCategory(scriptJquery('#category_id'), item['category_name'], item['category_id']);
                        });
                    }
                } else {
                    scriptJquery('#is_category-wrapper').css('display','none');
                    scriptJquery('#category_id-wrapper').css('display','none');
                    showCategoryLimit();
                }

            }

        });
    }

// SHOW/HIDE THE CATEGORY LIMIT
    function showCategoryLimit() {
        if (document.getElementById('is_category-1').checked && scriptJquery('#is_category-wrapper').css('display','block')) {
            scriptJquery('#category_limit-wrapper').css('display','block');
        } else {
            scriptJquery('#category_limit-wrapper').css('display','none');
        }
    }

// ADD OPTIONS IN THE PARENT SUB MENU SELECT BOX
    function addOption(selectbox, text, value)
    {
        var optn = document.createElement("OPTION");
        optn.text = text;
        optn.value = value;
        if (optn.text != '' && optn.value != '') {
            scriptJquery('#parent_id').css('display','block');
            scriptJquery('#parent_id-label').css('display','block');
            // selectbox.append(optn);
            selectbox.get(0).options.add(optn);
        } else {
            scriptJquery('#parent_id').css('display','none');
            scriptJquery('#parent_id-label').css('display','none');
            // selectbox.append(optn);
            selectbox.get(0).options.add(optn);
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

// SHOW/HIDE THE CHECKBOXES OF POPULARITY CRITERIA
    function addViewBy(selectbox, text, value) {
//    scriptJquery('#viewByCheck'+text).style.display='block';

        var optn = document.createElement("OPTION");
        optn.text = text;
        optn.value = value;

        if (optn.text != '' && optn.value != '') {
            scriptJquery('#viewby').css('display','block');
            scriptJquery('#viewby-label').css('display','block');
            selectbox.get(0).options.add(optn);
        } else {
            scriptJquery('#viewby').css('display','none');
            scriptJquery('#viewby-label').css('display','none');
            selectbox.get(0).options.add(optn);
        }



    }

// ADD OPTIONS IN THE CATEGORY SELECT BOX
    function addCategory(selectbox, text, value)
    {
        var optn = document.createElement("OPTION");
        optn.text = text;
        optn.value = value;

        if (optn.text != '' && optn.value != '') {
            scriptJquery('#category_id').css('display','block');
            scriptJquery('#category_id-label').css('display','block');
            selectbox.get(0).options.add(optn);
        } else {
            scriptJquery('#category_id').css('display','none');
            scriptJquery('#category_id-label').css('display','none');
            selectbox.get(0).options.add(optn);
        }
    }

</script>
