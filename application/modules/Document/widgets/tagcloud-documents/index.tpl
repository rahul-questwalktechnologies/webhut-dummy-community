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
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Document/externals/scripts/core.js'); ?>
<?php if ($this->loaded_by_ajax && !$this->isajax): ?>
    <script>

        var browsetagparams = {
            requestParams:<?php echo json_encode($this->allParams) ?>,
            responseContainer: [scriptJquery('.layout_document_tagcloud_documents')],
            requestUrl: en4.core.baseUrl + 'widget/index/content_id/' + <?php echo sprintf('%d', $this->identity) ?>,
            loading: false
        }

        en4.core.runonce.add(function () {
            browsetagparams.responseContainer.forEach(function (element, i) {
                scriptJquery.crtEle('div', {
                    'class': 'document_profile_loading_image'
                }).appendTo(element);
            });
            setTimeout(() => {
                en4.documentplugin.ajaxTab.sendReq(browsetagparams);
            }, 1000);
        });

    </script>           
<?php endif; ?>

<?php if ($this->showContent): ?>
    <script type="text/javascript">

        var tagCloudAction = function (tag) {
            if (scriptJquery('#filter_form').length) {
                var form = document.getElementById('filter_form');
            } else if (scriptJquery('#filter_form_tag').length) {
                var form = document.getElementById('filter_form_tag');
            }

            form.elements['tag'].value = tag;
            form.submit();
        }
    </script>

    <form id='filter_form_tag' class='global_form_box' method='get' action='<?php echo $this->url(array('action' => 'browse'), 'document_browse', true) ?>' style='display: none;'>
        <input type="hidden" id="tag" name="tag"  value=""/>
    </form>

    <?php if ($this->owner_id): ?>
        <h3><?php echo $this->translate($this->owner->getTitle()), $this->translate("'s Tags") ?></h3>
    <?php else: ?>
        <h3><?php echo $this->translate('Popular Tags '); ?> <span>(<?php echo $this->count_only ?>)</span></h3>
    <?php endif; ?>
    <ul class="seaocore_sidebar_list">
        <li>
            <div>
                <?php foreach ($this->tag_array as $key => $frequency): ?>
                    <a href='javascript:void(0);' onclick='javascript:tagCloudAction(<?php echo $this->tag_id_array[$key]; ?>);' title=''><?php echo $key ?><span><p><?php echo $frequency ?></p></span></a> 
                <?php endforeach; ?>
            </div>		
        </li>
        <li><?php echo $this->htmlLink(array('route' => 'document_tagscloud'), $this->translate('Explore Tags &raquo;'), array('class' => 'more_link')) ?></li>
    </ul>
<?php endif; ?>
