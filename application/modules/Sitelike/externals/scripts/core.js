/* $Id: core.js 2010-11-04 9:40:21Z SocialEngineAddOns Copyright 2009-2010 BigStep Technologies Pvt. Ltd. $ */

var content_type_undefined;
var content_typo = '';

en4.sitelike = {
  getToolTip: function(poster_id,poster_type,resource_id,resource_type){ 
    var request = scriptJquery.ajax({
      'url' :  en4.core.baseUrl + 'sitelike/index/get-tool-tip',
      'data' : {
        'format' : 'html',
        'task' : 'ajax',
        'poster_id' : poster_id,
        'poster_type' : poster_type,
        'resource_id' : resource_id,
        'resource_type' : resource_type,
        'type':"tooltip"
    
      },
      success : function(responseHTML) {
        var id="tooltip_"+poster_id+"_"+resource_type+"_"+resource_id;
        scriptJquery('#' + id).css("display", "block");
        scriptJquery('#' + id).html(responseHTML);
      }
    });
  }
};
en4.sitelike.do_like = {

  // FUNCTION FOR CREATING A FEEDBACK 
  createLike : function( resource_id, resource_type, content_type, cbSuccess )
  {
    if (content_type == 'browsemixinfo') {
      var like_id = scriptJquery('#' + resource_type + '_browselike_'+ resource_id).val()
      content_type = resource_type
    }
    else if (content_type == 'mixinfo') {
      var like_id = scriptJquery('#' + resource_type + '_mixinfolike_'+ resource_id).val()
      content_type = resource_type
    }
    else if (content_type == 'welcomemixinfo') {
      var like_id = scriptJquery('#' + resource_type + '_welcomemixinfolike_'+ resource_id).val()
      content_type = resource_type
    }
    else {
      if(scriptJquery('#' + content_type + '_like_'+ resource_id).length)
        var like_id = scriptJquery('#' + content_type + '_like_'+ resource_id).val()
    }
   
    var request = scriptJquery.ajax({
      url : en4.core.baseUrl + 'sitelike/index/globallikes',
      data : {
        format : 'json',
        'resource_id' : resource_id,
        'resource_type' : resource_type,
        'like_id' : like_id
      },
      success: cbSuccess
    });
  }
		
},


window.addEventListener('DOMContentLoaded',function() {
  //opacity / display fix
  scriptJquery('.jq-checkpointSubhead').css({
    opacity: 0,
    display: 'none'
  });
  //put the effect in place
  scriptJquery('.jq-checkpoints li').each(function(i, el) {
    el = scriptJquery(el);
    el.on({
      'mouseenter': function() {
        el.find('div').css('display', 'block');
        el.find('div').fadeIn();
      },
      'mouseleave': function() {
        el.find('div').css('display', 'none');
        el.find('div').fadeOut();
      }
    });
  });
});

var update_tooltip = function () {
  //opacity / display fix
  scriptJquery('.jq-checkpointSubhead').css({
    opacity: 0,
    display: 'none'
  });
  //put the effect in place
  scriptJquery('.jq-checkpoints li').each(function(i, el) {
    el = scriptJquery(el);
    el.on({
      'mouseenter': function() {
        el.find('div').css('display', 'block');
        el.find('div').fadeIn();
      },
      'mouseleave': function() {
        el.find('div').css('display', 'none');
        el.find('div').fadeOut();
      }
    });
  });
}

var user_likes_profile = function(resource_id, resource_type) {
  var content_type = resource_type;
  // RESPONCE FROM AJAX
  const cbSuccess = function(responseJSON) {
    if(responseJSON.like_id )
    {
      scriptJquery('#' + resource_type +'_like_'+ resource_id).val(responseJSON.like_id);
      scriptJquery('#' + resource_type +'_most_likes_'+ resource_id).css('display', 'none');
      scriptJquery('#' + resource_type +'_unlikes_'+ resource_id).css('display', 'block');
    //scriptJquery('#blog_num_of_like_'+ resource_id).innerHTML = responseJSON.num_of_like;
    }
    else
    {
      scriptJquery('#' + resource_type +'_like_'+ resource_id).val(0);
      scriptJquery('#' + resource_type +'_most_likes_'+ resource_id).css('display', 'block');
      scriptJquery('#' + resource_type +'_unlikes_'+ resource_id).css('display', 'none');
    // scriptJquery('#blog_num_of_like_'+ resource_id).innerHTML = responseJSON.num_of_like;
    }
  };  
  // SENDING REQUEST TO AJAX
  var request = en4.sitelike.do_like.createLike(resource_id, resource_type, content_type, cbSuccess);

  
}
var show_app_likes = function (app_name, thisobj) {
 
  if(scriptJquery('#dynamic_app_info').length) {
		
		scriptJquery('#dynamic_app_info').html('<center><img src="application/modules/Sitelike/externals/images/loading.gif" /></center>');
  }

  if (scriptJquery('#' + active_tab + '_' + active_tab).length) {
    scriptJquery('#' + active_tab + '_' + active_tab).attr('class', '');
  }

  scriptJquery('#' + app_name + '_' + app_name).attr('class', 'selected');
  active_tab = app_name;
  scriptJquery.ajax({
    'url' : url,
    'data' : {
      'format' : 'html',
      'resource_type' : app_name,
      'isajax' : 1
    },
    success : function(responseHTML) {
      scriptJquery('#dynamic_app_info').html(responseHTML);
			en4.core.runonce.trigger();
      
    }
  });

}

var show_browse_mixinfo = function  (tab_show) { 
  var active_tab_old = active_tab;
  if(scriptJquery('#browse_mixinfo_global_content').length)
  {
		scriptJquery('#browse_mixinfo_global_content').html('<center><img src="application/modules/Sitelike/externals/images/loading.gif" /></center>');
  }

  scriptJquery.ajax({
    'url' : url_browsemixinfo,
    'data' : {
      'format' : 'html',
      'task' : 'ajax',
      'tab_show' : tab_show,
      'isajax' : 1
    },
    success : function(responseHTML) {
      scriptJquery('#dynamic_app_like_anchor').parent().html(responseHTML);
			en4.core.runonce.trigger();
      
    }
  });

}

var paginatebrowseapplikes = function(page) {
   
  if(scriptJquery('#browse_mixinfo_global_content').length)
  {
		scriptJquery('#browse_mixinfo_global_content').html('<center><img src="application/modules/Sitelike/externals/images/loading.gif" /></center>');
  }


  scriptJquery.ajax({
    'url' : url_browsemixinfo,
    'data' : {
      'format' : 'html',
      'tab_show' : active_tab,
      'isajax' : 1,
      'page' : page
    },
    success : function(responseHTML) {
      scriptJquery('#dynamic_app_like_anchor').parent().html(responseHTML);
                
      
    }
  });

}

var paginateapplikes = function(page) {
   
  if(scriptJquery('#dynamic_app_info').length) {
		
		scriptJquery('#dynamic_app_info').html('<center><img src="application/modules/Sitelike/externals/images/loading.gif" /></center>');
  }

  scriptJquery.ajax({
    'url' : url,
    'data' : {
      'format' : 'html',
      'resource_type' : appname,
      'isajax' : 1,
      'page' : page
    },
    success : function(responseHTML) {
      scriptJquery('#dynamic_app_info').html(responseHTML);
                
      
    }
  });

}

var app_likes = function(resource_id, resource_type, content_type) {
  // RESPONCE FROM AJAX
  const cbSuccess =   function(responseJSON) {
    if(responseJSON.like_id )
    {
      scriptJquery('#' + content_type + '_like_'+ resource_id).val(responseJSON.like_id);
      scriptJquery('#' + content_type + '_most_likes_'+ resource_id).css('display', 'none');
      scriptJquery('#' + content_type + '_unlikes_'+ resource_id).css('display', 'block');
      if(content_type == 'my-friend_' + resource_type) {
        scriptJquery('#' + content_type + '_num_of_like_'+ resource_id).html('<a id="likes_viewall_link_' + resource_id + '"  onclick="showusers(this);return false;" class="likes_viewall_link" href="' + scriptJquery('#likes_viewall_link_' + resource_id).href + '">' + responseJSON.num_of_like  + '</a>');
      }
      else {
        scriptJquery('#' + content_type + '_num_of_like_'+ resource_id).html(responseJSON.num_of_like);
      }
    } else {
      scriptJquery('#' + content_type + '_like_'+ resource_id).val(0);
      scriptJquery('#' + content_type + '_most_likes_'+ resource_id).css('display', 'block');
      scriptJquery('#' + content_type + '_unlikes_'+ resource_id).css('display', 'none');
      if(content_type == 'my-friend_' + resource_type) {
        scriptJquery('#' + content_type + '_num_of_like_'+ resource_id).html('<a id="likes_viewall_link_' + resource_id + '"  onclick="showusers(this);return false;" class="likes_viewall_link" href="' + scriptJquery('#likes_viewall_link_' + resource_id).href + '">' + responseJSON.num_of_like  + '</a>');
      }
      else
      {
        scriptJquery('#' + content_type + '_num_of_like_'+ resource_id).html(responseJSON.num_of_like);
      }
    }
  };
  // SENDING REQUEST TO AJAX
  var request = en4.sitelike.do_like.createLike(resource_id, resource_type, content_type, cbSuccess);
}

var forums_likes = function(resource_id, resource_type, content_type) {
    // RESPONCE FROM AJAX
  const cbSuccess = function(responseJSON) {
    if(responseJSON.like_id ) {
      var option_string = ", 'forum_topic' , 'forum_topic'";
      var div_content = '<a id="display_num_of_like1" href="javascript:void(0);" onclick="forums_likes(' + resource_id +  option_string + ')"><i class="like_thumbdown_icon"></i><span>Unlike</span></i></a><input type="hidden" id="forum_topic_like_'+ resource_id + '"  value = "'+ responseJSON.like_id +'" />';
      scriptJquery('#like_button').html(div_content);
    } else {
      var option_string = ", 'forum_topic' , 'forum_topic'";
      var div_content = '<a id="display_num_of_like1" href="javascript:void(0);"  onclick="forums_likes(' + resource_id +  option_string + ')"><i class="like_thumbup_icon"></i><span>Like</span></i></a><input type="hidden" id="forum_topic_like_'+ resource_id + '"  value = "0" />';
      scriptJquery('#like_button').html(div_content);
   
    }
  };
  // SENDING REQUEST TO AJAX
  var request = en4.sitelike.do_like.createLike(resource_id, resource_type, content_type, cbSuccess);     

}

var show_duration_likes = function (module_tab_id, module_active_tab, content_html_id, module_name) {

  if (module_active_tab == 1) {
    scriptJquery('#' + module_tab_id + '2').attr('class', '');
    scriptJquery('#' + module_tab_id + '3').attr('class', '');
    scriptJquery('#' + module_tab_id + '1').attr('class', 'active');
  } else if (module_active_tab == 2) {
    scriptJquery('#' + module_tab_id + '1').attr('class', '');
    scriptJquery('#' + module_tab_id + '3').attr('class', '');
    scriptJquery('#' + module_tab_id + '2').attr('class', 'active');
  } else if(module_active_tab == 3) {
    scriptJquery('#' + module_tab_id + '1').attr('class', '');
    scriptJquery('#' + module_tab_id + '2').attr('class', '');
    scriptJquery('#' + module_tab_id + '3').attr('class', 'active');
  }
  if(scriptJquery('#' + content_html_id).length) {
		scriptJquery('#' + content_html_id).html('<center><img src="application/modules/Sitelike/externals/images/loading.gif" /></center>');
  }

  scriptJquery.ajax({
    'url' : url,
    'data' : {
      'format' : 'html',
      'task' : 'ajax',
      'tab_show' : module_active_tab,
      'modules' : module_name
    },
    success : function(responseHTML) {
      scriptJquery('#' + content_html_id).html(responseHTML);
      update_tooltip ();
    }
  });

}

var sitelikeAttachClickEvent = function(el,duration){
  
  if(en4.sitevideoview){
    var openlightbox = 0;
    var img= el.find('img:last-child');
    en4.sitevideoview.attach_event_classes.each(function(className){
      if(img.hasClass(className) && img.hasClass(className)=='true'){
        openlightbox = 1;
      }
    });
    
    if(openlightbox == 1){
      en4.sitevideoview.open(el,duration);
    } else {
      window.location.href = el.attr('href');
    }
  }else{
    window.location.href = el.attr('href');
  }
  
}

en4.sitelike.ajaxTab = {
	click_elment_id: '',
	attachEvent: function(widget_id, params) {
		params.requestParams.content_id = widget_id;
		var element;
		
		scriptJquery('.tab_' + widget_id).each(function(i, el) {
      el = scriptJquery(el);
			if (el.prop('tagName').toLowerCase() == 'li') {
				element = el;
				return;
			}
		});
		var onloadAdd = true;
		if (element) {
			if (element.data('addClickEvent'))
				return;
			element.on('click', function() {
				if (en4.sitelike.ajaxTab.click_elment_id == widget_id)
					return;
				en4.sitelike.ajaxTab.click_elment_id = widget_id;
				en4.sitelike.ajaxTab.sendReq(params);
			});
			element.data('addClickEvent', true);
			var attachOnLoadEvent = false;
			if (tab_content_id_sitelike == widget_id) {
				attachOnLoadEvent = true;
			} else {
				scriptJquery('.tabs_parent').each(function(i, element) {
          element = scriptJquery(element);
					var addActiveTab = true;
					element.find('ul > li').each(function(i, el) {
            el = scriptJquery(el);
						if (el.hasClass('active')) {
							addActiveTab = false;
							return;
						}
					});
						element.find('#main_tabs').find('li:first-child').each(function(i, el) { 
              el = scriptJquery(el);
							if(el.closest('div').length && el.closest('div').hasClass('tab_pulldown_contents')) 
								return;
							el.attr('class').split(' ').each(function(className) {
								className = className.trim();
								if (className.match(/^tab_[0-9]+$/) && className == "tab_" + widget_id) {
									attachOnLoadEvent = true;
									if (addActiveTab) {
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
			en4.sitelike.ajaxTab.click_elment_id = widget_id;
			en4.sitelike.ajaxTab.sendReq(params);
		});
		
		
	},
	sendReq: function(params) {
		params.responseContainer.each(function(index, element) {
      element = scriptJquery(element); 
			if((typeof params.loading) == 'undefined' || params.loading==true){
				element.empty();
				scriptJquery.crtEle('div', {
					'class': 'sitelike_profile_loading_image'
				}).injectSeaoCustom(element);
			}
		});
		var url = en4.core.baseUrl + 'widget';
		
		if (params.requestUrl)
			url = params.requestUrl;
		
		var request = scriptJquery.ajax({
			url: url,
			data: scriptJquery.extend(params.requestParams, {
				format: 'html',
					subject: en4.core.subject.guid,
				is_ajax_load: true
			}),
			success: function(responseHTML) {
				params.responseContainer.each(function(i, container) {
          container = scriptJquery(container);
					container.empty();
					scriptJquery(responseHTML).injectSeaoCustom(container);
					en4.core.runonce.trigger();
					Smoothbox.bind(container);
				});
				
			}
		});

	}
};