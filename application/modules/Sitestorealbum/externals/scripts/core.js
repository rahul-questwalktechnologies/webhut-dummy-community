/* $Id: core.js 2013-09-02 00:00:00Z SocialEngineAddOns Copyright 2012-2013 BigStep Technologies Pvt. Ltd. $ */

en4.sitestorealbum = {
	composer: false,

	getComposer: function () {
		if (!this.composer) {
			this.composer = new en4.sitestorealbum.compose();
		}

		return this.composer;
	},
};

en4.sitestorealbum.compose = function (element, options) {
	this.__proto__ = en4.activity.compose.icompose;
	this.name = "sitestorephoto";
	this.active = false;
	this.options = {};
	this.frame = false;
	this.photo_id = false;
	this.initialize = function (element, options) {
		if (!element)
			element = scriptJquery("#activity-compose-sitestorephoto");
		this.parent(element, options);
	};

	this.activate = function () {
		this.parent();
		this.element.style.display = "";
		scriptJquery("#activity-compose-sitestorephoto-input").css(
			"display",
			""
		);
		scriptJquery("#activity-compose-sitestorephoto-loading").style.display =
			"none";
		scriptJquery("#activity-compose-sitestorephoto-preview").style.display =
			"none";
		scriptJquery("#activity-form").on(
			"beforesubmit",
			this.checkSubmit.bind(this)
		);
		this.active = true;

		// @todo this is a hack
		scriptJquery("#activity-post-submit").css("display", "none");
	};

	this.deactivate = function () {
		if (!this.active) return;
		this.active = false;
		this.photo_id = false;
		if (this.frame) this.frame.remove();
		this.frame = false;
		scriptJquery("#activity-compose-sitestorephoto-preview").empty();
		scriptJquery("#activity-compose-sitestorephoto-input").css(
			"display",
			""
		);
		this.element.style.display = "none";
		scriptJquery("#activity-form").off(
			"submit",
			this.checkSubmit.bind(this)
		);

		// @todo this is a hack
		scriptJquery("#activity-post-submit").css("display", "block");
		scriptJquery(
			"#activity-compose-sitestorephoto-activate"
		).style.display = "";
		scriptJquery("#activity-compose-link-activate").css("display", "");
	};

	this.process = function () {
		if (this.photo_id) return;

		if (!this.frame) {
			this.frame = new IFrame({
				src: "about:blank",
				name: "albumSitestoreComposeFrame",
				styles: {
					display: "none",
				},
			});
			this.frame.injectSeaoCustom(this.element);
		}

		scriptJquery("#activity-compose-sitestorephoto-input").css(
			"display",
			"none"
		);
		scriptJquery("#activity-compose-sitestorephoto-loading").css(
			"display",
			""
		);
		scriptJquery("#activity-compose-sitestorephoto-form")[0].target =
			"albumSitestoreComposeFrame";
		scriptJquery("#activity-compose-sitestorephoto-form").submit();
	};

	this.processResponse = function (responseObject) {
		if (this.photo_id) return;

		scriptJquery
			.crtEle("img", {
				src: responseObject.src,
				styles: {
					//'max-width' : '100px'
				},
			})
			.injectSeaoCustom(scriptJquery("#activity-compose-sitestorephoto-preview"));
		scriptJquery("#activity-compose-sitestorephoto-loading").style.display =
			"none";
		scriptJquery("#activity-compose-sitestorephoto-preview").css(
			"display",
			""
		);
		this.photo_id = responseObject.photo_id;

		// @todo this is a hack
		scriptJquery("#activity-post-submit").css("display", "block");
		scriptJquery(
			"#activity-compose-sitestorephoto-activate"
		).style.display = "none";
		scriptJquery("#activity-compose-link-activate").css("display", "none");
	};

	this.checkSubmit = function (event) {
		if (this.active && this.photo_id) {
			//event.stopPropagation();
			scriptJquery("#activity-form").attachment_type.value =
				"sitestore_photo";
			scriptJquery("#activity-form").attachment_id.value = this.photo_id;
		}
	};
	this.initialize();
};
