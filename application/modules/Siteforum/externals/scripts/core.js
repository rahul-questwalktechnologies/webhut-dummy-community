
/* $Id: core.js 2015-12-23 00:00:00Z SocialEngineAddOns Copyright 2015-2016 BigStep Technologies Pvt.Ltd. $ */


(function () { // START NAMESPACE
    var $ = 'id' in document ? document.id : window.$;

    /**
     * Core methods
     */
    en4.siteforum = {
    };

    en4.siteforum.topics = {
        like: function (id) {
            en4.core.request.send(scriptJquery.ajax({
                'dataType': 'json',
                'method':'post',
                'url': en4.core.baseUrl + 'siteforum/comment/like',
                'data': {
                    'format': 'json',
                    type: 'forum_topic',
                    id: id
                },
                'beforeSend': function () {
                    timer = (function () {
                        scriptJquery('#siteforum_topic_like_unlike_' + id).html('<a href="javascript:void(0);"><img src="application/modules/Seaocore/externals/images/core/loading.gif" /></a>');
                    });
                },
                'success': function (responseJSON)
                {
                    scriptJquery('#topic_likes').html('<a class="smoothbox" href="' + en4.core.baseUrl + 'seaocore/like/likelist/call_status/public/resource_type/forum_topic/resource_id/' + id + '"><span class="siteforum_icon_like" title="Topic likes">' + responseJSON.like_count + '</span></a>');
                    Smoothbox.bind(scriptJquery('#topic_likes'));
                    scriptJquery('#siteforum_topic_like_unlike_' + id).html('<a href="javascript:void(0);" class="siteforum_icon_unlike" onclick="en4.siteforum.topics.unlike(' + id + ')">' + en4.core.language.translate('Unlike') + '</a>');
                }
            }));
        },
        unlike: function (id) {
            en4.core.request.send(scriptJquery.ajax({
                'dataType': 'json',
                'method':'post',
                'url': en4.core.baseUrl + 'siteforum/comment/unlike',
                'data': {
                    'format': 'json',
                    type: 'forum_topic',
                    id: id
                },
                'beforeSend': function () {
                    timer = (function () {
                        scriptJquery('#siteforum_topic_like_unlike_' + id).html('<a href="javascript:void(0);"><img src="application/modules/Seaocore/externals/images/core/loading.gif" /></a>');
                    });
                },
                'success': function (responseJSON, responseText)
                {


                    scriptJquery('#topic_likes').html('<a class="smoothbox" href="' + en4.core.baseUrl + 'seaocore/like/likelist/call_status/public/resource_type/forum_topic/resource_id/' + id + '"><span class="siteforum_icon_like" title="Topic likes">' + responseJSON.like_count + '</span></a>');
                    Smoothbox.bind(scriptJquery('#topic_likes'));

                    scriptJquery('#siteforum_topic_like_unlike_' + id).html('<a href="javascript:void(0);" class="siteforum_icon_like" onclick="en4.siteforum.topics.like(' + id + ')">' + en4.core.language.translate('Like') + '</a>');
                }
            }));
        }
    }
    /**
     * Comments
     */
    en4.siteforum.comments = {
        loadComments: function (type, id, page) {
            en4.core.request.send(scriptJquery.ajax({
                dataType:'html',
                method:'post',
                url: en4.core.baseUrl + 'siteforum/comment/list',
                data: {
                    format: 'html',
                    type: type,
                    id: id,
                    page: page
                }
            }), {
                'element': scriptJquery('#comments-' + id)
            });
        },
        attachCreateComment: function (formElement) {
            var bind = this;
            scriptJquery(formElement).on('submit', function (event) {
                event.stopPropagation();
                event.preventDefault();
                var form_values = scriptJquery(formElement).serialize();

                if (formElement.attr('body') == '') {
                    return;
                }

                form_values += '&format=json';
                form_values += '&id=' + formElement.find('#identity').val();
                en4.core.request.send(scriptJquery.ajax({
                    dataType:'json',
                    method:'post',
                    url: en4.core.baseUrl + 'siteforum/comment/create',
                    data: form_values,
                    success: function (responseJSON) {
                        scriptJquery('#comment-form-' + formElement.find('#identity').val()).css("display","block");

                    }
                }), {
                    'element': scriptJquery('#comments-' + formElement.find('#identity').val())
                });
            });
        },
        comment: function (type, id, body) {
            en4.core.request.send(scriptJquery.ajax({
                dataType:'json',
                method:'post',
                url: en4.core.baseUrl + 'siteforum/comment/create',
                data: {
                    format: 'json',
                    type: type,
                    id: id,
                    body: body
                }
            }), {
                'element': scriptJquery('#comments-' + id)
            });
        },
        attachEditComment: function (formElement) {

            var form_values = scriptJquery(formElement).serialize();

            form_values += '&format=json';
            en4.core.request.send(scriptJquery.ajax({
                dataType:'json',
                method:'post',
                url: en4.core.baseUrl + 'siteforum/comment/edit',
                data: form_values
            }), {
                'element': scriptJquery('#comments-' + formElement.id.value)
            });

        },
        like: function (id) {
            en4.core.request.send(scriptJquery.ajax({
                'dataType': 'json',
                'method':'post',
                'url': en4.core.baseUrl + 'siteforum/comment/like',
                'data': {
                    'format': 'json',
                    type: 'forum_post',
                    id: id
                },
                'beforeSend': function () {
                    timer = (function () {
                        scriptJquery('#siteforum_post_like_unlike_' + id).html('<a href="javascript:void(0);"><img src="application/modules/Seaocore/externals/images/core/loading.gif" /></a>');
                    });
                },
                'success': function (responseJSON)
                {
                    scriptJquery('#post_likes_' + id).html('<a class="smoothbox" href="' + en4.core.baseUrl + 'seaocore/like/likelist/call_status/public/resource_type/forum_post/resource_id/' + id + '"><span class="siteforum_icon_like">' + responseJSON.like_count + '</span></a>');
                    Smoothbox.bind(scriptJquery('#post_likes_' + id));
                    scriptJquery('#siteforum_post_like_unlike_' + id).html('<a href="javascript:void(0);" class="siteforum_icon_unlike" onclick="en4.siteforum.comments.unlike(' + id + ')">' + en4.core.language.translate('Unlike') + '</a>');
                }
            }));
        },
        unlike: function (id) {
            en4.core.request.send(scriptJquery.ajax({
                'dataType': 'json',
                'method':'post',
                'url': en4.core.baseUrl + 'siteforum/comment/unlike',
                'data': {
                    'format': 'json',
                    type: 'forum_post',
                    id: id
                },
                'beforeSend': function () {
                    timer = (function () {
                        scriptJquery('#siteforum_post_like_unlike_' + id).html('<a href="javascript:void(0);"><img src="application/modules/Seaocore/externals/images/core/loading.gif" /></a>');
                    });
                },
                'success': function (responseJSON)
                {
                    scriptJquery('#post_likes_' + id).html('<a class="smoothbox" href="' + en4.core.baseUrl + 'seaocore/like/likelist/call_status/public/resource_type/forum_post/resource_id/' + id + '"><span class="siteforum_icon_like">' + responseJSON.like_count + '</span></a>');
                    Smoothbox.bind(scriptJquery('#post_likes_' + id))
                    scriptJquery('#siteforum_post_like_unlike_' + id).html('<a href="javascript:void(0);" class="siteforum_icon_like" onclick="en4.siteforum.comments.like(' + id + ')">' + en4.core.language.translate('Like') + '</a>');
                }
            }));
        },
        showLikes: function (type, id) {
            en4.core.request.send(scriptJquery.ajax({
                dataType:'html',
                method:'post',
                url: en4.core.baseUrl + 'siteforum/comment/list',
                data: {
                    format: 'html',
                    type: type,
                    id: id,
                    viewAllLikes: true
                }
            }), {
                'element': scriptJquery('#comments-' + id)
            });
        },
        deleteComment: function (type, id, comment_id) {
            if (!confirm(en4.core.language.translate('Are you sure you want to delete this?'))) {
                return;
            }
            if (scriptJquery('#comment-' + comment_id)) {
                scriptJquery('#comment-' + comment_id).remove();
            }
            en4.core.request.send(scriptJquery.ajax({
                dataType:'json',
                method:'post',
                url: en4.core.baseUrl + 'siteforum/comment/delete',
                data: {
                    format: 'json',
                    type: type,
                    id: id,
                    comment_id: comment_id
                },
                complete: function () {
                    if (scriptJquery('#comment-' + comment_id)) {
                        scriptJquery('#comment-' + comment_id).remove();
                    }
                    try {
                        var commentCount = scriptJquery('.comments_options span')[0];
                        var m = commentCount.get('html').match(/\d+/);
                        var newCount = (parseInt(m[0]) != 'NaN' && parseInt(m[0]) > 1 ? parseInt(m[0]) - 1 : 0);
                        commentCount.set('html', commentCount.get('html').replace(m[0], newCount));
                    } catch (e) {
                    }
                }
            }));
        }
    };

})(); // END NAMESPACE