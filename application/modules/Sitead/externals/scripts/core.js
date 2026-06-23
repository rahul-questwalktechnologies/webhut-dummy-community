en4.sitead = {
  sendReq: function(container, content_id, isAdboardPage, requestParams) {
    if (container.length && container[0]) {
      container[0].innerHTML = '<center><img src="application/modules/Seaocore/externals/images/core/loading.gif" alt=""></center>';
    }
    var url = en4.core.baseUrl + 'widget';
    var params = {
      format: 'html',
      is_ajax_load: 1,
      subject: en4.core.subject.guid,
      isAdboardPage: isAdboardPage
    };
    if (!content_id) {
      url = en4.core.baseUrl + 'widget/index/mod/communityad/name/ads';
    } else {
      params.content_id = content_id;
    }

    if (requestParams)
      params = Object.assign(requestParams, params);
    
    var request = scriptJquery.ajax({
      url: url,
      method: 'get',
      dataType: 'html',
      data: params,
      success: function(responseHTML) {
        if (!responseHTML.trim()) {
          container.remove();
          return;
        }
        container = scriptJquery(container);
        container.empty();
        scriptJquery(responseHTML).appendTo(container);
        en4.core.runonce.trigger();
        Smoothbox.bind(container);
      }
    });
    en4.core.request.send(request);
  
  }
};
var sitead_likeinfo = function(ad_id, resource_type, resource_id, owner_id, widgetType, core_like) {
      // SENDING REQUEST TO AJAX
      var request = createLike(ad_id, resource_type, resource_id, owner_id, widgetType, core_like);
      // RESPONCE FROM AJAX
      request.complete(function(responseJSON) {
        if (responseJSON.like_id)
        {
          document.getElementById(widgetType + '_likeid_info_' + ad_id).value = responseJSON.like_id;
          document.getElementById(resource_type + '_' + widgetType + '_most_likes_' + ad_id).style.display = 'none';
          document.getElementById(resource_type + '_' + widgetType + '_unlikes_' + ad_id).style.display = 'block';
        }
        else
        {
          document.getElementById(widgetType + '_likeid_info_' + ad_id).value = 0;
          document.getElementById(resource_type + '_' + widgetType + '_most_likes_' + ad_id).style.display = 'block';
          document.getElementById(resource_type + '_' + widgetType + '_unlikes_' + ad_id).style.display = 'none';
        }
      });
    } 
/* $Id: core.js 2011-02-16 9:40:21Z SocialEngineAddOns Copyright 2009-2011 BigStep Technologies Pvt. Ltd. $ */

	// Use: Ads Display.
// Function Call: When click on cross of any advertisment.
function adReport(div_id, widgetType) {
  document.getElementById(widgetType + '_ad_cancel_' + div_id).style.display = 'block';
}

// Use: Ads Display.
// Function Call: After click on cross of any ads then show option of 'undo' if click on the 'undo'.
function adReportUndo(div_id, widgetType) {
  document.getElementById(widgetType + '_ad_cancel_' + div_id).style.display = 'none';
  if (document.getElementById(widgetType + '_other_' + div_id).checked) {
    document.getElementById(widgetType + '_other_' + div_id).checked = false;
    document.getElementById(widgetType + '_other_text_' + div_id).style.display = 'none';
    document.getElementById(widgetType + '_other_text_' + div_id).value = 'Type your reason here...';
    document.getElementById(widgetType + '_other_button_' + div_id).style.display = 'none';
  }
}

// Use: Ads Display.
// Function Call: After click on cross of any ads then show radio button if click on 'other' type radio button.
function otherAdReportCannel(adRadioValue, div_id, widgetType) {
  // Condition: When click on 'other radio button'.
  if (adRadioValue == 4) {
    document.getElementById(widgetType + '_other_text_' + div_id).style.display = 'block';
    document.getElementById(widgetType + '_other_button_' + div_id).style.display = 'block';
  }
}

// Use: Ads Display
// Function Call: When save entry in data base.
function adReportSave(adCancelReasion, adsId, divId, widgetType) {
  var adDescription = 0;
  // Condition: Find out 'Description' if select other options from radio button.

  if (adCancelReasion == 'Other') {
    if (document.getElementById(widgetType + '_other_text_' + divId).value != 'Type your reason here...') {
      adDescription = document.getElementById(widgetType + '_other_text_' + divId).value;
    }
  }
  document.getElementById(widgetType + '_ad_cancel_' + divId).innerHTML = '<center><img src="application/modules/Seaocore/externals/images/core/loading.gif" alt=""></center>';
  en4.core.request.send(scriptJquery.ajax({
    url: en4.core.baseUrl + 'sitead/display/adsave',
    dataType: 'html',
    data: {
      format: 'html',
      adCancelReasion: adCancelReasion,
      adDescription: adDescription,
      adsId: adsId
    }
  }), {
    'element': document.getElementById(widgetType + '_ad_cancel_' + divId)
  })
}
	
	// Function: For 'Advertisment' liked or unliked.
	function createLike( ad_id, resource_type, resource_id, owner_id, widgetType, core_like )
	{
		var like_id = document.getElementById(widgetType + '_likeid_info_'+ ad_id).value;
		var request = scriptJquery.ajax({    
			url : en4.core.baseUrl + 'sitead/display/globallikes',
      dataType : 'json',
			data : {
				format : 'json',
				'ad_id' : ad_id,
				'resource_type' : resource_type,	
				'resource_id' : resource_id,
				'owner_id' : owner_id,
				'like_id' : like_id,
				'core_like' : core_like
			}
		});  
		en4.core.request.send(request);
		return request;
	}
