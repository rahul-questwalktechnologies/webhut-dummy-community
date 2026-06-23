
Composer.Plugin.SitepageMusic = function(options){

  this.__proto__ = new Composer.Plugin.Interface(options);

  this.name = 'sitepagemusic';

  this.options = {
    title : 'Add Music',
    lang : {},
    requestOptions : false,
    fancyUploadEnabled : true,
    fancyUploadOptions : {},
    debug : ('en4' in window && en4.core.environment == 'production' ? false : true )
  }

  this.initialize = function(options) {
    this.elements = new Hash(this.elements);
    this.params = new Hash(this.params);
    this.__proto__.initialize.call(this, scriptJquery.extend(options, this.__proto__.options));
  }

  this.attach = function() {
    this.__proto__.attach.call(this);
    this.__proto__.makeActivator.call(this);
    return this;
  }

  this.detach = function() {
    this.__proto__.attach.call(this);
    return this;
  }

  this.activate = function() {
    if( this.active ) return;
    this.__proto__.activate.call(this);

    this.__proto__.makeMenu.call(this);
    this.__proto__.makeBody.call(this);

    // Generate form
    var fullUrl = this.options.requestOptions.url;
    this.elements.form = scriptJquery.crtEle('form', {
      'id' : 'compose-sitepagemusic-form',
      'class' : 'compose-form',
      'method' : 'post',
      'action' : fullUrl,
      'enctype' : 'multipart/form-data'
    }).injectSeaoCustom(this.elements.body);

    this.elements.formInput = scriptJquery.crtEle('input', {
      'id' : 'compose-sitepagemusic-form-input',
      'class' : 'compose-form-input',
      'type' : 'file',
      'name' : 'Filedata',
      'events' : {
        'change' : this.doRequest.bind(this)
      }
    }).injectSeaoCustom(this.elements.form);

    // Try to init fancyupload
    if( this.options.fancyUploadEnabled && this.options.fancyUploadOptions ) {
          this.elements.formFancyContainer = scriptJquery.crtEle('div', {
          }).injectSeaoCustomSeaoCustom(this.elements.body);

          this.elements.scrollContainer = scriptJquery.crtEle('div', {
            'id':'dropzoneMusicAudioFileEleAccessVarElement',
            'class': 'dropzone',
          })
          .css({
            'width' : this.elements.body.width() + 'px',
          }).appendTo(this.elements.formFancyContainer);

          // This is the browse button
          this.elements.formFancyFile = scriptJquery.crtEle('a', {
            'href': 'javascript:void(0);',
            'id': 'compose-sitepagemusic-form-fancy-file',
            'class': 'buttonlink',
            'html': this._lang('Select File')
          }).injectSeaoCustomSeaoCustom(this.elements.formFancyContainer);


          // This is the list
          this.elements.formFancyList = scriptJquery.crtEle('div', {
          }).injectSeaoCustomSeaoCustom(this.elements.formFancyContainer);

          //process
          this.elements.process = scriptJquery.crtEle('div', {
            'class': 'progress',
          }).injectSeaoCustomSeaoCustom(this.elements.formFancyContainer);

          this.elements.processBar = scriptJquery.crtEle('div', {
            'class': 'progress-bar progress-bar-primary',
            'role':'progressbar',
            'data-dz-uploadprogress':'',
          }).injectSeaoCustomSeaoCustom(this.elements.process);

          this.elements.processText = scriptJquery.crtEle('span', {
            'class': 'progress-text',
          }).injectSeaoCustomSeaoCustom(this.elements.processBar);

          // This is the browse button
          this.elements.errorMessage = scriptJquery.crtEle('div', {
            'class' : 'error-message',
          }).appendTo(this.elements.formFancyContainer);

          this.elements.successMessage = scriptJquery.crtEle('div', {
            'class' : 'success-message',
          }).appendTo(this.elements.formFancyContainer);

          this.elements.selectHiddenId = scriptJquery.crtEle('input', {
            'type' : 'hidden',
            'id' : 'hidden_id',
            'value' : '',
          });

          var composerInstance = this;
          var uploadedPhotoId = "";
          var isImageUploaded = false;
          var myDropzone = new Dropzone("#dropzoneMusicAudioFileEleAccessVarElement", {
            url: this.options.requestOptions.url, 
            dataType:'json',
            parallelUploads : true,
            uploadMultiple : false,
            maxFiles : 1,
            acceptedFiles : 'audio/*',
            autoProcessQueue : true,
            addRemoveLinks: false,
            success: function(file,response ) {
              file.song_id = response.song_id;
              uploadedAudioId = response.song_id;
              composerInstance.doProcessResponse(response, file);
              composerInstance.elements.selectHiddenId.val(response.song_id);
              composerInstance.elements.selectHiddenId.appendTo(scriptJquery('.dz-image-preview'));
            },
            uploadprogress: function( file, progress, bytesSent ) {
              if (file.previewElement) {
                var progressElement = file.previewElement.querySelector("[data-dz-uploadprogress]");
                progressElement.style.width = progress + "%";
                if ( progressElement.querySelector(".progress-text") ) {
                  progressElement.querySelector(".progress-text").textContent = progress + "%";
                }
              }
            },

          });

        myDropzone.on("addedfiles", function(files) {

          var isInValid = false;
          var imageFileElement = 'dropzoneMusicAudioFileEleAccessVarElement';
          var temp = jQuery('#' + imageFileElement )[0].nextElementSibling;
            // temp.innerHTML = "";
            // var buttonId = '<?php echo $dropzoneVar . "UploadBtn" ?>';
            var objFiles = this.files; // get the files of this objects
            for( i=0; i < objFiles.length; i++ ) {
              if ( this.options.maxFilesize < objFiles[i].size/ ( 1024 * 1024 ) ) {
                temp.innerHTML = 'Max File Size which is allowed is ' + this.options.maxFilesize ;
                isInValid = true;
              }
              if( objFiles[i].type.indexOf( 'audio/' ) == -1 ) {
                temp.innerHTML = 'Only Audio files are allowed';
                isInValid = true;
              }

              if ( this.options.maxFiles < objFiles.length ) {
                temp.innerHTML = `Only ${this.options.maxFiles} file is allowed`;
                isInValid = true;
              }
            }
          });

        myDropzone.on("removedfile", function(file) {
          audio_id = file.song_id;
              // el.remove();
              if (audio_id) {
                composerInstance.removePhoto(audio_id);
                request = scriptJquery.ajax({
                  'format': 'json',
                  'url': en4.core.baseUrl + 'sitepagemusic/remove-song',
                  'data': { isajax : 1, song_id : audio_id, },
                  'success': function (responseJSON) {return false; }
                });
              }
              var isInValid = false;
              var imageFileElement = 'dropzoneMusicAudioFileEleAccessVarElement';
              var temp = jQuery('#' + imageFileElement )[0].nextElementSibling;
              temp.innerHTML = "";
            // var buttonId = '<?php echo $dropzoneVar . "UploadBtn" ?>';

            var objFiles = this.files; // get the files of this objects
            for( i=0; i < objFiles.length; i++ ) {
              if ( this.options.maxFilesize < objFiles[i].size/ ( 1024 * 1024 ) ) {
                temp.innerHTML = '<?php echo $this->translate("Max File Size which is allow is %s", $maxFilesize ) ?>';
                isInValid = true;
              }
              if( objFiles[i].type.indexOf( 'audio/' ) == -1 ) {
                temp.innerHTML = '<?php echo $this->translate("Only Audio files are allowed" ) ?>';
                isInValid = true;
              }
              if ( this.options.maxFiles < objFiles.length ) {
                temp.innerHTML = '<?php echo $this->translate("Only %s files are allowed", $maxFiles ) ?>';
                isInValid = true;
              }
            }
          });

      }
  }

  this.deactivate = function() {
    if (this.params.song_id)
      new Request.JSON({
        url: en4.core.basePath + '/sitepagemusic/remove-song',
        data: {
          format: 'json',
          song_id: this.params.song_id
        }
      });
    if( !this.active ) return;
    this.parent();
  }

  this.doRequest = function() {
    this.elements.iframe = new IFrame({
      'name' : 'composeMusicFrame',
      'src' : 'javascript:false;',
      'styles' : {
        'display' : 'none'
      },
      'events' : {
        'load' : function() {
          this.doProcessResponse(window._composeMusicResponse);
          window._composeMusicResponse = false;
        }.bind(this)
      }
    }).injectSeaoCustom(this.elements.body);

    window._composeMusicResponse = false;
    this.elements.form.set('target', 'composeMusicFrame');

    // Submit and then destroy form
    this.elements.form.submit();
    this.elements.form.destroy();

    // Start loading screen
    this.makeLoading();
  }

  this.makeLoading = function(action) {
    if( !this.elements.loading ) {
      if( action == 'empty' ) {
        this.elements.body.empty();
      } else if( action == 'hide' ) {
        this.elements.body.getChildren().each(function(element){ element.setStyle('display', 'none')});
      } else if( action == 'invisible' ) {
        this.elements.body.getChildren().each(function(element){ element.setStyle('height', '0px').setStyle('visibility', 'hidden')});
      }

      this.elements.loading = scriptJquery.crtEle('div', {
        'id' : 'compose-' + this.getName() + '-loading',
        'class' : 'compose-loading'
      }).injectSeaoCustom(this.elements.body);

      var image = this.elements.loadingImage || (scriptJquery.crtEle('img', {
        'id' : 'compose-' + this.getName() + '-loading-image',
        'class' : 'compose-loading-image'
      }));

      image.injectSeaoCustom(this.elements.loading);

      scriptJquery.crtEle('span', {
        'html' : this._lang('Loading song, please wait...')
      }).injectSeaoCustom(this.elements.loading);
    }
  }

  this.doProcessResponse = function(responseJSON) {
    // An error occurred
    if ( ($type(responseJSON) != 'object' && $type(responseJSON) != 'hash' )) {
      if( this.elements.loading )
          this.elements.loading.destroy();
      this.makeError(this._lang('Unable to upload music. Please click cancel and try again'), 'empty');
      return;
    }

    if (  $type(parseInt(responseJSON.song_id)) != 'number' ) {
      if( this.elements.loading )
          this.elements.loading.destroy();
      //if ($type(console))
      //  console.log('responseJSON: %o', responseJSON);
      this.makeError(this._lang('Song got lost in the mail. Please click cancel and try again'), 'empty');
      return;
    }
    // Success
    /*
    this.params.set('title', responseJSON.title);
    this.params.set('description', responseJSON.description);
    this.params.set('photo_id', responseJSON.photo_id);
    this.params.set('video_id', responseJSON.video_id);
    this.elements.preview = Asset.image(responseJSON.src, {
      'id' : 'compose-video-preview-image',
      'class' : 'compose-preview-image',
      'onload' : this.doImageLoaded.bind(this)
    });
    */
    this.params.set('rawParams',  responseJSON);
    this.params.set('song_id',    responseJSON.song_id);
    this.params.set('song_title', responseJSON.song_title);
    this.params.set('song_url',   responseJSON.song_url);
    this.elements.preview = scriptJquery.crtEle('a', {
      'href': responseJSON.song_url,
      'text': responseJSON.song_title,
      'class': 'compose-sitepagemusic-link',
      'events' : {
        'click' : function(event) {
          event.stop();
          $(this).toggleClass('compose-sitepagemusic-link-playing');
          $(this).toggleClass('compose-sitepagemusic-link');
          var song = (responseJSON.song_url.match(/\.mp3$/)
            ? soundManager.createSound({id:'s'+responseJSON.song_id, url:responseJSON.song_url})
          : soundManager.createVideo({id:'s'+responseJSON.song_id, url:responseJSON.song_url}));
          song.togglePause();
          this.blur();
        }
      }
    });
    this.elements.preview.set('text', responseJSON.song_title);
    this.doSongLoaded();
  }

  this.doSongLoaded = function() {
    if( this.elements.loading )
        this.elements.loading.destroy();
    if( this.elements.formFancyContainer )
        this.elements.formFancyContainer.destroy();
    this.elements.preview.injectSeaoCustom(this.elements.body);
    this.makeFormInputs();
  }

  this.makeFormInputs = function () {
    this.__proto__.ready.call(this);
    this.__proto__.makeFormInputs.call(this, {
      'song_id': this.params.song_id
    });
  }

  this.initialize(options);

}
