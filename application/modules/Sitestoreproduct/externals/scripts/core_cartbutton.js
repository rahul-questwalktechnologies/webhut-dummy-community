/* $Id: core_cartbutton.js 2013-09-02 00:00:00Z SocialEngineAddOns Copyright 2012-2013 BigStep Technologies Pvt. Ltd. $ */
var CartHandler = function(options){
  this.options = {
    debug: false,
    baseUrl: "/",
    cart_text: "Cart",
    enableFeedback: true,
    stylecolor: "#d8dfe3",
    mouseovercolor: "#f23a3a",
    classname: "smoothbox cart-button",
    idname: "sitestoreproduct_cart_button_count",
  };

  this.initialize = function (options) {
    this.options = scriptJquery.extend(this.options, options);
    this.rooms = new Hash();
  };

  this.start = function () {
    var mouseovercolortemp = this.options.stylecolor;
    var mouseoutcolortemp = this.options.mouseovercolor;
    var baseurl = this.options.baseUrl;
    var globalContentElement = en4.seaocore.getDomElements("content");

    scriptJquery
      .crtEle("a", {
        href: baseurl,
        class: this.options.classname,
        id: this.options.idname
      }).css({
          background: this.options.stylecolor,
        }).html(this.options.cart_text).on({
          mouseout: function () {
            this.style.backgroundColor = mouseovercolortemp;
          },
          mouseover: function () {
            this.style.backgroundColor = mouseoutcolortemp;
          },
        })
      .appendTo(
        scriptJquery(this.container).get(0) || scriptJquery("#" + globalContentElement).get(0) || scriptJquery(document.body).get(0)
      );
  };

  this.initialize(options);
};
