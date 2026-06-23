/* $Id: core.js 2017-05-15 00:00:00Z SocialEngineAddOns Copyright 2017-2018 BigStep Technologies Pvt.Ltd. $ */
var GifPlayerScops = Array();
var GifPlayer = function(element = null, options = {}){
  this.previewElement = null;
  this.options = {
    wait: false,
  };
  this.duration = 60000;
  this.durationLoaded = false;
  this.activeTime = 0;
  this.animationLoaded = false;
  this.isImgTag = true;
  this.gifSrc = '';
  this.src = '';
  this.scrollPlay = false;
  this.isActive = false;
  this.initialize = function (element, options) {
    this.options = scriptJquery.extend(this.options, options);
    this.previewElement = element;
    this.isImgTag = this.previewElement.prop('tagName').toLowerCase() === 'img';
    // this.options = options;
  };
  this.activate = function () {
    var self = this;
    if (this.previewElement.get(0).offsetWidth === 0) {
      setTimeout(function () {
        self.activate();
      }, 100);
    } else {
      self.gifSrc = self.previewElement.attr('data-gif-src');
      self.src = self.previewElement.attr('data-src');
      self.duration = self.previewElement.attr('data-duration');
      self.scrollPlay = self.previewElement.attr('data-gif-scroll-play') == 1;
      self.wrap();
      self.addControl();
      self.addEvents();
      if (self.scrollPlay) {
        self.scrollHandler();
      }
    }
  };
  this.wrap = function () {
    this.previewElement.parent().addClass('sitegif_player_wapper');
    this.previewElement.css('cursor', 'pointer');
  };
  this.addControl = function () {
    this.playElement = scriptJquery.crtEle('ins', {
      class: 'sitegifplayer_play'
    }).html('GIF').injectSeaoCustom(this.previewElement, 'after');
    this.stopElement = scriptJquery.crtEle('ins', {
      class: 'sitegifplayer_stop'
    }).html('GIF').injectSeaoCustom(this.previewElement, 'after');

  };
  this.addEvents = function () {
    if (this.previewElement.attr('data-action') === 'click') {
      this.previewElement.addClass('sitegif_player_button_action');
      // CUSTOM WORK STARTS HERE
      this.previewElement.on('click', function(e) {
        if(this.previewElement.attr('data-sitegifplayer-stop')) {
          this.previewElement.removeAttr('data-sitegifplayer-stop');
          this.stopGif();
        } else {
          this.previewElement.attr('data-sitegifplayer-stop', true);
          this.loadAnimation();
        }
        e.preventDefault();
        e.stopPropagation();
      }.bind(this));
      // CUSTOM WORK ENDS HERE
      this.playElement.on('click', function (e) {
        this.loadAnimation();
        e.preventDefault();
        e.stopPropagation();
      }.bind(this));
      this.stopElement.on('click', function (e) {
        this.stopGif();
        e.preventDefault();
        e.stopPropagation();
      }.bind(this));
    } else {
      this.previewElement.on('mouseover', function (e) {
        this.loadAnimation();
        e.preventDefault();
        e.stopPropagation();
      }.bind(this));
    }
    if (this.scrollPlay) {
      window.addEventListener('scroll', this.scrollHandler.bind(this));
    }
  };
  this.loadAnimation = function () {
    if (this.isActive) {
      return;
    }
    this.isActive = true;
    this.playElement.hide();
    this.stopElement.addClass('sitegifplayer_spinner');
    if (!this.animationLoaded) {
      this.loadGif();
    } else {
      this.showGif();
    }
  };
  this.downloadFile = function (url, success) {
    var xhr = new XMLHttpRequest();
    if (url.indexOf('http://') === 0 || url.indexOf('https://') === 0)
    {
      url = en4.core.baseUrl + 'gif.php?u=' + encodeURIComponent(url);
    }
    xhr.open('GET', url, true);
    xhr.responseType = "arraybuffer";
    xhr.onreadystatechange = function () {
      if (xhr.readyState == 4) {
        success(xhr.response);
      }
    };
    xhr.send(null);
  };
  this.loadGif = function () {
    var img = new Image();
    img.onload = function () {
      this.animationLoaded = true;
      this.showGif();
    }.bind(this);
    img.src = this.gifSrc;
    if (this.durationLoaded) {
      return;
    }
    this.activeTime = (new Date()).getTime();
    this.downloadFile(this.gifSrc, function (data) {
      var d = new Uint8Array(data);
      var bin = ''
      var duration = 0
      for (var i = 0; i < d.length; i++) {
        //bin += String.fromCharCode( d[i] )
        bin += String.fromCharCode(d[i])
        // Find a Graphic Control Extension hex(21F904__ ____ __00)
        if (d[i] == 0x21
                && d[i + 1] == 0xF9
                && d[i + 2] == 0x04
                && d[i + 7] == 0x00) {
          // Swap 5th and 6th bytes to get the delay per frame
          var delay = (d[i + 5] << 8) | (d[i + 4] & 0xFF)

          // Should be aware browsers have a minimum frame delay 
          // e.g. 6ms for IE, 2ms modern browsers (50fps)
          duration += delay < 2 ? 10 : delay
        }
      }
      duration = (duration / 100.0) * 1000;
      var temp = this.duration;
      this.duration = duration > this.duration ? duration : this.duration;
      if (((new Date()).getTime() - this.activeTime) < temp) {
        setTimeout(this.stopGif.bind(this), temp - ((new Date()).getTime() - this.activeTime));
      }
    }.bind(this));
  };
  this.showGif = function () {
    if (!this.isActive) {
      return;
    }
    this.stopElement.removeClass('sitegifplayer_spinner');
    this.setSrc(this.gifSrc);
    this.activeTime = (new Date()).getTime();
    if (this.durationLoaded) {
      setTimeout(this.stopGif.bind(this), this.duration);
    }
    this.previewElement.addClass('sitegif_player_active');
  };
  this.stopGif = function () {
    this.setSrc(this.src);
    this.stopElement.removeClass('sitegifplayer_spinner');
    this.previewElement.removeClass('sitegif_player_active');
    this.playElement.show();
    this.isActive = false;
  };
  this.setSrc = function (src) {
    if (this.isImgTag) {
      this.previewElement.attr('src', src);
    } else {
      this.previewElement.css('backgroundImage', 'url("' + src + '")')
    }
  };
  this.scrollHandler = function () {
    if (this.isElementInView()) {
      this.loadAnimation();
    } else if (this.isActive) {
      this.stopGif();
    }
  };
  this.isElementInView = function () {
    var pageTop = window.getScroll().y;
    var pageBottom = pageTop + window.seaogetSize().y - 100;
    var coordinates = this.previewElement.seaoGetCoordinates();
    var elementTop = coordinates.top;
    var elementBottom = coordinates.bottom;
    var fullyInView = true;
    if (fullyInView === true) {
      return ((pageTop < elementTop) && (pageBottom > elementBottom));
    } else {
      return ((elementTop <= pageBottom) && (elementBottom >= pageTop));
    }
  };

  this.initialize(element, options);
};

var gifFunction = function () {
  scriptJquery('.sitegif_player_init').each(function (index, el) {
    el = scriptJquery(el);
    GifPlayerScops[el] = new GifPlayer(el, {});
    GifPlayerScops[el].activate();
    el.removeClass('sitegif_player_init');
  });
  setTimeout(function () {
    gifFunction();
  }, 500);

};


window.addEventListener('DOMContentLoaded', function() {
  gifFunction();
  en4.sitegifplayer.isDomReady = true;
  en4.sitegifplayer.setDomElements();
});

en4.sitegifplayer = {
  headerElement : 'global_header',
  footerElement : 'global_footer',
  contentElement : 'global_content',
  contentWrapperElement : 'global_wrapper',

  isDomElementSet : false,
  isDomReady : false,

  setDomElements: function() {
    this.headerElement = scriptJquery('#se-header').length ? 'se-header' : 'global_header';
    this.footerElement = scriptJquery('#se-footer').length ? 'se-footer' : 'global_footer';
    this.contentElement = scriptJquery('#se-content').length ? 'se-content' : 'global_content';
    this.contentWrapperElement = scriptJquery('#se-main').length ? 'se-main' : 'global_wrapper';
    this.isDomElementSet = true;
  },

  // setLayoutWidth: function(elementId, width) {
  //   var layoutColumn = null;
  //   if (scriptJquery(elementId).getParent('.layout_left')) {
  //     layoutColumn = scriptJquery(elementId).getParent('.layout_left');
  //   } else if (scriptJquery(elementId).getParent('.layout_right')) {
  //     layoutColumn = scriptJquery(elementId).getParent('.layout_right');
  //   } else if (scriptJquery(elementId).getParent('.layout_middle')) {
  //     layoutColumn = scriptJquery(elementId).getParent('.layout_middle');
  //   }
  //   if (layoutColumn) {
  //     layoutColumn.css('width', width);
  //   }
  //   scriptJquery(elementId).remove();
  // },
  // load multiple assets and run callback function on successful loading
  // Example - en4.seaocore.loadAssets([{type: 'javascript, src : 'script.js'} ], callback,{prependPath : en4.core.staticBaseUrl + 'required-path/'});
  // loadAssets: function (assetsArray, callback, options) {
  //   assetIndex = 0;
  //   assetCount = assetsArray.length;
  //   prependPath = options && options.prependPath ? options.prependPath : '';
  //   assetsArray.each(function(asset) {
  //     Asset[asset.type](prependPath + asset.src, {
  //       onLoad : function() {
  //         if (++assetIndex == assetCount && typeof callback =='function') {
  //           callback();
  //         }
  //       }
  //     })
  //   })
  // },
  getDomElements: function(element) {
    if( !this.isDomElementSet || !this.isDomReady) {
      this.setDomElements();
    }
    if( element == 'header' ) {
      return this.headerElement;
    } else if( element == 'footer' ) {
      return this.footerElement;
    } else if( element == 'content' ) {
      return this.contentElement;
    } else if( element == 'contentWrapper' ) {
      return this.contentWrapperElement;
    }
  }
};
