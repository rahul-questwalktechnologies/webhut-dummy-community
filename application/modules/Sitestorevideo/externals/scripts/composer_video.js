/* $Id: composer_sitestorevideo.js 7244 2010-09-01 01:49:53Z john $ */

Composer.Plugin.SitestoreVideo = function (options) {

  this.__proto__ = Composer.Plugin.Interface;

  this.name = "sitestorevideo";

  this.options = {
    title: "Add Video",
    // Options for the link preview request
    requestOptions: {},
    // Various image filtering options
    imageMaxAspect: 10 / 3,
    imageMinAspect: 3 / 10,
    imageMinSize: 48,
    imageMaxSize: 5000,
    imageMinPixels: 2304,
    imageMaxPixels: 1000000,
    imageTimeout: 5000,
    // Delay to detect links in input
    monitorDelay: 250,
  };

  this.initialize = function (options) {
    this.elements = new Hash(this.elements);
    this.params = new Hash(this.params);
    this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
  };

  this.attach = function () {
    this.__proto__.attach.call(this);
    this.makeActivator();
    return this;
  };

  this.detach = function () {
    this.__proto__.detach.call(this);
    return this;
  };

  this.activate = function () {
    if (this.active) return;
    this.__proto__.activate.call(this);

    this.makeMenu();
    this.makeBody();

    // Generate body contents
    // Generate form

    this.elements.formInput = scriptJquery
    .crtEle("select", {
      id: "compose-sitestorevideo-form-type",
      class: "compose-form-input",
      option: "test"
    })
    .change(this.updateSitestorevideoFields.bind(this))
    .appendTo(this.elements.body);

    var options = 0;

    scriptJquery('#compose-sitestorevideo-form-type').append(scriptJquery.crtEle('option',{
      'value': 0,
    }).html(this._lang('Choose Source')));

    if (this.options.youtubeEnabled == 1) {
      scriptJquery('#compose-sitestorevideo-form-type').append(scriptJquery.crtEle('option',{
        'value': 1,
      }).html(this._lang('YouTube')));
    }

    scriptJquery('#compose-sitestorevideo-form-type').append(scriptJquery.crtEle('option',{
      'value': 2,
    }).html(this._lang('Vimeo')));

    //    if (this.options.allowed == 1){
    //      scriptJquery('#compose-sitestorevideo-form-type').options[options++] = new Option(this._lang('My Computer'), '3');
    //    }
    //link to full composer for now
    //scriptJquery('#compose-sitestorevideo-form-type').options[options++] = new Option('My Computer','3');

    this.elements.formInput = scriptJquery
      .crtEle("input", {
        id: "compose-sitestorevideo-form-input",
        class: "compose-form-input",
        type: "text"
      }).css('display', 'none')
      .appendTo(this.elements.body);

    if (DetectMobileQuick() || DetectIpad()) {
      if (this.options.allowed == 1 && this.options.type != "message") {
        scriptJquery('#compose-sitestorevideo-form-type').append(scriptJquery.crtEle('option',{
          'value': 3,
        }).html(this._lang('My Device')));
      }
      this.elements.previewDescription = scriptJquery
      .crtEle("div", {
        id: "compose-sitestorevideo-upload",
        class: "compose-sitestorevideo-upload"
      }).html(this._lang(
        'To upload a video from your device, please use our <a href="' +
          en4.core.baseUrl +
          'sitestorevideo/create/type/3">full uploader</a>.'
      ))
      .css('display', 'none')
      .appendTo(this.elements.body);
    } else {
      if (this.options.allowed == 1 && this.options.type != "message") {
        scriptJquery('#compose-sitestorevideo-form-type').append(scriptJquery.crtEle('option',{
          'value': 3,
        }).html(this._lang('My Computer')));
      }
      this.elements.previewDescription = scriptJquery
        .crtEle("div", {
          id: "compose-sitestorevideo-upload",
          class: "compose-sitestorevideo-upload"
        }).html(this._lang(
            'To upload a video from your computer, please use our <a href="' +
              en4.core.baseUrl +
              'sitestorevideo/create/type/3">full uploader</a>.'
          ))
        .css('display', 'none')
        .appendTo(this.elements.body);
    }

    this.elements.formSubmit = scriptJquery
      .crtEle("button", {
        id: "compose-sitestorevideo-form-submit",
        class: "compose-form-submit"
      }).html(this._lang("Attach"))
      .click(function (e) {
        e.stopPropagation();
        this.doAttach();
      }.bind(this))
      .css('display', 'none')
      .appendTo(this.elements.body);

    this.elements.formInput.focus();
  };

  this.deactivate = function () {
    // clean video out if not attached
    if (this.params.video_id)
      en4.core.request.send(scriptJquery
        .ajax({
          url: en4.core.basePath + "sitestorevideo/index/delete",
          data: {
            format: "json",
            video_id: this.params.video_id,
          },
        }));
    if (!this.active) return;
    this.__proto__.deactivate.call(this);

    this.request = false;
  };

  // Getting into the core stuff now

  this.doAttach = function (e) {
    var val = this.elements.formInput.value;
    if (!val) {
      return;
    }
    if (!val.match(/^[a-zA-Z]{1,5}:\/\//)) {
      val = "http://" + val;
    }
    this.params.attr("uri", val);
    // Input is empty, ignore attachment
    if (val == "") {
      e.stopPropagation();
      return;
    }

    var sitestorevideo_element = document.getElementById(
      "compose-sitestorevideo-form-type"
    );
    var type = sitestorevideo_element.value;
    // Send request to get attachment
    var options = scriptJquery.extend(
      {
        'data': {
          format: "json",
          uri: val,
          type: type,
        },
        'success': this.doProcessResponse.bind(this),
      },
      this.options.requestOptions
    );

    // Inject loading
    this.makeLoading("empty");

    // Send request
    this.request = scriptJquery.ajax(options);
    en4.core.request.send(this.request);
  };

  this.doProcessResponse = function (responseJSON, responseText) {
    // Handle error
    if (
      (typeof(responseJSON) != "hash" && typeof(responseJSON) != "object") ||
      typeof(responseJSON.src) != "string" ||
      typeof(parseInt(responseJSON.video_id)) != "number"
    ) {
      //this.elements.body.empty();
      if (this.elements.loading) this.elements.loading.remove();
      //this.makeaError(responseJSON.message, 'empty');
      this.makeError(responseJSON.message);

      //compose-video-error
      //ignore test
      this.elements.ignoreValidation = scriptJquery
        .crtEle("a", {
          href: this.params.uri
        }).html(this.params.title)
        .click(function (e) {
          e.stopPropagation();
          self.doAttach(this);
        })
        .appendTo(this.elements.previewTitle);

      return;
      //throw "unable to upload image";
    }

    var title = responseJSON.title || this.params.get("uri").replace("http://", "");

    this.params.attr("title", responseJSON.title);
    this.params.attr("description", responseJSON.description);
    this.params.attr("photo_id", responseJSON.photo_id);
    this.params.attr("video_id", responseJSON.video_id);

    if (responseJSON.src) {
      this.elements.preview = scriptJquery.crtEle('img', {
        'id' : 'compose-sitestorevideo-preview-image',
        'class' : 'compose-preview-image',
        'src' : responseJSON.src,
      }).load(this.doImageLoaded.bind(this));
    } else {
      this.doImageLoaded();
    }

  };

  this.doImageLoaded = function () {
    var self = this;

    if (this.elements.loading) this.elements.loading.remove();
    this.elements.preview.attr("width", '');
    this.elements.preview.attr("height", '');
    this.elements.preview.appendTo(this.elements.body);

    this.elements.previewInfo = scriptJquery
      .crtEle("div", {
        id: "compose-sitestorevideo-preview-info",
        class: "compose-preview-info",
      })
      .appendTo(this.elements.body);

    this.elements.previewTitle = scriptJquery
      .crtEle("div", {
        id: "compose-sitestorevideo-preview-title",
        class: "compose-preview-title",
      })
      .appendTo(this.elements.previewInfo);

    this.elements.previewTitleLink = scriptJquery
      .crtEle("a", {
        href: this.params.uri
      }).html(this.params.title)
      .click(function (e) {
        e.stopPropagation();
        self.handleEditTitle(this);
      })
      .appendTo(this.elements.previewTitle);

    this.elements.previewDescription = scriptJquery
      .crtEle("div", {
        id: "compose-sitestorevideo-preview-description",
        class: "compose-preview-description"
      }).html(this.params.description)
      .click(function (e) {
        e.stopPropagation();
        self.handleEditDescription(this);
      })
      .appendTo(this.elements.previewInfo);
    this.makeFormInputs();
  };

  this.makeFormInputs = function () {
    this.ready();
    this.__proto__.makeFormInputs.call(this,{
      photo_id: this.params.photo_id,
      video_id: this.params.video_id,
      title: this.params.title,
      description: this.params.description
    });
  };

  this.updateSitestorevideoFields = function (element) {
    var sitestorevideo_element = document.getElementById(
      "compose-sitestorevideo-form-type"
    );
    var url_element = document.getElementById(
      "compose-sitestorevideo-form-input"
    );
    var post_element = document.getElementById(
      "compose-sitestorevideo-form-submit"
    );
    var upload_element = document.getElementById(
      "compose-sitestorevideo-upload"
    );
    // clear url if input field on change
    scriptJquery("#compose-sitestorevideo-form-input").val("");

    // If sitestorevideo source is empty
    if (sitestorevideo_element.value == 0) {
      upload_element.style.display = "none";
      post_element.style.display = "none";
      url_element.style.display = "none";
    }

    // If sitestorevideo source is youtube or vimeo
    if (
      sitestorevideo_element.value == 1 ||
      sitestorevideo_element.value == 2
    ) {
      upload_element.style.display = "none";
      post_element.style.display = "block";
      url_element.style.display = "block";
      url_element.focus();
    }

    // if sitestorevideo source is upload
    if (sitestorevideo_element.value == 3) {
      upload_element.style.display = "block";
      post_element.style.display = "none";
      url_element.style.display = "none";
    }
  };
  
  this.handleEditTitle = function (element) {
    element.css("display", "none");
    var input = scriptJquery
      .crtEle("input", {
        type: "text",
        value: htmlspecialchars_decode(element.html().trim())
      }).blur(function () {
        if (input.value.trim() != "") {
          this.params.title = input.value;
          element.attr("html", this.params.title);
          this.setFormInputValue("title", this.params.title);
        }
        element.css("display", "");
        input.remove();
      }.bind(this))
      .appendTo(element, "after");
    input.focus();
  };

  this.handleEditDescription = function (element) {
    element.css("display", "none");
    var input = scriptJquery
      .crtEle("textarea", {
        html: htmlspecialchars_decode(element.html().trim())
      }).blur(function () {
        if (input.value.trim() != "") {
          this.params.description = input.value;
          element.attr("html", this.params.description);
          this.setFormInputValue("description", this.params.description);
        } else {
          this.params.description = "";
          element.attr("html", "");
          this.setFormInputValue("description", "");
        }
        element.css("display", "");
        input.remove();
      }.bind(this))
      .appendTo(element, 'after');
    input.focus();
  };
  this.initialize(options);
};
