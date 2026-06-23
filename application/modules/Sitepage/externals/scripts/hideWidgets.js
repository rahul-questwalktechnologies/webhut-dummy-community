function hideWidgets() {
  var globalContentElement = en4.seaocore.getDomElements('content');
  if(scriptJquery('#'+globalContentElement).find('.layout_activity_feed').length) {
		scriptJquery('#'+globalContentElement).find('.layout_activity_feed').css('display', 'none');
	}
	if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').length) {
		scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').css('display', 'none');
	}	
	if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').length) {
		scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').css('display', 'none');
	}		
	if(scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').length) {
		scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').css('display', 'none');
	}
	if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_overview_sitepage').length) {
		scriptJquery('#'+globalContentElement).find('.layout_sitepage_overview_sitepage').css('display', 'none');
	}
}
