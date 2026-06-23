var hideWidgetsForModule = function(widgetname) {
  var globalContentElement = en4.seaocore.getDomElements('content');
  if(widgetname == 'sitepageactivityfeed') {
    if(scriptJquery('#'+globalContentElement).find('.layout_activity_feed').length) {
      scriptJquery('#'+globalContentElement).find('.layout_activity_feed').css('display', 'block');
    }
  }
  else {
    if(scriptJquery('#'+globalContentElement).find('.layout_activity_feed').length) {
      scriptJquery('#'+globalContentElement).find('.layout_activity_feed').css('display', 'none');
    }
  }
  if(widgetname == 'sitepageseaocoreactivityfeed') {
		if(scriptJquery('#'+globalContentElement).find('.layout_seaocore_feed').length) {
			scriptJquery('#'+globalContentElement).find('.layout_seaocore_feed').css('display', 'block');
    }
  } else {
		if(scriptJquery('#'+globalContentElement).find('.layout_seaocore_feed').length) {
			scriptJquery('#'+globalContentElement).find('.layout_seaocore_feed').css('display', 'none');
    }
  }
  if(widgetname == 'sitepageadvancedactivityactivityfeed') {
    if(scriptJquery('#'+globalContentElement).find('.layout_advancedactivity_home_feeds').length) {
      scriptJquery('#'+globalContentElement).find('.layout_advancedactivity_home_feeds').css('display', 'block');
    }
  } else {
    if(scriptJquery('#'+globalContentElement).find('.layout_advancedactivity_home_feeds').length) {
      scriptJquery('#'+globalContentElement).find('.layout_advancedactivity_home_feeds').css('display', 'none');
    }
  }
  if(widgetname == 'sitepageinfo') {
    if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').length) {
      scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').css('display', 'block');
    }
  }
  else {
    if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').length) {
      scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').css('display', 'none');
    }
  }
  if(widgetname == 'sitepageoverview') {
    if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_overview_sitepage').length) {
      scriptJquery('#'+globalContentElement).find('.layout_sitepage_overview_sitepage').css('display', 'block');
    }
  }
  else {
    if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_overview_sitepage').length) {
      scriptJquery('#'+globalContentElement).find('.layout_sitepage_overview_sitepage').css('display', 'none');
    }
  }
  if(widgetname == 'sitepagelocation') {
    if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').length) {
      scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').css('display', 'block');
    }
  }
  else {
    if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').length) {
      scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').css('display', 'none');
    }
  }
  if(widgetname == 'sitepagelink') {
    if(scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').length) {
      scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').css('display', 'block');
    }
  }
  else {
    if(scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').length) {
      scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').css('display', 'none');
    }
  }

}
