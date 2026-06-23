
/* $Id: composer_sitepagevideo.js 7244 2010-09-01 01:49:53Z john $ */


Composer.Plugin.SitepageVideo = function (options) {

  this.__proto__ = new Composer.Plugin.Interface(options)


  this.name = 'sitepagevideo';

  this.options = {
    title : 'Add Video',
    // Options for the link preview request
    requestOptions : {},
    // Various image filtering options
    imageMaxAspect : ( 10 / 3 ),
    imageMinAspect : ( 3 / 10 ),
    imageMinSize : 48,
    imageMaxSize : 5000,
    imageMinPixels : 2304,
    imageMaxPixels : 1000000,
    imageTimeout : 5000,
    // Delay to detect links in input
    monitorDelay : 250
  };

  this.initialize = function (options) {
    this.elements = new Hash(this.elements);
    this.params = new Hash(this.params);
    this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
  }

  this.attach = function() {
    this.__proto__.attach.call(this);
    this.__proto__.makeActivator.call(this);
    return this;
  };

  this.detach = function() {
    this.__proto__.detach.call(this);
    return this;
  };

  this.activate = function() {
    if( this.active ) return;
    this.__proto__.activate.call(this);


    this.__proto__.makeMenu.call(this);
    this.__proto__.makeBody.call(this);

    // Generate body contents
    // Generate form

    this.elements.formInput = scriptJquery.crtEle('select', {
      'id' : 'compose-sitepagevideo-form-type',
      'class' : 'compose-form-input',
      'option' : 'test',
    }).on({
        'change' : this.updatesitepagevideoFields.bind(this)
      }).injectSeaoCustom(this.elements.body);
    var options = 0;
    document.getElementById('compose-sitepagevideo-form-type').options[options++] = new Option(this._lang('Choose Source'), '0');
    if (this.options.youtubeEnabled == 1) {
      document.getElementById('compose-sitepagevideo-form-type').options[options++] = new Option(this._lang('YouTube'), '1');
    }
    document.getElementById('compose-sitepagevideo-form-type').options[options++] = new Option(this._lang('Vimeo'), '2');

    this.elements.formInput = scriptJquery.crtEle('input', {
      'id' : 'compose-sitepagevideo-form-input',
      'class' : 'compose-form-input',
      'type' : 'text',
      'style': 'display:none;'
    }).injectSeaoCustom(this.elements.body);

    if(DetectMobileQuick() || DetectIpad()){
      if (this.options.allowed == 1 && this.options.type != 'message'){
        document.getElementById('compose-sitepagevideo-form-type').options[options++] = new Option(this._lang('My Device'), '3');
      }
      this.elements.previewDescription = scriptJquery.crtEle('div', {
        'id' : 'compose-sitepagevideo-upload',
        'class' : 'compose-sitepagevideo-upload',
        'style': 'display:none;'
      }).html(this._lang('To upload a video from your device, please use our <a href="'+en4.core.baseUrl+ videoRouteURL + '/create/'+en4.core.subject.id+'/type/3">full uploader</a>.')).injectSeaoCustom(this.elements.body);
    }
    else{
      if (this.options.allowed == 1 && this.options.type != 'message'){
        document.getElementById('compose-sitepagevideo-form-type').options[options++] = new Option(this._lang('My Computer'), '3');
      }
      this.elements.previewDescription = scriptJquery.crtEle('div', {
        'id' : 'compose-sitepagevideo-upload',
        'class' : 'compose-sitepagevideo-upload',
        'style': 'display:none;'
      }).html(this._lang('To upload a video from your device, please use our <a href="'+en4.core.baseUrl+ videoRouteURL + '/create/'+en4.core.subject.id+'/type/3">full uploader</a>.')).injectSeaoCustom(this.elements.body);
    }


    this.elements.formSubmit = scriptJquery.crtEle('button', {
      'id' : 'compose-sitepagevideo-form-submit',
      'class' : 'compose-form-submit',
      'style': 'display:none;'
    }).html(this._lang('Attach')).on({
        'click' : function(e) {
          e.stopPropagation();
          this.doAttach();
        }.bind(this)
      }).injectSeaoCustom(this.elements.body);

    this.elements.formInput.focus();
  };

  this.deactivate = function() {
    // clean video out if not attached
    if (this.params.video_id)
      scriptJquery.ajax({
        url: en4.core.basePath + 'sitepagevideo/index/delete',
        data: {
          method:'post',
          format: 'json',
          video_id: this.params.video_id
        }
      });
    if( !this.active ) return;
    this.__proto__.deactivate.call(this);

    this.request = false;
  };



  // Getting into the core stuff now

  this.doAttach = function(e) {
    var val = scriptJquery(this.elements.formInput).val();
    if( !val )
    {
      return;
    }
    if( !val.match(/^[a-zA-Z]{1,5}:\/\//) )
    {
      val = 'http://' + val;
    }
    this.params.set('uri', val)
    // Input is empty, ignore attachment
    if( val == '' ) {
      e.stopPropagation();
      return;
    }

    var sitepagevideo_element = document.getElementById("compose-sitepagevideo-form-type");
    var type = sitepagevideo_element.value;
    // Send request to get attachment
    var options = scriptJquery.extend({
      'dataType':'json',
      'method':'post',
      'data' : {
        'format' : 'json',
        'uri' : val,
        'type': type
      },
      'success' : this.doProcessResponse.bind(this)
    }, this.options.requestOptions);

    // Inject loading
    this.__proto__.makeLoading.call(this, 'empty');

    // Send request
    this.request = scriptJquery.ajax(options);
  };

  this.doProcessResponse = function(responseJSON, responseText) {
    // Handle error
    if( (typeof (responseJSON) != 'hash' && typeof (responseJSON) != 'object') || typeof (responseJSON.src) != 'string' || typeof (parseInt(responseJSON.video_id)) != 'number' ) {
      //this.elements.body.empty();
      if( this.elements.loading ) this.elements.loading.remove();
      //this.makeaError(responseJSON.message, 'empty');
      this.makeError(responseJSON.message);

      //compose-video-error
      //ignore test
      this.elements.ignoreValidation = scriptJquery.crtEle('a', {
        'href' : this.params.uri
      }).html(this.params.title).on({
          'click' : function(e) {
            e.stopPropagation();
            self.doAttach(this);
          }
        }).injectSeaoCustom(this.elements.previewTitle);

      return;
    //throw "unable to upload image";
    }

    var title = responseJSON.title || this.params.get('uri').replace('http://', '');


    this.params.set('title', responseJSON.title);
    this.params.set('description', responseJSON.description);
    this.params.set('photo_id', responseJSON.photo_id);
    this.params.set('video_id', responseJSON.video_id);
    this.elements.preview = scriptJquery.crtEle('img', {
      'src': responseJSON.src,
      'id' : 'compose-sitepagevideo-preview-image',
      'class' : 'compose-preview-image',      
    }).on('load', this.doImageLoaded.bind(this));
  };

  this.doImageLoaded = function() {
    var self = this;

    if( this.elements.loading ) this.elements.loading.remove();
    this.elements.preview.attr('width', '');
    this.elements.preview.attr('height', '');
    this.elements.preview.injectSeaoCustom(this.elements.body);

    this.elements.previewInfo = scriptJquery.crtEle('div', {
      'id' : 'compose-sitepagevideo-preview-info',
      'class' : 'compose-preview-info'
    }).injectSeaoCustom(this.elements.body);

    this.elements.previewTitle = scriptJquery.crtEle('div', {
      'id' : 'compose-sitepagevideo-preview-title',
      'class' : 'compose-preview-title'
    }).injectSeaoCustom(this.elements.previewInfo);

    this.elements.previewTitleLink = scriptJquery.crtEle('a', {
      'href' : this.params.uri
    }).html(this.params.title).on({
        'click' : function(e) {
          e.stop();
          self.handleEditTitle(this);
        }
      }).injectSeaoCustom(this.elements.previewTitle);

    this.elements.previewDescription = scriptJquery.crtEle('div', {
      'id' : 'compose-sitepagevideo-preview-description',
      'class' : 'compose-preview-description'
    }).html(this.params.description).on({
        'click' : function(e) {
          e.stopPropagation();
          self.handleEditDescription(this);
        }
      }).injectSeaoCustom(this.elements.previewInfo);
    this.makeFormInputs();
  };

  this.makeFormInputs = function() {
    this.__proto__.ready.call(this);
    this.__proto__.makeFormInputs.call(this, {
      'photo_id' : this.params.photo_id,
      'video_id' : this.params.video_id,
      'title' : this.params.title,
      'description' : this.params.description
    });
  };

  this.updatesitepagevideoFields = function(element) {
    var sitepagevideo_element = document.getElementById("compose-sitepagevideo-form-type");
    var url_element = document.getElementById("compose-sitepagevideo-form-input");
    var post_element = document.getElementById("compose-sitepagevideo-form-submit");
    var upload_element = document.getElementById("compose-sitepagevideo-upload");
    // clear url if input field on change
    scriptJquery('#compose-sitepagevideo-form-input').val("");

    // If sitepagevideo source is empty
    if (sitepagevideo_element.value == 0)
    {
      upload_element.style.display = "none";
      post_element.style.display = "none";
      url_element.style.display = "none";
    }

    // If sitepagevideo source is youtube or vimeo
    if (sitepagevideo_element.value == 1 || sitepagevideo_element.value == 2)
    {
      upload_element.style.display = "none";
      post_element.style.display = "block";
      url_element.style.display = "block";
      scriptJquery(url_element).focus();
    }

    // if sitepagevideo source is upload
    if (sitepagevideo_element.value == 3)
    {
      upload_element.style.display = "block";
      post_element.style.display = "none";
      url_element.style.display = "none";
    }
  };

  this.handleEditTitle = function(element) {
    element.css('display', 'none');
    var input = scriptJquery.crtEle('input', {
      'type' : 'text'
    }).val(htmlspecialchars_decode(element.html().trim())).on({
        'blur' : function() {
          if( input.val().trim() != '' ) {
            this.params.title = input.val();
            element.html(this.params.title);
            this.setFormInputValue('title', this.params.title);
          }
          element.css('display', '');
          input.remove();
        }.bind(this)
      }).injectSeaoCustom(element, 'after');
    input.focus();
  };

  this.handleEditDescription = function(element) {
    element.css('display', 'none');
    var input = scriptJquery.crtEle('textarea', {
      'html' : htmlspecialchars_decode(element.html().trim()),
      'events' : {
        'blur' : function() {
          if( input.value.trim() != '' ) {
            this.params.description = input.value;
            element.set('html', this.params.description);
            this.setFormInputValue('description', this.params.description);
          }
          else{
            this.params.description = '';
            element.set('html', '');
            this.setFormInputValue('description', '');
          }
          element.css('display', '');
          input.destroy();
        }.bind(this)
      }
    }).html(htmlspecialchars_decode(element.html().trim())).on({
        'blur' : function() {
          if( input.val().trim() != '' ) {
            this.params.description = input.val();
            element.html(this.params.description);
            this.setFormInputValue('description', this.params.description);
          }
          else{
            this.params.description = '';
            element.html('');
            this.setFormInputValue('description', '');
          }
          element.css('display', '');
          input.remove();
        }.bind(this)
      }).injectSeaoCustom(element, 'after');
    input.focus();
  }

  this.initialize(options);
};
