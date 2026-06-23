
/* $Id: composer_photo.js 9572 2011-12-27 23:41:06Z john $ */



(function() { // START NAMESPACE

  ComposerCheckin.Plugin.Photo = function(options) {

    this.__proto__ = new ComposerCheckin.Plugin.Interface(options);

    name = 'photo';

    options = {
      title : 'Add Photo',
      lang : {},
      requestOptions : false,
      fancyUploadEnabled : true,
      fancyUploadOptions : {}
    };

    this.initialize = function(options) {
      this.elements = new Hash(this.elements);
      this.params = new Hash(this.params);
      this.__proto__.initialize.call(this, scriptJquery.extend(options, this.__proto__.options));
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

      this.initialize(options);

      this.__proto__.activate.call(this);

      this.makeMenu();
      this.makeBody();
    
      // Generate form
      var fullUrl = this.options.requestOptions.url;
      this.elements.form = scriptJquery.crtEle('form', {
        'id' : 'compose-photo-form',
        'class' : 'compose-form',
        'method' : 'post',
        'action' : fullUrl,
        'enctype' : 'multipart/form-data'
      }).injectSeaoCustom(this.elements.body);
    
      this.elements.formInput = scriptJquery.crtEle('input', {
        'id' : 'compose-photo-form-input',
        'class' : 'compose-form-input',
        'type' : 'file',
        'name' : 'Filedata'
      }).css('display', 'none').on('change', function(){this.doRequest.bind(this)}).injectSeaoCustom(this.elements.form);

      // Try to init dropzone
      if (this.options.fancyUploadEnabled && this.options.fancyUploadOptions) {
        this.elements.formFancyContainer = scriptJquery.crtEle('div', {
        })
        .appendTo(this.elements.body);

        this.elements.scrollContainer = scriptJquery.crtEle('div', {
          'id':'dropzoneAlbumPhotoFileEleAccessVarElement',
          'class': 'dropzone',
        })
        .css({
          'width' : this.elements.body.width() + 'px',
        }).appendTo(this.elements.formFancyContainer);

        // This is the list
        this.elements.formFancyList =  scriptJquery.crtEle('div', {
          'class': 'dz-default dz-message',
        }).html(this._lang('Select File'))
        .css({
          'cursor' : 'pointer'
        })
        .appendTo(this.elements.scrollContainer);

        //process
        this.elements.process = scriptJquery.crtEle('div', {
          'class': 'progress',
        }).appendTo(this.elements.formFancyContainer);

        this.elements.processBar = scriptJquery.crtEle('div', {
          'class': 'progress-bar progress-bar-primary',
          'role':'progressbar',
          'data-dz-uploadprogress':'',
        }).appendTo(this.elements.process);

        this.elements.processText = scriptJquery.crtEle('span', {
          'class': 'progress-text',
        }).appendTo(this.elements.processBar);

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

        var myDropzone = new Dropzone("#dropzoneAlbumPhotoFileEleAccessVarElement", {
          url: fullUrl, 
          dataType:'json',
          parallelUploads : true,
          uploadMultiple : true,
          // maxFilesize : ,
          maxFiles : 1,
          acceptedFiles : 'image/*',
          autoProcessQueue : true,
          addRemoveLinks: true,
          success: function(file,response ) {
            uploadedPhotoId = response.photo_id;
            composerInstance.doProcessResponse(response, file);
            composerInstance.elements.selectHiddenId.val(response.photo_id);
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
          }
        });

        myDropzone.on("addedfiles", function(files) {

          var isInValid = false;
          var imageFileElement = 'dropzoneAlbumPhotoFileEleAccessVarElement';
          var temp = scriptJquery('#' + imageFileElement )[0].nextElementSibling;
          // temp.innerHTML = "";
          // var buttonId = '<?php echo $dropzoneVar . "UploadBtn" ?>';
          var objFiles = this.files; // get the files of this objects
          for( i=0; i < objFiles.length; i++ ) {
              if ( this.options.maxFilesize < objFiles[i].size/ ( 1024 * 1024 ) ) {
                temp.innerHTML = "Max File Size which is allow is" + this.options.maxFilesize;
                isInValid = true;
              }
              if( objFiles[i].type.indexOf( 'image/' ) == -1 ) {
                temp.innerHTML = "Only Image files are allowed";
                isInValid = true;
              }

              if ( this.options.maxFiles < objFiles.length ) {
                temp.innerHTML = "Only 1 file can be uploaded";
                isInValid = true;
              }
          }

        });

        myDropzone.on("removedfile", function(file) {
          try {
            photo_id = file.previewElement.children.hidden_id.value;
            if (photo_id) {
              composerInstance.elements.form.remove();
              request = scriptJquery.ajax({
                'format': 'json',
                'url': en4.core.baseUrl + 'sitealbum/photo/delete',
                'data': { isajax : 1, photo_id : photo_id, },
                'success': function (responseJSON) {return false; }
              });
            }
            var isInValid = false;
            var imageFileElement = 'dropzoneAlbumPhotoFileEleAccessVarElement';
            var temp = scriptJquery('#' + imageFileElement )[0].nextElementSibling;
            temp.innerHTML = "";

            var objFiles = this.files; // get the files of this objects
            for( i=0; i < objFiles.length; i++ ) {
                if ( this.options.maxFilesize < objFiles[i].size/ ( 1024 * 1024 ) ) {
                  temp.innerHTML = "Max File Size which is allow is" + this.options.maxFilesize;
                  isInValid = true;
                }
                if( objFiles[i].type.indexOf( 'image/' ) == -1 ) {
                  temp.innerHTML = "Only Image files are allowed";
                  isInValid = true;
                }
                if ( this.options.maxFiles < objFiles.length ) {
                  temp.innerHTML = "Only 1 file can be uploaded";
                  isInValid = true;
                }
            }
          }catch(e){}
          
        });

      }

      if(DetectMobileQuick() ) {
        this.elements.formSubmit = scriptJquery.crtEle('button', {
          'id' : 'compose-photo-form-submit',
          'class' : 'compose-form-submit'
        })
        .html('Attach')
        .on('click', function(e) {
          e.preventDefault();
          e.stopPropagation();
          this.elements.formSubmit.style.display='none';
          this.doAttach();           
        }.bind(this))
        .injectSeaoCustom(this.elements.body);
      }
    };

    this.deactivate = function() {
      if( !this.active ) return;
        this.__proto__.deactivate.call(this);
    };

    // Getting into the core stuff now
    this.doRequest = function() {
      this.elements.iframe = scriptJquery.crtEle('iframe', {
        'name' : 'composePhotoFrame',
        'src' : 'javascript:false;'
      })
      .css({
          'display' : 'none'
        })
      .on('load', function() {
          this.doProcessResponse(window._composePhotoResponse);
          window._composePhotoResponse = false;
        }.bind(this))
      .injectSeaoCustom(this.elements.body);

      window._composePhotoResponse = false;
      this.elements.form.set('target', 'composePhotoFrame');

      // Submit and then remove form
      this.elements.form.submit();
      this.elements.form.remove();

      // Start loading screen
      this.makeLoading();
      if(this.elements.formSubmit)
        this.elements.formSubmit[0].style.display='none';
    };

    this.doProcessResponse = function(responseJSON, file) {
      // An error occurred
      if( ($type(responseJSON) != 'hash' && $type(responseJSON) != 'object') || $type(responseJSON.src) != 'string' || $type(parseInt(responseJSON.photo_id)) != 'number' ) {
        //this.elements.body.empty();
         this.makeError(this._lang('Unable to upload photo. Please click cancel and try again'), 'empty');
        return;
      //throw "unable to upload image";
      }

      // Success
      this.params.set('rawParams', responseJSON);
      this.params.set('photo_id', responseJSON.photo_id);

      this.elements.preview = scriptJquery('img', {
        'id' : 'compose-photo-preview-image',
        'class' : 'compose-preview-image',
        'src' : responseJSON.src,
      }).load(function() {
        this.doImageLoaded();
      }.bind(this));
      
      this.makeFormInputs();

    };

    this.doImageLoaded = function() {
      if( this.elements.loading ) this.elements.loading.remove();
      if( this.elements.formFancyContainer ) this.elements.formFancyContainer.remove();
      this.elements.preview.css('width', '');
      this.elements.preview.css('height', '');
      this.elements.preview.injectSeaoCustom(this.elements.body);
      this.makeFormInputs();
    };

    this.makeFormInputs = function() {
      this.ready();
      this.__proto__.makeFormInputs.call(this, {
        'photo_id' : this.params.photo_id
      });
    }

  };



})(); // END NAMESPACE
