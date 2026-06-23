/* $Id: hideTabs.js 2013-09-02 00:00:00Z SocialEngineAddOns Copyright 2012-2013 BigStep Technologies Pvt. Ltd. $ */

var hideWidgetsForModule = function (widgetname) {
	var globalContentElement = en4.seaocore.getDomElements("content");
	if (widgetname == "sitestoreactivityfeed") {
		if (scriptJquery('#' + globalContentElement).find(".layout_activity_feed")) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_activity_feed")
				.css("display", "block");
		}
	} else {
		if (scriptJquery('#' + globalContentElement).find(".layout_activity_feed")) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_activity_feed")
				.css("display", "none");
		}
	}
	if (widgetname == "sitestoreseaocoreactivityfeed") {
		if (scriptJquery('#' + globalContentElement).find(".layout_seaocore_feed")) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_seaocore_feed")
				.css("display", "block");
		}
	} else {
		if (scriptJquery('#' + globalContentElement).find(".layout_seaocore_feed")) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_seaocore_feed")
				.css("display", "none");
		}
	}
	if (widgetname == "sitestoreadvancedactivityactivityfeed") {
		if (
			scriptJquery('#' + globalContentElement).find(
				".layout_advancedactivity_home_feeds"
			)
		) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_advancedactivity_home_feeds")
				.css("display", "block");
		}
	} else {
		if (
			scriptJquery('#' + globalContentElement).find(
				".layout_advancedactivity_home_feeds"
			)
		) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_advancedactivity_home_feeds")
				.css("display", "none");
		}
	}
	if (widgetname == "sitestoreinfo") {
		if (
			scriptJquery('#' + globalContentElement).find(
				".layout_sitestore_info_sitestore"
			)
		) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_sitestore_info_sitestore")
				.css("display", "block");
		}
	} else {
		if (
			scriptJquery('#' + globalContentElement).find(
				".layout_sitestore_info_sitestore"
			)
		) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_sitestore_info_sitestore")
				.css("display", "none");
		}
	}
	if (widgetname == "sitestoreoverview") {
		if (
			scriptJquery('#' + globalContentElement).find(
				".layout_sitestore_overview_sitestore"
			)
		) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_sitestore_overview_sitestore")
				.css("display", "block");
		}
	} else {
		if (
			scriptJquery('#' + globalContentElement).find(
				".layout_sitestore_overview_sitestore"
			)
		) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_sitestore_overview_sitestore")
				.css("display", "none");
		}
	}
	if (widgetname == "sitestorelocation") {
		if (
			scriptJquery('#' + globalContentElement).find(
				".layout_sitestore_location_sitestore"
			)
		) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_sitestore_location_sitestore")
				.css("display", "block");
		}
	} else {
		if (
			scriptJquery('#' + globalContentElement).find(
				".layout_sitestore_location_sitestore"
			)
		) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_sitestore_location_sitestore")
				.css("display", "none");
		}
	}
	if (widgetname == "sitestorelink") {
		if (
			scriptJquery('#' + globalContentElement).find(
				".layout_core_profile_links"
			)
		) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_core_profile_links")
				.css("display", "block");
		}
	} else {
		if (
			scriptJquery('#' + globalContentElement).find(
				".layout_core_profile_links"
			)
		) {
			scriptJquery('#' + globalContentElement)
				.find(".layout_core_profile_links")
				.css("display", "none");
		}
	}
};
