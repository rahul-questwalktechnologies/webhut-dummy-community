
/* $Id: core.js 9572 2011-12-27 23:41:06Z john $ */



(function() { // START NAMESPACE

en4.sitetagcheckin = {
	
  like : function(action_id, comment_id, sitetagcheckin ) {
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'sitetagcheckin/activity/like',
      data : {
        format : 'json',
        action_id : action_id,
        comment_id : comment_id,
        subject : en4.core.subject.guid,
				getUpdate: true,
				noList: true,
				sitetagcheckin_id: sitetagcheckin
      }
    }), {
      'element' : document.getElementById('activity-item-'+ sitetagcheckin +'-'+action_id),
      'updateHtmlMode': 'comments'
    }, {"force":true});
  },

  unlike : function(action_id, comment_id, sitetagcheckin) {
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'sitetagcheckin/activity/unlike',
      data : {
        format : 'json',
        action_id : action_id,
        comment_id : comment_id,
        subject : en4.core.subject.guid,
				getUpdate: true,
				noList: true,
				sitetagcheckin_id: sitetagcheckin
      }
    }), {
       'element' : document.getElementById('activity-item-'+ sitetagcheckin +'-'+action_id),
       'updateHtmlMode': 'comments'
    }, {"force":true});
  },

  comment : function(action_id, body, sitetagcheckin) {
    if( body.trim() == '' )
    {
      return;
    }

    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'sitetagcheckin/activity/comment',
      data : {
        format : 'json',
        action_id : action_id,
        body : body,
        subject : en4.core.subject.guid,
				getUpdate: true,
				noList: true,
				sitetagcheckin_id: sitetagcheckin
      }
    }), {
      'element' : document.getElementById('activity-item-'+ sitetagcheckin +'-'+action_id),
      'updateHtmlMode': 'comments'
    }, {"force":true});
  },

  attachComment : function(formElement, sitetagcheckin, is_enter_submit) {
		var bind = this;
		if(is_enter_submit == 1){
      formElement.on((en4.seaocore.browser.msieversion()) ? 'keydown':'keypress',function (event){
        if (event.shift && event.key == 'enter') {      	
        } else if(event.key == 'enter') {
          event.preventDefault();  
          event.stopPropagation();  
          bind.comment(formElement.action_id.value, formElement.body.value, sitetagcheckin);
        }
      });
       // add blur event
      formElement.prop(body).on('blur',function(){
        formElement.css('display', "none");
			  if(document.getElementById("checkin-feed-comment-form-open-li_"+sitetagcheckin + '_'+formElement.action_id.value))
        document.getElementById("checkin-feed-comment-form-open-li_"+sitetagcheckin + '_'+formElement.action_id.value).style.display = "block";
      } );
    }
    formElement.on('submit', function(event){
      event.preventDefault();  
      event.stopPropagation();      
      bind.comment(formElement.action_id.value, formElement.body.value, sitetagcheckin);
    });
  },

  viewComments : function(action_id, sitetagcheckin){
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'sitetagcheckin/activity/viewComment',
      data : {
        format : 'json',
        action_id : action_id,
        nolist : true,
				getUpdate: true,
			  sitetagcheckin_id: sitetagcheckin
      }
    }), {
      'element' : document.getElementById('activity-item-'+ sitetagcheckin +'-'+action_id),
      'updateHtmlMode': 'comments'
    }, {"force":true});
  },

  viewLikes : function(action_id){
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'sitetagcheckin/activity/viewLike',
      data : {
        format : 'json',
        action_id : action_id,
        nolist : true,
				getUpdate: true,
				sitetagcheckin_id: sitetagcheckin
      }
    }), {
      'element' : document.getElementById('activity-item-'+ sitetagcheckin +'-'+action_id),
      'updateHtmlMode': 'comments'
    }, {"force":true});
  },

};

})(); // END NAMESPACE
