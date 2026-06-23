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

<?php if ($this->loaded_by_ajax): ?>
    <script type="text/javascript">
        var params = {
            requestParams:<?php echo json_encode($this->widgetSettings) ?>,
            responseContainer: scriptJquery('.layout_document_profile_documents')
        };
        en4.documentplugin.ajaxTab.attachEvent('<?php echo $this->identity ?>', params);
    </script>
<?php endif; ?>

<?php if ($this->showContent): ?>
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

    <div id="list_view"  style="display:none;">
        <ul class="seaocore_browse_list">
            <?php
            foreach ($this->paginator as $document):
                echo $this->partial('_listView.tpl', 'document', array_merge(array('document' => $document), $this->widgetSettings));
            endforeach;
            ?>
        </ul>
    </div>

    <div id="grid_view" class="document_img_view" style="display:block;">
        <ul class="">
            <?php foreach ($this->paginator as $document): ?>
                <?php echo $this->partial('_gridView.tpl', 'document', array_merge(array('document' => $document), $this->widgetSettings)); ?>
            <?php endforeach; ?>
        </ul>
    </div>

    <?php if ($this->paginator->getTotalItemCount() > $this->items_per_page): ?>
        <div class="seaocore_profile_list_more">
            <?php echo $this->htmlLink($this->url(array('user_id' => Engine_Api::_()->core()->getSubject()->getIdentity()), 'document_list'), $this->translate('View All Documents'), array('class' => 'buttonlink icon_type_document')) ?>
        </div>
    <?php endif; ?>
<?php endif; ?>

<script type="text/javascript">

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
</script>