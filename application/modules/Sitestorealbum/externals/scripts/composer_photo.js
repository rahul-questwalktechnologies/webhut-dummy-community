(function () { // START NAMESPACE
  var $ = 'id' in document ? document.id : window.$;

  Composer.Plugin.SitestorePhoto = function (options) {
    this.__proto__ = new Composer.Plugin.Interface(options);

    this.name = "sitestorephoto";

    this.options = {
      title: "Add Store Photo",
      lang: {},
      requestOptions: false,
      fancyUploadEnabled: true,
      fancyUploadOptions: {}
    }

    this.allowToSetInInput = true,
    this.initialize = function (options) {
      this.elements = new Hash(this.elements);
      console.log(this.elements);
      console.log('---------');
      this.params = new Hash(this.params);
      this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
      this.uploadedPhotos = [];
    }

    this.attach = function () {
      this.__proto__.attach.call(this);
      this.makeActivator();
      return this;
    }

    this.detach = function () {
      this.__proto__.detach.call(this);
      return this;
    }

    this.activate = function () {
      if (this.active) return;
      this.__proto__.activate.call(this);


      this.makeMenu();
      this.makeBody();
      // Generate form
      var fullUrl = this.options.requestOptions.url;
      var hasFlash = false;

      // Try to init fancyupload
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
            url: this.options.requestOptions.url, 
            dataType:'json',
            parallelUploads : true,
            uploadMultiple : true,
            // maxFilesize : ,
            maxFiles : 10,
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
            },
        });

        myDropzone.on("addedfiles", function(files) {

            var isInValid = false;
            var imageFileElement = 'dropzoneAlbumPhotoFileEleAccessVarElement';
            var temp = jQuery('#' + imageFileElement )[0].nextElementSibling;
            // temp.innerHTML = "";
            // var buttonId = '<?php echo $dropzoneVar . "UploadBtn" ?>';
            var objFiles = this.files; // get the files of this objects
            for( i=0; i < objFiles.length; i++ ) {
                if ( this.options.maxFilesize < objFiles[i].size/ ( 1024 * 1024 ) ) {
                    temp.innerHTML = '<?php echo $this->translate("Max File Size which is allow is %s", $maxFilesize ) ?>';
                    isInValid = true;
                }
                if( objFiles[i].type.indexOf( 'image/' ) == -1 ) {
                    temp.innerHTML = '<?php echo $this->translate("Only Image files are allowed" ) ?>';
                    isInValid = true;
                }

                if ( this.options.maxFiles < objFiles.length ) {
                    temp.innerHTML = '<?php echo $this->translate("Only %s files are allowed", $maxFiles ) ?>';
                    isInValid = true;
                }
            }

        });

        myDropzone.on("removedfile", function(file) {
            if (file.status == 'success' && file.xhr.status == 200) {
              photo_id = scriptJquery.parseJSON(file.xhr.response).photo_id;
              if (photo_id) {
                composerInstance.removePhoto(photo_id);
                  scriptJquery.ajax({
                    'url': en4.core.baseUrl + 'sitealbum/photo/delete',
                    'dataType':'json',
                    'method': 'POST',
                    'data': { isajax : 1, photo_id : photo_id, },
                    'success': function (responseJSON) {return false; }
                  });
              }
            }
            var isInValid = false;
            var imageFileElement = 'dropzoneAlbumPhotoFileEleAccessVarElement';
            var temp = jQuery('#' + imageFileElement )[0].nextElementSibling;
            temp.innerHTML = "";
            // var buttonId = '<?php echo $dropzoneVar . "UploadBtn" ?>';

            var objFiles = this.files; // get the files of this objects
            for( i=0; i < objFiles.length; i++ ) {
                if ( this.options.maxFilesize < objFiles[i].size/ ( 1024 * 1024 ) ) {
                    temp.innerHTML = '<?php echo $this->translate("Max File Size which is allow is %s", $maxFilesize ) ?>';
                    isInValid = true;
                }
                if( objFiles[i].type.indexOf( 'image/' ) == -1 ) {
                    temp.innerHTML = '<?php echo $this->translate("Only Image files are allowed" ) ?>';
                    isInValid = true;
                }
                if ( this.options.maxFiles < objFiles.length ) {
                    temp.innerHTML = '<?php echo $this->translate("Only %s files are allowed", $maxFiles ) ?>';
                    isInValid = true;
                }
            }

        });
      }
    },

    this.updateScrollBar = function () {
      this.elements.formFancyList.parent().css('height', this.elements.formFancyFile.offsetHeight + 20);
      var li = this.elements.formFancyList.find('li');
      li[0] && this.elements.formFancyList.parent().css('width', ((li.width() + 11) * li.length) + this.elements.formFancyFile.height() + 10);
      //this.elements.scrollContainer.retrieve('scrollbars').updateScrollBars();
      scrollbarContent.parent().css('overflow', 'hidden');
    };

    this.deactivate = function () {
      if (!this.active)
        return;
      this.removeFiles();
      this.__proto__.deactivate.call(this);
    };

    this.doProcessResponse = function (responseJSON, file) {
      if (typeof responseJSON == 'object' && responseJSON.error) {
        if (this.elements.loading) {
          this.elements.loading.remove();
        }
        this.elements.body.empty();
        return this.makeError(responseJSON.error, 'empty');
      }

      // An error occurred
        if (($type(responseJSON) != 'hash' && $type(responseJSON) != 'object') || $type(responseJSON.src) != 'string' || $type(parseInt(responseJSON.photo_id)) != 'number') {
          this.elements.loading ? this.elements.loading.remove() : '';
          this.elements.body.empty();
          if (responseJSON.error == 'Invalid data') {
            this.makeError(this._lang('The image you tried to upload exceeds the maximum file size.'), 'empty');
          } else {
            this.makeError(this._lang(responseJSON.error), 'empty');
          }
          return;
          //throw "unable to upload image";
        }

        // Success
      this.setPhotoId(responseJSON.photo_id);
      this.elements.preview = scriptJquery('img', {
        'id' : 'compose-photo-preview-image',
        'class' : 'compose-preview-image',
        'src' : responseJSON.src,
      }).load(function() {
        this.doImageLoaded(file);
      }.bind(this));

      this.makeFormInputs();
    }

    this.doImageLoaded = function (file) {
      console.log('here we aee');
      //compose-photo-error
      if (scriptJquery("#compose-photo-error").length) {
        scriptJquery("#compose-photo-error").remove();
      }

      if (this.elements.loading) this.elements.loading.remove();
      if (this.elements.formFancyContainer && file) {
        preview = file.find('.compose-photo-preview-image');
        preview.removeClass('compose-photo-preview-loading');
        preview.css('backgroundImage', 'url(' + file.data('src') + ')');
      } else {
        this.elements.preview.attr('width', '');
        this.elements.preview.attr('height' , '');
        this.elements.preview.appendTo(this.elements.body);
      }
      if (this.allowToSetInInput) {
        this.makeFormInputs();
      }
    }

    this.removePhoto = function (removePhotoId) {
      this.setPhotoId(removePhotoId, 'remove');
      var photo_id = this.setPhotoId(removePhotoId, 'remove');
      const index = photo_id.indexOf(removePhotoId);
      if (index > -1) {
        photo_id.splice(index, 1);
      }
      if (photo_id.length === 0) {
        this.getComposer().deactivate();
        this.activate();
        return;
      }
      this.makeFormInputs();
    }

    this.setPhotoId = function (photoId, action) {
      var photo_id = this.params.get('photo_id') || [];
      if (action === 'remove') {
        var index = photo_id.indexOf(photoId);
        if (index > -1) {
          photo_id.splice(index, 1);
        }
      } else {
        photo_id.push(photoId);
      }
      this.params.set('photo_id', photo_id);
      return photo_id;
    }

    this.makeFormInputs = function () {
      this.ready();
      if (this.elements.has('attachmentFormPhoto_id')) {
        return this.setFormInputValue('photo_id', this.getPhotoIdsString());
      }

      this.__proto__.makeFormInputs.call(this,{
        'photo_id': this.getPhotoIdsString()
      });
    }

    this.getPhotoIdsString = function () {
      var photo_id_str = '';
      this.params.photo_id.forEach(function (value) {
        photo_id_str += value + ',';
      });
      return photo_id_str.substr(0, photo_id_str.length - 1);
    }

    this.removeFiles = function () {
      this.elements.formFancyUpload &&
      this.elements.formFancyUpload.uiList
      .find(".seao-fancy-uploader-item .file-remove")
      .forEach(function (link) {
        link.click();
      });
    }
    this.initialize(options);
  };
  
})(); // END NAMESPACE
