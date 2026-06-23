
/* $Id: composer_video.js 6590 2014-01-02 00:00:00Z SocialEngineAddOns Copyright 2013-2014 BigStep Technologies Pvt. Ltd. $ */

Composer.Plugin.Siteevent = function (options) {

  this.__proto__ = new Composer.Plugin.Interface(options)

  this.name = 'siteevent';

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

  this.initialize = function(options) {
    this.elements = new Hash(this.elements);
    this.params = new Hash(this.params);
    this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
  };

  this.attach = function() {
    this.__proto__.attach.call(this);
    this.makeActivator();
    return this;
  };

  this.detach = function() {
    this.__proto__.detach.call(this);
    return this;
  };

  this.activate = function() {
    if( this.active ) return;
    this.__proto__.activate.call(this);

    this.makeMenu();
    this.makeBody();

    // Generate body contents
    // Generate form

    this.elements.formInput = scriptJquery.crtEle('select', {
      'id' : 'compose-siteevent_video-form-type',
      'class' : 'compose-form-input',
      'option' : 'test'
    }).change(this.updateSiteeventvideoFields.bind(this)).appendTo(this.elements.body);

    var options = 0;

    scriptJquery('#compose-siteevent_video-form-type').append(scriptJquery.crtEle('option',{
      'value': 0,
    }).html(this._lang('Choose Source')));

    if (this.options.youtubeEnabled == 1) {
      scriptJquery('#compose-siteevent_video-form-type').append(scriptJquery.crtEle('option',{
        'value': 1,
      }).html(this._lang('YouTube')));
    }

    scriptJquery('#compose-siteevent_video-form-type').append(scriptJquery.crtEle('option',{
      'value': 2,
    }).html(this._lang('Vimeo')));

    scriptJquery('#compose-siteevent_video-form-type').append(scriptJquery.crtEle('option',{
      'value': 3,
    }).html(this._lang('My Computer')));

    
    //link to full composer for now
    this.elements.formInput = scriptJquery.crtEle('input', {
      'id': 'compose-siteevent_video-form-input',
      'class': 'compose-form-input',
      'type': 'text'
    }).css('display','none').appendTo(this.elements.body);

    this.elements.previewDescription = scriptJquery.crtEle('div', {
      'id' : 'compose-siteevent_video-upload',
      'class' : 'compose-siteevent_video-upload',
    }).css('display','none').appendTo(this.elements.body).html(this._lang('To upload a video from your computer, please use our full uploader.'));

    this.elements.formSubmit = scriptJquery.crtEle('button', {
      'id' : 'compose-siteevent_video-form-submit',
      'class' : 'compose-form-submit'
    }).html(this._lang('Attach'))
    .css('display','none')
    .click(function(e) {
      e.preventDefault();
      this.doAttach();
    }.bind(this)).appendTo(this.elements.body);
    this.elements.formInput.focus();
  };

  this.deactivate = function() {
    // clean video out if not attached
    if (this.params.video_id)
      en4.core.request.send(scriptJquery.ajax({
        url: en4.core.basePath + 'siteevent/video/delete',
        dataType:'json',
        data: {
          format: 'json',
          video_id: this.params.video_id
        }
      }));
    if( !this.active ) return;
    this.__proto__.deactivate.call(this);
    
    this.request = false;
  };


  // Getting into the core stuff now

  this.doAttach = function(e) {
    var val = this.elements.formInput.val();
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
      e.preventDefault();
      return;
    }
    
    var siteevent_video_element = document.getElementById("compose-siteevent_video-form-type");
    var type = siteevent_video_element.value;
    // Send request to get attachment
    var options = scriptJquery.extend({
      'data' : {
        'format' : 'json',
        'uri' : val,
        'type': type
      },
      'dataType':'json',
      'success' : this.doProcessResponse.bind(this)
    }, this.options.requestOptions);

    // Inject loading
    this.makeLoading('empty');

    // Send request
    this.request = scriptJquery.ajax(options);
    en4.core.request.send(this.request);
  };

  this.doProcessResponse = function(responseJSON, responseText) {
    // Handle error
    if( (typeof(responseJSON) != 'hash' && typeof(responseJSON) != 'object') || typeof(responseJSON.src) != 'string' || typeof(parseInt(responseJSON.video_id)) != 'number' ) {
      //this.elements.body.empty();
      if( this.elements.loading ) this.elements.loading.remove();
      //this.makeaError(responseJSON.message, 'empty');
      this.makeError(responseJSON.message);

      //compose-video-error
      //ignore test
      this.elements.ignoreValidation = scriptJquery.crtEle('a', {
        'href' : this.params.uri
      }).html(this.params.title)
      .click(function (e) {
        e.preventDefault();
        self.doAttach(this);
      })
      .appendTo(this.elements.previewTitle);
      
      return;
    //throw "unable to upload image";
    }

    var title = responseJSON.title || this.params.children('uri').replace('http://', '');
    

    this.params.set('title', responseJSON.title);
    this.params.set('description', responseJSON.description);
    this.params.set('photo_id', responseJSON.photo_id);
    this.params.set('video_id', responseJSON.video_id);

    if (responseJSON.src) {
      this.elements.preview = scriptJquery.crtEle('img', {
        'id' : 'compose-siteevent_video-preview-image',
        'class' : 'compose-preview-image',
        'src' : responseJSON.src,
      }).load(this.doImageLoaded.bind(this));
    } else {
      this.doImageLoaded();
    }

  };

  this.doImageLoaded = function() {
    var self = this;

    if( this.elements.loading ) this.elements.loading.remove();
    this.elements.preview.attr('width', '');
    this.elements.preview.attr('height', '');
    this.elements.preview.appendTo(this.elements.body);

    this.elements.previewInfo = scriptJquery.crtEle('div', {
      'id' : 'compose-siteevent_video-preview-info',
      'class' : 'compose-preview-info'
    }).appendTo(this.elements.body);

    this.elements.previewTitle = scriptJquery.crtEle('div', {
      'id' : 'compose-siteevent_video-preview-title',
      'class' : 'compose-preview-title'
    }).appendTo(this.elements.previewInfo);

    this.elements.previewTitleLink = scriptJquery.crtEle('a', {
      'href' : this.params.uri
    }).html(this.params.title)
    .click(function(e){
      e.preventDefault();
      self.handleEditTitle(this);
    })
    .appendTo(this.elements.previewTitle);

    this.elements.previewDescription = scriptJquery.crtEle('div', {
      'id' : 'compose-siteevent_video-preview-description',
      'class' : 'compose-preview-description'
    }).html(this.params.description)
    .click(function(e){
      e.preventDefault();
      self.handleEditDescription(this);
    })
    .appendTo(this.elements.previewInfo);
    this.makeFormInputs();
  };

  this.makeFormInputs = function() {
    this.ready();
    this.__proto__.makeFormInputs.call(this,{
      'photo_id' : this.params.photo_id,
      'video_id' : this.params.video_id,
      'title' : this.params.title,
      'description' : this.params.description
    });
  };

  this.updateSiteeventvideoFields = function(element) {
    var siteevent_video_element = document.getElementById("compose-siteevent_video-form-type");
    var url_element = document.getElementById("compose-siteevent_video-form-input");
    var post_element = document.getElementById("compose-siteevent_video-form-submit");
    var upload_element = document.getElementById("compose-siteevent_video-upload");
    // clear url if input field on change
    scriptJquery('#compose-siteevent_video-form-input').val("");

    // If siteevent_video source is empty
    if (siteevent_video_element.value == 0)
    {
      upload_element.setAttribute('style','display:none');
      post_element.setAttribute('style','display:none');
      url_element.setAttribute('style','display:none');
    }

    // If siteevent_video source is youtube or vimeo
    if (siteevent_video_element.value == 1 || siteevent_video_element.value == 2)
    {
      upload_element.setAttribute('style','display:none');
      post_element.setAttribute('style','display:block');
      url_element.setAttribute('style','display:block');
      url_element.focus();
    }

    // if siteevent_video source is upload
    if (siteevent_video_element.value == 3)
    {
      upload_element.setAttribute('style','display:block');
      post_element.setAttribute('style','display:none');
      url_element.setAttribute('style','display:none');
    }
  };
  
  this.handleEditTitle = function(element) {
    element.css('display', 'none');
    var input = scriptJquery.crtEle('input', {
      'type' : 'text',
      // 'value' : htmlspecialchars_decode(element.children('html').trim())
    }).val(htmlspecialchars_decode(element.children('html').trim())).blur(function(e) {
      if( input.val().trim() != '' ) {
        this.params.title = input.val();
        element.html(this.params.title);
        this.setFormInputValue('title', this.params.title);
      }
      element.css('display', '');
      input.remove();
    }).bind(this)
    .appendTo(element, 'after');
    input.focus();
  };

  this.handleEditDescription = function(element) {
    element.css('display', 'none');
    var input = scriptJquery.crtEle('textarea', {
      // 'html' : htmlspecialchars_decode(element.children('html').trim())
    }).html(htmlspecialchars_decode(element.children('html').trim())).blur(function(e){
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
    }).bind(this)
    .appendTo(element, 'after');
    input.focus();
  }
}