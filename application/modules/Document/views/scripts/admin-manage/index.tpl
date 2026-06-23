<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php if ($this->contentModule == 'sitepage'): ?>
    <h2>
        <?php echo $this->translate('Directory / Pages Plugin'); ?>
    </h2>
<?php elseif ($this->contentModule == 'sitebusiness'): ?>
    <h2>
        <?php echo $this->translate('Directory / Businesses Plugin'); ?>
    </h2>
<?php elseif ($this->contentModule == 'sitegroup'): ?>
    <h2>
        <?php echo $this->translate('Groups / Communities Plugin'); ?>
    </h2>
<?php elseif ($this->contentModule == 'sitestore'): ?>
    <h2>
        <?php echo $this->translate('Stores / Marketplace Plugin'); ?>
    </h2>
<?php elseif ($this->contentModule == 'siteevent'): ?>
    <h2>
        <?php echo $this->translate('Advanced Events Plugin'); ?>
    </h2>
<?php elseif (Engine_Api::_()->hasModuleBootstrap('sitereview') && Engine_Api::_()->hasModuleBootstrap('sitereviewlistingtype') && $this->contentModule == 'sitereview'): ?>
    <h2>
        <?php echo $this->translate('Multiple Listing Types - Listing Type Creation Extension'); ?>
    </h2>
<?php elseif (Engine_Api::_()->hasModuleBootstrap('sitereview') && $this->contentModule == 'sitereview'): ?>
    <h2>
        <?php echo $this->translate('Multiple Listing Types Plugin Core (Reviews & Ratings Plugin)'); ?>
    </h2>
<?php else: ?>
    <h2><?php echo $this->translate("Documents Sharing Plugin - Google Docs Viewer") ?></h2>
<?php endif; ?>


<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>

<h3><?php echo $this->translate('Manage Documents'); ?></h3>

<p>
    <?php echo $this->translate('This page lists all the documents uploaded by the users. You can use this page to monitor documents and delete offensive material if necessary. Entering criteria into the filter fields will help you find specific document entries. Leaving the filter fields blank will show all the document entries on your social network. You can also mark a document as featured / un-featured, sponsored / un-sponsored , approved / disapproved.'); ?>
</p>

<br />
<script type="text/javascript">
    var currentOrder = '<?php echo $this->order ?>';
    var currentOrderDirection = '<?php echo $this->order_direction ?>';
    var changeOrder = function (order, default_direction) {

        if (order == currentOrder) {
            document.getElementById('order_direction').value = (currentOrderDirection == 'ASC' ? 'DESC' : 'ASC');
            document.getElementById('order').value = order;
        } else {
            document.getElementById('order').value = order;
            document.getElementById('order_direction').value = default_direction;
        }
        document.getElementById('search_filter_form').submit();
    }

    function multiDelete()
    {
        return confirm('<?php echo $this->string()->escapeJavascript($this->translate("Are you sure you want to delete selected documents ?")) ?>');
    }

    function selectAll()
    {
        var i;
        var multidelete_form = document.getElementById('multidelete_form');
        var inputs = multidelete_form.elements;
        for (i = 1; i < inputs.length - 1; i++) {
            if (!inputs[i].disabled) {
                inputs[i].checked = inputs[0].checked;
            }
        }
    }
</script>

<div class="admin_search document_admin_search">
    <div class="search">
        <form id ="search_filter_form" method="get" class="global_form_box">
            <div>
                <label>
                    <?php echo $this->translate("Title") ?>
                </label>
                <?php if (empty($this->document_title)): ?>
                    <input type="text" name="document_title" /> 
                <?php else: ?>
                    <input type="text" name="document_title" value="<?php echo $this->translate($this->document_title) ?>"/>
                <?php endif; ?>
            </div>
            <div>
                <label>
                    <?php echo $this->translate("Owner") ?>
                </label>    
                <?php if (empty($this->owner)): ?>
                    <input type="text" name="owner" /> 
                <?php else: ?> 
                    <input type="text" name="owner" value="<?php echo $this->translate($this->owner) ?>" />
                <?php endif; ?>
            </div>
            <div>
                <label>
                    <?php echo $this->translate("Featured") ?>  
                </label>
                <select id="featured" name="featured">
                    <option value="0" ></option>
                    <option value="2" <?php if ($this->featured == 2) echo "selected"; ?> ><?php echo $this->translate("Yes") ?></option>
                    <option value="1" <?php if ($this->featured == 1) echo "selected"; ?> ><?php echo $this->translate("No") ?></option>
                </select>
            </div>
            <div>
                <label>
                    <?php echo $this->translate("Sponsored") ?> 
                </label>
                <select id="sponsored" name="sponsored">
                    <option value="0"  ></option>
                    <option value="2" <?php if ($this->sponsored == 2) echo "selected"; ?> ><?php echo $this->translate("Yes") ?></option>
                    <option value="1"  <?php if ($this->sponsored == 1) echo "selected"; ?>><?php echo $this->translate("No") ?></option>
                </select>
            </div>  
            <div>
                <label>
                    <?php echo $this->translate("Approved") ?>
                </label>
                <select id="approved" name="approved">
                    <option value="0" ></option>
                    <option value="2" <?php if ($this->approved == 2) echo "selected"; ?> ><?php echo $this->translate("Yes") ?></option>
                    <option value="1" <?php if ($this->approved == 1) echo "selected"; ?> ><?php echo $this->translate("No") ?></option>
                </select>
            </div>
            <?php $categories = Engine_Api::_()->getDbTable('categories', 'document')->getCategories(); ?>
            <?php if (engine_count($categories) > 0) : ?>
                <div>
                    <label>
                        <?php echo $this->translate("Category") ?>
                    </label>
                    <select id="" name="category_id" onchange="subcategory(this.value, '', '', '');">
                        <option value=""></option>
                        <?php if (engine_count($categories) != 0) : ?>
                            <?php
                            $categories_prepared[0] = "";
                            foreach ($categories as $category) {
                                $categories_prepared[$category->category_id] = $category->category_name;
                                ?>
                                <option value="<?php echo $category->category_id; ?>" <?php if ($this->category_id == $category->category_id) echo "selected"; ?>><?php echo $this->translate($category->category_name); ?></option>
                            <?php } ?>
                        <?php endif; ?>
                    </select>
                </div>

                <div id="subcategory_backgroundimage" class="cat_loader"><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Seaocore/externals/images/core/loading.gif" /></div>
                <div id="subcategory_id-label">
                    <label>
                        <?php echo $this->translate("Subcategory") ?>   
                    </label>

                    <select name="subcategory_id" id="subcategory_id" onchange="changesubcategory(this.value, '')"></select>
                </div>
                <div id="subsubcategory_backgroundimage" class="cat_loader"><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Seaocore/externals/images/core/loading.gif" /></div>
                <div id="subsubcategory_id-label">
                    <label>
                        <?php echo $this->translate('3%s Level Category', "<sup>rd</sup>") ?>
                    </label>
                    <select name="subsubcategory_id" id="subsubcategory_id"></select>
                </div>
            <?php endif; ?>
            <div>
                <label>
                    <?php echo $this->translate("Browse By") ?> 
                </label>
                <select id="" name="document_browse">
                    <option value="" ></option>
                    <option value="views" <?php if ($this->document_browse == 'views') echo "selected"; ?> ><?php echo $this->translate("Most Viewed") ?></option>
                    <option value="document_id" <?php if ($this->document_browse == 'document_id') echo "selected"; ?> ><?php echo $this->translate("Most Recent") ?></option>
                    <option value="comment_count" <?php if ($this->document_browse == 'comment_count') echo "selected"; ?> ><?php echo $this->translate("Most Commented") ?></option>  
                    <option value="like_count" <?php if ($this->document_browse == 'like_count') echo "selected"; ?> ><?php echo $this->translate("Most Liked") ?></option>                         
                </select>
            </div>

            <?php if ($this->contentModule != 'sitereview'): ?>
                <?php
                $contentTypes = Engine_Api::_()->getDbtable('modules', 'document')->getIntegratedModules(array('enabled' => 1));

                $contentTypeArray = array();
                if (!empty($contentTypes)) {
                    $contentTypeArray[] = 'All';
                    $moduleTitle = '';
                    foreach ($contentTypes as $contentType) {
                        if ($contentType['item_title']) {
                            $contentTypeArray['user'] = 'Member Documents';
                            $contentTypeArray[$contentType['item_type']] = $contentType['item_title'];
                        }
                    }
                }
                ?>

                <?php if (!empty($contentTypeArray)): ?>
                    <div>
                        <label>
                            <?php echo $this->translate("Documents Type") ?>    
                        </label>
                        <select name="contentType" id="contentType">
                            <?php foreach ($contentTypeArray as $key => $contentType) : ?>
                                <option value="<?php echo $key; ?>" <?php if ($this->contentType == $key) echo "selected"; ?> label="<?php echo $contentType; ?>"><?php echo $contentType; ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                <?php endif; ?>
            <?php elseif ($this->contentModule == 'sitereview'): ?>
                <?php
                $contentTypes = Engine_Api::_()->getDbtable('modules', 'document')->getIntegratedModules(array('enabled' => 1));
                $contentTypeArray = array();
                $moduleTitle = '';
                if (!empty($contentTypes)) {
                    foreach ($contentTypes as $contentType) {

                        if (Engine_Api::_()->hasModuleBootstrap('sitereview') && Engine_Api::_()->hasModuleBootstrap('sitereviewlistingtype')) {
                            $moduleTitle = 'Reviews & Ratings - Multiple Listing Types';
                        } elseif (Engine_Api::_()->hasModuleBootstrap('sitereview')) {
                            $moduleTitle = 'Reviews & Ratings';
                        }
                        $explodedResourceType = explode('_', $contentType['item_type']);
                        if (isset($explodedResourceType[2]) && $moduleTitle) {
                            $listingtypesTitle = Engine_Api::_()->getDbtable('listingtypes', 'sitereview')->getListingRow($explodedResourceType[2])->title_plural;
                            $listingtypesTitle = $listingtypesTitle . ' ( ' . $moduleTitle . ' ) ';
                            $contentTypeArray[$contentType['item_type']] = $listingtypesTitle . ' Documents';
                        } else {
                            $contentTypeArray[$contentType['item_type']] = Engine_Api::_()->getDbtable('modules', 'document')->getModuleTitle($contentType['item_module']) . ' Documents';
                        }
                    }
                }
                ?>

                <?php if (!empty($contentTypeArray)): ?>
                    <div>
                        <label>
                            <?php echo $this->translate("Documents Type") ?>    
                        </label>
                        <select name="contentType" id="contentType">
                            <?php foreach ($contentTypeArray as $key => $contentType) : ?>
                                <option value="<?php echo $key; ?>" <?php if ($this->contentType == $key) echo "selected"; ?> label="<?php echo $contentType; ?>"><?php echo $contentType; ?></option>
                            <?php endforeach; ?>
                        </select>
                    </div>
                <?php endif; ?>
            <?php endif; ?>        

            <div>
                <input type= "hidden" id="order" name="order" value="<?php echo $this->order; ?>">
            </div>

            <div>
                <input type= "hidden" id="order_direction" name="order_direction" value="<?php echo $this->order_direction ?>">
            </div>

            <div class="document_search_button">
                <button type="submit" name="search" ><?php echo $this->translate("Search") ?></button>
            </div>
        </form>
    </div>
</div>
<br />

<?php if ($this->paginator->getTotalItemCount()): ?>

    <div class='admin_members_results'>
        <div>
            <?php echo $this->translate(array('%s document found', '%s documents found', $this->paginator->getTotalItemCount()), $this->locale()->toNumber($this->paginator->getTotalItemCount())) ?>
        </div>
        <?php
        echo $this->paginationControl($this->paginator, null, null, array(
            'pageAsQuery' => true,
            'query' => $this->formValues,
        ));
        ?>
    </div>

    <br />

    <form id='multidelete_form' method="post" action="<?php echo $this->url(array('action' => 'multi-delete')); ?>" onSubmit="return multiDelete()">
        <table class='admin_table seaocore_admin_table'>
            <thead>
                <tr>
                    <th style='width: 1%;' align="center"><input onclick="selectAll()" type='checkbox' class='checkbox'></th>
                    <th style='width: 1%;' align="center"><a href="javascript:void(0);" onclick="javascript:changeOrder('document_id', 'DESC');"><?php echo $this->translate('ID'); ?></a></th>
                    <th style='width: 2%;' align="left"><a href="javascript:void(0);" onclick="javascript:changeOrder('document_title', 'ASC');"><?php echo $this->translate('Title'); ?></a></th>
                    <th style='width: 2%;' align="left"><a href="javascript:void(0);" onclick="javascript:changeOrder('username', 'ASC');"><?php echo $this->translate('Owner'); ?></a></th>
                    <th style='width: 1%;' class='admin_table_centered'><a href="javascript:void(0);" onclick="javascript:changeOrder('featured', 'ASC');"><?php echo $this->translate('Featured'); ?></a></th>
                    <th style='width: 1%;' class='admin_table_centered'><a href="javascript:void(0);" onclick="javascript:changeOrder('sponsored', 'ASC');"><?php echo $this->translate('Sponsored'); ?></a></th>
                    <th style='width: 1%;' class='admin_table_centered'><a href="javascript:void(0);" onclick="javascript:changeOrder('approved', 'ASC');"><?php echo $this->translate('Approved'); ?></a></th>
                    <th style='width: 1%;'><a href="javascript:void(0);" onclick="javascript:changeOrder('category_name', 'ASC');"><?php echo $this->translate('Category'); ?></a></th>
                    <th style='width: 1%;' class='admin_table_centered'><a href="javascript:void(0);" onclick="javascript:changeOrder('views', 'ASC');"><?php echo $this->translate('Views'); ?></a></th>
                    <th style='width: 1%;' class='admin_table_centered'><a href="javascript:void(0);" onclick="javascript:changeOrder('comment_count', 'ASC');"><?php echo $this->translate('Comments'); ?></a></th>
                    <th style='width: 1%;' class='admin_table_centered'><a href="javascript:void(0);" onclick="javascript:changeOrder('like_count', 'ASC');"><?php echo $this->translate('Likes'); ?></a></th>
                    <th style='width: 1%;'><a href="javascript:void(0);" onclick="javascript:changeOrder('creation_date', 'DESC');"><?php echo $this->translate('Creation Date'); ?></a></th>
                    <th style='width: 3%;' class='admin_table_options' align="left"><?php echo $this->translate('Options'); ?></th>
                </tr>
            </thead>
            <tbody>
                <?php if (engine_count($this->paginator)): ?>
                    <?php foreach ($this->paginator as $item): ?>
                        <tr>

                            <td class="admin_table_centered"><input name='delete_<?php echo $item->document_id; ?>' type='checkbox' class='checkbox' value="<?php echo $item->document_id ?>"/></td>

                            <td class="admin_table_centered"><?php echo $item->document_id ?></td>

                            <td class='admin_table_bold'>
                                <?php $item_title = Engine_Api::_()->document()->truncateText($item->document_title, 10); ?>
                                <?php echo $this->htmlLink($item->getHref(), $item_title, array('title' => $item_title, 'target' => '_blank')) ?>
                            </td>
                            <?php
                            $owner_name = $this->user($item->owner_id)->username;
                            $truncate_owner_name = Engine_Api::_()->document()->truncateText($owner_name, 10);
                            ?>      
                            <td class='admin_table_bold'><?php echo $this->htmlLink($this->item('user', $item->owner_id)->getHref(), $truncate_owner_name, array('target' => '_blank')) ?></td>

                            <?php if ($item->featured == 1): ?>
                                <td align="center" class="admin_table_centered">
                                    <?php echo $this->htmlLink(array('route' => 'default', 'module' => 'document', 'controller' => 'admin-manage', 'action' => 'featured', 'document_id' => $item->document_id), $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/featured.gif', '', array('title' => $this->translate('Make Un-featured')))) ?>
                                </td>
                            <?php else: ?>  
                                <td align="center" class="admin_table_centered"> 
                                    <?php echo $this->htmlLink(array('route' => 'default', 'module' => 'document', 'controller' => 'admin-manage', 'action' => 'featured', 'document_id' => $item->document_id), $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/unfeatured.gif', '', array('title' => $this->translate('Make Featured')))) ?>
                                </td>
                            <?php endif; ?>

                            <?php if ($item->sponsored == 1): ?>
                                <td align="center" class="admin_table_centered"> <?php echo $this->htmlLink(array('route' => 'default', 'module' => 'document', 'controller' => 'admin-manage', 'action' => 'sponsored', 'document_id' => $item->document_id), $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/sponsored.png', '', array('title' => $this->translate('Make Unsponsored')))); ?>
                                <?php else: ?>
                                <td align="center" class="admin_table_centered"> <?php echo $this->htmlLink(array('route' => 'default', 'module' => 'document', 'controller' => 'admin-manage', 'action' => 'sponsored', 'document_id' => $item->document_id), $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/unsponsored.png', '', array('title' => $this->translate('Make Sponsored')))); ?>
                                </td>
                            <?php endif; ?>   

                            <?php if ($item->approved == 1): ?>
                                <td align="center" class="admin_table_centered">
                                    <?php echo $this->htmlLink(array('route' => 'default', 'module' => 'document', 'controller' => 'admin-manage', 'action' => 'approved', 'document_id' => $item->document_id), $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/approved.gif', '', array('title' => $this->translate('Dis-approve document')))) ?> 
                                </td>       
                            <?php else: ?>  
                                <td align="center" class="admin_table_centered"> 
                                    <?php echo $this->htmlLink(array('route' => 'default', 'module' => 'document', 'controller' => 'admin-manage', 'action' => 'approved', 'document_id' => $item->document_id), $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/images/disapproved.gif', '', array('title' => $this->translate('Approve document')))) ?>
                                </td>
                            <?php endif; ?>

                            <td align="center">
                                <?php if ($item->category_id && $item->category_name): ?>
                                    <?php echo $item->category_name; ?>
                                <?php else: ?>
                                    ---
                                <?php endif; ?>
                            </td>

                            <td align="center" class="admin_table_centered"><?php echo $item->views ?></td>

                            <td align="center" class="admin_table_centered"><?php echo $item->comment_count ?></td>

                            <td align="center" class="admin_table_centered"><?php echo $item->like_count ?></td>

                            <td align="center"><?php echo $item->creation_date ?></td>

                            <td class='admin_table_options'>
                                <a href="<?php echo $this->url(array('user_id' => $item->owner_id, 'document_id' => $item->document_id), 'document_detail_view') ?>">
                                    <?php echo $this->translate("view"); ?> 
                                </a>
                                |
                                <?php
                                echo '<a href="https://docs.google.com/uc?id=' . $item->google_file_id . '&export=download" title="' . $this->translate("Open link in a new window") . '" target="_blank" class="">download</a>';
                                ?>
                                |
                                <?php echo '<a title="' . $this->translate("preview") . '" href="https://docs.google.com/file/d/' . $item->google_file_id . '/preview?TB_iframe=true&width=600&height=550"  class="smoothbox">preview</a>'; ?>
                                |
                                <?php
                                echo $this->htmlLink(array('route' => 'default', 'module' => 'document', 'controller' => 'admin-manage', 'action' => 'delete', 'document_id' => $item->document_id), $this->translate('delete'), array(
                                    'class' => 'smoothbox',
                                ))
                                ?> 
                            </td>
                        </tr>
                    <?php endforeach; ?>
                <?php endif; ?>
            </tbody>
        </table>
        <br />
        <div class='buttons'>
            <button type='submit'><?php echo $this->translate('Delete Selected'); ?></button>
        </div>
    </form>
<?php else: ?>
    <div class="tip">
        <span>
            <?php echo $this->translate('No results were found.'); ?>
        </span>
    </div>
<?php endif; ?>

<script type="text/javascript">
    var subcategory = function (category_id, sub, subcatname, subsubcate)
    {
        if (scriptJquery('#subcategory_backgroundimage').length)
            scriptJquery('#subcategory_backgroundimage').css( 'display', 'block' );
        if (scriptJquery('#subcategory_id').length)
            scriptJquery('#subcategory_id').css( 'display', 'none' );
        if (scriptJquery('#subcategory_id-label').length)
            scriptJquery('#subcategory_id-label').css( 'display', 'none' );
        if (scriptJquery('#subsubcategory_id').length)
            scriptJquery('#subsubcategory_id').css( 'display', 'none' );
        if (scriptJquery('#subsubcategory_id-label').length)
            scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
        var url = '<?php echo $this->url(array('action' => 'sub-category'), 'document_general', true); ?>';
        en4.core.request.send(scriptJquery.ajax({
            url: url,
            dataType: 'json',
            data: {
                format: 'json',
                category_id_temp: category_id
            },
            success: function (responseJSON) {
                if (scriptJquery('#subcategory_backgroundimage').length)
                    scriptJquery('#subcategory_backgroundimage').css( 'display', 'none' );
                clear('subcategory_id');
                var subcatss = responseJSON.subcats;
                addOption(document.getElementById('subcategory_id'), " ", '0');
                for (i = 0; i < subcatss.length; i++) {
                    addOption(document.getElementById('subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
                    document.getElementById('subcategory_id').value = sub;
                }
                if (category_id == 0) {
                    clear('subcategory_id');
                    if (scriptJquery('#subcategory_id').length)
                        scriptJquery('#subcategory_id').css( 'display', 'none' );
                    if (scriptJquery('#subcategory_id-label').length)
                        scriptJquery('#subcategory_id-label').css( 'display', 'none' );
                    if (scriptJquery('#subsubcategory_id').length)
                        scriptJquery('#subsubcategory_id').css( 'display', 'none' );
                    if (scriptJquery('#subsubcategory_id-label').length)
                        scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
                }
            }
        }));

        changesubcategory(sub, subsubcate)
    };

    function clear(ddName)
    {
        for (var i = (document.getElementById(ddName).options.length - 1); i >= 0; i--)
        {
            document.getElementById(ddName).options[ i ] = null;
        }
    }

    function addOption(selectbox, text, value)
    {
        var optn = document.createElement("OPTION");
        optn.text = text;
        optn.value = value;
        if (optn.text != '' && optn.value != '') {
            scriptJquery('#subcategory_id').css( 'display', 'block' );
            scriptJquery('#subcategory_id-label').css( 'display', 'block' );
            selectbox.options.add(optn);
        } else {
            scriptJquery('#subcategory_id').css( 'display', 'none' );
            scriptJquery('#subcategory_id-label').css( 'display', 'none' );
            selectbox.options.add(optn);
        }
    }

    var cat = '<?php echo $this->category_id ?>';
    if (cat != '') {
        var sub = '<?php echo $this->subcategory_id; ?>';
        var subcatname = "<?php echo $this->subcategory_name; ?>";
        var subsubcate = '<?php echo $this->subsubcategory_id; ?>';
        subcategory(cat, sub, subcatname, subsubcate);
    }

    function addSubOption(selectbox, text, value)
    {
        var optn = document.createElement("OPTION");
        optn.text = text;
        optn.value = value;
        if (optn.text != '' && optn.value != '') {
            scriptJquery('#subsubcategory_id').css( 'display', 'block' );
            if (scriptJquery('#subsubcategory_id-wrapper').length)
                scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'block' );
            if (scriptJquery('#subsubcategory_id-label').length)
                scriptJquery('#subsubcategory_id-label').css( 'display', 'block' );
            selectbox.options.add(optn);
        } else {
            scriptJquery('#subsubcategory_id').css( 'display', 'none' );
            if (scriptJquery('#subsubcategory_id-wrapper').length)
                scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'none' );
            if (scriptJquery('#subsubcategory_id-label').length)
                scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
            selectbox.options.add(optn);
        }

    }
    function changesubcategory(subcatid, subsubcate) {
        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper').css( 'display', 'none' );
        }
        if (subcatid != 0)
            scriptJquery('#subsubcategory_backgroundimage').css( 'display', 'block' );
        var url = '<?php echo $this->url(array('action' => 'subsub-category'), 'document_general', true); ?>';
        var request = scriptJquery.ajax({
            url: url,
            dataType: 'json',
            data: {
                format: 'json',
                subcategory_id_temp: subcatid
            },
            success: function (responseJSON) {
                scriptJquery('#subsubcategory_backgroundimage').css( 'display', 'none' );
                if (scriptJquery('#buttons-wrapper').length) {
                    scriptJquery('#buttons-wrapper').css( 'display', 'block' );
                }

                clear('subsubcategory_id');
                var subsubcatss = responseJSON.subsubcats;

                addSubOption(document.getElementById('subsubcategory_id'), " ", '0');
                for (i = 0; i < subsubcatss.length; i++) {
                    addSubOption(document.getElementById('subsubcategory_id'), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
                    document.getElementById('subsubcategory_id').value = subsubcate;
                }
            }
        });
        en4.core.request.send(request);
    }
    if (scriptJquery('#subcategory_id').length)
        scriptJquery('#subcategory_id').css( 'display', 'none' );
    if (scriptJquery('#subcategory_id-label').length)
        scriptJquery('#subcategory_id-label').css( 'display', 'none' );
    if (scriptJquery('#subsubcategory_id').length)
        scriptJquery('#subsubcategory_id').css( 'display', 'none' );
    if (scriptJquery('#subsubcategory_id-label').length)
        scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
</script>