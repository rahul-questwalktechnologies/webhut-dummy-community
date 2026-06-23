/* $Id: hideWidgets.js 2013-09-02 00:00:00Z SocialEngineAddOns Copyright 2012-2013 BigStep Technologies Pvt. Ltd. $ */

function hideWidgets() {
	var globalContentElement = en4.seaocore.getDomElements("content");
	if (scriptJquery('#' + globalContentElement).find(".layout_activity_feed").length) {
		scriptJquery('#' + globalContentElement)
			.find(".layout_activity_feed")
			.css("display", "none");
	}
	if (
		scriptJquery('#' + globalContentElement).find(".layout_sitestore_info_sitestore").length
	) {
		scriptJquery('#' + globalContentElement)
			.find(".layout_sitestore_info_sitestore")
			.css("display", "none");
	}
	if (
		scriptJquery('#' + globalContentElement).find(
			".layout_sitestore_location_sitestore"
		)
	) {
		scriptJquery('#' + globalContentElement)
			.find(".layout_sitestore_location_sitestore")
			.css("display", "none");
	}
	if (scriptJquery('#' + globalContentElement).find(".layout_core_profile_links").length) {
		scriptJquery('#' + globalContentElement)
			.find(".layout_core_profile_links")
			.css("display", "none");
	}
	if (
		scriptJquery('#' + globalContentElement).find(
			".layout_sitestore_overview_sitestore"
		).length
	) {
		scriptJquery('#' + globalContentElement)
			.find(".layout_sitestore_overview_sitestore")
			.css("display", "none");
	}
}
