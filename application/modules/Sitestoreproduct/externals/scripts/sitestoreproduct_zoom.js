/* $Id: sitestoreproduct_zoom.js 2013-09-02 00:00:00Z SocialEngineAddOns Copyright 2012-2013 BigStep Technologies Pvt. Ltd. $ */

var SitestoreproductZoom = function (options) {
  this.options = {
    classes: {
      sitestoreproductMagnifyRoll: "sitestoreproduct_magnify_search",
      sitestoreproductMagnifyRollImage: "sitestoreproduct_magnify_image",
      sitestoreproductMagnifiedImage: "sitestoreproduct_magnify",
    },
    notShowImageInLightBox: true,
  };

  this.initialize = function (options) {
    this.options = scriptJquery.extend(this.options, options);
    var thisObj = this;

    var parentImage = scriptJquery("#sitestoreproduct_product_image_zoom");
    var originalImage = parentImage;
    var originalImageSize = scriptJquery(originalImage).seaogetSize();

    var largeImageHref = parentImage.attr(
      "href"
    );
    var newPos = parentImage.seaogetPosition(originalImage);

    parentImage.css({ position: "relative", display: "block" });

    if (thisObj.options.notShowImageInLightBox) {
      parentImage.on("click", function (e) {
        e.stopPropagation();
      });
      scriptJquery("#product_profile_picture").on("click", function (e) {
        e.stopPropagation();
      });
    }

    // MAKING THE OUTPUT MAGNIFIED IMAGE
    var largeImage = thisObj.makeImage(largeImageHref, {
      onload: function () {
        var imageCoordinates = scriptJquery("#profile_photo").seaoGetCoordinates();

        // IMAGE PORTION INSIDE THE ROLL
        var rollImage = scriptJquery.crtEle("div", {
          class: thisObj.options.classes.sitestoreproductMagnifyRollImage
        }).css({
            width: originalImageSize.x,
            height: originalImageSize.y,
            top: newPos.x,
            left: newPos.y,
          });

        rollImage.injectSeaoCustom(parentImage);

        var searchMagnify = scriptJquery
          .crtEle("div", {
            class: thisObj.options.classes.sitestoreproductMagnifyRoll,
          })
          .injectSeaoCustom(rollImage);
        searchMagnifySize = searchMagnify.seaogetSize();
        // searchMagnify.fade("hide");

        var sitestoreproductMagnifyImageHeight = 380;
        var sitestoreproductMagnifyImageWidth = 480;

        var sitestoreproductMagnifyImage = scriptJquery.crtEle("div", {
          class: thisObj.options.classes.sitestoreproductMagnifiedImage
        }).css({
            "background-image": "url(" + largeImageHref + ")",
            width: sitestoreproductMagnifyImageWidth,
            height: sitestoreproductMagnifyImageHeight,
            top: imageCoordinates.top,
            left: imageCoordinates.right,
          });

        sitestoreproductMagnifyImage.injectSeaoCustom(document.body);

        var sitestoreproductMagnifyImageSize =
            sitestoreproductMagnifyImage.seaogetSize(),
          searchMagnifySize = searchMagnify.seaogetSize(),
          rollImagePos = rollImage.seaogetPosition();

        rollImage.on("mouseover", function () {
          scriptJquery("#product_profile_magnify_message").css( 'display', 'none' );
          var windowSize = scriptJquery(window).seaogetSize();
          rollImagePos = rollImage.seaogetPosition();
          if (
            Math.abs(originalImageSize.x - (windowSize.x - rollImagePos.x)) >
            searchMagnifySize.x
          ) {
          } else {
            sitestoreproductMagnifyImage.css(
              "left",
              0 - sitestoreproductMagnifyImageSize.x
            );
          }

          searchMagnify.fadeIn();
          sitestoreproductMagnifyImage.fadeIn();
        });

        rollImage.on("mousemove", function (ev) {
          var posX = ev.clientX - searchMagnifySize.x / 2 - rollImagePos.x;
          var posY = ev.clientY - searchMagnifySize.y / 2 - rollImagePos.y;
          searchMagnify.css(
            "top",
            posY.seaolimit(0, originalImageSize.y - searchMagnifySize.y)
          );
          searchMagnify.css(
            "left",
            posX.seaolimit(0, originalImageSize.x - searchMagnifySize.x)
          );
          sitestoreproductMagnifyImage.css(
            "background-position",
            ((posX / (originalImageSize.x - searchMagnifySize.x)) * 100).seaolimit(
              0,
              100
            ) +
              "% " +
              (
                (posY / (originalImageSize.y - searchMagnifySize.y)) *
                100
              ).limit(0, 100) +
              "%"
          );
        });

        rollImage
          .off("mouseout")
          .on("mouseout", function () {
            searchMagnify.fadeOut();
            sitestoreproductMagnifyImage.fadeOut();
            scriptJquery("#product_profile_magnify_message").css( 'display', 'block' );
          });

        rollImage.trigger("mouseout");
      },
    });
  };

  this.makeImage = function (source, properties) {
    properties = scriptJquery.extend(
      {
        onload: function() {},
        onabort: function() {},
        onerror: function() {},
      },
      properties
    );
    var image = new Image();
    var element = scriptJquery(image) || scriptJquery.crtEle("img");
    ["load", "abort", "error"].forEach(function (name) {
      var type = "on" + name;
      var cap = name.toUpperCase();
      if (properties["on" + cap]) properties[type] = properties["on" + cap];
      var event = properties[type];
      delete properties[type];
      image[type] = function () {
        if (!image) return;
        if (!element.parentNode) {
          element.width = image.width;
          element.height = image.height;
        }
        image = image.onload = image.onabort = image.onerror = null;
        // event.delay(1, element, element);
        element.delay(1);
        element.trigger(name, element, 1);
      };
    });
    image.src = element.src = source;
    // if (image && image.complete) image.delay(1).trigger('load');
    return element.attr(properties);
  };

  this.initialize(options);
};
