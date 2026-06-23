/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereaction
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: core.js 2016-07-07 00:00:00 SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
en4.sitereaction = {
  attachReaction: function() {
    scriptJquery('.aaf_like_toolbar').off('click').on('click', function(event) {
      var el = scriptJquery(event.target);
      if (!el.hasClass('icon-button-wapper')) {
        el = el.closest('.icon-button-wapper');
      }
      var actionId = el.attr('data-target');
      var reaction = el.attr('data-type');
      var $likeEl = scriptJquery('#aaf_reaction_' + actionId);
      if ($likeEl.attr('data-current-reaction') === reaction) {
        return;
      }
      var $i = $likeEl.find('i');
      el.closest('.seao_icons_toolbar_wappper').addClass('dnone');
      en4.advancedactivity.like($likeEl, actionId, 0, reaction);
      $likeEl.html(el.attr('data-title'));
      if ($i) {
        $i.css('backgroundImage', 'url('+ el.attr('data-icon') +')');
        $i.appendTo($likeEl, 'top');
      }
    }.bind(this));
  },
  attachNestedCommentReaction: function(type, id, comment_id, order, parent_comment_id, option, taggingContent, showAsNested, showAsLike, showDislikeUsers, showLikeWithoutIcon, showLikeWithoutIconInReplies,page) {
    scriptJquery('.aaf_like_toolbar').off('click').on('click', function(event) {
      var el = scriptJquery(event.target);
      if (!el.hasClass('icon-button-wapper')) {
        el = el.closest('.icon-button-wapper');
      }
      var reaction = el.attr('data-type');
      var $likeEl = scriptJquery('#like_comments_' + type+ '_'+id);
      if ($likeEl.attr('data-current-reaction') === reaction) {
          return;
      }
      el.closest('.seao_icons_toolbar_wappper').addClass('dnone');
      en4.nestedcomment.nestedcomments.like(type, id, comment_id, order, parent_comment_id, option, taggingContent, showAsNested, showAsLike, showDislikeUsers, showLikeWithoutIcon, showLikeWithoutIconInReplies, page, reaction);
    }.bind(this));
  },
  unlikeReaction: function(el, actionId) {
    scriptJquery(el).removeClass('bold');
    en4.advancedactivity.unlike(el, actionId);
  },
  likeReaction: function(el, actionId) {
    scriptJquery(el).addClass('bold');
    en4.advancedactivity.like(el, actionId);
  },
};
