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
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
        . 'application/modules/Seaocore/externals/styles/styles.css');
?>
<?php $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Document/externals/styles/style_document.css'); ?>

<?php
$this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Document/externals/scripts/core.js');
?>


<?php if ($this->paginator->count() > 0): ?>

    <form id='filter_form_browse_category' class='global_form_box' method='get' action='<?php echo $this->url(array('action' => 'browse'), 'document_browse', true) ?>' style='display: none;'>
        <input type="hidden" id="category" name="category"  value=""/>
        <input type="hidden" id="category_id" name="category_id"  value=""/>
    </form>
    <div style="border-bottom:1px solid #ededed; margin-bottom:15px;">
    <?php if (empty($this->is_ajax)): ?>
        <?php if ($this->countLayoutsViews > 1): ?>
            <ul id="main_tabs" class="document_views_filterbar">                                         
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
        
        <div class="m10"> 
           <span style="background: #caccce; font-style: italic">  <?php if(!empty($this->tagName)) { echo $this->tagName.' '; ?><a href='javascript:void(0)' onClick='document.location=window.location.pathname'>X</a> </span> <?php echo $this->translate(array('     %s document found.', '%s documents found.', $this->paginator->getTotalItemCount()), $this->locale()->toNumber($this->paginator->getTotalItemCount())); ?>
        </div>
    <?php } endif; ?>
    </div>

    <div id="grid_view" class="document_img_view" style="display:block;">
        <ul class="seaocore_pagination_content">
            <?php foreach ($this->paginator as $document): ?>
                <?php echo $this->partial('_gridView.tpl', 'document', array_merge(array('document' => $document), $this->widgetSettings)); ?>
            <?php endforeach; ?>
        </ul>
    </div>

    <div id="list_view" style="display:none;">
        <ul class="seaocore_browse_list seaocore_pagination_content">
            <?php foreach ($this->paginator as $document): ?>
                <?php echo $this->partial('_listView.tpl', 'document', array_merge(array('document' => $document), $this->widgetSettings)); ?>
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

<?php elseif ($this->search || $this->show || $this->category): ?>	
    <div class="tip">
        <span>
            <?php echo $this->translate('No documents were found matching your search criteria.'); ?>
            <?php if ($this->can_create): ?>
                <?php
                echo $this->translate('Be the first to %1$swrite%2$s one!', '<a href="' . $this->url(array(), 'document_create') . '">', '</a>');
                ?>
            <?php endif; ?>
        </span>
    </div>
<?php else: ?>
    <div class="tip">
        <span>
            <?php
            echo $this->translate('Nobody has created a document yet.');
            ?>
            <?php if ($this->can_create): ?>
                <?php echo $this->translate('Be the first to %1$screate%2$s one!', '<a href="' . $this->url(array(), 'document_create') . '">', '</a>'); ?>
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
                requestParams:<?php echo ($this->params) ? json_encode($this->params) : json_encode(array()) ?>
            };
            setTimeout(function () {
                en4.core.request.send(scriptJquery.ajax({
                    method: 'get',
                    'url': en4.core.baseUrl + 'widget/index/mod/document/name/browse-documents',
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
                        if (scriptJquery('#browse_grid_view').hasClass('active') === false && scriptJquery('#browse_list_view').hasClass('active') === true) {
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
                if (elementPostionY <= scriptJquery(window).scrollTop() + (window.innerWidth - 40)) {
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
            if (scriptJquery('#list_view').length)
                scriptJquery('#list_view').css( 'display', 'none' );
            if (scriptJquery('#grid_view').length)
                scriptJquery('#grid_view').css( 'display', 'block' );

            setTimeout(function() {
                if (scriptJquery('#browse_list_view').length)
                    scriptJquery('#browse_list_view').removeClass('active');
                if (scriptJquery('#browse_grid_view').length)
                    scriptJquery('#browse_grid_view').addClass('active');
            }, 100);
          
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