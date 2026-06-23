<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: manage.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
        . 'application/modules/Seaocore/externals/styles/styles.css');
?>
<?php
$this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Document/externals/scripts/core.js');
?>
<?php $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Document/externals/styles/style_document.css'); ?>
<script type="text/javascript">

    var searchDocuments = function () {

        var formElements = scriptJquery('#filter_form').find('li');
        formElements.each(function (i, el) {
            var field_style = el.style.display;
            if (field_style == 'none') {
                el.remove();
            }
        });

        document.getElementById('filter_form').submit();
    }

</script>


<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array(
//         'topLevelId' => (int) @$this->topLevelId,
//         'topLevelValue' => (int) @$this->topLevelValue
))
?>

<?php if ($this->paginator->count() > 0): ?> 
    <?php if ($this->countLayoutsViews > 1): ?>
        <ul id="main_tabs">                                         
            <li class="seaocore_tbs_widget_filter_icon"> 
                <div class="seaocore_tbs_widget_tip"><?php echo $this->translate('Grid View'); ?></div>
                <span id="browse_grid_view" class="seaocore_tab_icon tab_icon_grid_view" onclick="rswitchviewDocument(1);"></span>
            </li> 
            <li class="seaocore_tbs_widget_filter_icon">
                <div class="seaocore_tbs_widget_tip"><?php echo $this->translate('List View'); ?></div>
                <span id="browse_list_view" class="seaocore_tab_icon tab_icon_list_view" onclick="rswitchviewDocument(0);"></span>
            </li>
        </ul>
    <?php endif; ?>
     <div style="border-bottom:1px solid #ededed; padding:12px; margin-bottom:20px;"></div>
    <div id="list_view" class="document_img_view" style="display:block;">
        <ul class="seaocore_pagination_content">
            <?php $this->widgetSettings['can_view'] = $this->can_view; ?>
            <?php $this->widgetSettings['can_edit'] = $this->can_edit; ?>
            <?php $this->widgetSettings['can_delete'] = $this->can_delete; ?>
            <?php $this->widgetSettings['can_profile_doc'] = $this->can_profile_doc; ?>
            <?php foreach ($this->paginator as $document): ?>
                <?php echo $this->partial('_gridView.tpl', 'document', array_merge(array('document' => $document), $this->widgetSettings)); ?>
            <?php endforeach; ?>
        </ul>
    </div>
    <div id="grid_view" style="display:none;">
        <ul class="seaocore_browse_list seaocore_pagination_content">
            <?php foreach ($this->paginator as $document): ?>
                <li>
                    <div class='document_list_view'>
                        <?php $fsContent = ""; ?>
                        <?php if ($document->featured && engine_in_array('featured', $this->widgetSettings['documentOption'])): ?>
                            <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
                        <?php endif; ?>
                        <?php if ($document->sponsored && engine_in_array('sponsored', $this->widgetSettings['documentOption'])): ?>
                            <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
                        <?php endif; ?>
                        <div class="document_social_share_links">
                            <?php echo $this->documentShareLinks($document, $this->widgetSettings['documentOption'], true) ?>
                        </div>
                        <?php
                        if ($document->photo_id) {
                            echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $document->getPhotoUrl() . ");'></i>" . '<div class="document_icon">' . $document->getDocumentExtThumbnailUrl() . '</div>');
                        } else if ($document->thumbnail) {
                            echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $document->thumbnail . ");'></i>" . '<div class="document_icon">' . $document->getDocumentExtThumbnailUrl() . '</div>');
                        } else {
                            $defaultImage = $this->layout()->staticBaseUrl . 'application/modules/Document/externals/images/document_thumb.png';
                            echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span> " . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $defaultImage . ");'></i>");
                        }
                        ?>
                    </div>

                    <div class="seaocore_browse_list_options">
                        <?php if ($document->approved != 1): ?>
                            <span class="document_icon_disapproved"><?php echo $this->translate('Not Approved'); ?></span>
                        <?php endif; ?>
                        <?php if ($this->can_view): ?>
                            <?php echo $this->htmlLink($document->getHref(), $this->translate('View Document'), array('class' => 'buttonlink seaocore_icon_view')) ?>
                        <?php endif; ?>
                        <?php if ($this->can_edit): ?>
                            <?php
                            if ($document->draft == 1)
                                echo $this->htmlLink(array('route' => 'document_publish', 'document_id' => $document->document_id), $this->translate('Publish Document'), array(
                                    'class' => 'buttonlink smoothbox icon_document_publish'))
                                ?>   
                            <?php echo $this->htmlLink(array('route' => 'document_edit', 'document_id' => $document->document_id), $this->translate('Edit Document'), array('class' => 'buttonlink seaocore_icon_edit')) ?>
                        <?php endif; ?>
                        <?php if ($this->can_delete): ?>
                            <?php
                            echo $this->htmlLink(array('route' => 'document_delete', 'document_id' => $document->document_id), $this->translate('Delete Document'), array(
                                'class' => 'buttonlink seaocore_icon_remove'))
                            ?>
                        <?php endif; ?>
                        <?php if ($this->can_profile_doc && empty($document->profile_doc)): ?>
                            <?php echo $this->htmlLink(array('route' => 'document_profile_doc', 'document_id' => $document->document_id), $this->translate('Make Profile Document'), array('class' => 'buttonlink smoothbox seaocore_icon_profile')) ?>
                        <?php elseif ($this->can_profile_doc && !empty($document->profile_doc)): ?>
                            <?php echo $this->htmlLink(array('route' => 'document_profile_doc', 'document_id' => $document->document_id), $this->translate('Remove as Profile Document'), array('class' => 'buttonlink smoothbox seaocore_icon_delete')) ?>
                        <?php endif; ?>  
                    </div>
                    <div class='seaocore_browse_list_info document_border'>
                        <?php if (engine_in_array('title', $this->widgetSettings['documentOption']) || engine_in_array('rating', $this->widgetSettings['documentOption'])) : ?>
                            <div class='seaocore_browse_list_info_title'>
                                <?php if (engine_in_array('rating', $this->widgetSettings['documentOption']) && ($document->rating > 0) && ($this->show_rate == 1)): ?>
                                    <div class="document_ratings"><?php echo $this->documentRatingInfo($document); ?></div>
                                <?php endif; ?>
                                <?php if (engine_in_array('title', $this->widgetSettings['documentOption'])) : ?>     
                                    <p>
                                        <?php
                                        $item_title = Engine_Api::_()->document()->truncateText($document->document_title, $this->widgetSettings['truncation']);
                                        ?>
                                        <?php echo $this->htmlLink($document->getHref(), $item_title, array('title' => $document->document_title)) ?>
                                    </p>
                                <?php endif; ?>
                            </div>
                        <?php endif; ?>

                        <div class='document_list_view_list_info_date  seaocore_icon_date'>
                            <?php echo $this->timestamp(strtotime($document->creation_date)) ?>
                        </div>
                        <?php if (engine_in_array('owner', $this->widgetSettings['documentOption'])) : ?>
                            <?php echo $this->postedBy($document); ?>
                        <?php endif; ?>

                        <?php if ($document->category_id): ?>
                            <?php $category = Engine_Api::_()->getDbtable('categories', 'document')->getCategory($document->category_id); ?>
                            <?php echo $this->translate('Category:'); ?> 

                            <?php echo $this->htmlLink($this->url(array('category_id' => $document->category_id, 'categoryname' => Engine_Api::_()->getDbtable('categories', 'document')->getCategorySlug($category->category_name)), 'document_browse'), $this->translate($category->category_name)) ?>
                        <?php endif; ?> 

                        <?php if (engine_in_array('comment', $this->widgetSettings['documentOption'])) : ?>
                            <?php $count = $this->locale()->toNumber($document->comment_count); ?>
                            <?php $countText = $this->translate(array('%s comment', '%s comments', $document->comment_count), $count); ?>
                            <span class="seaocore_icon_comment" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                            </span> 
                        <?php endif; ?>
                        <?php if (engine_in_array('view', $this->widgetSettings['documentOption'])) : ?>
                            <?php $count = $this->locale()->toNumber($document->views); ?>
                            <?php $countText = $this->translate(array('%s view', '%s views', $document->views), $count); ?>
                            <span class="seaocore_icon_view" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                            </span> 
                        <?php endif; ?>
                        <?php if (engine_in_array('like', $this->widgetSettings['documentOption'])) : ?>
                            <?php $count = $this->locale()->toNumber($document->like_count); ?>
                            <?php $countText = $this->translate(array('%s like', '%s likes', $document->like_count), $count); ?>
                            <span class="seaocore_icon_like" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                            </span>
                        <?php endif; ?>

                    </div>
                    <div class='document_browse_description'>
                        <?php echo Engine_Api::_()->document()->truncateText($document->document_description, $this->widgetSettings['descriptionTruncation']); ?>
                    </div>
                </li>
            <?php endforeach; ?>
        </ul>
    </div>

    <div class="clr" id="scroll_bar_height"></div>
    <?php if (empty($this->is_ajax)) : ?>
        <div class = "seaocore_view_more mtop10" id="seaocore_view_more" style="display: none;">
            <?php
            echo $this->htmlLink('javascript:void(0);', $this->translate('View More'), array(
                'id' => '',
                'class' => 'buttonlink icon_viewmore'
            ))
            ?>
        </div>
        <div class="seaocore_view_more" id="loding_image" style="display: none;">
            <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' style='margin-right: 5px;' />
            <?php echo $this->translate("Loading ...") ?>
        </div>
        <div id="hideResponse_div"> </div>
    <?php endif; ?>
<?php elseif ($this->search || $this->category || $this->draft): ?>
    <div class="tip">
        <span>
            <?php echo $this->translate('You do not have any documents matching your search criteria.'); ?>
        </span>
    </div>
<?php else: ?>
    <div class="tip">
        <span>
            <?php echo $this->translate('You do not have any documents.'); ?>
            <?php if ($this->can_create): ?>
                <?php echo $this->translate('Get started by %1$screating%2$s one!', '<a href="' . $this->url(array(), 'document_create') . '">', '</a>'); ?>
            <?php endif; ?>
        </span>
    </div>
<?php endif; ?>


<?php if (empty($this->is_ajax)) : ?>
    <script type="text/javascript">
        function viewMoreDocument()
        {
            scriptJquery('#seaocore_view_more').css( 'display', 'none' );
            scriptJquery('#loding_image').css( 'display', '' );
            var params = {
                requestParams:<?php echo json_encode($this->params) ?>
            };
            setTimeout(function () {
                en4.core.request.send(scriptJquery.ajax({
                    method: 'get',
                    'url': en4.core.baseUrl + 'widget/index/mod/document/name/manage-documents',
                    dataType: 'html',
                    data: scriptJquery.extend(params.requestParams, {
                        format: 'html',
                        subject: en4.core.subject.guid,
                        page: getNextPage(),
                        isajax: 1,
                        itemCount: '<?php echo $this->total_count; ?>',
                        orderby: '<?php echo $this->orderby; ?>',
                        show_content: '<?php echo $this->showContent; ?>',
                        loaded_by_ajax: true,
                        widgetSettings: <?php echo Zend_Json_Encoder::encode($this->widgetSettings); ?>,
                        listView: '<?php echo $this->listView; ?>',
                        gridView: '<?php echo $this->gridView; ?>',
                        defaultView: '<?php echo $this->defaultView; ?>',
                        layoutsViews: <?php echo Zend_Json_Encoder::encode($this->layoutsViews); ?>,
                        layoutsOrder: '<?php echo $this->layoutsOrder; ?>',
                    }),
                    evalScripts: true,
                    success: function (responseHTML) {
                        scriptJquery('#hideResponse_div').html( responseHTML );
                        if (scriptJquery('#grid_view').length) {
                            scriptJquery('#grid_view').find('.seaocore_pagination_content').html( scriptJquery('#grid_view').find('.seaocore_pagination_content').html() + scriptJquery('#hideResponse_div').find('#grid_view').find('.seaocore_pagination_content').html());
                        }
                        if (scriptJquery('#list_view').length) {
                            scriptJquery('#list_view').find('.seaocore_pagination_content').html( scriptJquery('#list_view').find('.seaocore_pagination_content').html() + scriptJquery('#hideResponse_div').find('#list_view').find('.seaocore_pagination_content').html());
                        }
                        scriptJquery('#hideResponse_div').html( '' );
                        scriptJquery('#loding_image').css( 'display', 'none' );

                        // rswitchviewDocument(0);
                        if (scriptJquery('#browse_grid_view').hasClass('active') === true && scriptJquery('#browse_list_view').hasClass('active') === false) {
                            rswitchviewDocument(1);
                        }
                        if (scriptJquery('#browse_list_view').hasClass('active') === false && scriptJquery('#browse_list_view').hasClass('active') === true) {
                            rswitchviewDocument(0);
                        }

                    }
                }), {force: true});
            }, 800);

            return false;
        }
    </script>
<?php endif; ?>

<?php if ($this->showContent == 3): ?>
    <script type="text/javascript">
        en4.core.runonce.add(function () {
            scriptJquery('#seaocore_view_more').css( 'display', 'block' );
            hideViewMoreLink('<?php echo $this->showContent; ?>');
        });</script>
<?php elseif ($this->showContent == 2): ?>
    <script type="text/javascript">
        en4.core.runonce.add(function () {
            scriptJquery('#seaocore_view_more').css( 'display', 'block' );
            hideViewMoreLink('<?php echo $this->showContent; ?>');
        });</script>
<?php else: ?>
    <script type="text/javascript">
        en4.core.runonce.add(function () {
            scriptJquery('#seaocore_view_more').css( 'display', 'none' );
        });
    </script>
    <?php
    if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('siteadvsearch')) {
        echo $this->paginationControl($this->paginator, null, array("pagination/pagination.tpl", "siteadvsearch"), array("query" => $this->formValues, 'pageAsQuery' => true));
    } else {
        echo $this->paginationControl($this->paginator, null, null, array('query' => $this->formValues, 'pageAsQuery' => true,));
    };
    ?>
<?php endif; ?>


<script type="text/javascript">
    var pageAction = function (page) {
        document.getElementById('page').value = page;
        scriptJquery('#filter_form').submit();
    };

    var categoryManageAction = function (category) {
        document.getElementById('page').value = 1;
        document.getElementById('category').value = category;

        if (typeof (document.getElementById('category_id'))) {
            document.getElementById('category_id').value = category;
            var profile_type = getProfileType(category);
            document.getElementById('profile_type').value = profile_type;
            changeFields(document.getElementById('profile_type'));
            subcategories(this.value, '', '');
        }

        scriptJquery('#filter_form').submit();
    };

    window.addEventListener('onChangeFields', function () {
        var firstSep = scriptJquery('li.browse-separator-wrapper')[0];
        var lastSep;
        var nextEl = firstSep;
        var allHidden = true;
        do {
            nextEl = nextEl.nextAll()[0];
            if (nextEl.getAttribute('class') == 'browse-separator-wrapper') {
                lastSep = nextEl;
                nextEl = false;
            } else {
                allHidden = allHidden && (nextEl.style.display == 'none');
            }
        } while (nextEl);
        if (lastSep) {
            lastSep.style.display = (allHidden ? 'none' : '');
        }
    });
</script>

<script type="text/javascript">

    var getProfileType = function (category_id) {
        var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'document')->getMapping('profile_type')); ?>;
        for (i = 0; i < mapping.length; i++) {
            if (mapping[i].category_id == category_id)
                return mapping[i].profile_type;
        }
        return 0;
    };

    var form;

    if (scriptJquery('#filter_form').length) {
        var form = document.getElementById('filter_form');
    } else if (scriptJquery('#filter_form_category').length) {
        var form = document.getElementById('filter_form_category');
    }

    var subcategories = function (category_id, sub, subcatname, subsubcat)
    {

        if (scriptJquery('#category_id').length && form.elements['category_id']) {
            form.elements['category_id'].value = '<?php echo $this->category_id ?>';
        }
        if (scriptJquery('#subcategory_id').length && form.elements['subcategory_id']) {
            form.elements['subcategory_id'].value = '<?php echo $this->subcategory_id ?>';
        }
        if (scriptJquery('#subsubcategory_id').length && form.elements['subsubcategory_id']) {
            form.elements['subsubcategory_id'].value = '<?php echo $this->subsubcategory_id ?>';
        }
        if (category_id != '' && form.elements['category_id']) {
            form.elements['category_id'].value = category_id;
        }
        if (category_id != 0) {
            if (sub == '')
                subsubcat = 0;
            changesubcategory(sub, subsubcat);
        }

        var url = '<?php echo $this->url(array('action' => 'sub-category'), 'document_general', true); ?>';
        en4.core.request.send(scriptJquery.ajax({
            url: url,
            dataType: 'json',
            data: {
                format: 'json',
                category_id_temp: category_id
            },
            success: function (responseJSON) {
                clear('subcategory_id');
                var subcatss = responseJSON.subcats;
                addOption(document.getElementById('subcategory_id'), " ", '0');
                for (i = 0; i < subcatss.length; i++) {
                    addOption(document.getElementById('subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
                    scriptJquery('#subcategory_id').val(sub);
                    form.elements['subcategory'].value = scriptJquery('#subcategory_id').val();
                    form.elements['categoryname'].value = subcatss[i]['categoryname_temp'];
                    form.elements['category'].value = category_id;
                    form.elements['subcategory_id'].value = scriptJquery('#subcategory_id').val();
                    if (form.elements['subsubcategory'])
                        form.elements['subsubcategory'].value = subsubcat;
                    if (form.elements['subsubcategory_id'])
                        form.elements['subsubcategory_id'].value = subsubcat;
                }

                if (subcatss.length == 0) {
                    form.elements['categoryname'].value = 0;
                }

                if (category_id == 0) {
                    clear('subcategory_id');
                    clear('subsubcategory_id');
                    scriptJquery('#subcategory_id').css( 'display', 'none' );
                    scriptJquery('#subcategory_id-label').css( 'display', 'none' );
                    scriptJquery('#subsubcategory_id').css( 'display', 'none' );
                    scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
                }
            }
        }));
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

    var changesubcategory = function (subcatid, subsubcat)
    {
        var url = '<?php echo $this->url(array('action' => 'subsub-category'), 'document_general', true); ?>';
        var request = scriptJquery.ajax({
            url: url,
            dataType: 'json',
            data: {
                format: 'json',
                subcategory_id_temp: subcatid
            },
            success: function (responseJSON) {
                clear('subsubcategory_id');
                var subsubcatss = responseJSON.subsubcats;
                addSubOption(document.getElementById('subsubcategory_id'), " ", '0');
                for (i = 0; i < subsubcatss.length; i++) {
                    addSubOption(document.getElementById('subsubcategory_id'), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
                    document.getElementById('subsubcategory_id').value = subsubcat;
                    if (form.elements[' subsubcategory_id'])
                        form.elements[' subsubcategory_id'].value = scriptJquery('#subsubcategory_id').val();
                    if (form.elements[' subsubcategory'])
                        form.elements['subsubcategory'].value = scriptJquery('#subsubcategory_id').val();
                    if (scriptJquery('#subsubcategory_id').length) {
                        document.getElementById('subsubcategory_id').value = subsubcat;
                    }
                }

                if (subcatid == 0) {
                    clear('subsubcategory_id');
                    if (scriptJquery('#subsubcategory_id-label').length)
                        scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
                }
            }
        });
        en4.core.request.send(request);
    };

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

    var cat = '<?php echo $this->category_id ?>';

    if (cat != '') {
        var sub = '<?php echo $this->subcategory_id; ?>';
        var subcatname = '<?php echo $this->subcategory_name; ?>';
        var subsubcat = '<?php echo $this->subsubcategory_id; ?>';
        subcategories(cat, sub, subcatname, subsubcat);
    }

</script>

<script type="text/javascript">

    function getNextPage() {
        return <?php echo sprintf('%d', $this->paginator->getCurrentPageNumber() + 1) ?>
    }

    function hideViewMoreLink(showContent) {

        if (showContent == 3) {
            scriptJquery('#seaocore_view_more').css( 'display', 'none' );
            var totalCount = '<?php echo $this->paginator->count(); ?>';
            var currentPageNumber = '<?php echo $this->paginator->getCurrentPageNumber(); ?>';

            function doOnScrollLoadPage()
            {
                if (typeof (document.getElementById('scroll_bar_height').offsetParent) != undefined) {
                    var elementPostionY = document.getElementById('scroll_bar_height').offsetTop;
                } else {
                    var elementPostionY = scriptJquery('#scroll_bar_height').y;
                }
                if (elementPostionY <= scriptJquery(window).scrollTop() + (window.innerHeight - 40)) {
                    if ((totalCount != currentPageNumber) && (totalCount != 0))
                        viewMoreDocument();
                }
            }

            window.onscroll = doOnScrollLoadPage;

        } else if (showContent == 2)
        {
            var view_more_content = scriptJquery('#seaocore_view_more');
            view_more_content.css('display', '<?php echo ( $this->paginator->count() == $this->paginator->getCurrentPageNumber() || $this->totalCount == 0 ? 'none' : '' ) ?>');
            view_more_content.off('click');
            view_more_content.on('click', function () {
                viewMoreDocument();
            });
        }
    }

    function rswitchviewDocument(flage) {
        if (flage == 1) {
            if (scriptJquery('#grid_view').length)
                scriptJquery('#grid_view').css( 'display', 'none' );
            if (scriptJquery('#list_view').length)
                scriptJquery('#list_view').css( 'display', 'block' );
            if (scriptJquery('#browse_list_view').length)
                scriptJquery('#browse_list_view').removeClass('active');
            if (scriptJquery('#browse_grid_view').length)
                scriptJquery('#browse_grid_view').addClass('active');
        } else {
            if (scriptJquery('#grid_view').length)
                scriptJquery('#grid_view').css( 'display', 'block' );
            if (scriptJquery('#list_view').length)
                scriptJquery('#list_view').css( 'display', 'none' );
            if (scriptJquery('#browse_grid_view').length)
                scriptJquery('#browse_grid_view').removeClass('active');
            if (scriptJquery('#browse_list_view').length)
                scriptJquery('#browse_list_view').addClass('active');
        }

    }

<?php if (empty($this->is_ajax)): ?>
        window.addEventListener('DOMContentLoaded', function () {
            rswitchviewDocument(<?php echo $this->defaultView ?>);
        });
<?php endif; ?>
</script>