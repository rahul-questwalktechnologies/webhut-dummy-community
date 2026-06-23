/* $Id: core.js 2013-09-02 00:00:00Z SocialEngineAddOns Copyright 2012-2013 BigStep Technologies Pvt. Ltd. $ */

var tab_content_id_sitestoreproduct = 0;
var OrderproductselectArray = [];
en4.sitestoreproduct = {
  maps: [],
  infowindow: [],
  markers: [],
};

en4.sitestoreproduct.ajaxTab = {
  click_elment_id: "",
  attachEvent: function (widget_id, params) {
    params.requestParams.content_id = widget_id;
    var element;

    scriptJquery(".tab_" + widget_id).each(function (index, el) {
      if (scriptJquery(el).prop("tagName").toLowerCase() == "li") {
        element = scriptJquery(el);
        return;
      }
    });
    var onloadAdd = true;

    if (element.length) {
      if (element.data("addClickEvent")) return;
      element.on("click", function () {
        if (en4.sitestoreproduct.ajaxTab.click_elment_id == widget_id) return;
        en4.sitestoreproduct.ajaxTab.click_elment_id = widget_id;
        en4.sitestoreproduct.ajaxTab.sendReq(params);
      });
      element.data("addClickEvent", true);

      var attachOnLoadEvent = false;
      if (tab_content_id_sitestoreproduct == widget_id) {
        attachOnLoadEvent = true;
      } else {
        scriptJquery(".tabs_parent").each(function (index, element) {
          var addActiveTab = true;
          element = scriptJquery(element);
          element.find("ul > li").each(function (index, el) {
            if (scriptJquery(el).hasClass("active")) {
              addActiveTab = false;
              return;
            }
          });
          element
            .find("#main_tabs")
            .find("li:first-child")
            .each(function (index, el) {
              scriptJquery(el).attr("class")
                .split(" ")
                .forEach(function (className) {
                  className = className.trim();
                  if (
                    className.match(/^tab_[0-9]+$/) &&
                    className == "tab_" + widget_id
                  ) {
                    attachOnLoadEvent = true;
                    if (
                      addActiveTab ||
                      tab_content_id_sitestoreproduct == widget_id
                    ) {
                      element
                        .find("#main_tabs")
                        .find("ul > li")
                        .removeClass("active");
                      el.addClass("active");
                      element
                        .parent()
                        .children("div." + className)
                        .css("display", null);
                    }
                    return;
                  }
                });
            });
        });
      }
      if (!attachOnLoadEvent) return;
      onloadAdd = false;
    }
    // en4.core.runonce.add(function () {
      if (onloadAdd) params.requestParams.onloadAdd = true;
      en4.sitestoreproduct.ajaxTab.click_elment_id = widget_id;
      en4.sitestoreproduct.ajaxTab.sendReq(params);
    // });
  },
  sendReq: function (params) {
    params.responseContainer.each(function(index, element) {
      element = scriptJquery(element);
      element.empty();
      scriptJquery
        .crtEle("div", {
          class: "sr_sitestoreproduct_profile_loading_image",
        })
        .appendTo(element);
    });
    if (params.pwa_status == true)
      var url = en4.core.baseUrl + "sitepwa/widget/index";
    else var url = en4.core.baseUrl + "widget";

    if (params.requestUrl) url = params.requestUrl;

    var request = scriptJquery.ajax({
      url: url,
      data: scriptJquery.extend(params.requestParams, {
        format: "html",
        subject: en4.core.subject.guid,
        is_ajax_load: true,
      }),
      evalScripts: true,
      success: function (responseHTML) {
        params.responseContainer.each(function (index, container) {
          container = scriptJquery(container);
          container.empty();
          scriptJquery(responseHTML).appendTo(container);
          en4.core.runonce.trigger();
          Smoothbox.bind(container);
        });
      },
    });
    // request.send();
  },
};
var compareSitestoreproductDefault = {
  enabel: false,
  compareUrl: en4.core.baseUrl + "stores/products/compare",
};
var compareSitestoreproductContent;
var compareSitestoreproduct = function (params = {}) {
  this.productTypes = {};
  this.scrollCarousel = {};
  this.products = {};
  this.activeType = "st1";
  this.initialize = function (params) {
    this.compareDashboard = this.setCompareDashboard();
    this.getProductsFromCookie();
    var self = this;
    for(let key in this.productTypes){
      const productType = this.productTypes[key];
      var type = "st" + key;
      self.createTab(key, productType);
      var scrollContentList = scriptJquery("#stProduct_" + type);
      for(let key in self.products[type]) {
        const scrollContentList = self.products[type][key];
        self.setItem(scrollContentList, contentList);
      };
      self.displayTabsContainer(type);
      self.toggoleTabsContainer();
    };

    this.getHideCampareBarCookie();
  };
  this.setCompareDashboard = function () {
    if (this.compareDashboard) return;
    var self = this;
    this.compareDashboard = scriptJquery.crtEle("div", {
      id: "sr_sitestoreproduct_compare_dashboard"
    }).css({
        display: "block",
      });
    this.compareHeader = scriptJquery.crtEle("div", {
      id: "sr_sitestoreproduct_compare_header"
          }).css({
        cursor: "pointer",
      });
    this.compareHeaderDown = scriptJquery
      .crtEle("div", {
        id: "sr_sitestoreproduct_compareArrow"
      }).on({
          click: self.toggoleTabsContainer.bind(this),
        })
      .appendTo(this.compareHeader);
    this.compareBarHide = scriptJquery
      .crtEle("div", {
        id: "sr_sitestoreproduct_compareBarHide",
        class: "sr_sitestoreproduct_compareBarHide",
        title: en4.core.language.translate("Hide Compare Bar"),
      }).html("").on({
          click: self.toggoleCompareBar.bind(this),
        })
      .appendTo(this.compareHeader);
    this.compareHeader.appendTo(this.compareDashboard);

    this.compareTabs = scriptJquery.crtEle("div", {
      id: "sr_sitestoreproduct_compare_tabs",
      class: "sr_sitestoreproduct_ui_tabs",
    });

    this.compareTitle = scriptJquery
      .crtEle("div", {
        id: "sr_sitestoreproduct_compareTitle",
      }).html(en4.core.language.translate("Compare"))
      .appendTo(this.compareTabs);

    this.tabsNav = scriptJquery.crtEle("ul", {
        class:
          "sr_sitestoreproduct_tabsNav sr_sitestoreproduct_ui_tabs_nav sr_sitestoreproduct_ui_widget_header sr_sitestoreproduct_uiCornerAll"
      }).css({
          cursor: "pointer",
        })
      .appendTo(this.compareTabs);
    this.tabsContainer = scriptJquery
      .crtEle("div", {
        id: "sr_sitestoreproduct_tabs_container",
      })
      .appendTo(this.compareTabs);

    this.compareTabs.appendTo(this.compareDashboard);
    this.compareDashboard.appendTo(document.body);
    this.compareDashboardMin = scriptJquery.crtEle("div", {
      id: "sr_sitestoreproduct_compare_dashboard_min",
      class: "sr_sitestoreproduct_compare_dashboard_min",
      title: en4.core.language.translate("Show Compare Bar")
    }).html('<span class="fleft">' +
        en4.core.language.translate("Compare") +
        "</span><i></i>").css({
        display: "none",
      }).on({
        click: self.toggoleCompareBar.bind(this),
      });

    this.compareDashboardMin.appendTo(document.body);
  };
  this.toggoleCompareBar = function (event) {
    // var el =  scriptJquery(event.target);
    if (this.compareDashboardMin.css('display') == "none") {
      document.getElementById(
        "sr_sitestoreproduct_compare_dashboard"
      ).style.display = "none";
      this.compareDashboardMin.css("display", "block");
      this.setHideCampareBarCookie(1);
    } else {
      this.compareDashboardMin.css("display", "none");
      document.getElementById(
        "sr_sitestoreproduct_compare_dashboard"
      ).style.display = "block";
      this.setHideCampareBarCookie(0);
    }
  };
  this.toggoleTabsContainer = function () {
    if (this.compareHeaderDown.hasClass("down")) {
      this.tabsContainer.css("display", "none");
      this.compareHeaderDown.removeClass("down");
    } else {
      this.tabsContainer.css("display", "block");
      this.compareHeaderDown.addClass("down");
    }
  };
  this.setCampareItem = function (event) {
    var el = scriptJquery(event.target);
    var list_id = el.val();
    var typeContent = scriptJquery("#productID" + list_id);
    var type_id = typeContent
      .attr("class")
      .substr(11);
    var type = "st" + type_id;
    this.createTab(type_id, typeContent.html());

    var listUrl = scriptJquery("#productUrl" + list_id).html();
    var productImgSrc = scriptJquery("#productImgSrc" + list_id).html();
    var title = el.attr("name");

    if (scriptJquery("#product" + list_id).length) {
      scriptJquery("#product" + list_id).remove();
    }
    var scrollContentList = scriptJquery("#stProduct_" + type);
    var contentList = {
      type: type,
      type_id: type_id,
      list_id: list_id,
      listTitile: title,
      listUrl: listUrl,
      imgSrc: productImgSrc,
    };
    this.setItem(scrollContentList, contentList);
    if(typeof this.products[type] == 'undefined') this.products[type] = {}; 
    this.products[type][list_id] = contentList;
    this.setProductIntoCookie(type);

    this.displayTabsContainer(type);
  };
  this.setItem = function (scrollContentList, params) {
    var self = this;
    self.updateCompareButton(params.list_id, true);
    var scrollContentListItem = scriptJquery.crtEle("li", {
      class: "stItem",
      id: "product" + params.list_id
      }).css({
        display: "list-item",
      });

    var compareThumb = scriptJquery.crtEle("div", {
      class: "compareThumb",
    });

    var compareThumbLink = scriptJquery.crtEle("a", {
      href: params.listUrl,
    });

    scriptJquery
      .crtEle("img", {
        src: params.imgSrc,
      })
      .appendTo(compareThumbLink);

    compareThumbLink.appendTo(compareThumb);

    compareThumb.appendTo(scrollContentListItem);

    var compareItemTitle = scriptJquery
      .crtEle("span", {
        class: "compareItemTitle",
      })
      .appendTo(scrollContentListItem);

    scriptJquery
      .crtEle("a", {
        href: params.listUrl
      }).html(params.listTitile)
      .appendTo(compareItemTitle);
    scriptJquery
      .crtEle("span", {
        id: "removeproduct" + params.list_id,
        class: "removeItem"
      }).html(params.type_id).on({
          click: self.removeProductFromComparison.bind(this),
        })
      .appendTo(scrollContentListItem);
    compareItemTitle.appendTo(scrollContentListItem);

    scrollContentListItem.appendTo(scrollContentList);
    // var horizontalScroll = this.scrollCarousel[params.type];
    // horizontalScroll.cacheElements();
    // if (
    //   horizontalScroll.elements.length >
    //   horizontalScroll.options.noOfItemPerPage
    // ) {
    //   horizontalScroll.toNext();
    // }
    // horizontalScroll.resetScroll();
    var count = scrollContentList.find("li").length;
    document.getElementById("numSelected_" + params.type).innerHTML =
      "(" + count + ")";
  };
  this.createTab = function (type_id, title) {
    var type = "st" + type_id;
    if (scriptJquery("#stProduct_" + type).length) return;

    var self = this;
    var choice = scriptJquery.crtEle("li", {
      class: "sr_sitestoreproduct_uiStateDefault",
      id: "sr_sitestoreproduct_compareTab_" + type,
      rel: type,
      rev: title
    }).on({
        click: self.displayTabsContainer.bind(this, type),
      });

    var link = scriptJquery.crtEle("a", {
      class: "productTypeCompare",
      href: "javascript:void(0);",
    }).html(title);

    scriptJquery
      .crtEle("span", {
        class: "numSelected",
        id: "numSelected_" + type
      }).html("(1)")
      .appendTo(link);

    link.appendTo(choice);
    choice.appendTo(this.tabsNav);

    var content = scriptJquery.crtEle("div", {
      id: "tabContent_" + type,
      class:
        "sr_sitestoreproduct_tabsPanel sr_sitestoreproduct_ui_tabs_panel sr_sitestoreproduct_uiWidgetContent sr_sitestoreproduct_uiCornerBottom",
    });

    var prevLink = scriptJquery
      .crtEle("a", {
        id: "tabContentPreviousLink_" + type,
        class: "comparePrev compareBrowse compareLeft",
      })
      .appendTo(content);

    var scrollContent = scriptJquery.crtEle("div", {
      id: "sr_sitestoreproduct_compareScroll_" + type,
      class: "sr_sitestoreproduct_compareScroll",
    });

    var nextLink = scriptJquery.crtEle("a", {
      id: "tabContentNextLink_" + type,
      class: "compareNext compareBrowse compareRight",
    });
    var scrollContentList = scriptJquery.crtEle("ul", {
      class: "stProduct",
      id: "stProduct_" + type,
    });

    scrollContentList.appendTo(scrollContent);
    scrollContent.appendTo(content);

    nextLink.appendTo(content);

    var rightSideContent = scriptJquery.crtEle("div", {
      id: "rightSideContent_" + type,
      class: "sr_sitestoreproduct_compare_buttons",
    });

    scriptJquery
      .crtEle("button", {
        id: "compare_all_" + type,
        class: "sr_sitestoreproduct_button"
      }).html(en4.core.language.translate("Compare All")).on({
          click: self.compareAll.bind(this, type_id),
        })
      .appendTo(rightSideContent);
    scriptJquery
      .crtEle("button", {
        class: "sr_sitestoreproduct_button"
      }).html(en4.core.language.translate("Remove All")).on({
          click: self.removeAll.bind(this, type),
        })
      .appendTo(rightSideContent);

    rightSideContent.appendTo(content);
    content.appendTo(this.tabsContainer);

    // this.scrollCarousel[type] = new Fx.Scroll.Carousel(
    //   "sr_sitestoreproduct_compareScroll_" + type,
    //   {
    //     mode: "horizontal",
    //     navs: {
    //       frwd: "tabContentNextLink_" + type,
    //       prev: "tabContentPreviousLink_" + type,
    //     },
    //   }
    // );

    this.productTypes[type_id] = title;
    if (typeof (this.products[type]) == "null") this.products[type] = {};
  };
  this.displayTabsContainer = function (type) {
    this.compareHeaderDown.addClass("down");
    this.tabsContainer.css("display", "block");

    this.tabsContainer
      .find(".sr_sitestoreproduct_tabsPanel")
      .css("display", "none");
    scriptJquery("#tabContent_" + type).css("display", "block");

    scriptJquery("#sr_sitestoreproduct_compare_tabs")
      .find("ul > li")
      .removeClass(
        "sr_sitestoreproduct_ui_tabs_selected sr_sitestoreproduct_uiStateActive"
      );
    scriptJquery("#sr_sitestoreproduct_compareTab_" + type).addClass(
      "sr_sitestoreproduct_ui_tabs_selected sr_sitestoreproduct_uiStateActive"
    );
  };
  this.compareAll = function (type_id) {
    var type = "st" + type_id;
    var compareCount = scriptJquery("#stProduct_" + type).find("li").length;

    if (compareCount < 2) {
      var el = scriptJquery("compare_all_" + type);
      var p_msg = scriptJquery
        .crtEle("p", {
          class: "comparisonMessage sr_sitestoreproduct_tooltipBox", // sr_sitestoreproduct_uiTabsSelected
        }).html(en4.core.language.translate(
            "Please select more than one product for the comparison."
          ))
        .injectSeaoCustom(el, 'before');

      p_msg.fadeIn();
      setTimeout(function () {
        p_msg.fadeOut();
        setTimeout(function () {
          p_msg.remove();
        }, 2000);
      }, 5000);
    } else {
      window.location.href =
        this.compareUrl +
        "/id/" +
        type_id +
        "/" +
        scriptJquery("sr_sitestoreproduct_compareTab_" + type).attr("rev");
    }
  };
  this.removeProductFromComparison = function (event) {
    var el = scriptJquery(event.target);
    var type, list_id, li_el;
    if (el.hasClass("removeProduct")) {
      list_id = el.attr("id").substr(18);
      type_id = el.attr("rel");
      type = "st" + type_id;
    } else if (
      el.hasClass("checkProduct") &&
      el.prop("tagName").toLowerCase() == "input"
    ) {
      list_id = el.val();
      var typeContent = scriptJquery("#productID" + list_id);
      var type_id = typeContent.attr("class").substr(11);
      type = "st" + type_id;
    } else {
      type = "st" + el.html();
      li_el = el.closest("li");
      list_id = li_el
        .attr("id")
        .substring(7);
    }
    li_el = scriptJquery("#product" + list_id);
    li_el.fadeOut();

    var self = this;
    setTimeout(function () {
      var count = scriptJquery("#stProduct_" + type).find("li").length;
      if (count <= 1) {
        self.removeAll(type);
      } else {
        li_el.remove();
        count = scriptJquery("#stProduct_" + type).find("li").length;
        document.getElementById("numSelected_" + type).innerHTML =
          "(" + count + ")";
        delete self.products[type][list_id];
        // var horizontalScroll = self.scrollCarousel[type];
        // horizontalScroll.cacheElements();
        // horizontalScroll.resetScroll();
        // if (
        //   (horizontalScroll.elements.length >
        //     horizontalScroll.options.noOfItemPerPage &&
        //     horizontalScroll.currentIndex > 0) ||
        //   horizontalScroll.currentIndex > 0
        // ) {
        //   horizontalScroll.toPrevious();
        // }
        // if (horizontalScroll.currentIndex == 0) horizontalScroll.resetScroll();
        self.setProductIntoCookie(type);
      }
    }, 500);
    self.updateCompareButton(list_id, false);
  };
  this.removeAll = function (type) {
    var self = this;
    scriptJquery("#stProduct_" + type)
      .find("li")
      .each(function (index, li_el) {
        var list_id = scriptJquery(li_el)
          .attr("id")
          .substring(7);
        self.updateCompareButton(list_id, false);
      });
    scriptJquery("#tabContent_" + type).remove();
    var els = this.tabsNav.find("li");
    var tab = scriptJquery("#sr_sitestoreproduct_compareTab_" + type);
    for (i = 0; i < els.length; i++) {
      if (
        scriptJquery(scriptJquery(els[i])).attr("id") ==
        tab.attr("id")
      ) {
        break;
      }
    }
    tab.remove();
    if (this.tabsNav.find("li").length < 1) {
      this.toggoleTabsContainer();
    } else {
      var nextType;
      if (i == 0) {
        nextType = scriptJquery(els[1]).attr("rel");
      } else {
        i = i - 1;
        nextType = scriptJquery(els[i]).attr("rel");
      }

      this.displayTabsContainer(nextType);
    }

    delete this.products[type];
    var type_id = type.substring(2);
    delete this.productTypes[type_id];
    this.setProductIntoCookie(type);
  };
  this.getProductsFromCookie = function () {
    var cookiesSuffix = "";
    if (en4.user.viewer.id) {
      cookiesSuffix = "_" + en4.user.viewer.id;
    }
    var productTypes = Cookie.read("srCompareProductTypes" + cookiesSuffix);

    var lists = {};
    if (productTypes) {

      productTypes = JSON.parse(productTypes);
      for(let key in productTypes){
        const value = productTypes[key];
        var type = "st" + key;
        cookiesName = "stCompareProduct" + type + cookiesSuffix;
        var products = Cookie.read(cookiesName);
        if (products) {
          lists[type] = JSON.parse(products);
        }
      };
      this.productTypes = productTypes;
      this.products = lists;
    }
  };
  this.setProductIntoCookie = function (type) {
    var lists = this.products[type];
    var cookiesSuffix = "";
    var duration = 1;
    if (en4.user.viewer.id) {
      cookiesSuffix = "_" + en4.user.viewer.id;
      duration = 30;
    }
    cookiesName = "stCompareProduct" + type + cookiesSuffix;
    Cookie.write(cookiesName, JSON.stringify(lists), {
      duration: duration, //save for a day
    });
    Cookie.write(
      "srCompareProductTypes" + cookiesSuffix,
      JSON.stringify(this.productTypes),
      {
        duration: duration, //save for a day
      }
    );
  };
  this.getHideCampareBarCookie = function () {
    var cookiesSuffix = "";
    if (en4.user.viewer.id) {
      cookiesSuffix = "_" + en4.user.viewer.id;
    }
    var falge = Cookie.read("stCompareBar" + cookiesSuffix);
    if (falge == 1) {
      this.toggoleCompareBar();
    }
  };
  this.setHideCampareBarCookie = function (falge) {
    var cookiesSuffix = "";
    var duration = 1;
    if (en4.user.viewer.id) {
      cookiesSuffix = "_" + en4.user.viewer.id;
      duration = 30;
    }
    cookiesName = "stCompareBar" + cookiesSuffix;
    Cookie.write(cookiesName, falge, {
      duration: duration, //save for a day
    });
  };
  this.compareButtonEvent = function (event) {
    var el = scriptJquery(event.target);
    if (el.prop('checked')) {
      this.setCampareItem(event);
    } else {
      this.removeProductFromComparison(event);
    }
  };
  this.updateCompareButton = function (list_id, checked) {
    scriptJquery(".compareButtonProduct" + list_id).each(function (index, element) {
      this.checked = checked;
    });
  };
  this.updateCompareButtons = function () {
    var self = this;
    for(let key in this.productTypes) {
      const productType = this.productTypes[key];
      var type = "st" + key;

      for(let key in self.products[type]) {
        const contentList = self.products[type][key];
        self.updateCompareButton(contentList.list_id, true);
      };
    };
  };

  this.initialize(params);
};

/*
---

script: Fx.Scroll.Carousel.js

description: Extends Fx.Scroll to work like a carousel

license: MIT-style license.

authors: Ryan Florence


requires:
- more/1.2.4.2: [Fx.Scroll]

provides: [Fx.Scroll.Carousel]

...
   */

// Fx.Scroll.Carousel = function(options) {
//   this.__proto__ = new Fx.Scroll(options);

//   this.options = {
//     mode: "horizontal",
//     childSelector: false,
//     loopOnScrollEnd: true,
//     noOfItemPerPage: 4,
//     noOfItemScroll: 1,
//     navs: {
//       frwd: "sr_sitestoreproduct_crousal_frwd",
//       prev: "sr_sitestoreproduct_crousal_prev",
//     },
//   };

//   this.initialize = function (element, options) {
//     this.__proto__.initialize.call(this, element, scriptJquery.extend(options, this.__proto__.options));
//     this.cacheElements();
//     this.currentIndex = 0;
//     this.resetScroll();
//     var self = this;
//     scriptJquery("#" + this.options.navs.frwd).on("click", function () {
//       self.toNext();
//       self.resetScroll();
//     });

//     scriptJquery("#" + this.options.navs.prev).on("click", function () {
//       self.toPrevious();
//       self.resetScroll();
//     });
//   };

//   this.cacheElements = function () {
//     var cs = this.options.childSelector;
//     if (cs) {
//       els = this.element.find(cs);
//     } else if (this.options.mode == "horizontal") {
//       els = this.element.find(".stItem");
//     } else {
//       els = this.element.children();
//     }
//     this.elements = els;

//     return this;
//   };

//   this.toNext: function () {
//     if (this.checkLink()) return this;
//     this.currentIndex = this.getNextIndex();
//     this.toElement(this.elements[this.currentIndex]);
//     this.trigger("next");
//     return this;
//   };

//   this.toPrevious: function () {
//     if (this.checkLink()) return this;
//     this.currentIndex = this.getPreviousIndex();
//     this.toElement(this.elements[this.currentIndex]);
//     this.trigger("previous");
//     return this;
//   };

//   this.getNextIndex: function () {
//     //this.currentIndex++;
//     this.currentIndex = this.currentIndex + this.options.noOfItemScroll;
//     if (this.currentIndex == this.elements.length || this.checkScroll()) {
//       this.trigger("loop");
//       this.trigger("nextLoop");
//       return 0;
//     } else {
//       return this.currentIndex;
//     }
//   };

//   this.getPreviousIndex: function () {
//     //this.currentIndex--;
//     this.currentIndex = this.currentIndex - this.options.noOfItemScroll;
//     var check = this.checkScroll();
//     if (this.currentIndex < 0 || check) {
//       this.trigger("loop");
//       this.trigger("previousLoop");
//       return check ? this.getOffsetIndex() : this.elements.length - 1;
//     } else {
//       return this.currentIndex;
//     }
//   };

//   this.getOffsetIndex: function () {
//     var visible =
//       this.options.mode == "horizontal"
//         ? this.element.css("width").toInt() /
//           this.elements[0].css("width").toInt()
//         : this.element.css("height").toInt() /
//           this.elements[0].css("height").toInt();
//     return this.currentIndex + 1 - visible;
//   };

//   this.checkLink: function () {
//     return this.timer && this.options.link == "ignore";
//   };

//   this.checkScroll: function () {
//     if (!this.options.loopOnScrollEnd) return false;
//     if (this.options.mode == "horizontal") {
//       var scroll = this.element.getScroll().x;
//       var total = this.element.getScrollSize().x - this.element.getSize().x;
//     } else {
//       var scroll = this.element.getScroll().y;
//       var total = this.element.getScrollSize().y - this.element.getSize().y;
//     }
//     return scroll == total;
//   };

//   this.getCurrent: function () {
//     return this.elements[this.currentIndex];
//   };
//   this.resetScroll: function () {
//     if (this.elements.length <= this.options.noOfItemPerPage) {
//       scriptJquery(this.options.navs.frwd).css( 'visibility', "hidden" );
//       scriptJquery(this.options.navs.prev).css( 'visibility', "hidden" );
//     } else {
//       var visibleflag = "visible";
//       if (
//         this.currentIndex == 0 ||
//         this.elements.length <= this.options.noOfItemPerPage
//       ) {
//         visibleflag = "hidden";
//       }
//       scriptJquery(this.options.navs.prev).css( 'visibility', visibleflag );
//       visibleflag = "visible";
//       if (
//         this.currentIndex + this.options.noOfItemPerPage >=
//         this.elements.length
//       ) {
//         visibleflag = "hidden";
//       }
//       scriptJquery(this.options.navs.frwd).css( 'visibility', visibleflag );
//     }
//   };
// };

/**
 * @description dropdown Navigation
 * @param {String} id id of ul element with navigation lists
 * @param {Object} settings object with settings
 */

var NavigationSitestoreproduct = function () {
  var main = {
    obj_nav: scriptJquery('#'+arguments[0]) || scriptJquery("#nav"),
    settings: {
      show_delay: 0,
      hide_delay: 0,
      _ie6: /MSIE 6.+Win/.test(navigator.userAgent),
      _ie7: /MSIE 7.+Win/.test(navigator.userAgent),
    },
    init: function (obj, level) {
      obj.lists = obj.children();
      obj.lists.each(function (ind, el) {
        main.handlNavElement(el);
        if ((main.settings._ie6 || main.settings._ie7) && level) {
          main.ieFixZIndex(el, ind, obj.lists.size());
        }
      });
      if (main.settings._ie6 && !level) {
        document.execCommand("BackgroundImageCache", false, true);
      }
    },
    handlNavElement: function (list) {
      if (list !== undefined) {
        list.onmouseover = function(){
          main.fireNavEvent(list,true);
        };
        list.onmouseout = function(){
          main.fireNavEvent(list,false);
        };
        list = scriptJquery(list);
        if (list.find("ul")) {
          main.init(list.find("ul"), true);
        }
      }
    },
    ieFixZIndex: function (el, i, l) {
      if (el.tagName.toString().toLowerCase().indexOf("iframe") == -1) {
        el.style.zIndex = l - i;
      } else {
        el.onmouseover = "null";
        el.onmouseout = "null";
      }
    },
    fireNavEvent: function (elm, ev) {
      elm = scriptJquery(elm);
      ev = scriptJquery(ev);
      if (ev.length) {
        elm.addClass("over");
        elm.find("a").addClass("over");
        if (elm.children()[1]) {
          main.show(elm.children()[1]);
        }
      } else {
        elm.removeClass("over");
        elm.find("a").removeClass("over");
        if (elm.children()[1]) {
          main.hide(elm.children()[1]);
        }
      }
    },
    show: function (sub_elm) {
      sub_elm = scriptJquery(sub_elm);
      if (sub_elm.hide_time_id) {
        clearTimeout(sub_elm.hide_time_id);
      }
      sub_elm.show_time_id = setTimeout(function () {
        if (!sub_elm.hasClass("shown-sublist")) {
          sub_elm.addClass("shown-sublist");
        }
      }, main.settings.show_delay);
    },
    hide: function (sub_elm) {
      sub_elm = scriptJquery(sub_elm);
      if (sub_elm.show_time_id) {
        clearTimeout(sub_elm.show_time_id);
      }
      sub_elm.hide_time_id = setTimeout(function () {
        if (sub_elm.hasClass("shown-sublist")) {
          sub_elm.removeClass("shown-sublist");
        }
      }, main.settings.hide_delay);
    },
  };
  if (arguments[1]) {
    main.settings = scriptJquery.extend(main.settings, arguments[1]);
  }
  if (main.obj_nav) {
    main.init(main.obj_nav, false);
  }
};

var smoothbox_open = function (url) {
  Smoothbox.open(url);
};

var manageOrder = function (actionName, item_id) {
  if (document.getElementById("manage_order_tab") != null) {
    document.getElementById("manage_order_menu").style.display = "none";
    document.getElementById("manage_order_tab").innerHTML =
      '<center><img src="' +
      en4.core.staticBaseUrl +
      'application/modules/Sitestoreproduct/externals/images/loading.gif" /></center>';
  }
  if (item_id) {
    detail_id = item_id;
  }
  var showappinfo = scriptJquery.ajax({
    url: en4.core.baseUrl + "sitestoreproduct/index/" + actionName,
    data: {
      format: "html",
      detail_id: detail_id,
    },
    success: function (responseHTML) {
      document.getElementById("manage_order_tab").innerHTML = responseHTML;
      document.getElementById("manage_order_menu").style.display = "block";
      en4.core.runonce.trigger();
    },
  });
  // showappinfo.send();
};

//var show_app_likes = function (id, actionName) {
//  var BaseUrl = getBaseUrl + getBaseParam + id + getMethod + actionName;
//  if(BaseUrl && typeof history.pushState != 'undefined') {
//    history.pushState( {}, document.title, BaseUrl );
//  }
//  getBaseUrl = getBaseUrl;
//  if(scriptJquery('#dynamic_menus_content') != null) {
//    scriptJquery('#dynamic_menus_content').html('<center><img src="application/modules/Sitestoreproduct/externals/images/loading.gif" /></center>');
//  }
//
//  if ($type(scriptJquery('#sitestoreproduct_menu_' + activeTabId))) {
//    scriptJquery('#sitestoreproduct_menu_' + activeTabId).erase('class');
//  }
//
//  scriptJquery('#sitestoreproduct_menu_' + id).attr('class', 'selected');
//  activeTabId = id;
//
//  var showappinfo = scriptJquery.ajax({
//    'url' : en4.core.baseUrl + 'sitestoreproduct/index/' + actionName + '/' + getBaseParam + id,
//    'data' : {
//      'format' : 'html',
//      'isajax' : 1,
//      'flag_display' : 2,
//      'method' : actionName
//    },
//    success : function(responseHTML) {
//      scriptJquery('#dynamic_menus_content').html(responseHTML);
//
//      en4.core.runonce.trigger();
//    }
//  });
//
//  showappinfo.send ();
//}

//function for showing Shipping Methods link
var show_shipping_methods = function (actionName, divid) {
  if (document.getElementById(divid) != null) {
    document.getElementById(divid).innerHTML =
      '<center><img src="' +
      en4.core.staticBaseUrl +
      'application/modules/Sitestoreproduct/externals/images/loading.gif" /></center>';
  }

  var showappinfo = scriptJquery.ajax({
    url: en4.core.baseUrl + "sitestoreproduct/index/" + actionName,
    data: {
      format: "html",
      isajax: 1,
    },
    success: function (responseHTML) {
      document.getElementById(divid).innerHTML = responseHTML;
      en4.core.runonce.trigger();
    },
  });

  // showappinfo.send();
};

/**
 * Add product into viewer cart
 */
var addToCartTempflag = 0;
var tempTimeOutId;
function addToCart(
  product_id,
  store_type,
  widget_id,
  view_type,
  update_cart_notification
) {
  var view_loading_image_id = "";
  //NEW REQUEST ONLY WHEN PREVIOUS WILL COMPLETE
  if (addToCartTempflag == 0) {
    if (view_type != "") view_loading_image_id = "_" + view_type;

    en4.core.request.send(
      scriptJquery.ajax({
        url: en4.core.baseUrl + "sitestoreproduct/product/addto-cart",
        dataType: 'json',
        beforeSend: function () {
          addToCartTempflag = 1;
          if (scriptJquery("#addToCartResponseMessage").length)
            scriptJquery("#addToCartResponseMessage").remove();
          if (tempTimeOutId) clearTimeout(tempTimeOutId);
          scriptJquery(
            "#loading_image_" +
              widget_id +
              "_" +
              product_id +
              view_loading_image_id
          ).addClass("loading");
        },
        data: {
          format: "json",
          store_type: store_type,
          product_id: product_id,
        },
        success: function (responseJSON) {
          addToCartTempflag = 0;
          var globalContentElement = en4.seaocore.getDomElements("content");
          scriptJquery
            .crtEle("div", {
              id: "addToCartResponseMessage",
              class: "addtocart_message",
            })
            .appendTo(scriptJquery("#" + globalContentElement) || scriptJquery(document.body).length);

          if (responseJSON.addToCartError) {
            scriptJquery(
              "#loading_image_" +
                widget_id +
                "_" +
                product_id +
                view_loading_image_id
            ).removeClass("loading");
            scriptJquery("#addToCartResponseMessage").addClass(
              "addtocart_error"
            );
            scriptJquery("#addToCartResponseMessage").html(
              responseJSON.addToCartError
            );
          } else {
            scriptJquery(
              "#loading_image_" +
                widget_id +
                "_" +
                product_id +
                view_loading_image_id
            ).removeClass("loading");
            scriptJquery("#addToCartResponseMessage").addClass(
              "addtocart_success"
            );
            scriptJquery("#addToCartResponseMessage").html(
              responseJSON.addToCartSuccess
            );

            if (update_cart_notification == 1)
              sitestoreproductHandler.getCartItem();
            else if (update_cart_notification == 2) getCartItemCount();
          }

          if (scriptJquery("#addToCartResponseMessage").length && addToCartTempflag == 0)
            tempTimeOutId = window.setTimeout(function () {
              scriptJquery("#addToCartResponseMessage").remove();
            }, "5500");
        },
      })
    );
  }
}

/**
 * Product quick view
 */
var isQuickViewRequested = 0;
function productQuickView(product_id) {
  if (isQuickViewRequested == 0) {
    // SmoothboxSEAO.open(en4.core.baseUrl +
    //       "sitestoreproduct/product/quick-view/product_id/" +
    //       product_id);
    en4.core.request.send(
      scriptJquery.ajax({
        url:
          en4.core.baseUrl +
          "sitestoreproduct/product/quick-view/product_id/" +
          product_id,
        beforeSend: function () {
          isQuickViewRequested = 1;
          Smoothbox.open(
            "<div id='productQuickViewContainer' class='sr_sitestoreproduct_profile_loading_image'></div>"
          );
        },
        method: "GET",
        success: function (responseHTML) {
          // console.log(responseHTML);
          isQuickViewRequested = 0;
          Smoothbox.close();
          // SmoothboxSEAO.open({
          //   element:
          //     "<div id='productQuickViewContainer' class='sitestoreproduct_quick_view'><div class='popup_close fright' onclick='SmoothboxSEAO.close()'></div>" +
          //     responseHTML +
          //     "</div>",
          //   class: "sitestoreproduct_smoothbox",
          // });
          Smoothbox.open(responseHTML);
        },
      })
    );
  }
}

/**
 * Magnify product profile picture
 */
var tempImageHref = "";
var tempFlag = true;
var tempImgWidth;
var tempImgHeight;
var productProfileImg = new Image();
var notShowImageInLightBox = "";
var tempImageZoomWidth = 380;
var tempImageZoomHeight = 480;
function sitestoreproductProfileImageMagnify() {
  if (tempFlag) {
    tempFlag = false;
    tempImageHref = scriptJquery("sitestoreproduct_product_image_zoom").attr(
      "href"
    );
    scriptJquery("sitestoreproduct_product_image_zoom")
      .find(".sitestoreproduct_magnify_image_main")
      .remove();
    scriptJquery(document.body).find(".sitestoreproduct_magnify_main").remove();
    productProfileImg.src = scriptJquery("#sitestoreproduct_product_image_zoom").prop(
      "href"
    );
    tempImgWidth = productProfileImg.width;
    tempImgHeight = productProfileImg.height;
    scriptJquery("#product_profile_magnify_message").css( 'display', 'none' );
    if (
      tempImgWidth >= tempImageZoomWidth &&
      tempImgHeight >= tempImageZoomHeight
    ) {
      document.getElementById("product_profile_magnify_message").style.display =
        "none";
      new SitestoreproductZoom({
        notShowImageInLightBox: notShowImageInLightBox,
        classes: {
          sitestoreproductMagnifyRoll: "sitestoreproduct_magnify_search_main",
          sitestoreproductMagnifyRollImage:
            "sitestoreproduct_magnify_image_main",
          sitestoreproductMagnifiedImage: "sitestoreproduct_magnify_main",
        },
      });
    }
  }
}

/**
 * Change product profile picture
 */
function changeProfilePicture(
  thisObj,
  newImageUrl,
  photo_id,
  changeProfilePictureFlag
) {
  tempFlag = true;
  scriptJquery(document.body).find(".sitestoreproduct_magnify_main").remove();
  if (changeProfilePictureFlag) {
    var onclickEventUrl = thisObj.attr("onclick");
    // //    scriptJquery('#sitestoreproduct_product_image_zoom').attr('onclick', onclickEventUrl);
    scriptJquery("sitestoreproduct_product_image_zoom").attr(
      "onclick",
      onclickEventUrl
    );
  } else {
    scriptJquery(
      "sitestoreproduct_product_profile_crousal_" + photo_id
    ).on("click", function (e) {
      e.stopPropagation();
    });
  }

  notShowImageInLightBox = changeProfilePictureFlag;
  var hrefPropertyUrl = thisObj.prop("href");

  scriptJquery("product_profile_picture").attr("src", newImageUrl);
  scriptJquery("sitestoreproduct_product_image_zoom").attr(
    "href",
    hrefPropertyUrl
  );

  //  if(SmoothboxSEAO.active){
  //    SmoothboxSEAO.wrapper.getElementById('product_profile_picture').attr('src', newImageUrl);
  //    SmoothboxSEAO.wrapper.getElementById('sitestoreproduct_product_image_zoom').attr('href', hrefPropertyUrl);
  //  }else{
  //    scriptJquery('#product_profile_picture').attr('src', newImageUrl);
  //    scriptJquery('#sitestoreproduct_product_image_zoom').attr('href', hrefPropertyUrl);
  //  }

  productProfileImg.src = hrefPropertyUrl;
  setTimeout(function () {
    if (
      productProfileImg.width >= tempImageZoomWidth &&
      productProfileImg.height >= tempImageZoomHeight
    )
      document.getElementById("product_profile_magnify_message").style.display =
        "block";
    else
      document.getElementById("product_profile_magnify_message").style.display =
        "none";
  }, 100);
}

/**
 * Notify to seller about out of stock of product
 */
function notifyToSeller(product_id) {
  var isValidEmail = false;
  if (document.getElementById("notify_to_seller_email").value == "")
    document.getElementById("notify_to_me_email_error").style.display = "block";
  else {
    var emailText = document.getElementById("notify_to_seller_email").value;
    var pattern =
      /^[a-zA-Z0-9\-_]+(\.[a-zA-Z0-9\-_]+)*@[a-z0-9]+(\-[a-z0-9]+)*(\.[a-z0-9]+(\-[a-z0-9]+)*)*\.[a-z]{2,4}$/;
    if (pattern.test(emailText)) {
      document.getElementById("notify_to_me_email_error").style.display =
        "none";
      isValidEmail = true;
    } else {
      document.getElementById("notify_to_me_email_error").style.display =
        "block";
      return;
    }
  }

  // IF VIEWER ENTER A VALID EMAIL ADDRESS, THEN ONLY SEND MAIL TO SELLER
  if (isValidEmail) {
    en4.core.request.send(
      scriptJquery.ajax({
        url:
          en4.core.baseUrl +
          "sitestoreproduct/product/notify-to-seller/product_id/" +
          product_id,
        dataType: 'json',
        beforeSend: function () {
          document.getElementById("notify_to_me_loading").innerHTML =
            '<img src="' +
            en4.core.staticBaseUrl +
            'application/modules/Sitestoreproduct/externals/images/loading.gif" />';
        },
        data: {
          format: "json",
          buyer_email: document.getElementById("notify_to_seller_email").value,
        },
        success: function (responseJSON) {
          scriptJquery("notify_to_me_loading").removeClass("loading");
          if (responseJSON.successMessage)
            document.getElementById("notify_to_seller").innerHTML =
              responseJSON.successMessage;
        },
      })
    );
  }
}

/**
 * Confirmation of product remove from my cart widget
 */
function confirmRemoveProduct(product_id) {
  document.getElementById(
    "sitestoreproduct_cart_product_" + product_id
  ).style.display = "none";
  document.getElementById(
    "sitestoreproduct_delete_cart_product_" + product_id
  ).style.display = "block";
}

/**
 * Delete product from viewer cart
 */
function deleteProduct(value, product_id) {
  if (value == 0) {
    document.getElementById(
      "sitestoreproduct_cart_product_" + product_id
    ).style.display = "block";
    document.getElementById(
      "sitestoreproduct_delete_cart_product_" + product_id
    ).style.display = "none";
    document.getElementById("confirm_no").checked = false;
  } else if (value == 1) {
    document.getElementById("confirm_delete_message_" + product_id).innerHTML =
      '<center><img src="' +
      en4.core.staticBaseUrl +
      'application/modules/Sitestoreproduct/externals/images/loader.gif" width="20" height="15"  /></center>';
    var index_id = "";
    var is_array = "";

    if (scriptJquery("#config_index_id").length && scriptJquery("#config_is_array").length){
      index_id = document.getElementById("config_index_id");
      is_array = document.getElementById("config_is_array");
    }

    en4.core.request.send(
      scriptJquery.ajax({
        url: en4.core.baseUrl + "sitestoreproduct/product/delete-cart-product",
        method: "GET",
        data: {
          format: "json",
          index_id: index_id,
          is_array: is_array,
          cartProductId: product_id,
        },
        success: function (responseJSON) {
          document.getElementById(
            "confirm_delete_message_" + product_id
          ).innerHTML = "";
          document.getElementById(
            "deleted_tip_message_" + product_id
          ).style.display = "block";
        },
      })
    );
  }
}

//function checkProductAvailability(product_id)
//{
//  var productQuantity = scriptJquery("#product_quantity_box").value;
//
//  if( productQuantity == '' )
//  {
//    document.getElementById("product_quantity_box_message").style.display = 'block';
//    return;
//  }
//
//  en4.core.request.send(scriptJquery.ajax({
//      url : en4.core.baseUrl + 'sitestoreproduct/product/check-product-availability',
//      beforeSend: function(){
//        document.getElementById('product_quantity_box_spinner').innerHTML = '<img src="application/modules/Sitestoreproduct/externals/images/loading.gif" />';
//      },
//      data : {
//        format : 'json',
//        product_id : product_id,
//        product_quantity : productQuantity
//      },
//      success : function(responseJSON)  {
//        document.getElementById('product_quantity_box_spinner').innerHTML = '';
//        document.getElementById("product_quantity_box_message").style.display = 'block';
//        document.getElementById("product_quantity_box_message").innerHTML = responseJSON.productAvailabilityMessage;
//      }
//      })
//    )
//}

var timer;
var totalSeconds;

function createTimer(timerId, time) {
  timer = document.getElementById(timerId);
  totalSeconds = time;

  window.setInterval("tick()", 1000);
}

function tick() {
  if (totalSeconds <= 0) return;

  totalSeconds -= 1;
  updateTimer();
}

function updateTimer() {
  var seconds = totalSeconds;

  var days = Math.floor(seconds / 86400);
  seconds -= days * 86400;

  var hours = Math.floor(seconds / 3600);
  seconds -= hours * 3600;

  var minutes = Math.floor(seconds / 60);
  seconds -= minutes * 60;

  //  en4.core.language.translate(array('%s day', '%s days', days), Number(days));
  var timerStr =
    (days > 0 ? days + en4.core.language.translate(" days ") : "") +
    LeadingZero(hours) +
    ":" +
    LeadingZero(minutes) +
    ":" +
    LeadingZero(seconds) +
    en4.core.language.translate(" hrs");
  timer.innerHTML = timerStr;
}

function LeadingZero(time) {
  return time < 10 ? "0" + time : +time;
}

var initializeCalendarDate = function (
  seao_dateFormat,
  starttimeObj,
  endtimeObj,
  starttime,
  endtime,
  showCurrentTime,
  currentTime
) {
  var cal_starttime_date;
  if (seao_dateFormat == "dmy")
    cal_starttime_date = en4.seaocore.covertdateDmyToMdy(
      document.getElementById(starttime + "-date").value
    );
  else cal_starttime_date = scriptJquery(starttime + "-date").val();

  endtimeObj.calendars[0].start = new Date(cal_starttime_date);
  // redraw calendar
  endtimeObj.navigate(endtimeObj.calendars[0], "m", 1);
  endtimeObj.navigate(endtimeObj.calendars[0], "m", -1);

  // check start date and make it the same date if it's too

  if (showCurrentTime) starttimeObj.calendars[0].start = new Date(currentTime);
  else starttimeObj.calendars[0].start = new Date(cal_starttime_date);
  // redraw calendar
  starttimeObj.navigate(starttimeObj.calendars[0], "m", 1);
  starttimeObj.navigate(starttimeObj.calendars[0], "m", -1);
  starttimeObj.changed(starttimeObj.calendars[0]);
};

var cal_starttimeDate_onHideStart = function (
  seao_dateFormat,
  starttimeObj,
  endtimeObj,
  starttime,
  endtime
) {
  var cal_starttime_date;
  var cal_endtime_date;
  // check end date and make it the same date if it's too
  if (seao_dateFormat == "dmy") {
    cal_starttime_date = en4.seaocore.covertdateDmyToMdy(
      scriptJquery(starttime + "-date").value
    );
    cal_endtime_date = en4.seaocore.covertdateDmyToMdy(
      scriptJquery(endtime + "-date").value
    );
  } else {
    cal_starttime_date = document.getElementById(starttime + "-date").value;
    cal_endtime_date = document.getElementById(endtime + "-date").value;
  }

  // check end date and make it the same date if it's too
  endtimeObj.calendars[0].start = new Date(cal_starttime_date);
  // redraw calendar
  endtimeObj.navigate(endtimeObj.calendars[0], "m", 1);
  endtimeObj.navigate(endtimeObj.calendars[0], "m", -1);

  //CHECK IF THE END TIME IS LESS THEN THE START TIME THEN CHANGE IT TO THE START TIME.
  var startdatetime = new Date(cal_starttime_date);
  var enddatetime = new Date(cal_endtime_date);
  if (startdatetime.getTime() > enddatetime.getTime()) {
    scriptJquery(endtime + "-date").val(scriptJquery(starttime + "-date").val());
    scriptJquery("#calendar_output_span_" + endtime + "-date").html(document.getElementById(
      endtime + "-date"
    ).value);
    endtimeObj.changed(endtimeObj.calendars[0]);
  }
};

// START WORK FOR CART RELATED FUNCTIONS FOR OTHER MODULES LIKE SITEMENU AND SITETHEME
function removeCartProduct(cartProductId, index_id, is_array, isOtherModule) {
  if (is_array == 1)
    document.getElementById(
      "sitestoreproduct_notification_" + cartProductId + "_" + index_id
    ).innerHTML =
      '<ul class="notifications_menu"><li><div class="sitestoreproduct_mini_cart_loading"><img src="' +
      en4.core.staticBaseUrl +
      'application/modules/Sitestoreproduct/externals/images/loader.gif" width="20" height="15"  /></div></li></ul>';
  else
    document.getElementById(
      "sitestoreproduct_notification_" + cartProductId
    ).innerHTML =
      '<div class="sr_sitestoreproduct_profile_loading_image" style="height:60px;padding:0px;"></div>';

  var request = scriptJquery.ajax({
    url: en4.core.baseUrl + "sitestoreproduct/product/delete-cart-product",
    method: "GET",
    dataType: "json",
    data: {
      format: "json",
      cartProductId: cartProductId,
      index_id: index_id,
      is_array: is_array,
    },
    success: function (responseJson) {
      var cartProductCountReq = scriptJquery.ajax({
        url:
          en4.core.baseUrl +
          "sitestoreproduct/product/get-cart-products/isOtherModule/" +
          isOtherModule,
        method: "POST",
        data: {
          format: "html",
        },
        success: function (responseHTML) {
          if (
            isOtherModule == 1 &&
            document.getElementById("sitemenu_mini_cart_pulldown_contents")
          )
            document.getElementById(
              "sitemenu_mini_cart_pulldown_contents"
            ).innerHTML = responseHTML;
          else if (
            isOtherModule == 2 &&
            document.getElementById("sitetheme_mini_cart_pulldown_contents")
          )
            document.getElementById(
              "sitetheme_mini_cart_pulldown_contents"
            ).innerHTML = responseHTML;
        },
      });
      // cartProductCountReq.send();
    },
  });
  // request.send();
}

function showCartProductCount(cartProductCount) {
  if (scriptJquery("#main_menu_cart_item_count").length || scriptJquery("#new_item_count").length) {
    if (cartProductCount) {
      if (scriptJquery("#main_menu_cart_item_count").length) {
        if (!scriptJquery("#main_menu_cart_item_count").hasClass("seaocore_pulldown_count"))
          scriptJquery("#main_menu_cart_item_count").addClass("seaocore_pulldown_count");
        scriptJquery("#main_menu_cart_item_count").css( 'display', 'block' );
        scriptJquery("#main_menu_cart_item_count").html(cartProductCount);
      }

      if (scriptJquery("#new_item_count").length) {
        if (!scriptJquery("#new_item_count").hasClass("seaocore_pulldown_count"))
          scriptJquery("#new_item_count").addClass("seaocore_pulldown_count");
        scriptJquery("#new_item_count").css( 'display', 'block' );
        scriptJquery("#new_item_count").html(cartProductCount);
      }
    } else {
      if (scriptJquery("#main_menu_cart_item_count").length)
        scriptJquery("#main_menu_cart_item_count").css( 'display', 'none' );
      if (scriptJquery("#new_item_count").length) scriptJquery("#new_item_count").css( 'display', 'none' );
    }
  }
}
// END WORK FOR CART RELATED FUNCTIONS FOR OTHER MODULES LIKE SITEMENU AND SITETHEME
