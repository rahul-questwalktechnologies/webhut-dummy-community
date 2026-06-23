/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Nestedcomment
 * @copyright  Copyright 2014-2015 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: core.js 2014-11-07 00:00:00 SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
en4.nestedcomment = { editCommentInfo:{}};
var tempUnlike = 0;
var tempLike = 0;
var postComment = '<?php echo Engine_Api::_()->getApi("settings", "core")->getSetting("nestedcomment.comment.public", 1); ?>';
en4.nestedcomment.nestedcomments = {

    
    loadCommentReplies:function(comment_id) {
       scriptJquery('.reply'+comment_id).css('display', 'inline-block');
       scriptJquery('#replies_show_'+comment_id).css('display', 'none');
       scriptJquery('#replies_hide_'+comment_id).css('display', 'inline-block');
    },
    hideCommentReplies:function(comment_id) {
       scriptJquery('.reply'+comment_id).css('display', 'none');
       scriptJquery('#replies_hide_'+comment_id).css('display', 'none');
       scriptJquery('#replies_show_'+comment_id).css('display', 'inline-block');
    },
    showReplyEditForm:function(reply_id, is_enter_submit) {

        if(document.getElementsByClassName('reply_edit')) {
            var elements = document.getElementsByClassName('reply_edit');
            for (var i = 0; i < elements.length; i++){
                elements[i].style.display = 'none';
            }
        }
        if(document.getElementsByClassName('comment_edit')) {
            var elements = document.getElementsByClassName('comment_edit');
            for (var i = 0; i < elements.length; i++){
                elements[i].style.display = 'none';
            }
        }

        var elements = document.getElementsByClassName('comments_body')
        for (var i = 0; i < elements.length; i++){
            elements[i].style.display = 'inline-block';
        }
        if(scriptJquery('#activity-reply-edit-form-'+reply_id).find('#compose-container').length == 0) {
            en4.nestedcomment.nestedcomments.attachReply(scriptJquery('#activity-reply-edit-form-'+reply_id), is_enter_submit, 'edit');
            if(scriptJquery('#seaocore_comments_attachment_'+reply_id).length)
                scriptJquery('#seaocore_comments_attachment_'+reply_id).remove();
            scriptJquery('#activity-reply-edit-form-'+reply_id)[0].body.val(replyAttachment.editReply[reply_id].body);
         }

        scriptJquery('#activity-reply-edit-form-'+reply_id).css( 'display', 'block' );  
        scriptJquery('#reply_body_' + reply_id).css( 'display', 'none' );  
        scriptJquery('#reply_edit_'+reply_id).css( 'display', 'block' );  
    },
    showCommentEditForm:function(comment_id, is_enter_submit) {
        if(document.getElementsByClassName('reply_edit')) {
          var elements = document.getElementsByClassName('reply_edit');
            for (var i = 0; i < elements.length; i++){
            elements[i].style.display = 'none';
          }
        }

        if(document.getElementsByClassName('comment_edit')) {
          var elements = document.getElementsByClassName('comment_edit');
            for (var i = 0; i < elements.length; i++){
            elements[i].style.display = 'none';
          }
        }
        var elements = document.getElementsByClassName('comments_body')
        for (var i = 0; i < elements.length; i++){
          elements[i].style.display = 'inline-block';
        }

        if(scriptJquery('#activity-comment-edit-form-'+comment_id).find('#compose-container').length == 0) {
            en4.nestedcomment.nestedcomments.attachComment(scriptJquery('#activity-comment-edit-form-'+comment_id), is_enter_submit, 'edit');

            if(scriptJquery('#seaocore_comments_attachment_'+comment_id).length)
              scriptJquery('#seaocore_comments_attachment_'+comment_id).remove();

            scriptJquery('#activity-comment-edit-form-'+comment_id)[0].body.value = commentAttachment.editComment[comment_id].body;
        }

        scriptJquery('#activity-comment-edit-form-'+comment_id).css( 'display', 'block' );
        scriptJquery('#comments_body_' + comment_id).css( 'display', 'none' );
        scriptJquery('#comment_edit_'+comment_id).css( 'display', 'block' );
    },
    comment: function(action_id, body, extendClass, formElementPhotoValue, formElementTypeValue, formElementPhotoSrc, form_values, action, comment_id, ignore) {
        if (body.trim() == '' && formElementPhotoValue == '' && !ignore)
        {
            return;
        }
        var show_all_comments_value = 0;
        if (typeof show_all_comments != 'undefined') {
            show_all_comments_value = show_all_comments.value;
        }
        if(formElementPhotoSrc) {
            var CommentHTML = '<div class="comments_author_photo"><a href="' + en4.user.viewer.href + '" ><img src="' + en4.user.viewer.iconUrl + '"  class="thumb_icon item_photo_user  thumb_icon"></a></div><div class="comments_info"><span class="comments_author"><a href="' + en4.user.viewer.href + '" class="sea_add_tooltip_link" rel="user 1">' + en4.user.viewer.title + '</a></span><span class="comments_body">' + body + '</span><div class="seaocore_comments_attachment" id="seaocore_comments_attachment"><div class="seaocore_comments_attachment_photo"><a><img src="'+formElementPhotoSrc+'" alt="" class="thumbs_photo thumb_normal item_photo_album_photo  thumb_normal"></a><div class="seaocore_comments_attachment_info"><div class="seaocore_comments_attachment_title"></div><div class="seaocore_comments_attachment_des"></div></div></div><ul class="comments_date"><li class="comments_timestamp">' + en4.advancedactivity.fewSecHTML + '</li></ul></div><div class="comments"></div>';
        } else {
            var CommentHTML = '<div class="comments_author_photo"><a href="' + en4.user.viewer.href + '" ><img src="' + en4.user.viewer.iconUrl + '"  class="thumb_icon item_photo_user  thumb_icon"></a></div><div class="comments_info"><span class="comments_author"><a href="' + en4.user.viewer.href + '" class="sea_add_tooltip_link" rel="user 1">' + en4.user.viewer.title + '</a></span><span class="comments_body">' + body + '</span><ul class="comments_date"><li class="comments_timestamp">' + en4.advancedactivity.fewSecHTML + '</li></ul></div><div class="comments"></div>';
        }
        if(action == 'create') {
            if (scriptJquery("#feed-comment-form-open-li_" + extendClass + action_id).length) {
                scriptJquery.crtEle('li', {
                    // 'html': CommentHTML,
                  //  'styles': {'display': 'inline-block'}
                }).html(CommentHTML).injectSeaoCustom(scriptJquery("#feed-comment-form-open-li_" + extendClass + action_id), 'before');
            } else {
                scriptJquery.crtEle('li', {
                    // 'html': CommentHTML,
                 //   'styles': {'display': 'inline-block'}
                }).html(CommentHTML).injectSeaoCustom(scriptJquery('#comment-likes-activity-item-' + extendClass + action_id).find('.comments').find('ul'));
            }
        }

        form_values += '&format=json';
        form_values += '&subject=' + en4.core.subject.guid;
        form_values += '&isShare=' + adfShare;
        form_values += '&show_all_comments=' + show_all_comments_value;
        form_values += '&onViewPage=' + extendClass;
        form_values += '&photo_id=' + formElementPhotoValue;
        form_values += '&type=' + formElementTypeValue;
        var url;
        if(action == 'create') {
           url = en4.core.baseUrl + 'advancedactivity/index/comment'; 
        }  else if(action == 'edit') {
           url = en4.core.baseUrl + 'nestedcomment/index/comment-edit';
           scriptJquery('#comment-' + comment_id).html( CommentHTML ); // = CommentHTML;
           scriptJquery('#comment-' + comment_id).find('.comments_date').injectSeaoCustom( scriptJquery('#comment-' + comment_id).find('.comments_info'));
           scriptJquery('#comment-' + comment_id).find('.comments').injectSeaoCustom( scriptJquery('#comment-' + comment_id));
        }
        en4.core.request.send(scriptJquery.ajax({
            method:'post',
            url: url,
            data: scriptJquery.extend(form_values.seaoParseQueryString(),{
                body : body 
            }),
            success: function(e) {
             
            }
        }), {
            'force': true,
            'element': scriptJquery('#comment-likes-activity-item-' + extendClass + action_id)
        });
    },    
    reply: function(comment_id, body, extendClass, action_id,formElementPhotoValue, formElementTypeValue, formElementPhotoSrc, form_values, action, ignore) {
        if (body.trim() == '' && formElementPhotoValue == '' && !ignore)
        {
            return;
        }
        var show_all_comments_value = 0;
        if (typeof show_all_comments != 'undefined') {
            show_all_comments_value = show_all_comments.value;
        }

        if(formElementPhotoSrc) {
            var CommentHTML = '<div class="comments_author_photo"><a href="' + en4.user.viewer.href + '" ><img src="' + en4.user.viewer.iconUrl + '"  class="thumb_icon item_photo_user  thumb_icon"></a></div><div class="comments_info"><span class="comments_author"><a href="' + en4.user.viewer.href + '" class="sea_add_tooltip_link" rel="user 1">' + en4.user.viewer.title + '</a></span><span class="comments_body">' + body + '</span><div class="seaocore_comments_attachment" id="seaocore_comments_attachment"><div class="seaocore_comments_attachment_photo"><a><img src="'+formElementPhotoSrc+'" alt="" class="thumbs_photo thumb_normal item_photo_album_photo  thumb_normal"></a><div class="seaocore_comments_attachment_info"><div class="seaocore_comments_attachment_title"></div><div class="seaocore_comments_attachment_des"></div></div></div><ul class="comments_date"><li class="comments_timestamp">' + en4.advancedactivity.fewSecHTML + '</li></ul></div><div class="comments"></div>';
        } else {
            var CommentHTML = '<div class="comments_author_photo"><a href="' + en4.user.viewer.href + '" ><img src="' + en4.user.viewer.iconUrl + '"  class="thumb_icon item_photo_user  thumb_icon"></a></div><div class="comments_info"><span class="comments_author"><a href="' + en4.user.viewer.href + '" class="sea_add_tooltip_link" rel="user 1">' + en4.user.viewer.title + '</a></span><span class="comments_body">' + body + '</span><ul class="comments_date"><li class="comments_timestamp">' + en4.advancedactivity.fewSecHTML + '</li></ul></div><div class="comments"></div>';
        }
        if(action == 'create') {
            if (scriptJquery("#feed-reply-form-open-li_" + extendClass + comment_id).length) {
                scriptJquery.crtEle('li', {
                    // 'html': CommentHTML,
                    //'styles': {'display': 'inline-block'}
                }).html(CommentHTML).injectSeaoCustom(scriptJquery("#feed-reply-form-open-li_" + extendClass + comment_id), 'before');
            } else {
                scriptJquery.crtEle('li', {
                    // 'html': CommentHTML,
                  //  'styles': {'display': 'inline-block'}
                }).html(CommentHTML).injectSeaoCustom(scriptJquery('#comment-likes-activity-item-' + extendClass + action_id).find('.comments').find('ul'));
            }
        }
        var url; 
        if(action == 'create') {
           url = en4.core.baseUrl + 'nestedcomment/index/reply'; 
        }  else if(action == 'edit') {
           url = en4.core.baseUrl + 'nestedcomment/index/reply-edit';
           scriptJquery('#reply-' + comment_id).html( CommentHTML );
           scriptJquery('#reply-' + comment_id).find('.comments_date').injectSeaoCustom( scriptJquery('#reply-' + comment_id).find('.comments_info'));
           scriptJquery('#reply-' + comment_id).find('.comments').injectSeaoCustom( scriptJquery('#reply-' + comment_id));
        }
        
        form_values += '&format=json';
        form_values += '&subject=' + en4.core.subject.guid;
        form_values += '&isShare=' + adfShare;
        form_values += '&show_all_comments=' + show_all_comments_value;
        form_values += '&onViewPage=' + extendClass;
        form_values += '&photo_id=' + formElementPhotoValue;
        form_values += '&type=' + formElementTypeValue;
        en4.core.request.send(scriptJquery.ajax({
            url: url,
            method:'post',
            data: scriptJquery.extend(form_values.seaoParseQueryString(),{
                body : body 
            }),
        }), {
            'force': true,
            'element': scriptJquery('#comment-likes-activity-item-' + extendClass + action_id)
        });
    },
    attachComment: function(formElement, is_enter_submit, action, body) {
        var bind = this;
        var hasViewPage = formElement.attr('id').indexOf('view') < 0 ? 0 : 1;
        var extendClass = '';
        if (hasViewPage) {
            extendClass = 'view-';
        }
        var comment_id = 0;
        if (action !== 'edit') {
          action = 'create';
        } else {
          comment_id = formElement[0].comment_id.value;
        }
        var composerObj = new ComposerNestedActivityComment(scriptJquery( '#' + formElement[0].body.id), {
            overText : true,
            lang: {
                'Post Something...': en4.core.language.translate('Write a comment...')
            },
            //hideSubmitOnBlur : false,
            allowEmptyWithAttachment : false,
            submitElement: 'submit',
            hideSubmitOnBlur: false
        });
        formElement.data('composer',composerObj);
        var menuIndex = 1;
        if(typeof action != 'undefined' && action == 'edit' && commentAttachment.editComment[formElement[0].comment_id.value].body != '') {
            composerObj.setContent(commentAttachment.editComment[formElement[0].comment_id.value].body);
            composerObj.focus();
            formElement.data('composer',composerObj);
        }
        
        composerObj.addPlugin(new ComposerNestedActivityComment.Plugin.Tag({
         enabled: true,
         suggestOptions: {
             'url': en4.core.baseUrl + 'nestedcomment/friends/suggest-tag/includeSelf/1',
             'postData': {
                 'format': 'json',
                 'subject': en4.core.subject.guid,
                 'taggingContent' :activityTaggingContent
             },
             'maxChoices': 10
         },
         'suggestProto': 'request.json'
        }));

        if(smiliesEnabled) {
            var emoticons_parent_icons = scriptJquery.crtEle('div', {
              'id': 'emoticons-parent-icons_' + formElement.attr('id'),
              'class': 'seao_emoticons'
            }).injectSeaoCustom(composerObj.getMenu());

            emoticons_parent_icons.html(scriptJquery('#emoticons-comment-icons').html());
            emoticons_parent_icons.find('.adv_post_smile').attr('id','emoticons-comment-button_' + formElement.attr('id'));
            emoticons_parent_icons.find('.fleft').attr('id','emotion_comment_label_' + formElement.attr('id'));
            emoticons_parent_icons.find('.fright').attr('id','emotion_comment_symbol_' + formElement.attr('id'));
            emoticons_parent_icons.find('.seaocore_comment_embox').attr('id','emoticons-comment-board_' + formElement.attr('id'));
            menuIndex++;
        }
        var attachment = action == 'edit' ? commentAttachment.editComment[formElement[0].comment_id.value].attachment_body : false;
        if(photoEnabled) {
            var commentNestedPhoto = new commentPhoto();
            commentNestedPhoto.getPhotoContent(formElement.attr('id'), {requestOptions : {
                 'url'  : requestOptionsURLNestedComment
                },
                fancyUploadOptions : {
                  'url'  : fancyUploadOptionsURLNestedComment,
                }});

            if( attachment && attachment.type === 'album_photo') {
               commentNestedPhoto.activate();
               commentNestedPhoto.doProcessResponse(attachment);
            }
            menuIndex++;
        }
        if (ComposerNestedActivityComment.Plugin.Sticker) {
          composerObj.addPlugin(new ComposerNestedActivityComment.Plugin.Sticker({
            title: en4.core.language.translate('Post a sticker'),
            attachment: attachment,
            menuIndex: menuIndex
          }));
          menuIndex++;
        }
        
        if (ComposerNestedActivityComment.Plugin.Gif) {
          composerObj.addPlugin(new ComposerNestedActivityComment.Plugin.Gif({
            title: en4.core.language.translate('Attach a Gif'),
            attachment: attachment,
            menuIndex: menuIndex
          }));
          menuIndex++;
        }

        var formElementPhotoValue = '';
        var formElementTypeValue = '';
        var formElementPhotoSrc= '';
        var onSubmitComment = function(event) {
          event.preventDefault();
          if (formElement[0].photo_id && formElement[0].photo_id.value)
            formElementPhotoValue = formElement[0].photo_id.value;
          if (formElement[0].type && formElement[0].type.value)
            formElementTypeValue = formElement[0].type.value;
          if (formElement[0].src && formElement[0].src.value)
            formElementPhotoSrc = formElement[0].src.value;

          if ((formElementPhotoValue == '' && composerObj.getContent() == '' && !composerObj.pluginReady) )
          {
            return;
          }

        // if (composerObj.getPlugin('tag') && composerObj.getPlugin('tag').getAAFTagsFromComposer() != '')
            // composerObj.getPlugin('tag').getComposer().trigger('editorSubmit');
          var form_values = composerObj.getForm().serialize();
          form_values = form_values.replace("body=&", "");

          bind.comment(formElement[0].action_id.value, composerObj.getContent(), extendClass, formElementPhotoValue, formElementTypeValue, formElementPhotoSrc, form_values, action, comment_id, true);
          formElement[0].body.value = '';
          formElement[0].style.display = "none";
        };

        if (is_enter_submit == 1) {

            formElement.on('keypress', function(event) {
                if (event.shiftKey && event.key == 'Enter') {
                } else if (event.key == 'Enter') {
                  onSubmitComment(event);
                }
            });

          //   formElement.on((en4.seaocore.browser.msieversion()) ? 'keydown' : 'keypress', function (event) {
          //   if (event.shift && event.key == 'Enter') {
          //   } else if (event.key == 'Enter') {

          //   // formElement.on((Browser.Engine.trident || Browser.Engine.webkit) ? 'keydown' : 'keypress', function(event) {
          //   //   if (event.shift && event.key == 'enter') {
          //   //   } else if (event.key == 'enter') {
          //     event.preventDefault();
          //     onSubmitComment(event);
          //   }
          // });

        }
        formElement.on('submit', onSubmitComment.bind(this));
    },

    attachReply: function(formElement, is_enter_submit, action, body) {
        var bind = this;
        //formElement.style.display = "none";
        var hasViewPage = formElement.attr('id').indexOf('view') < 0 ? 0 : 1;
        var extendClass = '';
        if (hasViewPage) {
            extendClass = 'view-';
        }
        var comment_id = 0;
        if (action !== 'edit') {
          action = 'create';
        } else {
          comment_id = formElement[0].comment_id.value;
        }
        var composerObj = new ComposerNestedActivityComment(scriptJquery( '#' + formElement[0].body.id), {
            overText : true,
            lang: {
                'Post Something...': en4.core.language.translate('Write a reply...')
            },
            hideSubmitOnBlur : false,
            allowEmptyWithAttachment : false,
            submitElement: 'submit'
        });
       // composerObj.focus();
       
       
        if(typeof action != 'undefined' && action == 'edit' && replyAttachment.editReply[formElement[0].comment_id.value].body != '') {
            composerObj.setContent(replyAttachment.editReply[formElement[0].comment_id.value].body);
            composerObj.focus();
        }
         formElement.data('composer',composerObj);
        composerObj.addPlugin(new ComposerNestedActivityComment.Plugin.Tag({
         enabled: true,
         suggestOptions: {
             'url': en4.core.baseUrl + 'nestedcomment/friends/suggest-tag/includeSelf/1',
             'postData': {
                 'format': 'json',
                 'subject': en4.core.subject.guid,
                 'taggingContent' :activityTaggingContent
             },
             'maxChoices': 10
         },
         'suggestProto': 'request.json'
        }));
        var menuIndex = 1;
        if(smiliesEnabled) {
            var emoticons_parent_icons = scriptJquery.crtEle('div', {
              'id': 'emoticons-parent-icons_' + formElement.attr('id'),
							'class' : 'seao_emoticons' 
            }).injectSeaoCustom(composerObj.getMenu());

            emoticons_parent_icons.html(scriptJquery('#emoticons-comment-icons').html());

            if( is_enter_submit == 0 ) {
                //emoticons_parent_icons.injectSeaoCustom(formElement.body.attr('id'), 'before');
            }

            emoticons_parent_icons.find('.adv_post_smile').attr('id','emoticons-comment-button_' + formElement.attr('id'));
            emoticons_parent_icons.find('.fleft').attr('id','emotion_comment_label_' + formElement.attr('id'));
            emoticons_parent_icons.find('.fright').attr('id','emotion_comment_symbol_' + formElement.attr('id'));
            emoticons_parent_icons.find('.seaocore_comment_embox').attr('id','emoticons-comment-board_' + formElement.attr('id'));
            menuIndex++;
        }
        var attachment = action == 'edit' ? replyAttachment.editReply[formElement[0].comment_id.value].attachment_body : false;
        if(photoEnabled) {
            var commentNestedPhoto = new commentPhoto();
            commentNestedPhoto.getPhotoContent(formElement.attr('id'), {requestOptions : {
                 'url'  : requestOptionsURLNestedComment
                },
                fancyUploadOptions : {
                  'url'  : fancyUploadOptionsURLNestedComment,
                }});
           if(attachment && attachment.type === 'album_photo') {
               commentNestedPhoto.activate();
               commentNestedPhoto.doProcessResponse(attachment);
            }
            menuIndex++;
        }

        if (ComposerNestedActivityComment.Plugin.Sticker) {
          composerObj.addPlugin(new ComposerNestedActivityComment.Plugin.Sticker({
            title: en4.core.language.translate('Post a sticker'),
            attachment: attachment,
            menuIndex: menuIndex
          }));
          menuIndex++;
        }
        if (ComposerNestedActivityComment.Plugin.Gif) {
          composerObj.addPlugin(new ComposerNestedActivityComment.Plugin.Gif({
            title: en4.core.language.translate('Attach a Gif'),
            attachment: attachment,
            menuIndex: menuIndex
          }));
          menuIndex++;
        }
        var formElementPhotoValue = '';
        var formElementTypeValue = '';
        var formElementPhotoSrc= '';
        var onSubmitReply = function(event) {
          event.preventDefault();
          if (formElement[0].photo_id && formElement[0].photo_id.value)
            formElementPhotoValue = formElement[0].photo_id.value;
          if (formElement[0].type && formElement[0].type.value)
            formElementTypeValue = formElement[0].type.value;
          if (formElement[0].src && formElement[0].src.value)
            formElementPhotoSrc = formElement[0].src.value;
          // if (composerObj.getPlugin('tag') && composerObj.getPlugin('tag').getAAFTagsFromComposer() != '')
            // composerObj.getPlugin('tag').getComposer().trigger('editorSubmit');
          if ((formElementPhotoValue == '' && composerObj.getContent() == ''&& !composerObj.pluginReady) )
          {
            return;
          }
          var form_values = composerObj.getForm().serialize();
          form_values = form_values.replace("body=&", "");
          bind.reply(comment_id, composerObj.getContent(), extendClass, formElement[0].action_id.value, formElementPhotoValue, formElementTypeValue, formElementPhotoSrc,form_values, action, true);
          formElement[0].body.value = '';
          formElement[0].style.display = "none";
        };
        if (is_enter_submit == 1) {
            formElement.on('keypress', function(event) {
                if (event.shiftKey && event.key == 'Enter') {
                } else if (event.key == 'Enter') {
                  onSubmitReply(event);
                }
            });
        }
        formElement.on('submit', onSubmitReply.bind(this));
    },
    loadComments: function(type, id, page, order, parent_comment_id, taggingContent, pre, showAsNested, showAsLike, showDislikeUsers, showLikeWithoutIcon, showLikeWithoutIconInReplies) {
        if (scriptJquery('#view_more_comments_' + parent_comment_id).length && pre == 3) {
            scriptJquery('#view_more_comments_' + parent_comment_id).css( 'display', 'inline-block' );
            scriptJquery('#view_more_comments_' + parent_comment_id).html( '<img src="application/modules/Seaocore/externals/images/core/loading.gif" alt="Loading" />' );
        }
        if (scriptJquery('#view_previous_comments_' + parent_comment_id).length && pre == 2) {
            scriptJquery('#view_previous_comments_' + parent_comment_id).css( 'display', 'inline-block' );
            scriptJquery('#view_previous_comments_' + parent_comment_id).html( '<img src="application/modules/Seaocore/externals/images/core/loading.gif" alt="Loading" />' );
        }
        if (scriptJquery('#view_later_comments_' + parent_comment_id).length && pre == 1) {
            scriptJquery('#view_later_comments_' + parent_comment_id).css( 'display', 'inline-block' );
            scriptJquery('#view_later_comments_' + parent_comment_id).html( '<img src="application/modules/Seaocore/externals/images/core/loading.gif" alt="Loading" />' );
        }
        
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'nestedcomment/comment/list',
            dataType:'html',
            method:'post',
            data: {
                format: 'html',
                type: type,
                id: id,
                page: page,
                order: order,
                parent_div: 1,
                parent_comment_id: parent_comment_id,
                taggingContent: taggingContent,
                showAsNested: showAsNested,
                showAsLike: showAsLike,
                showDislikeUsers: showDislikeUsers,
                showLikeWithoutIcon: showLikeWithoutIcon,
                showLikeWithoutIconInReplies: showLikeWithoutIconInReplies,
                showSmilies : showSmilies,
                photoLightboxComment: photoLightboxComment,
                commentsorder : commentsorder
                
            }
        }), {
            'element': scriptJquery('#comments' + '_' + type + '_' + id + '_' + parent_comment_id)
        });
    },
    loadcommentssortby: function(type, id, order, parent_comment_id, taggingContent, showAsNested, showAsLike, showDislikeUsers, showLikeWithoutIcon, showLikeWithoutIconInReplies) {
        if (scriptJquery('#sort' + '_' + type + '_' + id + '_' + parent_comment_id).length) {
            scriptJquery('#sort' + '_' + type + '_' + id + '_' + parent_comment_id).css( 'display', 'inline-block' );
            scriptJquery('#sort' + '_' + type + '_' + id + '_' + parent_comment_id).html( '<img src="application/modules/Seaocore/externals/images/core/loading.gif" alt="Loading" />' );
        }
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'nestedcomment/comment/list',
            dataType:'html',
            method:'post',
            data: {
                format: 'html',
                type: type,
                id: id,
                order: order,
                parent_div: 1,
                parent_comment_id: parent_comment_id,
                taggingContent: taggingContent,
                showAsNested: showAsNested,
                showAsLike: showAsLike,
                showDislikeUsers: showDislikeUsers,
                showLikeWithoutIcon: showLikeWithoutIcon,
                showLikeWithoutIconInReplies: showLikeWithoutIconInReplies,
                showSmilies : showSmilies,
                photoLightboxComment: photoLightboxComment,
                commentsorder : commentsorder
            }
        }), {
            'element': scriptJquery('#comments' + '_' + type + '_' + id + '_' + parent_comment_id)
        });
    },
    like: function(type, id, comment_id, order, parent_comment_id, option, taggingContent, showAsNested, showAsLike, showDislikeUsers, showLikeWithoutIcon, showLikeWithoutIconInReplies,page,reaction) {
      if(tempLike == 0) {
        tempUnlike = tempLike = 1;
        if (scriptJquery('#like_comments_' + comment_id).length && (option == 'child')) {
            scriptJquery('#like_comments_' + comment_id).css( 'display', 'inline-block' );
            scriptJquery('#like_comments_' + comment_id).html( '<img src="application/modules/Seaocore/externals/images/core/loading.gif" alt="Loading" />' );
        }
        if (scriptJquery('#like_comments_' + type + '_' + id).length && (option == 'parent')) {
            scriptJquery('#like_comments_' + type + '_' + id).css( 'display', 'inline-block' );
            scriptJquery('#like_comments_' + type + '_' + id).html( '<img src="application/modules/Seaocore/externals/images/core/loading.gif" alt="Loading" />' );
        }
        en4.core.request.send(scriptJquery.ajax({
            method:'post',
            dataType:'json',
            url: en4.core.baseUrl + 'nestedcomment/comment/like',
            data: {
                format: 'json',
                type: type,
                id: id,
                comment_id: comment_id,
                order: order,
                parent_comment_id: parent_comment_id,
                taggingContent: taggingContent,
                showAsNested: showAsNested,
                showAsLike: showAsLike,
                showDislikeUsers: showDislikeUsers,
                showLikeWithoutIcon: showLikeWithoutIcon,
                showLikeWithoutIconInReplies: showLikeWithoutIconInReplies,
                page: page,
                showSmilies : showSmilies,
                photoLightboxComment: photoLightboxComment,
                commentsorder : commentsorder,
                reaction : reaction
            },
            success: function(e) {
                tempUnlike = tempLike = 0;
                if (scriptJquery('#sitereview_most_likes_' + id).length) {
                    scriptJquery('#sitereview_most_likes_' + id).css( 'display', 'none' );
                }
                if (scriptJquery('#sitereview_unlikes_' + id).length) {
                    scriptJquery('#sitereview_unlikes_' + id).css( 'display', 'block' );
                }
            }
        }), {
            'element': scriptJquery('#comments' + '_' + type + '_' + id + '_' + parent_comment_id)
        });}
    },
    unlike: function(type, id, comment_id, order, parent_comment_id, option, taggingContent, showAsNested, showAsLike, showDislikeUsers, showLikeWithoutIcon, showLikeWithoutIconInReplies,page) {
        if(tempUnlike == 0) {
        tempLike = tempUnlike = 1;
        if (scriptJquery('#unlike_comments_' + comment_id).length && (option == 'child')) {
            scriptJquery('#unlike_comments_' + comment_id).css( 'display', 'inline-block' );
            scriptJquery('#unlike_comments_' + comment_id).html( '<img src="application/modules/Seaocore/externals/images/core/loading.gif" alt="Loading" />' );
        }
        if (scriptJquery('#unlike_comments_' + type + '_' + id).length && (option == 'parent')) {
            scriptJquery('#unlike_comments_' + type + '_' + id).css( 'display', 'inline-block' );
            scriptJquery('#unlike_comments_' + type + '_' + id).html( '<img src="application/modules/Seaocore/externals/images/core/loading.gif" alt="Loading" />' );
        }
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'nestedcomment/comment/unlike',
            method:'post',
            dataType:'json',
            data: {
                format: 'json',
                type: type,
                id: id,
                comment_id: comment_id,
                order: order,
                parent_comment_id: parent_comment_id,
                taggingContent: taggingContent,
                showAsNested: showAsNested,
                showAsLike: showAsLike,
                showDislikeUsers: showDislikeUsers,
                showLikeWithoutIcon: showLikeWithoutIcon,
                showLikeWithoutIconInReplies: showLikeWithoutIconInReplies,
                page: page,
                showSmilies : showSmilies,
                photoLightboxComment: photoLightboxComment,
                commentsorder : commentsorder
            },
            success: function(e) {
                tempLike = tempUnlike = 0;
                if (scriptJquery('#sitereview_most_likes_' + id).length) {
                    scriptJquery('#sitereview_most_likes_' + id).css( 'display', 'block' );
                }
                if (scriptJquery('#sitereview_unlikes_' + id).length) {
                    scriptJquery('#sitereview_unlikes_' + id).css( 'display', 'none' );
                }
            }
        }), {
            'element': scriptJquery('#comments' + '_' + type + '_' + id + '_' + parent_comment_id)
        });}
    },
    showLikes: function(type, id, order, parent_comment_id, taggingContent, showAsNested, showAsLike, showDislikeUsers, showLikeWithoutIcon, showLikeWithoutIconInReplies) {
        en4.core.request.send(scriptJquery.ajax({
            url: en4.core.baseUrl + 'nestedcomment/comment/list',
            data: {
                format: 'html',
                type: type,
                id: id,
                viewAllLikes: true,
                order: order,
                parent_comment_id: parent_comment_id,
                taggingContent: taggingContent,
                showAsNested: showAsNested,
                showAsLike: showAsLike,
                showDislikeUsers: showDislikeUsers,
                showLikeWithoutIcon: showLikeWithoutIcon,
                showLikeWithoutIconInReplies: showLikeWithoutIconInReplies,
                showSmilies : showSmilies,
                photoLightboxComment: photoLightboxComment,
                commentsorder : commentsorder
            }
        }), {
            'element': scriptJquery('#comments' + '_' + type + '_' + id + '_' + parent_comment_id)
        });
    },
    deleteComment: function(type, id, comment_id, order, parent_comment_id, taggingContent, showAsNested, showAsLike, showDislikeUsers, showLikeWithoutIcon, showLikeWithoutIconInReplies) {
        if (!confirm(en4.core.language.translate('Are you sure you want to delete this?'))) {
            return;
        }
        if (scriptJquery('#comment-' + comment_id).length) {
            scriptJquery('#comment-' + comment_id).remove();
        }
        (scriptJquery.ajax({
            url: en4.core.baseUrl + 'nestedcomment/comment/delete',
            method:'post',
            dataType:'json',
            data: {
                format: 'json',
                type: type,
                id: id,
                comment_id: comment_id,
                order: order,
                parent_comment_id: parent_comment_id,
                taggingContent: taggingContent,
                showAsNested: showAsNested,
                showAsLike: showAsLike,
                showDislikeUsers: showDislikeUsers,
                showLikeWithoutIcon: showLikeWithoutIcon,
                showLikeWithoutIconInReplies: showLikeWithoutIconInReplies,
                showSmilies : showSmilies,
                photoLightboxComment: photoLightboxComment,
                commentsorder : commentsorder
            },
            success: function(e) {
                try {
                    var replyCount = scriptJquery('.seaocore_replies_options span')[0];
                    var m = replyCount.html().match(/\d+/);
                    var newCount = (parseInt(m[0]) != 'NaN' && parseInt(m[0]) > 1 ? parseInt(m[0]) - 1 : 0);
                    replyCount.set('html', replyCount.html().replace(m[0], e.commentsCount));
                    if(e.commentsCount == 0 || e.commentsCount == 1) {
                        if(scriptJquery("#seaocore_replies_sorting").length)
                          scriptJquery("#seaocore_replies_sorting").css( 'display', 'none' );
                    
                        if(scriptJquery("#seaocore_replies_li").length)
                          scriptJquery("#seaocore_replies_li").css( 'display', 'none' );
                    }
                } catch (e) {
                }
            }
        }));
    }
};

function showReplyData(option, id) {
    if (option == 1) {
        if(scriptJquery('#seaocore_data-' + id).length)
        scriptJquery('#seaocore_data-' + id).css( 'display', 'none' );
        if (scriptJquery('#comment-' + id).length)
            scriptJquery('#comment-' + id).className = "seaocore_replies_list seaocore_comments_hide";
        if(scriptJquery('#show_' + id).length)
        scriptJquery('#show_' + id).css( 'display', 'block' );
        if(scriptJquery('#hide_' + id).length)
        scriptJquery('#hide_' + id).css( 'display', 'none' );
    } else {
        if(scriptJquery('#seaocore_data-' + id).length)
        scriptJquery('#seaocore_data-' + id).css( 'display', 'block' );
        if(scriptJquery('#show_' + id).length)
        scriptJquery('#show_' + id).css( 'display', 'none' );
        if(scriptJquery('#hide_' + id).length)
        scriptJquery('#hide_' + id).css( 'display', 'block' );
        if (scriptJquery('#comment-' + id).length)
            scriptJquery('#comment-' + id).className = "seaocore_replies_list";
    }
}

function sortComments(order, type, id, parent_comment_id, taggingContent, showAsNested, showAsLike, showDislikeUsers, showLikeWithoutIcon, showLikeWithoutIconInReplies) {
    en4.nestedcomment.nestedcomments.loadcommentssortby(type, id, order, parent_comment_id, taggingContent, showAsNested, showAsLike, showDislikeUsers, showLikeWithoutIcon, showLikeWithoutIconInReplies);
}

function showReplyForm(type, id, comment_id) {
    if(document.getElementsByClassName('comments_form_nestedcomments_comments')) {
        var elements = document.getElementsByClassName('comments_form_nestedcomments_comments');
        for (var i = 0; i < elements.length; i++){
            if(elements[i] != scriptJquery('#comments-form_' + type + '_' + id + '_' + comment_id)) {
                elements[i].style.display = 'none';
            }
        }
    }
    // scriptJquery('#comments-form_' + type + '_' + id + '_' + comment_id).body.focus();
    if (scriptJquery('#comments-form_' + type + '_' + id + '_' + comment_id).css( 'display' ) == 'none') {
        scriptJquery('#comments-form_' + type + '_' + id + '_' + comment_id).css( 'display', 'block' );
        // scriptJquery('#comments-form_' + type + '_' + id + '_' + comment_id).body.focus();
        if ((scriptJquery('#comments-form_' + type + '_' + id + '_' + comment_id).find('#compose-container')).length == 0) {

            makeComposer(scriptJquery(scriptJquery('#comments-form_' + type + '_' + id + '_' + comment_id)[0].body)[0].id, type, id, comment_id, null, 'Write a reply...');
            tagContentComment();
        }
    }
    else {
        scriptJquery('#comments-form_' + type + '_' + id + '_' + comment_id).css( 'display', 'none' );
    }
}


function showEditForm(type, id, comment_id, parent_comment_id) {
    showReplyData(0, comment_id);
    if(document.getElementsByClassName('comment_edit')) {
        var elements = document.getElementsByClassName('comment_edit');
        for (var i = 0; i < elements.length; i++){
            elements[i].style.display = 'none';
        }
    }

    if(document.getElementsByClassName('seaocore_replies_comment')) {
        var elements = document.getElementsByClassName('seaocore_replies_comment');
        for (var i = 0; i < elements.length; i++){
            elements[i].style.display = 'block';
        }
    }

    if(document.getElementsByClassName('comment_close')) {
        var elements = document.getElementsByClassName('comment_close');
        for (var i = 0; i < elements.length; i++){
            elements[i].style.display = 'none';
        }
    }
    if(scriptJquery('#comments-form_' + type + '_' + id + '_' + parent_comment_id + '_' + comment_id).css( 'display' ) =='' || scriptJquery('#comments-form_' + type + '_' + id + '_' + parent_comment_id + '_' + comment_id).css( 'display' ) == 'none' || scriptJquery('#comments-form_' + type + '_' + id + '_' + parent_comment_id + '_' + comment_id).css( 'display' ) == 'inline-block') {
        scriptJquery('#comments-form_' + type + '_' + id + '_' + parent_comment_id + '_' + comment_id).css( 'display', 'block' );
        scriptJquery('#seaocore_edit_comment_' + comment_id).css( 'display', 'block' );
        scriptJquery('#seaocore_comment_data-' + comment_id).css( 'display', 'none' );
        if(scriptJquery('#close_edit_box-'+ comment_id).length) {
            scriptJquery('#close_edit_box-'+ comment_id).css( 'display', 'block' );
        }
    } else {
        scriptJquery('#comments-form_' + type + '_' + id + '_' + parent_comment_id + '_' + comment_id).css( 'display', 'none' );
         scriptJquery('#seaocore_edit_comment_' + comment_id).css( 'display', 'none' );
        scriptJquery('#seaocore_comment_data-' + comment_id).css( 'display', 'block' );
        if(scriptJquery('#close_edit_box-'+ comment_id).length)
        scriptJquery('#close_edit_box-'+ comment_id).css( 'display', 'none' );
    }
    // scriptJquery('#comments-form_' + type + '_' + id + '_' + parent_comment_id + '_' + comment_id).body.focus();
    if ((scriptJquery('#comments-form_' + type + '_' + id + '_' + parent_comment_id + '_' + comment_id).find('#compose-container')).length == 0) {
        makeComposer(scriptJquery(scriptJquery('#comments-form_' + type + '_' + id + '_' + parent_comment_id + '_' + comment_id)[0].body)[0].id, type, id, comment_id, parent_comment_id);
        // tagContentComment();
    }
}

var makePhotoComposer = function() {
    if (composeInstanceComment.options.type)
        type = composeInstanceComment.options.type;

    composeInstanceComment.addPlugin(new ComposerNestedComment.Plugin.Photo({
        title: 'Add Photo',
        lang: {
            'Add Photo': en4.core.language.translate('Add Photo'),
            'Select File': en4.core.language.translate('Select File'),
            'cancel': en4.core.language.translate('cancel'),
            'Loading...': en4.core.language.translate('Loading...'),
            'Unable to upload photo. Please click cancel and try again': en4.core.language.translate('Unable to upload photo. Please click cancel and try again')
        },
        requestOptions: {
            'url': en4.core.baseUrl + 'nestedcomment/album/compose-upload/type/comment'
        },
        fancyUploadOptions: {
            'url': en4.core.baseUrl + 'nestedcomment/album/compose-upload/format/json/type/comment',
        }
    }));
}

var makeLinkComposer = function() {
    composeInstanceComment.addPlugin(new ComposerNestedComment.Plugin.Link({
        title: en4.core.language.translate('Add Link'),
        lang: {
            'cancel': en4.core.language.translate('cancel'),
            'Last': en4.core.language.translate('Last'),
            'Next': en4.core.language.translate('Next'),
            'Attach': en4.core.language.translate('Attach'),
            'Loading...': en4.core.language.translate('Loading...'),
            'Don\'t show an image': en4.core.language.translate('Don\'t show an image'),
            'Choose Image:': en4.core.language.translate('Choose Image:'),
            '%d of %d': en4.core.language.translate('%d of %d')
        },
        requestOptions: {
            'url': en4.core.baseUrl + 'core/link/preview'
        }
    }));
}
var makeStickerComposer = function(attachment) {
  if (!ComposerNestedComment.Plugin.Sticker) {
    return;
  }
    composeInstanceComment.addPlugin(new ComposerNestedComment.Plugin.Sticker({
        title: en4.core.language.translate('Post a sticker'),
        attachment: attachment
    }));
}
var makeGifComposer = function(attachment) {
  if (!ComposerNestedComment.Plugin.Gif) {
    return;
  }
    composeInstanceComment.addPlugin(new ComposerNestedComment.Plugin.Gif({
        title: en4.core.language.translate('Attach a Gif'),
        attachment: attachment
    }));
}
function makeComposer(body, type, id, comment_id, parent_comment_id, overtext) {
    if(typeof parent_comment_id != 'undefined' && parent_comment_id != null) {
      menuElement =  'compose-containe-menu-items_' + type + '_' + id + '_' + parent_comment_id + '_' + comment_id;
      var formEle = scriptJquery('#comments-form_' + type + '_' + id + '_' + parent_comment_id + '_' + comment_id);
    } else {
       menuElement =  'compose-containe-menu-items_' + type + '_' + id + '_' + comment_id;
       var formEle = scriptJquery('#comments-form_' + type + '_' + id + '_'+ comment_id);
    }
    var lanText = 'Write a comment...';
    if(typeof overtext != 'undefined') {
        lanText = overtext;
    }
    
    // @todo integrate this into the composer
   // if (!DetectMobileQuick() && !DetectIpad()) {
        composeInstanceComment = new ComposerNestedComment(body, {
            menuElement: menuElement,
            baseHref: en4.core.baseUrl,
            lang: {
                'Post Something...': en4.core.language.translate('Write a comment...')
            },
            type: type,
            id: id,
            parent_comment_id: comment_id,
            edit_comment_id: parent_comment_id,
            taggingContent: taggingContent,
            showAsNested: showAsNested,
            showAsLike: showAsLike,
            showDislikeUsers: showDislikeUsers,
            showLikeWithoutIcon: showLikeWithoutIcon,
            showLikeWithoutIconInReplies: showLikeWithoutIconInReplies,
            overText: true,
            showLangText :lanText,
            showSmilies : showSmilies,
                photoLightboxComment: photoLightboxComment,
                commentsorder : commentsorder
        });
    //}
    var attachment = null;
    if(typeof parent_comment_id != 'undefined' && parent_comment_id != null && en4.nestedcomment.editCommentInfo[comment_id]) {
      attachment = en4.nestedcomment.editCommentInfo[comment_id].attachment_body;
    }

    if (showAddPhoto == 1 && en4.user.viewer.id) {
        makePhotoComposer();
    }
    makeStickerComposer(attachment);

    if (showAddLink == 1 && en4.user.viewer.id) {
        makeLinkComposer();
    }
    makeGifComposer(attachment);
    if (showSmilies == 1) {
        makeSmilies(formEle, menuElement);
    }

    

    if(typeof parent_comment_id != 'undefined' && parent_comment_id != null) {
        composerContent = scriptJquery('#seaocore_comment_data-'+ comment_id);
        // if(composerContent.find('#seaocore_comments_attachment'))
        // composerContent.remove(composerContent.find('#seaocore_comments_attachment'));
        composeInstanceComment.setContent(en4.nestedcomment.editCommentInfo[comment_id].body);
        if(en4.nestedcomment.editCommentInfo[comment_id].attachment_type == 'album_photo') {
            composeInstanceComment.getPlugin('photo').activate();
            composeInstanceComment.getPlugin('photo').doProcessResponse(en4.nestedcomment.editCommentInfo[comment_id].attachment_body);
        } else if(en4.nestedcomment.editCommentInfo[comment_id].attachment_type == 'core_link'){
           composeInstanceComment.getPlugin('link').activate();
           composeInstanceComment.getPlugin('link').doAttach(en4.nestedcomment.editCommentInfo[comment_id].attachment_body.url);
        } else if(en4.nestedcomment.editCommentInfo[comment_id].attachment_type == 'sitereaction_sticker'){
          composeInstanceComment.getPlugin('sticker').activate();
          composeInstanceComment.getPlugin('sticker').doEditProcess();
        }else if(en4.nestedcomment.editCommentInfo[comment_id].attachment_type == 'sitegifplayer_photo'){
          composeInstanceComment.getPlugin('gifPhoto').activate();
          composeInstanceComment.getPlugin('gifPhoto').doEditProcess();
        }
    }

}

function makeSmilies(formEle, menuElement) {
    if (!scriptJquery("#composer_container_icons_" + formEle.attr('action-id'))) {
      scriptJquery.crtEle('div', {
        'id': "composer_container_icons_" + formEle.attr('action-id')
      }).injectSeaoCustom(formEle.find('.compose-menu'));
    }
    scriptJquery.crtEle('a', {
      'id': 'nested-comment-compose-emoticons-activator',
      'class': 'compose-activator buttonlink',
    }).injectSeaoCustom(scriptJquery("#composer_container_icons_" + formEle.attr('action-id')));
   if(nestedCommentPressEnter == 1) {
    var emoticons_parent_icons = scriptJquery.crtEle('div', {
            'id': 'emoticons-parent-icons_' + formEle.attr('id'), 
            'class' : 'seao_emoticons',
             'styles': {
                'display': 'none'
            }
        }).injectSeaoCustom(menuElement);
        emoticons_parent_icons.injectSeaoCustom(formEle.find('#compose-container'), 'after');
   }
   else {
      var emoticons_parent_icons = scriptJquery.crtEle('div', {
            'id': 'emoticons-parent-icons_' + formEle.attr('id'), 
            'class' : 'seao_emoticons seao_inside_smile',
            'styles': {
                'display': 'none'
            }
        }).injectSeaoCustom(menuElement); 

        emoticons_parent_icons.injectSeaoCustom(scriptJquery("#composer_container_icons_" + formEle.attr('action-id')));
   }
    
    emoticons_parent_icons.html(scriptJquery('#emoticons-nested-comment-icons').html());

    scriptJquery('#emoticons-nested-comment-button').attr('id','emoticons-nested-comment-button_' + formEle.attr('id'));
    scriptJquery('#emotion_nested_comment_label').attr('id','emotion_nested_comment_label_' + formEle.attr('id'));
    scriptJquery('#emotion_nested_comment_symbol').attr('id','emotion_nested_comment_symbol_' + formEle.attr('id'));
    scriptJquery('#emoticons-nested-comment-board').attr('id','emoticons-nested-comment-board_' + formEle.attr('id'));
    
}

function tagContentComment() {

    composeInstanceComment.addPlugin(new ComposerNestedComment.Plugin.Nctag({
        enabled: true,
        suggestOptions: {
            'url': en4.core.baseUrl + 'nestedcomment/friends/suggest-tag/includeSelf/1',
            'postData': {
                'format': 'json',
                'subject': en4.core.subject.guid,
                'taggingContent': taggingContent
            },
            'maxChoices': 10
        },
        'suggestProto': 'request.json'
    }));
}

en4.nestedcomment.ajaxTab = {
    click_elment_id: '',
    attachEvent: function(widget_id, params) {
        params.requestParams.content_id = widget_id;
        var element;

        scriptJquery('.tab_' + widget_id).each(function(index, el) {
            el = scriptJquery(el);
            if (el.prop("tagName").toLowerCase() == 'li') {
                element = el;
                return;
            }
        });
        var onloadAdd = true;
        if (element) {
            if (element.data('addClickEvent'))
                return;
            element.on('click', function() {
                if (en4.nestedcomment.ajaxTab.click_elment_id == widget_id)
                    return;
                en4.nestedcomment.ajaxTab.click_elment_id = widget_id;
                en4.nestedcomment.ajaxTab.sendReq(params);
            });
            element.data('addClickEvent', true);
            var attachOnLoadEvent = false;
            if (widget_id) {
                attachOnLoadEvent = true;
            } else {
                scriptJquery('.tabs_parent').each(function(index, element) {
                    element = scriptJquery(element);
                    var addActiveTab = true;
                    element.find('ul > li').each(function(index, el) {
                        el = scriptJquery(el);
                        if (el.hasClass('active')) {
                            addActiveTab = false;
                            return;
                        }
                    });
                    element.find('#main_tabs').find('li:first-child').each(function(index, el) {
                        el = scriptJquery(el);
                        el.attr('class').split(' ').each(function(className) {
                            className = className.trim();
                            if (className.match(/^tab_[0-9]+$/) && className == "tab_" + widget_id) {
                                attachOnLoadEvent = true;
                                if (addActiveTab || tab_content_id_sitestore == widget_id) {
                                    element.find('#main_tabs').find('ul > li').removeClass('active');
                                    el.addClass('active');
                                    element.parent().children('div.' + className).css('display', null);
                                }
                                return;
                            }
                        });
                    });
                });
            }
            if (!attachOnLoadEvent)
                return;
            onloadAdd = false;

        }

        en4.core.runonce.add(function() {
            if (onloadAdd)
                params.requestParams.onloadAdd = true;
            en4.nestedcomment.ajaxTab.click_elment_id = widget_id;
            en4.nestedcomment.ajaxTab.sendReq(params);
        });


    },
    sendReq: function(params) {
        if(!Array.isArray(params.responseContainer)) {
            params.responseContainer = [params.responseContainer];
        }
        params.responseContainer.forEach(function(element) {
            element = scriptJquery(element);
            element.empty();
            scriptJquery.crtEle('div', {
                'class': 'nestedcomment_profile_loading_image'
            }).injectSeaoCustom(element);
        });
        var url = en4.core.baseUrl + 'widget';

        if (params.requestUrl)
            url = params.requestUrl;

        var request = scriptJquery.ajax({
            url: url,
            dataType:'html',
            data: scriptJquery.extend(params.requestParams, {
                format: 'html',
                subject: en4.core.subject.guid,
                is_ajax_load: true
            }),
            evalScripts: true,
            success: function(responseHTML) {
                params.responseContainer.forEach(function(container) {
                    container = scriptJquery(container);
                    container.empty();
                    scriptJquery(responseHTML).injectSeaoCustom(container);
                    en4.core.runonce.trigger();
                    Smoothbox.bind(container);
                });

            }
        });
        //request.send();
    }
};

var hideCommentEmotionIconClickEnable=false;
var hideNestedCommentEmotionIconClickEnable=false;
function setCommentEmoticonsBoard(obj){
     var formEle = scriptJquery(obj.closest('form'));
     scriptJquery('#emotion_comment_label_' + formEle.attr('id')).html("");
     scriptJquery('#emotion_comment_symbol_' + formEle.attr('id')).html("");
     hideCommentEmotionIconClickEnable=true; 
     hideNestedCommentEmotionIconClickEnable=true; 
     var  a=scriptJquery('#emoticons-comment-button_' + formEle.attr('id'));
     a.toggleClass('emoticons_comment_active');
     a.toggleClass('');
     var  el=scriptJquery('#emoticons-comment-board_' + formEle.attr('id') );
     var hasClose = el.hasClass("seaocore_comment_embox_closed");
     scriptJquery('.seaocore_comment_embox').removeClass('seaocore_comment_embox_open').addClass('seaocore_comment_embox_closed'); 
     if(hasClose){
          el.removeClass('seaocore_comment_embox_closed').addClass('seaocore_comment_embox_open');  
     } 
 }

function addCommentEmotionIcon(iconCode, obj){ 
    var content; 
    var formEle = scriptJquery(obj.closest('form'));
    var composerObj = formEle.data('composer');
    content=composerObj.elements.body.html();
    content=content.replace(/(<br>)$/g, "");
    content =  content +' '+ iconCode; 
    composerObj.setContent(content);
        scriptJquery('div.compose-content').each(function (index,el) {
                if (index == 0)
                {
                    el.set('tabindex', '0');
                    // el.focus();
                }
            });
 
 }
  //hide on body click
  en4.core.runonce.add(function() {
      scriptJquery( document.body).on('click',function(e) {
          hideCommentEmotionIconClickEvent();
      });
  });   

function hideCommentEmotionIconClickEvent(){
    if(!hideCommentEmotionIconClickEnable && scriptJquery('.seaocore_comment_embox').length) { 
       scriptJquery('.seaocore_comment_embox').removeClass('seaocore_comment_embox_open').addClass('seaocore_comment_embox_closed'); 
    }
    hideCommentEmotionIconClickEnable=false;
}  

function setCommentEmotionLabelPlate(label,symbol,obj){
    var formEle = scriptJquery(obj.closest('form'));
    scriptJquery('#emotion_comment_label_'  + formEle.attr('id')).html(label);
    scriptJquery('#emotion_comment_symbol_' + formEle.attr('id')).html(symbol);
}
 
function setNestedCommentEmoticonsBoard(obj){
    // if(composeInstanceComment)
       // composeInstanceComment.focus();
    if(nestedCommentPressEnter == 1) {
      var formEle = scriptJquery(obj.closest('form'));
    } else {
      var formEle = scriptJquery(obj.closest('form'));  
    }

    scriptJquery('#emotion_nested_comment_label_' + formEle.attr('id')).html('');
    scriptJquery('#emotion_nested_comment_symbol_' + formEle.attr('id')).html('');
     hideNestedCommentEmotionIconClickEnable=true;
     hideCommentEmotionIconClickEnable=true;
     var  a=scriptJquery('#emoticons-nested-comment-button_' + formEle.attr('id'));
     a.toggleClass('emoticons_comment_active');
     a.toggleClass('');
     var  el=scriptJquery('#emoticons-nested-comment-board_' + formEle.attr('id') );
    // el.toggleClass('seaocore_comment_embox_open');
    // el.toggleClass('seaocore_comment_embox_closed');
     
     var hasClose = el.hasClass("seaocore_comment_embox_closed");
     scriptJquery('.seaocore_comment_embox').removeClass('seaocore_comment_embox_open').addClass('seaocore_comment_embox_closed'); 
     if(hasClose){
          el.removeClass('seaocore_comment_embox_closed').addClass('seaocore_comment_embox_open');  
     }
     
}
    

function addNestedCommentEmotionIcon(iconCode, obj){ 
     var content; 
     if('useContentEditable' in composeInstanceComment.options && composeInstanceComment.options.useContentEditable)
       content=composeInstanceComment.elements.body.html();  
     else  
     content=composeInstanceComment.getContent();
        content=content.replace(/(<br>)$/g, "");
        content =  content +' '+ iconCode; 
       composeInstanceComment.setContent(content);
       
           scriptJquery('div.compose-content').each(function (index,el) {
                if (index == 0)
                {
                    el.set('tabindex', '0');
                    // el.focus();
                }
            });
 }
  en4.core.runonce.add(function() {
      scriptJquery( document.body).on('click',function(e) {
          hideNestedCommentEmotionIconClickEvent();
      });
  });   

function hideNestedCommentEmotionIconClickEvent(){
    if(!hideNestedCommentEmotionIconClickEnable && scriptJquery('.seaocore_comment_embox').length) {       
       scriptJquery('.seaocore_comment_embox').removeClass('seaocore_comment_embox_open').addClass('seaocore_comment_embox_closed'); 
    }
    hideNestedCommentEmotionIconClickEnable=false;
    hideCommentEmotionIconClickEnable=false;
}  

function setNestedCommentEmotionLabelPlate(label,symbol,obj){
    
    if(nestedCommentPressEnter == 1) {
      var formEle = scriptJquery(obj.closest('form'));
    } else {
      var formEle = scriptJquery(obj.closest('form'));
    }
    if(scriptJquery('#emotion_nested_comment_label_'  + formEle.attr('id')))
    scriptJquery('#emotion_nested_comment_label_'  + formEle.attr('id')).html(label);
    if(scriptJquery('#emotion_nested_comment_symbol_' + formEle.attr('id')))
    scriptJquery('#emotion_nested_comment_symbol_' + formEle.attr('id')).html(symbol);
}

function showCommentBox(comment_box_id, body_box_id) {

    if(scriptJquery( '#' + comment_box_id).find('#compose-container').length == 0) {
      en4.nestedcomment.nestedcomments.attachComment(scriptJquery( '#' + comment_box_id), allowQuickComment);    
    } else {
        var composerObj = scriptJquery( '#' + comment_box_id).data('composer');
        // composerObj.focus();
    }
    // hide open reply boxes in current activity item
    var elements = scriptJquery( '#' + comment_box_id).parent().find('activity-reply-form');
    for (var i = 0; i < elements.length; i++){
        scriptJquery(elements[i]).css('display' , 'none');
    }
    scriptJquery( '#' + comment_box_id).css( 'display', 'block' );
    // scriptJquery( '#' + body_box_id).focus();
}

function showReplyBox(reply_box_id, body_box_id) {      
    if(document.getElementsByClassName('activity-reply-form')) {
        var elements = document.getElementsByClassName('activity-reply-form');
        for (var i = 0; i < elements.length; i++){
            if(elements[i] != scriptJquery( '#' + reply_box_id)) {
                elements[i].style.display = 'none';
            }
        }
        // hide open comment boxes in current activity item
        var elements = scriptJquery( '#' + reply_box_id).parent().parent().find('activity-comment-form');
        for (var i = 0; i < elements.length; i++) {
            elements[i].style.display = 'none';
        }
    } 
    if(scriptJquery( '#' + reply_box_id).find('#compose-container').length == 0) {
      en4.nestedcomment.nestedcomments.attachReply(scriptJquery( '#' + reply_box_id), allowQuickReply); 
    } else {
        var composerObj = scriptJquery( '#' + reply_box_id).data('composer');
        // composerObj.focus();
    }
    scriptJquery( '#' + reply_box_id).css( 'display', 'block' );
    // scriptJquery( '#' + body_box_id).focus();
}

function showSortComments() {
        if(scriptJquery('#sorting_dropdown_menu').css( 'display' ) == '' || scriptJquery('#sorting_dropdown_menu').css( 'display' ) == 'none') {
            scriptJquery('#sorting_dropdown_menu').css( 'display', 'block' );
        } else {
            scriptJquery('#sorting_dropdown_menu').css( 'display', 'none' );
        }
//        scriptJquery('#sorting_dropdown_menu').toggle();
    }

  
