/* $Id: core.js 2010-11-04 9:40:21Z SocialEngineAddOns Copyright 2009-2010 BigStep Technologies Pvt. Ltd. $ */
var box_main_main;

window.addEventListener("DOMContentLoaded", function () {
	var element = scriptJquery("#gateway_id").parent();
	var box_main = scriptJquery
		.crtEle("div", {
			id: "code_form_main",
			class: "code_form sitecoupon_form_wrapper",
		})
		.prependTo(element);

	var destroyer = scriptJquery
		.crtEle("a", {
			id: "addTextBox",
			class: "code_link sitecoupon_form_link",
			href: "javascript:void(0);",
		})
		.click(function () {
			switchCouponBox("code_form_main_main");
		})
		.html(en4.core.language.translate("Coupon discount"))
		.appendTo(box_main);

	var getcodeLink = scriptJquery
		.crtEle("a", {
			id: "getcodeLink",
			class: "buttonlink item_icon_coupon fright",
			style: "margin-bottom:3px;",
			href: "javascript:void(0);",
		})
		.click(function () {
			preview("500", "500");
		})
		.html(en4.core.language.translate("Discount Coupons"))
		.appendTo(box_main);

	scriptJquery
		.crtEle("img", {
			id: "lar_png",
			src: "application/modules/Sitecoupon/externals/images/lar.png",
		})
		.css("display", "none")
		.prependTo(destroyer);

	scriptJquery
		.crtEle("img", {
			id: "lab_png",
			src: "application/modules/Sitecoupon/externals/images/lab.png",
		})
		.css("display", "inline-block")
		.prependTo(destroyer);

	box_main_main = scriptJquery
		.crtEle("div", {
			id: "code_form_main_main",
			class: "code_form sitecoupon_form",
		})
		.css("display", "block")
		.appendTo(box_main);

	var box = scriptJquery
		.crtEle("div", {
			id: "code_form",
			class: "code_form",
		})
		.appendTo(box_main_main);

	scriptJquery
		.crtEle("p", {
			id: "sitecoupontest-translation",
		})
		.html(
			en4.core.language.translate(
				"Have a coupon code? Enter it to avail discount."
			)
		)
		.appendTo(box);

	var textElement = scriptJquery
		.crtEle("input", {
			type: "text",
			label: en4.core.language.translate("Coupon discount"),
			name: "code",
			class: "codebox",
			id: "code_boxid",
			autocomplete: "off",
		})
		.appendTo(box);

	var textElement1 = scriptJquery
		.crtEle("input", {
			type: "hidden",
			name: "package_type",
			id: "sitecoupon_package_type",
		})
		.appendTo(box);

	var buttonElement = scriptJquery
		.crtEle("button", {
			id: "code_button_id",
			name: "submit",
		})
		.html(en4.core.language.translate("Apply Code"))
		.click(function () {
			codeCheck(textElement.val());
			return false;
		})
		.appendTo(box);

	var loadingimg = scriptJquery
		.crtEle("div", {
			id: "coupon_loding_image",
			class: "sitecoupon_loding_image",
		})
		.css("display", "none")
		.appendTo(box);

	scriptJquery
		.crtEle("img", {
			src: "application/modules/Seaocore/externals/images/core/loading.gif",
		})
		.appendTo(loadingimg);

	function switchCouponBox(id) {
		if (scriptJquery("#" + id).css("display") == "block") {
			scriptJquery("#" + id).css("display", "none");
			scriptJquery("#lar_png").css("display", "inline-block");
			scriptJquery("#lab_png").css("display", "none");
			if (scriptJquery("#meassge_show")) {
				scriptJquery("#meassge_show").css("display", "none");
				scriptJquery("#code_boxid").val("");
			}
		} else {
			scriptJquery("#lab_png").css("display", "inline-block");
			scriptJquery("#lar_png").css("display", "none");
			scriptJquery("#" + id).css("display", "block");
		}
	}
});

function codeCheck(code) {
	if (scriptJquery("#meassge_show")) {
		scriptJquery("#meassge_show").remove();
	}
	scriptJquery("#coupon_loding_image").css("display", "");
	var referenceNode = scriptJquery("#addTextBox");
	var parent = referenceNode.parent();
	if (code == "") {
		scriptJquery("#coupon_loding_image").css("display", "none");
		return false;
	} else {
		scriptJquery.ajax({
			url: en4.core.baseUrl + "sitecoupon/index/index",
			dataType: 'json',
			data: {
				format: "json",
				code: code,
				package_type: scriptJquery("#sitecoupon_package_type").val(),
			},
			success: function (responseJSON) {
				var newdiv = scriptJquery
					.crtEle("div", {
						id: "meassge_show",
					})
					.appendTo(box_main_main);

				//parent.insertBefore(newdiv, referenceNode.nextSibling);
				if (responseJSON.status == true) {
					newdiv.html(responseJSON.body);
					scriptJquery("#code_boxid").css("display", "none");
					scriptJquery("#sitecoupontest-translation").css(
						"display",
						"none"
					);
					scriptJquery("#code_button_id").css("display", "none");
					scriptJquery("#addTextBox").css("display", "none");
					var globalContentElement =
						en4.seaocore.getDomElements("content");
					scriptJquery("#" + globalContentElement).find(
						".global_form"
					).attr('action', 
						en4.core.baseUrl +
						"sitecoupon/index/process/package_type/" +
						scriptJquery("#sitecoupon_package_type").val());
				} else {
					newdiv.html(
						'<ul class="form-errors" style="margin:5px 0px 0px;"><li style="margin:0px;">' +
							en4.core.language.translate(
								"This coupon code is invalid."
							) +
							"</li></ul>"
					);
				}
				scriptJquery("#coupon_loding_image").css("display", "none");
			}
		});
	}
}

function preview(height, width) {
	var child_window = window.open(
		en4.core.baseUrl +
			"sitecoupon/index/previewcoupon/package_type/" +
			scriptJquery("#sitecoupon_package_type").val(),
		"mywindow",
		"scrollbars=yes,width=500,height=600"
	);
}
