
/* $Id: core.js 2010-08-17 9:40:21Z SocialEngineAddOns Copyright 2009-2010 BigStep Technologies Pvt. Ltd. $ */
en4.siteeventinvite = {}
en4.siteeventinvite.friends = {
		
	request: '',
	//GETTING THE SEARCHED FRIENDS.
  show_searched_friends: function(request, event) {
  if (typeof event != 'undefined' && event.keyCode == 13) {
    return false;
  }
  
  // if (en4.siteeventinvite.friends.request != '')//abort previous request.
		 // this.request.cancel();
  if (request == 0) {
    show_selected = 0;
    scriptJquery('#show_all').attr('class','selected');
    scriptJquery('#selected_friends').attr('class','');
  }
  else {
    scriptJquery('#show_all').attr('class','');
    scriptJquery('#selected_friends').attr('class','selected');
  }
  var current_search = scriptJquery('#'+action_module+'_members_search_inputd').val().trim();
  if (show_selected == 1) {
    current_search = '';
    memberSearch = '';
    scriptJquery('#'+action_module+'_members_search_inputd').val(en4.core.language.translate('Search Members'));
  }
  var element = scriptJquery('#main_box').find('.seaocore_popup_content_inner');
  if (element.length)
    element.empty();
    scriptJquery.crtEle('div', {      
      'class' : 'siteevent_profile_loading_image'      
    }).injectSeaoCustom(element);
  this.request = scriptJquery.ajax({
    'dataType' : 'html',
    'url' : url,
    'method': 'GET',
    'data' : {
      'format' : 'html',
      'task': 'ajax',
      'searchs' : current_search,
      'selected_checkbox':eventinvite_string,
      'show_selected':show_selected,
      'action_id':action_session_id,      
      'selected_friend_flag':request,
      'getArray':paginationArray
    },
    'success' : function(responseHTML)
    {
      scriptJquery('#main_box').html( responseHTML );
      this.update_html();
      if( scriptJquery('#newcheckbox').length ) {
        if( paginationArray[memberPage] && (paginationArray[memberPage] == 1) && (dontHaveResult == 1) ) {
          popupFlag = 1; 
          scriptJquery('#newcheckbox').addClass('selected');
        }else {
          popupFlag = 0;
          scriptJquery('#newcheckbox').removeClass('selected');
        }
        scriptJquery('#newcheckbox').prop('onclick', 'en4.siteeventinvite.friends.selectAllFriend("' + displayUserStr + '")');
      }
    }.bind(this)
  });
	
  return false;
},
	
	// When click on "Select All" then we are calling this function which selected all the friend which are showing on page.
  selectAllFriend: function( friendStr ) {
  if( popupFlag == 0 ){
    popupFlag = 1;
  }else{
    popupFlag = 0;
  }
  var subcatss = friendStr . split("::");
  for (var i=0; i < subcatss.length; ++i){
    var friend_id = subcatss[i].split("_");
    var check_name_new = 'check_' +  friend_id;
    this.newmoduleSelect(check_name_new, friend_id);
  }

  paginationArray[memberPage] = popupFlag;
},

newmoduleSelect: function(check_name, friend_id)
{
  if(scriptJquery('#'+check_name).length) {
		// popupFlag: Variable if it value is 0 then "Removed the Selection" and if 1 "Friend Selected".
    if( popupFlag ) {// Check All
      if( !SelectedPopupContent[friend_id] ) {
        this.moduleSelect(friend_id);
      }
      scriptJquery('#newcheckbox').addClass('selected');
    }else {// Uncheck All
      if( SelectedPopupContent[friend_id] ) {
        this.moduleSelect(friend_id);
      }
      scriptJquery('#newcheckbox').removeClass('selected');
    }
  }
},
show_all: function() {
  memberSearch = '';
  scriptJquery('#newcheckbox').attr('style','display:block');
  scriptJquery('#'+action_module + '_members_search_inputd').val(en4.core.language.translate('Search Members'));
  if (show_selected == 1) {
    show_selected = 0;
    this.paginateMembers (1);
  }
  else {
    this.paginateMembers (memberPage);
  }
  scriptJquery('#newcheckbox').attr('style','display:block');
},

// When click on "Selected" then we are calling this function. It will return all selcted friend list.
 selected_friends: function() {
  scriptJquery('#newcheckbox').attr('style','display:none');
  if (friends_count > 0) {
    //tem_friend_count = friends_count;
    memberSearch = '';
    show_selected = 1;
    this.show_searched_friends(1);
    scriptJquery('#newcheckbox').attr('style','display:none');
  }
  else if (show_selected == 1) {
   this.show_all ();
  }
},


//SUBMIT THE FORM IF USER HAS SELECTED ATLEAST ONE FRIEND. 
doCheckAll: function()
{
  var eventinvite_string_1 = eventinvite_string.split(',');
  if(friends_count == 0)
  {
    scriptJquery('#check_error').html( '<ul class="form-errors"><li><ul class="errors"><li>' + en4.core.language.translate('Please select at-least one entry above to send invitation to.') + '</li></ul></li></ul>' );
  }
  else
  {
    scriptJquery('#hidden_checkbox').html( "" );
    var hidden_checkbox = '';
		if (parseInt(friends_count) > parseInt(1)) {
			for ($i = 0;$i < eventinvite_string_1.length; $i++ ) {
				// var checked_id_temp = eventinvite_string_1[$i].split('-');
				var checked_id_temp = eventinvite_string_1[$i];
				if( checked_id_temp ) {
					delete SelectedPopupContent[1];
					hidden_checkbox = hidden_checkbox + '<input type="hidden" name="check_' + checked_id_temp + '"  value="' + checked_id_temp + '"/>';
				}
			}
		}
		else {
		  var checked_id_temp = eventinvite_string;
			if( checked_id_temp ) {
				delete SelectedPopupContent[1];
				hidden_checkbox = hidden_checkbox + '<input type="hidden" name="check_' + checked_id_temp + '"  value="' + checked_id_temp + '"/>';
			}	
		}

    scriptJquery('#hidden_checkbox').html( hidden_checkbox );
    document.eventinvite.submit();
  }
},
//PAGINATING FRIENDS PAGE.
paginateMembers: function(page) {
  if (show_selected == 1) {
    scriptJquery('#show_all').prop('class','');
    scriptJquery('#selected_friends').prop('class','selected');
  }
  else {
    scriptJquery('#show_all').prop('class','selected');
    scriptJquery('#selected_friends').prop('class','');
  }
  var element = scriptJquery('#main_box').find('.seaocore_popup_content_inner');
  if (element.length)
  element.empty();
      scriptJquery.crtEle('div', {      
        'class' : 'siteevent_profile_loading_image'      
      }).injectSeaoCustom(element);
  var request = scriptJquery.ajax({
    'dataType' : 'html',
    'url' : siteeventinvite_url,
    'method': 'GET',
    'data' : {
      'format' : 'html',
      'task': 'ajax',
      'searchs' : memberSearch,
      'selected_checkbox':eventinvite_string,
      'page':page,
      'action_id':action_session_id,
			'occurrence_id':occurrence_id,
			'siteevent_id':siteevent_id,
      'show_selected':show_selected,      
      'getArray':paginationArray
    },
    'success' : function(responseHTML)
    {
      scriptJquery('#main_box').html( responseHTML );
      this.update_html();
      if( scriptJquery('#newcheckbox').length ) {
        if( paginationArray[memberPage] && (paginationArray[memberPage] == 1) && (dontHaveResult == 1) ) {
          popupFlag = 1;
          scriptJquery('#newcheckbox').addClass('selected');
        }else {
          popupFlag = 0;
          scriptJquery('#newcheckbox').removeClass('selected');
        }
        scriptJquery('#newcheckbox').prop('onclick', 'en4.siteeventinvite.friends.selectAllFriend("' + displayUserStr + '")');
      }
    }.bind(this)
  });
  return false;
},

// Function call when click on "Friend Div"
moduleSelect: function( friend_id )
{
  // If "friend_id" are not in array, it means that "friend-div" should be selected other vise should not be selected.
  if( SelectedPopupContent[friend_id] ) { // Should not be selected
    friends_count--;
    delete SelectedPopupContent[friend_id];
		if (friends_count >=1)
			eventinvite_string = eventinvite_string.replace(',' +  friend_id, "");
		else
			eventinvite_string = '';
		// Class: Which are showing friend is selected or not in the popups.
    scriptJquery('#check_' + friend_id ).prop('class', "eventinvite_pop_friend");
    // "Select All - Checkbox" should be disabled when ever all selected checkbox is unchecked.
    if( friends_count == 0 ) {
      popupFlag = 0;
      scriptJquery('#newcheckbox').removeClass('selected');
    }
  }else { // Should be selected
    SelectedPopupContent[friend_id] = 1;
    friends_count++;
		if (eventinvite_string != '')
			eventinvite_string  += ',' + friend_id;
		else
			eventinvite_string = friend_id;
		// Class: Which are showing friend is selected or not in the popups.
    scriptJquery('#check_' + friend_id ).prop('class', "eventinvite_pop_friend selected");
  }
  if( friends_count < 0 ){
    friends_count = 0;
  }
  
	if(select_text_flag) {
		scriptJquery('#selected_friends').html( select_text_flag +  ' (' + friends_count + ')' );
	}else {
		scriptJquery('#selected_friends').html( en4.core.language.translate('Selected') +  ' (' + friends_count + ')' );
	}
},
	
//UPDATING THE CURRENT FRIEND PAGE.
update_html: function() {
	var tempCount = '';
	// suggestion_string_temp: This variable contained the complete string of selected friend-ids.
	// tempSelectedFriend: Contain selected friend-ids, which are going to display on page.
  if (eventinvite_string_temp != '') {
    var eventinvite_string_2 = tempSelectedFriend.split(',');
    if (eventinvite_string_2.length > 0) {
      for (i = 0; i< eventinvite_string_2.length; i++) {
        var checkbox_info = eventinvite_string_2[i];
					if( checkbox_info ) {
						if( scriptJquery('#check_' + checkbox_info).length ){
							scriptJquery('#check_' + checkbox_info).prop('class', "eventinvite_pop_friend selected");
							friends_count--;
							this.moduleSelect(checkbox_info);
						}else {


							tempCount = eventinvite_string_temp.search(checkbox_info);
							if( tempCount < 0 ) {
								eventinvite_string_temp  += ',' + checkbox_info;
							}


						}
					}
      }
			eventinvite_string = eventinvite_string_temp;
    }
    return false;
  }
}	
}

// close the popup.
var cancelPopup = function ()
{
  parent.Smoothbox.close();
};

var url = '';
scriptJquery(document).ready(function () {
  if (typeof action_module != 'undefined') {
    siteeventinvite_url = en4.core.baseUrl + 'siteeventinvite/index/invite-friends';
    // scriptJquery('#'+action_module+'_members_search_inputd').addEvent('blur', function () {
      if (memberSearch != '') {
        scriptJquery('#'+action_module+'_members_search_inputd').val(memberSearch);
      }
      else {
        scriptJquery('#'+action_module+'_members_search_inputd').val(en4.core.language.translate('Search Members'));
      }
    // });

    // scriptJquery('#'+action_module+'_members_search_inputd').addEvent('focus', function () {
      if (memberSearch != '') {
        scriptJquery('#'+action_module+'_members_search_inputd').val(memberSearch);
      }
      else {
        scriptJquery('#'+action_module+'_members_search_inputd').val('');
        scriptJquery('#newcheckbox').attr('style','display:block');
      }
      if (show_selected == 1 && friends_count > 0) {
        show_selected = 0;
        en4.siteeventinvite.friends.paginateMembers (1);
      }

    // });
  }
});

function trim(str, chars) { 
  return ltrim(rtrim(str, chars), chars);
}
 
function ltrim(str, chars) {
  chars = chars || "\\s";
  return str.replace(new RegExp("^[" + chars + "]+", "g"), "");
}
 
function rtrim(str, chars) {
  chars = chars || "\\s";
  return str.replace(new RegExp("[" + chars + "]+$", "g"), "");
}