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

<?php
$this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Document/externals/scripts/core.js');
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/like.js');
?>

<?php $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Document/externals/styles/style_document.css'); ?>

<?php if ($this->canCreate && empty($this->is_ajax)): ?>

<div style="border-bottom:1px solid #ededed; margin-bottom:20px;">
    <div class="seaocore_add" style="display:inline-block;">
        <a href='<?php echo $this->url(array('parent_id' => $this->subjectIdentity, 'parent_type' => $this->subjectType, 'tab' => $this->identity), 'document_create', true) ?>' class='buttonlink document_new_icon'><?php echo $this->translate('Add Document'); ?></a>
    </div>
    </div>
<?php endif; ?>

<?php if ($this->paginator->count() > 0): ?>

    <?php if ($this->countLayoutsViews > 1): ?>
        <ul id="main_tabs" class="fright">                                         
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


    <div id="list_view"  style="display:none;">
        <ul class="seaocore_browse_list seaocore_pagination_content">
            <?php foreach ($this->paginator as $document): ?>
                <li>
                    <?php $fsContent = ""; ?>
                    <?php if ($document->featured): ?>
                        <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
                    <?php endif; ?>
                    <?php if ($document->sponsored): ?>
                        <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
                    <?php endif; ?>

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
                        <?php if ($this->can_view): ?>
                            <?php echo $this->htmlLink($document->getHref(), $this->translate('View Document'), array('class' => 'seaocore_icon_view')) ?>
                        <?php endif; ?>
                        <?php if ($this->can_edit): ?>
                            <?php
                            if ($document->draft == 1)
                                echo $this->htmlLink(array('route' => 'document_publish', 'document_id' => $document->document_id), $this->translate('Publish Document'), array(
                                    'class' => 'buttonlink smoothbox icon_document_publish'))
                                ?>   
                            <?php echo $this->htmlLink(array('route' => 'document_edit', 'document_id' => $document->document_id, 'tab' => $this->identity), $this->translate('Edit Document'), array('class' => 'seaocore_icon_edit')) ?>
                        <?php endif; ?>
                        <?php if ($this->can_delete): ?>
                            <?php
                            echo $this->htmlLink(array('route' => 'document_delete', 'document_id' => $document->document_id, 'tab' => $this->identity), $this->translate('Delete Document'), array(
                                'class' => 'seaocore_icon_remove'))
                            ?>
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
                                        $item_title = Engine_Api::_()->document()->truncateText($document->document_title, $this->truncation);
                                        ?>
                                        <?php echo $this->htmlLink($document->getHref(), $item_title, array('title' => $document->document_title)) ?>
                                    </p>
                                <?php endif; ?>
                            </div>
                        <?php endif; ?>

                        <div class='document_list_view_list_info_date'>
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

    <div id="grid_view" class="document_img_view" style="display:block;">
        <ul class="seaocore_pagination_content">
            <?php $this->widgetSettings['can_view'] = $this->can_view;?>
            <?php $this->widgetSettings['can_edit'] = $this->can_edit;?>
            <?php $this->widgetSettings['can_delete'] = $this->can_delete;?>
            <?php $this->widgetSettings['can_profile_doc'] = $this->can_profile_doc;?>
            <?php foreach ($this->paginator as $document): ?>
                <?php echo $this->partial('_gridView.tpl', 'document', array_merge(array('document' => $document ), $this->widgetSettings)); ?>
            <?php endforeach; ?>
        </ul>
    </div>

    <div class="clr" id="scroll_bar_height"></div>
    <?php if (empty($this->is_ajax)): ?>
        <div class = "seaocore_view_more mtop10" id="seaocore_view_more_document" style="display: none;">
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
<?php else: ?>
    <div class="tip">
            <span>
                <?php echo $this->translate('No documents have been added to this content yet.'); ?>
                <?php if ($this->canCreate): ?>
                    <?php echo $this->translate('Be the first to %1$sadd%2$s one!', '<a href="' . $this->url(array('parent_id' => $this->subjectIdentity, 'parent_type' => $this->subjectType, 'tab' => $this->identity), 'document_create') . '">', '</a>'); ?>
                <?php endif; ?>
            </span>
        </div>      
<?php endif; ?>

<?php if (empty($this->is_ajax)) : ?>
    <script type="text/javascript">
        function viewMoreDocument()
        {
            scriptJquery('#seaocore_view_more_document').css( 'display', 'none' );
            scriptJquery('#loding_image').css( 'display', '' );
            var params = {
                requestParams:<?php echo json_encode($this->params) ?>
            };
            // setTimeout(function () {
                en4.core.request.send(scriptJquery.ajax({
                    method: 'get',
                    'url': en4.core.baseUrl + 'widget/index/mod/document/name/contenttype-documents',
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
                            scriptJquery('#list_view').find('.seaocore_pagination_content').html(scriptJquery('#list_view').find('.seaocore_pagination_content').html() + scriptJquery('#hideResponse_div').find('#list_view').find('.seaocore_pagination_content').html());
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
                }));
            // }, 800);

            return false;
        }
    </script>
<?php endif; ?>

<?php if ($this->showContent == 3): ?>
    <script type="text/javascript">
        en4.core.runonce.add(function () {
            scriptJquery('#seaocore_view_more_document').css( 'display', 'block' );
            hideViewMoreLinkDoc('<?php echo $this->showContent; ?>');
        });</script>
<?php elseif ($this->showContent == 2): ?>
    <script type="text/javascript">
        en4.core.runonce.add(function () {
            scriptJquery('#seaocore_view_more_document').css( 'display', 'block' );
            hideViewMoreLinkDoc('<?php echo $this->showContent; ?>');
        });</script>
<?php else: ?>
    <script type="text/javascript">
        en4.core.runonce.add(function () {
            scriptJquery('#seaocore_view_more_document').css( 'display', 'none' );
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

    function getNextPage() {
        return <?php echo sprintf('%d', $this->paginator->getCurrentPageNumber() + 1) ?>
    }

    function hideViewMoreLinkDoc(showContent) {

        if (showContent == 3) {
            scriptJquery('#seaocore_view_more_document').css( 'display', 'none' );
            var totalCount = '<?php echo $this->paginator->count(); ?>';
            var currentPageNumber = '<?php echo $this->paginator->getCurrentPageNumber(); ?>';

            function doOnScrollLoadPage()
            {
                if (typeof (document.getElementById('scroll_bar_height').offsetParent) != 'undefined') {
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
            var view_more_content = scriptJquery('#seaocore_view_more_document');
            view_more_content.css('display', '<?php echo ( $this->paginator->count() == $this->paginator->getCurrentPageNumber() || $this->totalCount == 0 ? 'none' : '' ) ?>');
            view_more_content.off('click');
            view_more_content.on('click', function () {
                viewMoreDocument();
            });
        }
    }

    function rswitchviewDocument(flage) {
        if (flage == 1) {
            if (scriptJquery('#list_view').length)
                scriptJquery('#list_view').css( 'display', 'none' );
            if (scriptJquery('#grid_view').length)
                scriptJquery('#grid_view').css( 'display', 'block' );

            if (scriptJquery('#browse_list_view').length)
                scriptJquery('#browse_list_view').removeClass('active');
            if (scriptJquery('#browse_grid_view').length)
                scriptJquery('#browse_grid_view').addClass('active');
        } else {
            if (scriptJquery('#list_view').length)
                scriptJquery('#list_view').css( 'display', 'block' );
            if (scriptJquery('#grid_view').length)
                scriptJquery('#grid_view').css( 'display', 'none' );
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