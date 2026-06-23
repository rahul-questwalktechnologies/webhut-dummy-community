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
<?php $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Document/externals/styles/style_document.css'); ?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
        . 'application/modules/Seaocore/externals/styles/styles.css');
?>
<script type="text/javascript">

    var form;

    var categoryAction = function (category, sub, categoryname, url)
    {
        if (scriptJquery('#filter_form').length) {
            var form = document.getElementById('filter_form');

            if (scriptJquery('#category').length) {
                form.elements['category'].value = category;
            }

            if (scriptJquery('#category_id').length) {
                form.elements['category_id'].value = category;
            }

            if (scriptJquery('#categoryname').length) {
                form.elements['categoryname'].value = categoryname;
            }

            if (scriptJquery('#subcategory').length) {
                form.elements['subcategory'].value = 0;
            }

            if (scriptJquery('#subcategoryname').length) {
                form.elements['subcategoryname'].value = 0;
            }

            form.submit();
        } else if (scriptJquery('#filter_form_category').length) {
            var form = document.getElementById('filter_form_category');

            if (scriptJquery('#category').length) {
                form.elements['category'].value = category;
            }

            if (scriptJquery('#category_id').length) {
                form.elements['category_id'].value = category;
            }

            if (scriptJquery('#categoryname').length) {
                form.elements['categoryname'].value = categoryname;
            }

            if (scriptJquery('#subcategory').length) {
                form.elements['subcategory'].value = 0;
            }

            if (scriptJquery('#subcategoryname').length) {
                form.elements['subcategoryname'].value = 0;
            }

            form.submit();

//       if(url == '') {
//         window.location.href='<?php //echo $this->url(array('action' => 'browse'), 'document_browse', true)          ?>';
//       } else {
//         window.location.href= url;
//       }
        }
    }

    var subcategoryAction = function (category, subcategory, categoryname, subcategoryname, url, subsubcategory, subsubcategoryname)
    {
        if (scriptJquery('#filter_form').length) {
            var form = document.getElementById('filter_form');

            if (scriptJquery('#category').length) {
                form.elements['category'].value = category;
                form.elements['category_id'].value = 0;
            }

            if (scriptJquery('#categoryname').length) {
                form.elements['categoryname'].value = categoryname;
            }

            if (scriptJquery('#subcategory').length) {
                form.elements['subcategory'].value = subcategory;
                form.elements['subcategory_id'].value = 0;
            }
            if (scriptJquery('#subcategoryname').length) {
                form.elements['subcategoryname'].value = subcategoryname;
            }

            if (scriptJquery('#subsubcategory').length) {
                form.elements['subsubcategory'].value = subsubcategory;
                form.elements['subsubcategory_id'].value = 0;
            }

            if (scriptJquery('#subsubcategoryname').length) {
                form.elements['subsubcategoryname'].value = subsubcategoryname;
            }

            form.submit();
        } else if (scriptJquery('#filter_form_category').length) {
            var form = document.getElementById('filter_form_category');

            if (scriptJquery('#category').length) {
                form.elements['category'].value = category;
            }

            if (scriptJquery('#category_id').length) {
                form.elements['category_id'].value = category;
            }

            if (scriptJquery('#categoryname').length) {
                form.elements['categoryname'].value = categoryname;
            }

            if (scriptJquery('#subcategory').length) {
                form.elements['subcategory'].value = subcategory;
            }
            if (scriptJquery('#subcategoryname').length) {
                form.elements['subcategoryname'].value = subcategoryname;
            }

            if (scriptJquery('#subsubcategory').length) {
                form.elements['subsubcategory'].value = subsubcategory;
            }

            if (scriptJquery('#subsubcategoryname').length) {
                form.elements['subsubcategoryname'].value = subsubcategoryname;
            }
            form.submit();

//          if(url == '') {
//         window.location.href='<?php //echo $this->url(array('action' => 'browse'), 'document_browse', true)          ?>';
//       } else {
//         window.location.href= url;
//       }
        }
    }

    function show_subcat(cat_id)
    {
        if (document.getElementById('subcat_' + cat_id)) {
            if (document.getElementById('subcat_' + cat_id).style.display == 'block') {
                document.getElementById('subcat_' + cat_id).style.display = 'none';
               // document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Document/externals/images/plus16.gif';
                 scriptJquery('#img_' + cat_id).removeClass('seaocore_icon_minus').addClass('seaocore_plus_icon');
            } else if (document.getElementById('subcat_' + cat_id).style.display == '') {
                document.getElementById('subcat_' + cat_id).style.display = 'none';
              //  document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Document/externals/images/plus16.gif';
              scriptJquery('#img_' + cat_id).removeClass('seaocore_icon_minus').addClass('seaocore_plus_icon');
            } else {
                document.getElementById('subcat_' + cat_id).style.display = 'block';
              //  document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Document/externals/images/minus16.gif';
              scriptJquery('#img_' + cat_id).removeClass('seaocore_plus_icon').addClass('seaocore_icon_minus');
            }
        }
    }

    function show_subsubcat(cat_id)
    {
        if (document.getElementById('subsubcat_' + cat_id)) {
            if (document.getElementById('subsubcat_' + cat_id).style.display == 'block') {
                document.getElementById('subsubcat_' + cat_id).style.display = 'none';
               // document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Document/externals/images/plus16.gif';
               scriptJquery('#img_' + cat_id).removeClass('seaocore_icon_minus').addClass('seaocore_plus_icon');
            } else if (document.getElementById('subsubcat_' + cat_id).style.display == '') {
                document.getElementById('subsubcat_' + cat_id).style.display = 'none';
              //  document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Document/externals/images/plus16.gif';
               scriptJquery('#img_' + cat_id).removeClass('seaocore_icon_minus').addClass('seaocore_plus_icon');
            } else {
                document.getElementById('subsubcat_' + cat_id).style.display = 'block';
              //  document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Document/externals/images/minus16.gif';
               scriptJquery('#img_' + cat_id).removeClass('seaocore_plus_icon').addClass('seaocore_icon_minus');
            }
        }
    }
</script>

<?php if (engine_count($this->categories)): ?>
    <form id='filter_form_category' class='global_form_box' method='get' action='<?php echo $this->url(array('action' => 'browse'), 'document_browse', true) ?>' style='display: none;'>
        <input type="hidden" id="category" name="category"  value=""/>
        <input type="hidden" id="category_id" name="category_id"  value=""/>
        <input type="hidden" id="categoryname" name="categoryname"  value=""/>
        <input type="hidden" id="subsubcategory" name="subsubcategory" value=""/>
        <input type="hidden" id="subcategory" name="subcategory"  value=""/>
        <input type="hidden" id="subcategoryname" name="subcategoryname"  value=""/>
        <input type="hidden" id="subsubcategoryname" name="subsubcategoryname" value=""/>
    </form>
    <ul class="seaocore_browse_category">
  
        <?php foreach ($this->categories as $category): ?>
            <?php $total_subcat = engine_count($category['sub_categories']); ?>

            <?php if ($total_subcat > 0): ?>
                <li>
                    <div class="cat" >
                        <a href="javascript:show_subcat('<?php echo $category['category_id'] ?>')" id='button_<?php echo $category['category_id'] ?>'>
                            <?php if ($this->category != $category['category_id']): ?>
                                <span class='icon seaocore_plus_icon' id='img_<?php echo $category['category_id'] ?>'></span>
                            <?php elseif ($this->subcategorys != 0 && $this->category == $category['category_id']): ?>
                                <span class='icon seaocore_icon_minus' id='img_<?php echo $category['category_id'] ?>'></span>
                            <?php elseif ($this->category != 0 && $this->category == $category['category_id']): ?>
                                 <span class='icon seaocore_icon_minus' id='img_<?php echo $category['category_id'] ?>'></span>
                            <?php endif; ?>
                        </a>
                        <a <?php if ($this->category == $category['category_id']): ?>class="bold"<?php endif; ?> href='javascript:void(0);' onclick="javascript:subcategoryAction('<?php echo $category['category_id'] ?>', 0, '<?php echo Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($category['category_name']) ?>', 0, '<?php echo $this->url(array('category' => $category["category_id"]), 'document_browse', true); ?>', 0, 0);">
                            <?php echo $this->translate($category['category_name']) ?>
                        </a>
                    </div>

                    <div class="subcat" id="subcat_<?php echo $category['category_id'] ?>" <?php if ($this->category != $category['category_id'] || $this->subcategorys == 0): ?>style="display:none;"<?php endif; ?> >
                        <?php foreach ($category['sub_categories'] as $subcategory) : ?>
                            <?php $total_subsubcat = engine_count($subcategory['tree_sub_cat']); ?>
                            <?php if ($total_subsubcat > 0): ?>
                                <div class="subcat_second">
                                    <a href="javascript:show_subsubcat('<?php echo $subcategory['sub_cat_id'] ?>')" id='button_<?php echo $subcategory['sub_cat_id'] ?>'>
                                        <?php if ($this->subcategorys != $subcategory['sub_cat_id']): ?>
                                            
                                            <span class='icon seaocore_plus_icon' id='img_<?php echo $subcategory['sub_cat_id'] ?>'></span>
                                        <?php elseif ($this->subsubcategorys != 0 && $this->subcategorys == $subcategory['sub_cat_id']): ?>
                                         
                                            <span class='icon seaocore_icon_minus' id='img_<?php echo $subcategory['sub_cat_id'] ?>'></span>
                                        <?php elseif ($this->subcategorys != 0 && $this->subcategorys == $subcategory['sub_cat_id']): ?>
                                           <span class='icon seaocore_icon_minus' id='img_<?php echo $subcategory['sub_cat_id'] ?>'></span>
                                        <?php endif; ?>
                                    </a>
                                    <a <?php if ($this->subcategorys == $subcategory['sub_cat_id']): ?>class="bold"<?php endif; ?>  href='javascript:void(0);' onclick="javascript:subcategoryAction('<?php echo $category['category_id'] ?>', '<?php echo $subcategory['sub_cat_id'] ?>', '<?php echo Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($category['category_name']) ?>', '<?php echo Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($subcategory['sub_cat_name']) ?>', '<?php echo $this->url(array('category' => $category["category_id"], 'subcategory' => $subcategory["sub_cat_id"]), 'document_browse', true); ?>', 0, 0);">
                                        <?php echo $this->translate($subcategory['sub_cat_name']) ?>
                                    </a>
                                </div>  
                                <div class="subcat_third" id="subsubcat_<?php echo $subcategory['sub_cat_id'] ?>" <?php if ($this->subcategorys != $subcategory['sub_cat_id'] || $this->subsubcategorys == 0): ?>style="display:none;"<?php endif; ?> >
                                    <?php if (isset($subcategory['tree_sub_cat'])): ?>
                                        <?php foreach ($subcategory['tree_sub_cat'] as $subsubcategory) : ?>
                                            <a <?php if ($this->subsubcategorys == $subsubcategory['tree_sub_cat_id']): ?>class="bold"<?php endif; ?>  href='javascript:void(0);' onclick="javascript:subcategoryAction('<?php echo $category['category_id'] ?>', '<?php echo $subcategory['sub_cat_id'] ?>', '<?php echo Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($category['category_name']) ?>', '<?php echo Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($subcategory['sub_cat_name']) ?>', '<?php echo $this->url(array('category' => $category["category_id"], 'subcategory' => $subcategory["sub_cat_id"]), 'document_browse', true); ?>', '<?php echo $subsubcategory['tree_sub_cat_id'] ?>', '<?php echo $subsubcategory['tree_sub_cat_name'] ?>');">
                                                <img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Document/externals/images/gray_arrow.png" alt="">
                                                <?php echo $this->translate($subsubcategory['tree_sub_cat_name']); ?>
                                            </a>
                                        <?php endforeach; ?>
                                    <?php endif; ?>
                                </div>
                            <?php else: ?>
                                <div class="subcat_second">
                                    <span  class='icon seaocore_icon_minus'></span>
                                    <a <?php if ($this->subcategorys == $subcategory['sub_cat_id']): ?>class="bold"<?php endif; ?>  href='javascript:void(0);' onclick="javascript:subcategoryAction('<?php echo $category['category_id'] ?>', '<?php echo $subcategory['sub_cat_id'] ?>', '<?php echo Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($category['category_name']) ?>', '<?php echo Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($subcategory['sub_cat_name']) ?>', '<?php echo $this->url(array('category' => $category["category_id"], 'subcategory' => $subcategory["sub_cat_id"]), 'document_browse', true); ?>', 0, 0);">
                                        <?php echo $this->translate($subcategory['sub_cat_name']); ?>
                                    </a>
                                </div>  
                            <?php endif; ?>
                        <?php endforeach; ?>
                    </div>
                </li>
            <?php else: ?>
                <li>
                    <div class="cat">
                        <span  class='icon seaocore_icon_minus'></span>
                        <a <?php if ($this->category == $category['category_id']): ?>class="bold"<?php endif; ?>  href='javascript:void(0);' onclick="javascript:categoryAction('<?php echo $category["category_id"] ?>', 0, '<?php echo Engine_Api::_()->getDbTable('categories', 'document')->getCategorySlug($category["category_name"]) ?>', '<?php echo $this->url(array('category' => $category["category_id"]), 'document_browse', true); ?>');"><?php echo $this->translate($category['category_name']) ?>
                        </a>
                    </div>
                </li>
            <?php endif; ?>
        <?php endforeach; ?>
    </ul>
<?php endif; ?>
