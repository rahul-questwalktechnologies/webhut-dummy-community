/* $Id: advancedactivity-facebookse.js 2012-26-01 00:00:00Z SocialEngineAddOns Copyright 2011-2012 BigStep
Technologies Pvt. Ltd. $
 */

//JAVA SCRIPT FOR USER FACEBOOK FRIENDS SHOWING ADDING TO LIST.

var url_param_time_until = 0;
var url_param_time_since = 0;
var feed_viewmore_fb, feed_no_more_fb, feed_loading_fb, feed_view_more_fb_link, activityUpdateHandler_FB, view_morefeed, firstfeedid_fb, update_freq_fb, redirect_childwindow;
var fb_loginURL = '';
var fb_loginURL_temp = '';
var action_logout_taken_fb = 0;
  

var AdvancedActivityUpdateHandler_FB = function(options){

  this.options = {
    debug : false,
    baseUrl : '/',
    identity : false,
    delay : 5000,
    admin : false,
    idleTimeout : 600000,
    last_id : 0,
    subject_guid : null,
    showloading:true,
      
    feedContentURL: en4.core.baseUrl + 'widget/index/mod/advancedactivity/name/advancedactivityfacebook-userfeed'
  },

  this.state  = true,

  this.activestate  = 1,

  this.fresh = true,

  this.lastEventTime = false,

  this.title = document.title,
  
  this.initialize = function(options) {
      this.options = scriptJquery.extend(this.options,options);
  },

  this.start = function() { 
    this.state = true;

    // Do idle checking
    this.idleWatcher = new IdleWatcher(this, {
      timeout : this.options.idleTimeout
    });
    this.idleWatcher.register();
    this.on({
      'onStateActive' : function() {
        this.activestate = 1;
        this.state= true;
      }.bind(this),
      'onStateIdle' : function() {
        this.activestate = 0;
        this.state = false;
      }.bind(this)
    });
    this.loop();
  },

  this.stop = function() {
    this.state = false;
  },

  this.checkFeedUpdate_FB = function(action_id, subject_guid){ 
    
    if (action_logout_taken_fb == 1) return;
    if( en4.core.request.isRequestActive() ) return; 
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'widget/index/mod/advancedactivity/name/advancedactivityfacebook-userfeed',
      method: 'get',
      data : {
        'format' : 'html',
        'minid' : firstfeedid_fb,
        'feedOnly' : true,
        'nolayout' : true,
        'subject' : this.options.subject_guid,
        'checkUpdate' : true,
        'is_ajax': 1
      },
      success : function(responseHTML) { 
        if (activity_type == 3) { 
          if (typeof feedUpdate_fb != 'undefined') {
            feedUpdate_fb.innerHTML = responseHTML;
            feedUpdate_fb.style.display = 'block';
          }
        }
      }  
    }));
  },

  this.getFeedUpdate = function(last_id, currentaction){ 
    
    //if( en4.core.request.isRequestActive() ) return;
    var feednomore_fb = 0;
    if (feed_no_more_fb.css('display') == 'none') { 
      feednomore_fb = 1;
    }
    if(scriptJquery('#update_advfeed_fbblink').length)
      scriptJquery('#update_advfeed_fbblink').css('display','none');

    feedUpdate_fb.css('display' , 'block');
    feedUpdate_fb.html("<div class='aaf_feed_loading'><img src='application/modules/Seaocore/externals/images/core/loading.gif' alt='Loading' /></div>");

    var id = new Date().getTime(); 
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'widget/index/mod/advancedactivity/name/advancedactivityfacebook-userfeed?id=' + id,
      method:'get',
      data : {
        'format' : 'html',
        'minid' : firstfeedid_fb,
        'feedOnly' : true,
        'nolayout' : true,
        'getUpdate' : true,
        'subject' : this.options.subject_guid,
        'is_ajax' : 1,
        'id': id,
        'currentaction':currentaction 
      },
      success : function(responseHTML) { 
        if (activity_type == 3) { 
          if(scriptJquery('#update_advfeed_fbblink').length)
            scriptJquery('#update_advfeed_fbblink').css( 'display', 'none' );
          var newUl = document.createElement('ul',{
            'class':'feed'        
          });   
          scriptJquery(responseHTML).reverse().injectSeaoCustom(newUl, 'top');
          newUl.injectSeaoCustom(activityFeed_fb, 'top');
          var feedSlide = new Fx.Slide(newUl, {         
            resetHeight:true
          }).hide();
          feedSlide.slideIn();
          (function(){         
            feedSlide.wrapper.remove();           
            scriptJquery(responseHTML).injectSeaoCustom(activityFeed_fb, 'top');
          }).delay(450);   
        
          feedUpdate_fb.html('');
          feedUpdate_fb.css('display' , 'none');
          if (feednomore_fb == 1) {
            feed_no_more_fb.css('display' , 'none');
          }
          
        }
      }  
    }));
  },

  this.loop = function() { 
		if (this.options.delay == 0) return;
    if( !this.state) {
      this.loop.delay(this.options.delay, this);
      return;
    }

    try {
      this.checkFeedUpdate_FB().on('complete', function() {
        this.loop.delay(this.options.delay, this);
      }.bind(this));
    } catch( e ) {
      this.loop.delay(this.options.delay, this);
      this._log(e);
    }
  },
  // Utility

  this._log = function(object) {
    if( !this.options.debug ) {
      return;
    }
  }

  this.initialize(options);
};






window.addEventListener('DOMContentLoaded', function ()  { 
  getCommonFBElements();
  
  
});
function getCommonFBElements() {
  
  if (scriptJquery('#feed_viewmore_fb').length) {
    feed_viewmore_fb = scriptJquery('#feed_viewmore_fb');
    feed_loading_fb = scriptJquery('#feed_loading_fb');
    feed_no_more_fb = scriptJquery('#feed_no_more_fb');
    feed_view_more_fb_link = scriptJquery('#feed_viewmore_fb_link');
    feedUpdate_fb = scriptJquery('#feed-update-fb');
    activityFeed_fb = scriptJquery('#FB_activity-feed');
  }
}

	
var Call_fbcheckUpdate = function () { 
	  
  en4.core.runonce.add(function() {
    try { 
      activityUpdateHandler_FB =  AdvancedActivityUpdateHandler_FB({
        'baseUrl' : en4.core.baseUrl,
        'basePath' : en4.core.basePath,
        'identity' : 4,
        'delay' : update_freq_fb,
        'last_id':url_param_time_since,
        'feedContentURL': en4.core.baseUrl + 'widget/index/mod/advancedactivity/name/advancedactivityfacebook-userfeed'
            
      });
          
      setTimeout("activityUpdateHandler_FB.start('facebook')",update_freq_fb);
      //activityUpdateHandler.start();
      window._activityUpdateHandler_FB = activityUpdateHandler_FB;
      activityUpdateHandler_FB.options.last_id = url_param_time_since;
    } catch( e ) {
    //if( $type(console) ) console.log(e);
    }
  });
	  
}

   
//THIS FUNCTION EXECUTE WHEN USER WRITE STH IN USER STATUS BOX.

var setstatus_temp = 1;
function AAF_setStatus() {
  status1 = document.getElementById('aaf_set_status').value;
  if (status1 == '') {
    return ;
  }
  if (setstatus_temp == 1) {
    setstatus_temp = 2;
  }
  else {
    return;
  }
		
  
  userfeed_url = en4.core.baseUrl + 'widget/index/mod/advancedactivity/name/advancedactivityfacebook-userfeed'; 
  var request = scriptJquery.ajax({
    'url' : userfeed_url,
    //'method':'get',
    'data' : {
      //'format' : 'json',
      'status' : status1,
      'is_ajax' : '2'
		
    },
    success : function(responseJSON) { 
      setstatus_temp = 1;
      if (!responseJSON){ 
        en4.core.showError('<div class="aaf_show_popup"><p>' + en4.core.language.translate("Your Facebook status could not be updated. Please try again.") + '</p><button onclick="Smoothbox.close()">' + en4.core.language.translate("Close") + '</button></div>');
					
      }
      else { 
        document.getElementById('aaf_set_status').value = en4.core.language.translate('What\'s on your mind?');
        activityFeed_fb.innerHTML = "<div class='aaf_feed_loading'><img src='application/modules/Seaocore/externals/images/core/loading.gif' alt='Loading' /></div>";  						
        AA_FB_ShowWallStream ();
        document.getElementById('aaf_set_status').set('class', 'sink_textarea');
        document.getElementById('aaf_share_button').style.display = 'none';
        cleanForm();
      }
    }
  });
  
  
}

/**
* URL Parameters
* http://www.netlobo.com/url_query_string_javascript.html
*/
//THIS FUNCTION RETURNS THE URL PARAMETER SINCE AND UNTIL.
function urlparameter( param, url )
{
  param = param.replace(/[\[]/,"\\\[").replace(/[\]]/,"\\\]");
  var regexS = "[\\?&]"+param+"=([^&#]*)";
  var regex = new RegExp( regexS );
  var results = regex.exec( url);
  if( results == null )
    return "";
  else { 
    return results[1];
  }
}



function AAF_showText_More (type_text, id) {
  if (type_text == '1') { 
    scriptJquery('#fbmessage_text_full_' + id).css( 'display', 'block' );
    scriptJquery('#fbmessage_text_short_' + id).css( 'display', 'none' );
  }
  else if (type_text == '2') { 
    scriptJquery('#fbdescript_text_full_' + id).css( 'display', 'block' );
    scriptJquery('#fbdescript_text_short_' + id).css( 'display', 'none' );
  } 

}

//SHOW MORE TWITTER FEED ON SCROLLING.....
var last_oldfb_id = 0;
var enter_fbcount = 0;
var facebook_ActivityViewMore  = function () { 

  
  if (activity_type == 3 && enter_fbcount == 0) {
    feed_view_more_fb_link.off('click').on('click', function(event){ 
      event.preventDefault();
      enter_fbcount = 1;
      facebook_ActivityViewMore();
    });
  }

  enter_fbcount = 0;
  if( en4.core.request.isRequestActive() ) return; 
  if (activity_type != 3) { 
    return;
  }   
  feed_viewmore_fb.style.display = 'none';
  lastOldFB = 0;
  feed_loading_fb.style.display = 'block';
  


		
  userfeed_url = en4.core.baseUrl + 'widget/index/mod/advancedactivity/name/advancedactivityfacebook-userfeed'; 
  en4.core.request.send(scriptJquery.ajax({
    'url' : userfeed_url,
    'method':'get',
    'data' : {
      'format' : 'html',
      'next_prev' : 'next',
      'duration' : url_param_time_until,
      'is_ajax' : '1'
		
    },
    evalScripts : true,
    success : function(responseHTML) { 
      if (activity_type == 3) {
        countScrollAAFFB++;
        scriptJquery(responseHTML).appendTo(activityFeed_fb);
      }
    }
  }));
    
}


//POST LIKE TO A POST ON FACEBOOK................//
var post_like_temp = 1;
var post_like_id_temp = '';
var Post_Like = function (post_id, action, Like_Count, post_url) { 
  if (post_like_id_temp == '') {
    post_like_id_temp = post_id;
  }
  if (post_like_temp == 1 || post_id !=  post_like_id_temp) {
    post_like_temp = 2;
    post_like_id_temp = post_id;
  }

  else { 
   
    return;
  }

  userfeed_url = en4.core.baseUrl + 'widget/index/mod/advancedactivity/name/advancedactivityfacebook-userfeed';
 
  var request = scriptJquery.ajax({
    'url' : userfeed_url,
    'method':'get',
    'data' : { 
      'format':'json',
      'is_ajax' : '3',
      'post_id' : post_id,
      'FB_action': action,
      'like_count': Like_Count,
      'post_url':post_url
    },
    
    success : function(responseJSON) {

      post_like_temp = 1;
      if (scriptJquery('#fbcomments_' + post_id).length)
        scriptJquery('#fbcomments_' + post_id).css( 'display', 'block' );
      if (scriptJquery('#CommentonPost_' + post_id).length)
        scriptJquery('#CommentonPost_' + post_id).css( 'display', 'block' );
      if(scriptJquery('#FBCommentonPost_submit-' + post_id).length) { 
        scriptJquery('#FBCommentonPost_submit-' + post_id).blur();
        if (scriptJquery('#FBCommentonPost_submit-' + post_id).val() == en4.core.language.translate('Write a comment...'))
          scriptJquery('#FBCommentonPost_submit-' + post_id).css('height', '19px');
                  
      }    
      if (responseJSON && responseJSON.success) { 
                
        if (action == 'post') { 
          var current_likecount = parseInt(Like_Count) + parseInt(1);								      
          if (current_likecount == 1)
            scriptJquery(responseJSON.body).injectSeaoCustom(scriptJquery('#postcomment_fb-' + post_id), 'top') ;
          else { 
            scriptJquery('#FB_LikesCount_' + post_id).html( responseJSON.body );
          }
          scriptJquery('#FB_Likes_' + post_id).html( '<a href="javascript:void(0) );" onclick="Post_Like(\'' + post_id + '\', \'delete\', \'' + current_likecount + '\', \'' + post_url + '\')" title="' + en4.core.language.translate('Stop liking this item') + '">' + en4.core.language.translate('Unlike') + '</a>');
        } else if (action == 'delete') {
          var current_likecount = parseInt(Like_Count) - parseInt(1);
          if (current_likecount == 0 || responseJSON.body == '') { 
            var currentdiv = scriptJquery('#FB_LikesCount_' + post_id).parent();
            currentdiv.remove();
          } else {
            scriptJquery('#FB_LikesCount_' + post_id).html( responseJSON.body );
          }
          scriptJquery('#FB_Likes_' + post_id).html( '<a href="javascript:void(0) );" onclick="Post_Like(\'' + post_id + '\', \'post\', \'' + current_likecount + '\', \'' + post_url + '\')" title="' + en4.core.language.translate('Like this item') + '">' + en4.core.language.translate('Like') + '</a>');
                   
        }
        if (scriptJquery('#count_fblike_' + post_id).length)
          scriptJquery('#count_fblike_' + post_id).html( responseJSON.like_count );
      }
      else {
        en4.core.showError('<div class="aaf_show_popup"><p>' + en4.core.language.translate("An error has occurred processing the request. The target may no longer exist.")  + '</p><button onclick="Smoothbox.close()">' + en4.core.language.translate("Close") + '</button></div>');
        return;
      }
    }
  });
  en4.core.request.send(request);
}


//SHOW COMMENTBOX..............................................

var show_commentbox = function (thisobj, post_id) { 
  thisobj.innerHTML = '';
  thisobj.focus();
  scriptJquery('#FB_activity-comment-submit-' + post_id).css( 'display', 'block' );
  
}

var parent_post_id, parent_action, parent_post_url;
var confirm_deletecommentfb = function (post_id, action, post_url) {
  parent_post_id = post_id;
  parent_action = action;
  parent_post_url = post_url;
  Smoothbox.close();
  Smoothbox.instance = new Smoothbox.Modal.String({
    bodyText : '<div class="aaf_show_popup"><h3>' + en4.core.language.translate("Delete Comment?") + '</h3><p>' + en4.core.language.translate("Are you sure that you want to delete this comment? This action cannot be undone.") + '</p><button type="submit" onclick="javascript:parent.post_comment_onfb();return false;">' + en4.core.language.translate("Delete") + '</button>' + en4.core.language.translate(" or ") + '<a href="javascript:void(0);" onclick="parent.Smoothbox.close();">' + en4.core.language.translate("cancel") + '</a></div>'
  });
  
}

var post_comment_onfbtemp = 1;
var post_comment_onfb = function (post_id , action, post_url) { 
  if (post_comment_onfbtemp == 1) {
    post_comment_onfbtemp = 2;
  }
  else {
    return;
  }
  var closesmoothbox = 0; 
  if (!post_id) { 
    var closesmoothbox = 1; 
    post_id = parent_post_id;
    action=parent_action;
    post_url=parent_post_url;
  }
  
  var comment_content = '';
  if (scriptJquery('#FBCommentonPost_submit-' + post_id).length) {
    comment_content = scriptJquery('#FBCommentonPost_submit-' + post_id).value;
    
  }
  userfeed_url = en4.core.baseUrl + 'widget/index/mod/advancedactivity/name/advancedactivityfacebook-userfeed'; 
  var request = scriptJquery.ajax({
    'url' : userfeed_url,
    'method':'get',
    'data' : {
      'format' : 'json',
      'is_ajax' : '4',
      'post_id' : post_id,
      'FB_action': action,
      'content': comment_content,
      'post_url':post_url
    },
              
    success : function(responseJSON) { 
      post_comment_onfbtemp = 1;
      if (closesmoothbox ==1) {
        parent.Smoothbox.close();
      }
      if (action == 'post' && responseJSON && responseJSON.body) {
        scriptJquery(responseJSON.body).injectSeaoCustom(scriptJquery('#postcomment_fb-' + post_id));
        if (scriptJquery('#FBCommentonPost_submit-' + post_id).length) { 
          scriptJquery('#FBCommentonPost_submit-' + post_id).focus(); 
          scriptJquery('#FBCommentonPost_submit-' + post_id).val('');
          scriptJquery('#FBCommentonPost_submit-' + post_id).css('height', '19px');
        }
      }
      else if (responseJSON && responseJSON.success == 1) {
        var parentnode = scriptJquery( '#' + post_id).parentNode;
        parentnode.removeChild(scriptJquery( '#' + post_id));
      }
      else { 
                   
        en4.core.showError('<div class="aaf_show_popup"><p>' + en4.core.language.translate("An error has occurred processing the request. The target may no longer exist.") + '</p><button onclick="Smoothbox.close()">' + en4.core.language.translate("Close") + '</button></div>');
        return;
      }
                 
    }
  });
  
}

var FB_doOnScrollLoadActivity = function () { 
  if( typeof( feed_viewmore_fb.offsetParent ) != 'undefined' ) {
    var elementPostionY = feed_viewmore_fb.offsetTop;
  }else{
    var elementPostionY = feed_viewmore_fb.y;
  }
  if((maxAutoScrollAAF == 0 || countScrollAAFFB < maxAutoScrollAAF) && autoScrollFeedAAFEnable && elementPostionY <= window.getScrollTop()+(window.getSize().y -40) ){
    facebook_ActivityViewMore(); 
    
  }
  else {
    if (scriptJquery('#feed_viewmore_fb').length) {
      feed_viewmore_fb.css('display' , 'block');
      feed_loading_fb.css('display' , 'none'); 
      feed_view_more_fb_link.off('click').on('click', function(event){ 
        event.preventDefault();
        facebook_ActivityViewMore();
      });
    }
    if (!autoScrollFeedAAFEnable) {
      window.onscroll = "";
    }
  }
 
}

var Post_Comment_focus = function (focus_id) { 
  scriptJquery('#fbcomments_' + focus_id).css( 'display', 'block' );
  scriptJquery('#CommentonPost_' + focus_id).css( 'display', 'block' );
  (function() { 
    showHideCommentbox (scriptJquery('#FBCommentonPost_submit-' + focus_id), focus_id, 1)
  }).delay(60);  
}

var toggle_likecommentbox = function (action_id) { 
  if (scriptJquery('#fbcomments_' + action_id).css( 'display' ) == 'block')
    scriptJquery('#fbcomments_' + action_id).css( 'display', 'none' );
  else 
    scriptJquery('#fbcomments_' + action_id).css( 'display', 'block' );
  scriptJquery('#CommentonPost_' + action_id).css( 'display', 'block' );
}

var showHideCommentbox = function (thisobj, post_id, event) {
  
  if (event == 1) {
    var defalutcontent = thisobj.value.trim();
    if (defalutcontent == 'Write a comment...') { 
      thisobj.value = '';
      scriptJquery('#FB_activity-comment-submit-' + post_id).css( 'display', 'block' );
      scriptJquery('#fbcomments_author_photo-' + post_id).css('display', 'block'); 
      scriptJquery('#fbuser_picture-' + post_id).css( 'display', 'block' );
      scriptJquery('#FBCommentonPost_submit-' + post_id).removeClass('aaf_color_light');
      thisobj.focus();
    }
  }
  else if (event == 2 && thisobj.value == '') {
    
    (function() {
      thisobj.value = 'Write a comment...';
      scriptJquery('#FBCommentonPost_submit-' + post_id).addClass('aaf_color_light');
      scriptJquery('#FB_activity-comment-submit-' + post_id).css( 'display', 'none' );
      scriptJquery('#fbcomments_author_photo-' + post_id).css('display', 'none');
    }).delay(50);
  }
  
}

var AAF_ShowFeedDialogue_FB = function (feedurl) {
  aaf_feed_type_tmp = 3;
  //  resetAAFTextarea (composeInstance.plugins);
  if (fb_loginURL_temp == '') {
    fb_loginURL_temp = feedurl;
  }
  activityfeedtype = 'facebook';
  if (typeof current_window_url != 'undefined' && current_window_url != ''){
    fb_loginURL_temp = en4.core.baseUrl + 'seaocore/auth/facebook?redirect_urimain=' + current_window_url + '?redirect_fb=1';
  }
  if (history.pushState)
    history.pushState( {}, document.title, current_window_url+"?activityfeedtype="+ activityfeedtype );
  var child_window = window.open (fb_loginURL_temp ,'mywindow','width=500,height=500');
  
}

var checkFB = function () { 
  if (fb_loginURL == '') {
        fb_loginURL = en4.core.baseUrl + 'seaocore/auth/facebook?redirect_urimain=' + current_window_url + '?redirect_fb=1';
  }
  if (fb_loginURL != '') { 
    if ($type(scriptJquery('#compose-facebook-form-input'))) {
      scriptJquery('#compose-facebook-form-input').disabled = 'disabled';
      scriptJquery('#composer_facebook_toggle').on('click', function(event) { 
        if (fb_loginURL != '') { 
          scriptJquery('#compose-facebook-form-input').prop('checked',false); 
         
          var child_window = window.open (fb_loginURL ,'mywindow','width=500,height=500');
          event.preventDefault();
        }
      } ); 
    }   
      
  }
  else {
    if ($type(scriptJquery('#compose-facebook-form-input'))) {
      scriptJquery('#compose-facebook-form-input').disabled = '';
    }
  }
  
}


var logout_aaffacebook = function () {
 
  var request = scriptJquery.ajax({
    'url' : en4.core.baseUrl + 'seaocore/auth/logout/',
    'method':'get',
    'data' : {
      'format' : 'json',
      'is_ajax' : '1',
      'logout_service' : 'facebook'
     
		
    },
              
    success : function(responseJSON) { 
      action_logout_taken_fb = 1;
      fb_loginURL = fb_loginURL_temp;
      if (scriptJquery('#compose-facebook-form-input').length) {
        scriptJquery('#compose-facebook-form-input').attr('checked', !scriptJquery('#compose-facebook-form-input').attr('checked'));
        if(scriptJquery('#composer_facebook_toggle').hasClass('composer_facebook_toggle_active') )
          scriptJquery('#composer_facebook_toggle').removeClass('composer_facebook_toggle_active');
      //scriptJquery('#composer_facebook_toggle').toggleClass('composer_facebook_toggle_active');
      }
      scriptJquery('#aaf_main_tab_logout').css( 'display', 'none' );
      scriptJquery('#aaf_main_tab_refresh').css( 'display', 'none' );
      if (scriptJquery('#activity-post-container').length)
      scriptJquery('#activity-post-container').css( 'display', 'none' );
      scriptJquery('#aaf_main_contener_feed_3').html( '<div class="aaf_feed_tip"><span>' + en4.core.language.translate('You need to be logged into Facebook to see your Facebook News Feed.') + ' <a href="javascript:void(0) );" onclick= "AAF_ShowFeedDialogue_FB()" >' +  en4.core.language.translate('Click here') + '</a>.</span></div>')     
    }
  });
  
}
