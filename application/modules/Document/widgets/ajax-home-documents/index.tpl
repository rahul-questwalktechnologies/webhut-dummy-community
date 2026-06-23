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

<div>
    <?php if (($this->listView && $this->gridView) || ($this->gridView) || ($this->listView) || engine_count($this->tabs) > 1): ?>
    <?php if (engine_count($this->tabs) > 1): ?>
        <div class="tabs_alt tabs_parent">
        <?php else: ?>
            <div class="document_view_select">
            <?php endif; ?>
            <ul id="main_tabs">
                <?php if (engine_count($this->tabs) > 1): ?>
                    <?php $active = true; ?> 
                    <?php foreach ($this->tabs as $key => $tab): ?>
                        <?php $class = $active ? 'active' : '' ?>
                        <?php $active = false; ?> 
                        <li class = '<?php echo $class ?>'  id = '<?php echo 'document_home_document_' . $key . '_tab' ?>'>
                            <a href='javascript:void(0);'  onclick="showListDocument('<?php echo $tab['tabShow']; ?>', '<?php echo $key; ?>');"><?php echo $this->translate($tab['title']) ?></a>
                        </li>
                    <?php endforeach; ?>
                <?php endif; ?>  
                <?php if (($this->listView && $this->gridView)): ?>
                    <li class="seaocore_tbs_widget_filter_icon">
                        <div class="seaocore_tbs_widget_tip"><?php echo $this->translate("Grid View") ?></div>
                        <span class="seaocore_tab_icon tab_icon_grid_view seaocore_tab_icon_<?php echo $this->identity ?>" onclick="rswitchviewDocument(1);" ></span>
                    </li> 
                    <li class="seaocore_tbs_widget_filter_icon">
                        <div class="seaocore_tbs_widget_tip"><?php echo $this->translate("List View") ?></div>
                        <span class="seaocore_tab_icon tab_icon_list_view seaocore_tab_icon_<?php echo $this->identity ?>" onclick="rswitchviewDocument(0);" ></span>
                    </li>
                <?php endif; ?>
            </ul>
        </div>
    <?php endif; ?>
    <h3><?php echo $this->widgetTitle; ?></h3>
</div>

<div class="layout_core_container_tabs">
        <div id="dynamic_app_info_document">
            <?php include_once APPLICATION_PATH . '/application/modules/Document/views/scripts/_ajax_home_documents.tpl'; ?>
        </div>
    </div>
    <script type="text/javascript">
        function rswitchviewDocument(flage) {
            if (flage == 1) {
                if (scriptJquery('#rgrid_view_document').length)
                    scriptJquery('#rgrid_view_document').css( 'display', 'none' );
                if (scriptJquery('#rimage_view_document').length)
                    scriptJquery('#rimage_view_document').css( 'display', 'block' );
                
                setTimeout(function() {
                    if (scriptJquery('.tab_icon_list_view').length)
                        scriptJquery('.tab_icon_list_view').removeClass('active');
                    if (scriptJquery('.tab_icon_grid_view').length)
                        scriptJquery('.tab_icon_grid_view').addClass('active');
                }, 100);
            } else {
                if (scriptJquery('#rgrid_view_document').length)
                    scriptJquery('#rgrid_view_document').css( 'display', 'block' );
                if (scriptJquery('#rimage_view_document').length)
                    scriptJquery('#rimage_view_document').css( 'display', 'none' );
            
                setTimeout(function() {
                    if (scriptJquery('.tab_icon_grid_view').length)
                        scriptJquery('.tab_icon_grid_view').removeClass('active');
                    if (scriptJquery('.tab_icon_list_view').length)
                        scriptJquery('.tab_icon_list_view').addClass('active');
                }, 100);
            }
            
            
            
            
        }

        /* moo style */
        window.addEventListener('DOMContentLoaded', function () {
            if (scriptJquery('#rimage_view_document').length) {
                showtooltipDocument();
            }

            rswitchviewDocument(<?php echo $this->defaultView ?>);
        });

        var showtooltipDocument = function () {
            if (scriptJquery('#rimage_view_document').length) {
                //opacity / display fix
                scriptJquery('.document_tooltip_show').css({
                    opacity: 0,
                    display: 'block'
                });
                //put the effect in place
//                scriptJquery('.jq-document_tooltip li').each(function (el, i) {
//                    el.on({
//                        'mouseenter': function () {
//                            el.find('div').fade('in');
//                        },
//                        'mouseleave': function () {
//                            el.find('div').fade('out');
//                        }
//                    });
//                });

//                scriptJquery('.seaocore_browse_list').each(function (el, i) {
//                    el.on({
//                        'mouseenter': function () {
//                            el.find('.document_social_share_links').fade('in');
//                        },
//                        'mouseleave': function () {
//                            el.find('.document_social_share_links').fade('out');
//                        }
//                    });
//                });
            }
        };

        var showListDocument = function (tabshow, tabName) {
            <?php foreach ($this->tabs as $key => $tab): ?>
                if (scriptJquery('#<?php echo 'document_home_document_' . $key . '_tab' ?>').length)
                    document.getElementById('<?php echo 'document_home_document_' . $key . '_tab' ?>').setAttribute('class', '');
            <?php endforeach; ?>

            if (scriptJquery('#document_home_document_' + tabName + '_tab').length)
                scriptJquery('#document_home_document_' + tabName + '_tab').attr('class', 'active');

            if (document.getElementById('dynamic_app_info_document') != null) {
                scriptJquery('#dynamic_app_info_document').html('<center><img alt="" src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/loading.gif" class="seaocore_tabs_loader_img" /></center>');
            }

            var request = scriptJquery.ajax({
                'url': '<?php echo $this->url(array(), 'document_ajaxhome', true) ?>',
                'dataType' : 'html',
                'method' : 'POST',
                'data': {
                    'format': 'html',
                    'task': 'ajax',
                    'tabShow': tabshow,
                    'listLimit':<?php echo $this->active_tab_list; ?>,
                    'gridLimit':<?php echo $this->active_tab_image; ?>,
                    'listView':<?php echo $this->listView; ?>,
                    'gridView':<?php echo $this->gridView; ?>,
                    'defaultView':<?php echo $this->defaultView; ?>,
                    'widgetSettings': <?php echo Zend_Json_Encoder::encode($this->widgetSettings); ?>
                },
                success: function (responseHTML) {
                    scriptJquery('#dynamic_app_info_document').html( responseHTML );
                    showtooltipDocument();
                    rswitchviewDocument(<?php echo $this->defaultView ?>);
                }
            });
        }
    </script>
