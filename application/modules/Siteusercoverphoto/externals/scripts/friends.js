en4.siteusercoverphoto={};

en4.siteusercoverphoto.friend = {
  add : function(user_id) {
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'siteusercoverphoto/friends/add',
      data : {
        format : 'json',
        user_id : user_id,
        subject : en4.core.subject.guid       
      },
			success: function (response) {
				scriptJquery('#friendship_user').html('');
				scriptJquery('#friendship_user').html('<a id="aaf_addfriend_' + user_id + '" href="javascript: void(0);" onClick="en4.siteusercoverphoto.friend.cancel(' + user_id + ')"><i class="fa fa-user-o"></i>' + en4.core.language.translate("Cancel Friend Request") + '</a>');
			}
    })); 
  },
	cancel : function(user_id) {
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'siteusercoverphoto/friends/cancel',
      data : {
        format : 'json',
        user_id : user_id,
        subject : en4.core.subject.guid       
      },success: function (response) {
				scriptJquery('#friendship_user').html('');
				scriptJquery('#friendship_user').html('<a id="aaf_addfriend_' + user_id + '" href="javascript: void(0);" onClick="en4.siteusercoverphoto.friend.add(' + user_id + ')"><i class="fa fa-user-plus"></i>' + en4.core.language.translate("Add Friend") + '</a>');
			}
    })); 
  },
	confirm : function(user_id) {
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'siteusercoverphoto/friends/confirm',
      data : {
        format : 'json',
        user_id : user_id,
        subject : en4.core.subject.guid       
      },success: function (response) {
				scriptJquery('#friendship_user').html('');
				scriptJquery('#friendship_user').html('<a id="aaf_addfriend_' + user_id + '" href="javascript: void(0);" onClick="en4.siteusercoverphoto.friend.remove(' + user_id + ')"><i class="fa fa-user-times"></i>' + en4.core.language.translate("Remove Friend") + '</a>');
			}
    })); 
  },
	remove : function(user_id) {
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'siteusercoverphoto/friends/remove',
      data : {
        format : 'json',
        user_id : user_id,
        subject : en4.core.subject.guid       
      },success: function (response) {
				scriptJquery('#friendship_user').html('');
				scriptJquery('#friendship_user').html('<a id="aaf_addfriend_' + user_id + '" href="javascript: void(0);" onClick="en4.siteusercoverphoto.friend.add(' + user_id + ')"><i class="fa fa-user-plus"></i>' + en4.core.language.translate("Add Friend") + '</a>');
			}
    })); 
  }
};
      
      
en4.siteusercoverphoto.follow = {
  add : function(user_id, varified) {
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'siteusercoverphoto/friends/add',
      data : {
        format : 'json',
        user_id : user_id,
        subject : en4.core.subject.guid       
      },
			success: function (response) {
				if(varified) {
					scriptJquery('#friendship_user').html('');
					scriptJquery('#friendship_user').html('<a id="aaf_addfriend_' + user_id + '" href="javascript: void(0);" onClick="en4.siteusercoverphoto.follow.cancel(' + user_id + ', ' + varified+')"><i class="fa fa-user-o"></i>' + en4.core.language.translate("Cancel Follow Request") + '</a>');
				} else {
					scriptJquery('#friendship_user').html('');
					scriptJquery('#friendship_user').html('<a id="aaf_addfriend_' + user_id + '" href="javascript: void(0);" onClick="en4.siteusercoverphoto.follow.remove(' + user_id + ', ' + varified+')"><i class="fa fa-user-times"></i>' + en4.core.language.translate("Unfollow") + '</a>');
				}
			}
    })); 
  },
	cancel : function(user_id, varified) {
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'siteusercoverphoto/friends/cancel',
      data : {
        format : 'json',
        user_id : user_id,
        subject : en4.core.subject.guid       
      },success: function (response) {
				scriptJquery('#friendship_user').html('');
				scriptJquery('#friendship_user').html('<a id="aaf_addfriend_' + user_id + '" href="javascript: void(0);" onClick="en4.siteusercoverphoto.follow.add(' + user_id + ', ' + varified+')"><i class="fa fa-users"></i>' + en4.core.language.translate("Follow") + '</a>');
			}
    })); 
  },
	confirm : function(user_id, varified) {
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'siteusercoverphoto/friends/confirm',
      data : {
        format : 'json',
        user_id : user_id,
        subject : en4.core.subject.guid       
      },success: function (response) {
				scriptJquery('#friendship_user').html('');
				scriptJquery('#friendship_user').html('<a id="aaf_addfriend_' + user_id + '" href="javascript: void(0);" onClick="en4.siteusercoverphoto.follow.remove(' + user_id + ', ' + varified+')"><i class="fa fa-user-times"></i>' + en4.core.language.translate("Unfollow") + '</a>');
			}
    })); 
  },
	remove : function(user_id, varified) {
    en4.core.request.send(scriptJquery.ajax({
      url : en4.core.baseUrl + 'siteusercoverphoto/friends/remove',
      data : {
        format : 'json',
        user_id : user_id,
        subject : en4.core.subject.guid       
      },success: function (response) {
				scriptJquery('#friendship_user').html('');
				scriptJquery('#friendship_user').html('<a id="aaf_addfriend_' + user_id + '" href="javascript: void(0);" onClick="en4.siteusercoverphoto.follow.add(' + user_id + ', ' + varified+')"><i class="fa fa-users"></i>' + en4.core.language.translate("Follow") + '</a>');
			}
    })); 
  }
}
