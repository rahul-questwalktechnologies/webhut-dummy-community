<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent.css');
?>

<?php if($this->loaded_by_ajax):?>
  <script type="text/javascript">
    var params = {
      requestParams :<?php echo json_encode($this->params) ?>,
      responseContainer :scriptJquery('.layout_siteevent_editor_replies_siteevent')
    }
    en4.siteevent.ajaxTab.attachEvent('<?php echo $this->identity ?>',params);
  </script>
<?php endif;?>

<?php if($this->showContent): ?>
    <?php if (empty($this->is_ajax)): ?>
        <div id='editorReviewCommentContent<?php echo $this->identity;?>' class="o_hidden">
        <?php endif; ?>

        <?php if (engine_count($this->replies) > 0): ?>
            <?php if (empty($this->is_ajax)): ?>
                <ul class="siteevent_editor_profile_content o_hidden" id="siteevent_editor_profile_content">
                <?php endif; ?>
                <?php foreach ($this->replies as $reply): ?>
                    <?php $parentItem = $reply->getParent(); ?>
                    <li>
                        <div class="siteevent_editor_profile_content_comment">"<?php echo $this->smileyToEmoticons($this->translate(Engine_Api::_()->seaocore()->seaocoreTruncateText($reply->body, $this->truncation))) ?>"</div>
                        <div class="clr seaocore_txt_light siteevent_editor_profile_content_comment_stat">
                            <?php if (!empty($reply->parent_comment_id)): ?>
                                <?php echo $this->translate("Replied On"); ?>
                            <?php else: ?>
                                <?php echo $this->translate("Commented On"); ?>
                            <?php endif; ?>
                            <?php echo $this->htmlLink($parentItem->getHref() . '#comments_' . $parentItem->getGuid() . '_0', $parentItem->getTitle()); ?>,
                            <?php echo $this->timestamp(strtotime($reply->creation_date)) ?>
                        </div>
                    </li>
                <?php endforeach; ?>
                <?php if (empty($this->is_ajax)): ?>
                </ul>
            <?php endif; ?>
        <?php else: ?>
            <div class="tip">
                <span>
                    <?php echo $this->translate("This Editor has not posted any comments yet!"); ?>
                </span> 
            </div>
        <?php endif; ?>

        <?php if (empty($this->is_ajax)): ?>
        </div>
    <?php endif; ?>

    <?php if (empty($this->is_ajax)): ?>
        <div class="seaocore_view_more" id="profile_view_more_<?php echo $this->identity?>" onclick="siteeventViewMoreReply()">
            <?php
            echo $this->htmlLink('javascript:void(0);', $this->translate('View More'), array(
                'id' => 'feed_viewmore_link',
                'class' => 'icon_viewmore'
            ))
            ?>
        </div>
        <div class="seaocore_loading" id="loding_image" style="display: none;">
            <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' style='margin-right: 5px;' />
            <?php echo $this->translate("Loading...") ?>
        </div>
    <?php endif; ?>

    <script type="text/javascript">

        function siteeventViewMoreReply() {
            scriptJquery('#profile_view_more_<?php echo $this->identity?>').attr('style','display:none');
            scriptJquery('#loding_image').css('display', '');
            en4.core.request.send(scriptJquery.ajax({
                'url': en4.core.baseUrl + 'widget/index/mod/siteevent/name/editor-replies-siteevent',
                'dataType':'html',
                'data': {
                    format: 'html',
                    is_ajax: 1,
                    page: getNextPage(),
                    subject: en4.core.subject.guid,
                    itemCount: '<?php echo $this->itemCount ?>',
                },
                success: function(responseHTML) {
                    scriptJquery('#loding_image').attr('style','display:none');
                    scriptJquery(responseHTML).appendTo(scriptJquery('#siteevent_editor_profile_content'));
                }
            }));
            return false;
        }

        en4.core.runonce.add(function() {
            hideViewMoreLink();
        });

        function hideViewMoreLink() {
            var style = '<?php echo ( $this->replies->count() == $this->replies->getCurrentPageNumber() || $this->replyCount == 0 ? 'none' : '' ) ?>';
            scriptJquery('#profile_view_more_<?php echo $this->identity?>').css('display', style);
        }

        function getNextPage() {
            return <?php echo sprintf('%d', $this->page + 1) ?>
        }
    </script>
<?php endif; ?>