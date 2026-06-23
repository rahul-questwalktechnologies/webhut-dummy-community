/* $Id: album_comment.js 2011-08-26 9:40:21Z SocialEngineAddOns Copyright 2010-2011 BigStep Technologies Pvt. Ltd. $ */
en4.sitealbum.comments = {

  loadComments : function(type, id, page){
    en4.core.request.send(scriptJquery.ajax({
      dataType : 'html',
      url : en4.core.baseUrl + 'sitealbum/comment/list',
      data : {
        format : 'html',
        type : type,
        id : id,
        page : page
      }
    }), {
      'element' : scriptJquery('#comments'+'_'+type+'_'+id)
    });
  },

  attachCreateComment : function(formElement,type,id){
    var bind = this;
    formElement = scriptJquery(formElement);
    formElement.on('submit', function(event){
      event.stop();
      var form_values  = jQuery(formElement).serialize();;
          form_values += '&format=json';
          form_values += '&id='+formElement.identity.value;
      en4.core.request.send(scriptJquery.ajax({
        dataType : 'json',
        url : en4.core.baseUrl + 'sitealbum/comment/create',
        data : form_values,
        type : type,
        id : id
      }), {
        'element' : scriptJquery('#comments'+'_'+type+'_'+id)
      });   
    })
  },

  comment : function(type, id, body){
    en4.core.request.send(scriptJquery.ajax({
      dataType : 'json',
      url : en4.core.baseUrl + 'sitealbum/comment/create',
      data : {
        format : 'json',
        type : type,
        id : id,
        body : body
      }
    }), {
      'element' : scriptJquery('#comments'+'_'+type+'_'+id)
    });
  },

  like : function(type, id, comment_id) {
    en4.core.request.send(scriptJquery.ajax({
      dataType : 'json',
      url : en4.core.baseUrl + 'sitealbum/comment/like',
      data : {
        format : 'json',
        type : type,
        id : id,
        comment_id : comment_id
      }
    }), {
     'element' : scriptJquery('#comments'+'_'+type+'_'+id)
    });
  },

  unlike : function(type, id, comment_id) {
    en4.core.request.send(scriptJquery.ajax({
      dataType : 'json',
      url : en4.core.baseUrl + 'sitealbum/comment/unlike',
      data : {
        format : 'json',
        type : type,
        id : id,
        comment_id : comment_id
      }
    }), {
      'element' : scriptJquery('#comments'+'_'+type+'_'+id)
    });
  },

  showLikes : function(type, id){
    en4.core.request.send(scriptJquery.ajax({
      dataType : 'html',
      url : en4.core.baseUrl + 'sitealbum/comment/list',
      data : {
        format : 'html',
        type : type,
        id : id,
        viewAllLikes : true
      }
    }), {
      'element' : scriptJquery('#comments'+'_'+type+'_'+id)
    });
  },

  deleteComment : function(type, id, comment_id) {
    if( !confirm(en4.core.language.translate('Are you sure you want to delete this?')) ) {
      return;
    }
    en4.core.request.send(scriptJquery.ajax({
      dataType : 'json',
      url : en4.core.baseUrl + 'sitealbum/comment/delete',
      data : {
        format : 'json',
        type : type,
        id : id,
        comment_id : comment_id
      },
      onComplete: function() {
        if( scriptJquery('#comment-' + comment_id) ) {
          scriptJquery('#comment-' + comment_id).remove();
        }
        try {
          var commentCount = scriptJquery('.comments_options span')[0];
          var m = commentCount.html().match(/\d+/);
          var newCount = ( parseInt(m[0]) != 'NaN' && parseInt(m[0]) > 1 ? parseInt(m[0]) - 1 : 0 );
          commentCount.seaoset('html', commentCount.html().replace(m[0], newCount));
        } catch( e ) {}
      }
    }));
  }
};
