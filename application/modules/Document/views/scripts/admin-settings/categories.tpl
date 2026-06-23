<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: categories.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php $baseurl = Zend_Controller_Front::getInstance()->getBaseUrl(); ?>
<iframe id='ajaxframe' name='ajaxframe' style='display: none;' src='javascript:false;'></iframe>

<h2><?php echo $this->translate("Documents Sharing Plugin - Google Docs Viewer") ?></h2>

<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>

<div class='clear settings'>
    <div class='global_form_document'>
        <div>
            <div>
                <h3><?php echo $this->translate("Document Categories") ?></h3>
                <h4 class="description"><?php echo $this->translate("Below, you can add and manage the various categories, sub-categories and 3%s level categories for the Documents on your site. Sub-categories are very useful as they allow you to further categorize and organize the Documents on your site beyond the superficial categories.", "<sup>rd</sup>") ?></h4>
                <a href='javascript:addcat();' class="buttonlink" style="background-image: url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Document/externals/images/plus_icon.png);"><?php echo $this->translate("Add Category") ?></a>
                <br />
                <div id='categories' class="admin_document_categories">
                    <?php foreach ($this->categories as $value): ?>
                        <div id="cat_<?php echo $value['category_id']; ?>" class="admin_document_cat">
                            <input type="hidden" id="cat_<?php echo $value['category_id']; ?>_input_count" value="<?php echo $value["count"] ?>">
                            <?php $category_name = $this->translate($value['category_name']); ?>
                            <?php $link = "<a href='javascript:editcat(" . $value['category_id'] . ", 0, " . $value['count'] . ");' id='cat_" . $value['category_id'] . "_title'>" . $category_name . "</a> [" . $value["count"] . "]"; ?>
                            <div class="admin_file">
                                <?php echo "<img src='" . $this->layout()->staticBaseUrl . "application/modules/Document/externals/images/folder_open_yellow.gif' border='0' class='seaocore_subcat_handle handle_cat' ><span id='cat_" . $value['category_id'] . "_span'>$link</span>" ?>
                                | <b class="bold"><?php echo $this->translate("Icon: "); ?></b>
                                <?php if (isset($value['icon_id']) && !empty($value['icon_id'])): ?>
                                    <span class="categories-icon-preview seaocore_file_preview_wrapper">
                                        <a href="javascript:void(0);" class="t_normal"><?php echo $this->translate('Preview'); ?></a>
                                        <span class="admin_file_icon_preview seaocore_file_preview" style="display:none">
                                            <img alt="" src="<?php echo Engine_Api::_()->getItemTable('storage_file')->getFile($value['icon_id'])->map(); ?>" />

                                        </span>
                                    </span>
                                    |
                                    <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'edit-icon', 'category_id' => $value['category_id']), $this->translate('Edit'), array('class' => 'smoothbox')) ?>
                                    | 
                                    <?php
                                    echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'delete-icon', 'category_id' => $value['category_id']), $this->translate('Delete'), array(
                                        'class' => 'smoothbox',
                                    ))
                                    ?>
                                <?php else: ?>
                                    <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'add-icon', 'category_id' => $value['category_id']), $this->translate('Add'), array('class' => 'smoothbox')) ?>
                                <?php endif; ?>
                                | <b class="bold"><?php echo $this->translate("Image: "); ?></b>
                                <?php if (isset($value['image_id']) && !empty($value['image_id'])): ?>
                                    <span class="categories-image-preview seaocore_file_preview_wrapper">
                                        <a href="javascript:void(0);" class="t_normal"><?php echo $this->translate('Preview'); ?></a>
                                        <span class="admin_file_preview seaocore_file_image_preview" style="display:none">
                                            <img alt="" src="<?php echo Engine_Api::_()->getItemTable('storage_file')->getFile($value['image_id'])->map(); ?>" />
                                        </span>
                                    </span>
                                    |
                                    <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'edit-image', 'category_id' => $value['category_id']), $this->translate('Edit'), array('class' => 'smoothbox')) ?>
                                    | 
                                    <?php
                                    echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'delete-image', 'category_id' => $value['category_id']), $this->translate('Delete'), array(
                                        'class' => 'smoothbox',
                                    ))
                                    ?> 

                                <?php else: ?>
                                    <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'add-image', 'category_id' => $value['category_id']), $this->translate('Add'), array('class' => 'smoothbox')) ?>
                                <?php endif; ?>
                            </div>
                            <?php $subcate = $this->translate("Sub Categories") . " - <a href='javascript:addsubcat(" . $value['category_id'] . ",0)'> " . $this->translate("[Add New]") . "</a>" ?>
                            <?php echo "<div class='document_add_new_cat'>$subcate</div>" ?>
                            <?php echo "<br />"; ?>
                            <script type="text/javascript">
                                <!-- 
                              window.addEventListener('DOMContentLoaded', function () {
                                    createSortable("subcats_<?php echo $value['category_id'] ?>", "img.handle_subcat_<?php echo $value['category_id'] ?>");
                                });
                                //-->
                            </script>
                            <div id="subcats_<?php echo $value['category_id']; ?>" class="doc_cat_pl_20">
                                <?php foreach ($value['sub_categories'] as $subcategory): ?>
                                    <div id="cat_<?php echo $subcategory['sub_cat_id']; ?>" class="doc_cat_pl_20">
                                        <input type="hidden" id="cat_<?php echo $subcategory['sub_cat_id']; ?>_input_count" value="<?php echo $subcategory['count'] ?>">
                                        <?php $subcatname = $this->translate($subcategory['sub_cat_name']); ?>
                                        <?php $subcats = "<a href='javascript:editcat(" . $subcategory["sub_cat_id"] . ", " . $value['category_id'] . ", " . $subcategory["count"] . ");' id='cat_" . $subcategory["sub_cat_id"] . "_title'>$subcatname</a>" ?>
                                        <div class="admin_file">
                                            <?php echo "<img src='" . $this->layout()->staticBaseUrl . "application/modules/Document/externals/images/folder_open_green.gif' border='0' class='seaocore_subcat_handle handle_subcat_" . $value['category_id'] . "'><span id='cat_" . $subcategory["sub_cat_id"] . "_span'>$subcats [" . $subcategory["count"] . "]</span>" ?>
                                            | <b class="bold"><?php echo $this->translate("Icon: "); ?></b>
                                            <?php if (isset($subcategory['icon_id']) && !empty($subcategory['icon_id'])): ?>
                                                <span class="categories-icon-preview seaocore_file_preview_wrapper">
                                                    <a href="javascript:void(0);" class="t_normal"><?php echo $this->translate('Preview'); ?></a>
                                                    <span class="admin_file_icon_preview seaocore_file_preview" style="display:none">
                                                        <img alt="" src="<?php echo Engine_Api::_()->getItemTable('storage_file')->getFile($subcategory['icon_id'])->map(); ?>" />
                                                    </span>
                                                </span>
                                                |
                                                <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'edit-icon', 'category_id' => $subcategory['sub_cat_id']), $this->translate('Edit'), array('class' => 'smoothbox')) ?>
                                                | 
                                                <?php
                                                echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'delete-icon', 'category_id' => $subcategory['sub_cat_id']), $this->translate('Delete'), array(
                                                    'class' => 'smoothbox',
                                                ))
                                                ?> 

                                            <?php else: ?>
                                                <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'add-icon', 'category_id' => $subcategory['sub_cat_id']), $this->translate('Add'), array('class' => 'smoothbox')) ?>
                                            <?php endif; ?>


                                            | <b class="bold"><?php echo $this->translate("Image: "); ?></b>
                                            <?php if (isset($subcategory['image_id']) && !empty($subcategory['image_id'])): ?>
                                                <span class="categories-image-preview seaocore_file_preview_wrapper">
                                                    <a href="javascript:void(0);" class="t_normal"><?php echo $this->translate('Preview'); ?></a>
                                                    <span class="admin_file_preview seaocore_file_image_preview" style="display:none">
                                                        <img alt="" src="<?php echo Engine_Api::_()->getItemTable('storage_file')->getFile($subcategory['image_id'])->map(); ?>" />
                                                    </span>
                                                </span>
                                                |
                                                <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'edit-image', 'category_id' => $subcategory['sub_cat_id']), $this->translate('Edit'), array('class' => 'smoothbox')) ?>
                                                | 
                                                <?php
                                                echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'delete-image', 'category_id' => $subcategory['sub_cat_id']), $this->translate('Delete'), array(
                                                    'class' => 'smoothbox',
                                                ));
                                                ?> 

                                            <?php else: ?>
                                                <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'add-image', 'category_id' => $subcategory['sub_cat_id']), $this->translate('Add'), array('class' => 'smoothbox')) ?>
                                            <?php endif; ?>
                                        </div>
                                        <?php $treesubcate = $this->translate('3%s Level Category', "<sup>rd</sup>") . " - <a href='javascript:addtreesubcat(" . $subcategory['sub_cat_id'] . ")'> " . $this->translate("[Add New]") . "</a>" ?>
                                        <?php echo "<div class='document_add_new_cat'>$treesubcate</div>" ?>
                                        <script type="text/javascript">
                                <!--
                                          window.addEventListener('DOMContentLoaded', function () {
                                    createSortable("treesubcats_<?php echo $subcategory['sub_cat_id'] ?>", "img.handle_treesubcat_<?php echo $subcategory['sub_cat_id'] ?>");
                                });
                                //-->
                                        </script>
                                        <div id="treesubcats_<?php echo $subcategory['sub_cat_id']; ?>" class="doc_cat_pl_20">
                                            <?php if (isset($subcategory['tree_sub_cat'])): ?>
                                                <?php foreach ($subcategory['tree_sub_cat'] as $treesubcategory): ?>
                                                    <div id="cat_<?php echo $treesubcategory['tree_sub_cat_id']; ?>" class="doc_cat_pl_20">
                                                        <input type="hidden" id="cat_<?php echo $treesubcategory['tree_sub_cat_id']; ?>_input_count" value="<?php echo $treesubcategory['count'] ?>">
                                                        <?php $treesubcatname = $this->translate($treesubcategory['tree_sub_cat_name']); ?>
                                                        <?php $treesubcats = "<a href='javascript:editcat(" . $treesubcategory["tree_sub_cat_id"] . ", " . $subcategory['sub_cat_id'] . ", " . $treesubcategory["count"] . ");' id='cat_" . $treesubcategory["tree_sub_cat_id"] . "_title'>$treesubcatname</a>" ?>

                                                    </div>

                                                    <div class="admin_file">
                                                        <?php echo "<img src='" . $this->layout()->staticBaseUrl . "application/modules/Document/externals/images/folder_open_green.gif' border='0' class='document_subcat_handle handle_treesubcat_" . $subcategory['sub_cat_id'] . "'><span id='cat_" . $treesubcategory["tree_sub_cat_id"] . "_span'>$treesubcats [" . $treesubcategory["count"] . "]</span>" ?>
                                                        | <b class="bold"><?php echo $this->translate("Icon: "); ?></b>
                                                        <?php if (isset($treesubcategory['icon_id']) && !empty($treesubcategory['icon_id'])): ?>
                                                            <span class="categories-icon-preview seaocore_file_preview_wrapper">
                                                                <a href="javascript:void(0);" class="t_normal"><?php echo $this->translate('Preview'); ?></a>
                                                                <span class="admin_file_icon_preview seaocore_file_preview" style="display:none">
                                                                    <img alt="" src="<?php echo Engine_Api::_()->getItemTable('storage_file')->getFile($treesubcategory['icon_id'])->map(); ?>" />
                                                                </span>
                                                            </span>
                                                            |
                                                            <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'edit-icon', 'category_id' => $treesubcategory['tree_sub_cat_id']), $this->translate('Edit'), array('class' => 'smoothbox')) ?>
                                                            | 
                                                            <?php
                                                            echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'delete-icon', 'category_id' => $treesubcategory['tree_sub_cat_id']), $this->translate('Delete'), array(
                                                                'class' => 'smoothbox',
                                                            ))
                                                            ?> 

                                                        <?php else: ?>
                                                            <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'add-icon', 'category_id' => $treesubcategory['tree_sub_cat_id']), $this->translate('Add'), array('class' => 'smoothbox')) ?>
                                                        <?php endif; ?>
                                                        | <b class="bold"><?php echo $this->translate("Image: "); ?></b>
                                                        <?php if (isset($treesubcategory['image_id']) && !empty($treesubcategory['image_id'])): ?>
                                                            <span class="categories-image-preview seaocore_file_preview_wrapper">
                                                                <a href="javascript:void(0);" class="t_normal"><?php echo $this->translate('Preview'); ?></a>
                                                                <span class="admin_file_preview seaocore_file_image_preview" style="display:none">
                                                                    <img alt="" src="<?php echo Engine_Api::_()->getItemTable('storage_file')->getFile($treesubcategory['image_id'])->map(); ?>" />
                                                                </span>
                                                            </span>
                                                            |
                                                            <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'edit-image', 'category_id' => $treesubcategory['tree_sub_cat_id']), $this->translate('Edit'), array('class' => 'smoothbox')) ?>
                                                            | 
                                                            <?php
                                                            echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'delete-image', 'category_id' => $treesubcategory['tree_sub_cat_id']), $this->translate('Delete'), array(
                                                                'class' => 'smoothbox',
                                                            ))
                                                            ?> 

                                                        <?php else: ?>
                                                            <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'document', 'controller' => 'settings', 'action' => 'add-image', 'category_id' => $treesubcategory['tree_sub_cat_id']), $this->translate('Add'), array('class' => 'smoothbox')) ?>
                                                        <?php endif; ?>
                                                    </div>
                                                <?php endforeach; ?>
                                            <?php endif; ?>
                                        </div>
                                    </div>
                                <?php endforeach; ?>
                            </div>          
                        </div>
                    <?php endforeach; ?>
                </div>
            </div>
        </div>    
    </div>
</div>

<script type="text/javascript">
                                function createSortable(divId, handleClass)
                                {

                                    SortablesInstance = scriptJquery('#' + divId).sortable({
                                        stop: function( event, ui ) {
                                            let ids = [];
                                            scriptJquery('#' + divId).children().each(function() {
                                                const id = scriptJquery(this).attr('id');
                                                if(id) ids.push(id);
                                            });
                                            changeorder(sort_serialize(this), divId);
                                        }   
                                    });
      
                                }

                                function sort_serialize(obj) {
                                    var serial = [];
                                    scriptJquery(obj).children().each(function (i, el) {
                                        serial[i] = el.id;
                                    }, obj);
                                    return serial;
                                }

                                window.addEventListener('DOMContentLoaded', function () {
                                    createSortable('categories', 'img.handle_cat');
                                });
                                // THIS FUNCTION ADDS A CATEGORY INPUT TO THE DOCUMENT
                                function addcat()
                                {
                                    var catarea = document.getElementById('categories');
                                    var newdiv = document.createElement('div');
                                    newdiv.id = 'cat_new';
                                    newdiv.className = "admin_document_cat";
                                    newdiv.innerHTML = '<div><img src="application/modules/Document/externals/images/folder_open_yellow.gif" border="0" class="document_subcat_handle handle_cat"><span id="cat_new_span"><input type="text" id="cat_new_input" maxlength="100" onBlur="savecat(\'new\', \'\', \'\')" onkeypress="return noenter_cat(\'new\', event)"></span></div>';
                                    catarea.appendChild(newdiv);
                                    var catinput = document.getElementById('cat_new_input');
                                    catinput.focus();
                                }

                                // THIS FUNCTION RUNS THE APPROPRIATE SAVING ACTION
                                function savecat(catid, oldcat_title, cat_dependency, subcat_dependency)
                                {
                                    var catinput = document.getElementById('cat_' + catid + '_input');
                                    if (catinput.value == "" && catid == "new") {
                                        removecat(catid);
                                    } else if (catinput.value == "" && catid != "new") {
                                        if (confirm('<?php echo $this->string()->escapeJavascript($this->translate('Are you sure you want to delete this category? NOTE: If you are deleting a main category, all subcategories and 3rd level categories will be deleted as well.')); ?>')) {
                                            document.getElementById('ajaxframe').src = '<?php echo $baseurl ?>' + '/admin/document/settings/categories?task=savecat&cat_id=' + catid + '&cat_dependency=' + cat_dependency + '&cat_title=' + encodeURIComponent(catinput.value) + '&subcat_dependency=' + subcat_dependency;
                                        } else {
                                            savecat_result(catid, catid, oldcat_title, subcat_dependency);
                                        }
                                    } else {
                                        document.getElementById('ajaxframe').src = '<?php echo $baseurl ?>' + '/admin/document/settings/categories?task=savecat&cat_id=' + catid + '&cat_dependency=' + cat_dependency + '&cat_title=' + encodeURIComponent(catinput.value) + '&subcat_dependency=' + subcat_dependency;
                                    }
                                }
                                // THIS FUNCTION REMOVES A CATEGORY FROM THE DOCUMENT
                                function removecat(catid) {
                                    var catdiv = document.getElementById('cat_' + catid);
                                    var catarea = catdiv.parentNode;
                                    catarea.removeChild(catdiv);
                                    window.location.href = '<?php echo $baseurl ?>' + '/admin/document/settings/categories';
                                }

                                function savecat_result(old_catid, new_catid, cat_title, cat_dependency, subcat_dependency)
                                {
                                    var count;
                                    if (document.getElementById('cat_' + old_catid + '_input_count') == null) {
                                        count = 0;
                                    } else {
                                        count = document.getElementById('cat_' + old_catid + '_input_count').value;
                                    }
                                    var catinput = document.getElementById('cat_' + old_catid + '_input');
                                    var catspan = document.getElementById('cat_' + old_catid + '_span');
                                    var catdiv = document.getElementById('cat_' + old_catid);
                                    catdiv.id = 'cat_' + new_catid;
                                    catspan.id = 'cat_' + new_catid + '_span';
                                    catspan.innerHTML = '<a href="javascript:editcat(\'' + new_catid + '\', \'' + cat_dependency + '\', \'' + count + '\');" id="cat_' + new_catid + '_title">' + cat_title + '</a>';
                                    catspan.innerHTML = catspan.innerHTML + " [" + count + "]";
                                    if (old_catid == 'new') {
                                        if (cat_dependency == 0) {
                                            catdiv.innerHTML += '<div class="document_add_new_cat"><?php echo $this->translate('Sub Categories') ?> - <a href="javascript:addsubcat(\'' + new_catid + '\', \'' + cat_dependency + '\');">[Add New]</a></div>';
                                            var subcatdiv = document.createElement('div');
                                            subcatdiv.id = 'subcats_' + new_catid;
                                            subcatdiv.style.cssText = 'padding-left: 20px;';
                                            catdiv.appendChild(subcatdiv);
                                            createSortable('categories', 'img.handle_cat');
                                        } else if (subcat_dependency == 0 && cat_dependency != 0) {

                                            catdiv.innerHTML += '<div class="document_add_new_cat"><?php echo $this->translate('3%s Level Category', "<sup>rd</sup>") ?> - <a href="javascript:addtreesubcat(\'' + new_catid + '\', \'' + cat_dependency + '\');">[Add New]</a></div>';
                                            var treesubcatdiv = document.createElement('div');
                                            treesubcatdiv.id = 'treesubcats_' + new_catid;
                                            treesubcatdiv.style.cssText = 'padding-left: 20px;';
                                            catdiv.appendChild(treesubcatdiv);
                                            createSortable('categories', 'img.handle_cat');
                                        } else {
                                            createSortable('subcats_' + cat_dependency, 'img.handle_subcat_' + cat_dependency);
                                        }
                                    }

                                    window.location.href = '<?php echo $baseurl ?>' + '/admin/document/settings/categories';
                                }

                                // THIS FUNCTION CHANGES THE ORDER OF ELEMENTS
                                function changeorder(documentorder, divId)
                                {
                                    document.getElementById('ajaxframe').src = '<?php echo $baseurl ?>' + '/admin/document/settings/categories?task=changeorder&documentorder=' + documentorder + '&divId=' + divId;
                                }

                                // THIS FUNCTION PREVENTS THE ENTER KEY FROM SUBMITTING THE FORM
                                function noenter_cat(catid, e)
                                {
                                    if (window.event)
                                        keycode = window.event.keyCode;
                                    else if (e)
                                        keycode = e.which;
                                    if (keycode == 13) {
                                        var catinput = document.getElementById('cat_' + catid + '_input');
                                        catinput.blur();
                                        return false;
                                    }
                                }

                                function addsubcat(catid, subcatdependency)
                                {
                                    var catarea = document.getElementById('subcats_' + catid);
                                    var newdiv = document.createElement('div');
                                    newdiv.id = 'cat_new';
                                    newdiv.style.cssText = 'padding-left: 20px;';
                                    if (catarea.nextSibling) {
                                        var thisdiv = catarea.nextSibling;
                                        while (thisdiv.nodeName != "DIV") {
                                            if (thisdiv.nextSibling) {
                                                thisdiv = thisdiv.nextSibling;
                                            } else {
                                                break;
                                            }
                                        }
                                        if (thisdiv.nodeName != "DIV") {
                                            next_catid = "new";
                                        } else {
                                            next_catid = thisdiv.id.substr(4);
                                        }
                                    } else {
                                        next_catid = 'new';
                                    }
                                    newdiv.innerHTML = '<div><img src="application/modules/Document/externals/images/folder_open_green.gif" border="0" class="document_subcat_handle handle_subcat_' + catid + '"><span id="cat_new_span"><input type="text" id="cat_new_input" maxlength="100" onBlur="savecat(\'new\', \'\', \'' + catid + '\', \'' + subcatdependency + '\')" onkeypress="return noenter_cat(\'new\', event)"></span></span></div>';
                                    catarea.appendChild(newdiv);
                                    var catinput = document.getElementById('cat_new_input');
                                    catinput.focus();
                                }

                                function addtreesubcat(catid, subcat_dependancy)
                                {
                                    var catarea = document.getElementById('treesubcats_' + catid);
                                    var newdiv = document.createElement('div');
                                    newdiv.id = 'cat_new';
                                    newdiv.style.cssText = 'padding-left: 20px;';
                                    if (catarea.nextSibling) {
                                        var thisdiv = catarea.nextSibling;
                                        while (thisdiv.nodeName != "DIV") {
                                            if (thisdiv.nextSibling) {
                                                thisdiv = thisdiv.nextSibling;
                                            } else {
                                                break;
                                            }
                                        }
                                        if (thisdiv.nodeName != "DIV") {
                                            next_catid = "new";
                                        } else {
                                            next_catid = thisdiv.id.substr(4);
                                        }
                                    } else {
                                        next_catid = 'new';
                                    }
                                    newdiv.innerHTML = '<div><img src="application/modules/Document/externals/images/folder_open_green.gif" border="0" class="document_subcat_handle handle_treesubcat_' + catid + '"><span id="cat_new_span"><input type="text" id="cat_new_input" maxlength="100" onBlur="savecat(\'new\', \'\', \'' + catid + '\', \'' + catid + '\')" onkeypress="return noenter_cat(\'new\', event)"></span></span></div>';
                                    catarea.appendChild(newdiv);
                                    var catinput = document.getElementById('cat_new_input');
                                    catinput.focus();
                                }

                                function editcat(catid, cat_dependency, count)
                                {
                                    var catspan = document.getElementById('cat_' + catid + '_span');
                                    var cattitle = document.getElementById('cat_' + catid + '_title');
                                    var replacedcattitle = cattitle.innerHTML.replace(/'/g, "&amp;#039;");
                                    var parsecattitle = replacedcattitle.replace(/"/g, "&amp;#039;");
                                    catspan.innerHTML = '<input type="text" id="cat_' + catid + '_input" maxlength="100" onBlur="savecat(\'' + catid + '\', \'' + parsecattitle + '\', \'' + cat_dependency + '\')" onkeypress="return noenter_cat(\'' + catid + '\', event)" >';
                                    catspan.innerHTML = catspan.innerHTML + " [" + count + "]";
                                    var catinput = document.getElementById('cat_' + catid + '_input');
                                    catinput.value = cattitle.innerHTML;
                                    catinput.focus();
                                }
                                var previewFileForceOpen;
                                var previewFile = function (event)
                                {
                                    // event = new Event(event);
                                    element = scriptJquery(event.target).closest('.admin_file').find('.admin_file_preview');

                                    //Ignore ones with no preview
                                    if (!element || element.children().length < 1) {
                                        return;
                                    }

                                    if (event.type == 'click') {
                                        if (previewFileForceOpen) {
                                            previewFileForceOpen.style.display = 'none';
                                            previewFileForceOpen = false;
                                        } else {
                                            previewFileForceOpen = element;
                                            previewFileForceOpen.style.display = 'block';
                                        }
                                    }
                                    if (previewFileForceOpen) {
                                        return;
                                    }

                                    var targetState = (event.type == 'mouseover' ? true : false);
                                    element.css('display', (targetState ? 'block' : 'none'));
                                }


                                var previewFileIconForceOpen;
                                var previewIconFile = function (event)
                                {
                                    // event = new Event(event);
                                    element = scriptJquery(event.target).closest('.admin_file').find('.admin_file_icon_preview');

                                    //Ignore ones with no preview
                                    if (!element || element.children().length < 1) {
                                        return;
                                    }

                                    if (event.type == 'click') {
                                        if (previewFileIconForceOpen) {
                                            previewFileIconForceOpen.style.display = 'none';
                                            previewFileIconForceOpen = false;
                                        } else {
                                            previewFileIconForceOpen = element;
                                            previewFileIconForceOpen.style.display = 'block';
                                        }
                                    }
                                    if (previewFileIconForceOpen) {
                                        return;
                                    }

                                    var targetState = (event.type == 'mouseover' ? true : false);
                                    element.css('display', (targetState ? 'block' : 'none'));
                                }

                                window.addEventListener('load', function () {
                                    scriptJquery('.categories-image-preview').on({
                                        click: previewFile,
                                        mouseout: previewFile,
                                        mouseover: previewFile
                                    });
                                    scriptJquery('.admin_file_preview').on({
                                        click: previewFile
                                    });
                                });
                                window.addEventListener('load', function () {
                                    scriptJquery('.categories-icon-preview').on({
                                        click: previewIconFile,
                                        mouseout: previewIconFile,
                                        mouseover: previewIconFile
                                    });
                                    scriptJquery('.admin_file_icon_preview').on({
                                        click: previewIconFile
                                    });
                                });


</script>
