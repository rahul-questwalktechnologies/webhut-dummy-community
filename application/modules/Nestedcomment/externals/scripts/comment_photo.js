
var commentAttachment = { editComment:{}};
var replyAttachment = { editReply:{}};
var commentPhoto = function(){
    
  this.options = {
    title : 'Add Photo',
    lang : {},
    requestOptions : false,
    fancyUploadEnabled : true,
    fancyUploadOptions : {}
  }

  this.initialize = function(){
  }      
  this.activate = function() {
      //this.parent();
  }
  this.getPhotoContent = function(element, options) {
      
    this.params = new Hash();
    this.elements = new Hash();
    this.reset();
    
    this.elements.textarea = scriptJquery( '#' + element);
    this.makeMenu(0);
    this.makeBody();
    this.pluginReady = true;
    
    var fullUrl = options.requestOptions.url;

    this.elements.formFancyContainer = scriptJquery.crtEle('div', {
      // 'styles' : {
      //   'display' : 'none',
      //   'visibility' : 'hidden'
      // }
    }).css({
        'display' : 'block',
        'visibility' : 'visibility'
      }).injectSeaoCustom(this.elements.body);

    this.elements.preview_image = scriptJquery.crtEle('div', {
      'id' : 'nested_preview_image',
      // 'styles' : {
      //   'display' : 'none'
      // }
    }).css('display','none').injectSeaoCustom(this.elements.body);

    // This is the browse button
    var randomId = 'compose-photo-form-fancy-file-' + Math.random().toString(36).slice(2);
    this.elements.formFancyFile = scriptJquery.crtEle('a', {
      'href' : 'javascript:void(0);',
      'id' : randomId,
      'class' : 'buttonlink compose-photo-form-fancy-file',
      // 'html' : this._lang('Attach a Photo'),
      'title' : this._lang('Attach a Photo')
    }).html(this._lang('Attach a Photo')).injectSeaoCustom(this.elements.formFancyContainer);
    
      // This is the list
      this.elements.formFancyList = scriptJquery.crtEle('div', {
        // 'styles' : {
        //   'display' : 'none'
        // }
      }).css('display','none').injectSeaoCustom(this.elements.formFancyContainer);

      var composerInstance = this;
      var uploadedPhotoId = "";
      var isImageUploaded = false;
        var myDropzone = new Dropzone("#"+randomId, {
            url: options.fancyUploadOptions.url, 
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
              composerInstance.doProcessResponse(response);
              // composerInstance.elements.selectHiddenId.val(response.photo_id);
              // composerInstance.elements.selectHiddenId.appendTo(scriptJquery('.dz-image-preview'));
            },
            uploadprogress: function( file, progress, bytesSent ) {
                composerInstance.makeLoading('invisible');
                composerInstance.getForm().find('.compose-activator').each(function(element) {
                  scriptJquery(this).css('display', 'none');
                });
                // composerInstance._log('onItemAdded - ' + file.name);
                // if (file.previewElement) {
                //     var progressElement = file.previewElement.querySelector("[data-dz-uploadprogress]");
                //     progressElement.style.width = progress + "%";
                //     if ( progressElement.querySelector(".progress-text") ) {
                //         progressElement.querySelector(".progress-text").textContent = progress + "%";
                //     }
                // }
            },
            // removedfile: function(el){
            //   photo_id = el.previewElement.children.hidden_id.value;
            //   // el.remove();
            //   if (photo_id) {
            //     composerInstance.removePhoto(photo_id);
            //     if (this.options.deleteUrl) {
            //       request = scriptJquery.ajax({
            //         'format': 'json',
            //         'url': this.options.deleteUrl,
            //         'data': { isajax : 1, photo_id : photo_id, },
            //         'success': function (responseJSON) {return false; }
            //       });
            //     }
            //   }
            // }

        });
  }
  this.doProcessResponse = function(responseJSON) {
    // An error occurred
    if( ($type(responseJSON) != 'hash' && $type(responseJSON) != 'object') || $type(responseJSON.src) != 'string' || $type(parseInt(responseJSON.photo_id)) != 'number' ) {
      this.elements.loading.remove();
      this.elements.body.empty();
      if(responseJSON.error == 'Invalid data'){
        this.makeError(this._lang('The image you tried to upload exceeds the maximum file size.'), 'empty');
      }
      else{
        this.makeError(this._lang('Unable to upload photo.'), 'empty');
      }
      return;
      //throw "unable to upload image";
    }
    
    // Success
    this.params.set('rawParams', responseJSON);
    this.params.set('photo_id', responseJSON.photo_id);
    this.params.set('src', responseJSON.src);
    this.elements.preview = scriptJquery.crtEle('img', {
      'id' : 'compose-photo-preview-image',
      'class' : 'compose-preview-image',
      'src' : responseJSON.src,
      // 'onload' : this.doImageLoaded.bind(this)
    }).load(function() {
        this.doImageLoaded();
      }.bind(this));
  }

  this.doImageLoaded = function() {
      
    //compose-photo-error
    if(scriptJquery('#compose-photo-error').length){
      scriptJquery('#compose-photo-error').remove();
    }
    
    if( this.elements.loading ) this.elements.loading.remove();
    // if( this.elements.formFancyContainer ) this.elements.formFancyContainer.remove();
    this.elements.preview.attr('width', '');
    this.elements.preview.attr('height' , '');
    this.elements.preview_image.css('display', 'block');
    this.elements.preview.injectSeaoCustom(this.elements.preview_image);
    this.makeFormInputs({
        photo_id: this.params.photo_id,
        type: 'photo',
        src: this.params.src
      });
      this.makeMenu(1);
  }

	  this.makeFormInputs = function(data) {    
      Object.entries(data).forEach(function([key,element]) {
        this.setFormInputValue(key, element);
      }.bind(this));
    }
    //MAKE CHEKIN HIDDEN INPUT AND SET VALUE INTO COMPOSER FORM
    this.setFormInputValue = function(key, value) {
      if(scriptJquery( '#' + key).length) 
      scriptJquery( '#' + key).remove();						
			this.elements.hiddenElement=scriptJquery.crtEle('input', {
				'type' : 'hidden',
				'id': key,
				'name' : 'attachment[' + key + ']',
				'value' : value || ''
			});
			this.elements.hiddenElement.injectSeaoCustom(this.elements.textarea);			
    }
   this._lang = function() {
    try {
      if( arguments.length < 1 ) {
        return '';
      }

      var string = arguments[0];
      if( $type(this.options.lang) && $type(this.options.lang[string]) ) {
        string = this.options.lang[string];
      }

      if( arguments.length <= 1 ) {
        return string;
      }

      var args = new Array();
      for( var i = 1, l = arguments.length; i < l; i++ ) {
        args.push(arguments[i]);
      }

      return string.vsprintf(args);
    } catch( e ) {
      alert(e);
    }
  }
  this.makeLoading = function(action) {
    if( !this.elements.loading ) {
      if( action == 'empty' ) {
        this.elements.body.empty();
      } else if( action == 'hide' ) {
        this.elements.body.children().each(function(element){ scriptJquery(this).css('display', 'none')});
      } else if( action == 'invisible' ) {
        this.elements.body.children().each(function(element){ 
            if(scriptJquery(this).attr('id') != 'nested_preview_image') {
              scriptJquery(this).css('height', '0px').css('visibility', 'hidden');
            } else {
              //element.css('display', 'block');
            }}
        );
      }

      this.elements.loading = scriptJquery.crtEle('div', {
        'id' : 'compose-nested-photo-loading',
        'class' : 'compose-loading mtop5'
      }).injectSeaoCustom(this.elements.body);

      var image = this.elements.loadingImage || (scriptJquery.crtEle('img', {
        'id' : 'compose-nested-photo-loading-image',
        'class' : 'compose-loading-image',
        'src': en4.core.staticBaseUrl + 'application/modules/Seaocore/externals/images/core/loading.gif'
      }));
      
      image.injectSeaoCustom(this.elements.loading);

      scriptJquery.crtEle('span', {
        // 'html' : this._lang('Loading...')
      }).html(this._lang('Loading...')).injectSeaoCustom(this.elements.loading);
    }
  }
  this.makeMenu = function(test) {
      if(test == 0)
          return;
    if( !this.elements.menu ) {
      var tray = this.getTray();

      this.elements.menu = scriptJquery.crtEle('div', {
        'id' : 'compose-nested-comment-photo-menu',
        'class' : 'compose-menu'
      }).injectSeaoCustom(tray);

      this.elements.menuTitle = scriptJquery.crtEle('span', {
        //'html' : this._lang(this.options.title) + ' ('
      }).injectSeaoCustom(this.elements.menu);

      this.elements.menuClose = scriptJquery.crtEle('a', {
        'href' : 'javascript:void(0);',
				'class' : 'nestcomment_icon_cross buttonlink',
        //'html' : this._lang('Remove Photo'),
        // 'events' : {
        //   'click' : function(e) {
        //     e.preventDefault();
        //     this.elements.tray.remove();
        //     if(scriptJquery('#photo_id').length)
        //     scriptJquery('#photo_id').remove();
        //     if(scriptJquery('#type').length)
        //     scriptJquery('#type').remove();
        //     if(scriptJquery('#src').length)
        //     scriptJquery('#src').remove();
        //     this.getForm().find('.compose-activator').each(function(element) {
        //       element.css('display', '');
        //     });
        //     this.getPhotoContent(this.elements.textarea, {requestOptions : {
        //   'url'  : requestOptionsURLNestedComment
        // },
        // fancyUploadOptions : {
        //   'url'  : fancyUploadOptionsURLNestedComment,
        //   'path' : en4.core.basePath + 'externals/fancyupload/Swiff.Uploader.swf'
        // }});
        //     //this.getTray().remove();
        //     //if(scriptJquery('#photo_id').length)
        //    // scriptJquery('#photo_id').remove();
        //     //this.emptyTray();
        //   }.bind(this)
        // }
      }).click(function(e) {
            e.preventDefault();
            this.elements.tray.remove();
            if(scriptJquery('#photo_id').length)
            scriptJquery('#photo_id').remove();
            if(scriptJquery('#type').length)
            scriptJquery('#type').remove();
            if(scriptJquery('#src').length)
            scriptJquery('#src').remove();
            this.getForm().find('.compose-activator').each(function(element) {
              scriptJquery(this).css('display', '');
            });
            this.getPhotoContent(this.elements.textarea[0].id, {requestOptions : {
          'url'  : requestOptionsURLNestedComment
        },
        fancyUploadOptions : {
          'url'  : fancyUploadOptionsURLNestedComment,
          'path' : en4.core.basePath + 'externals/fancyupload/Swiff.Uploader.swf'
        }});
            //this.getTray().remove();
            //if(scriptJquery('#photo_id').length)
           // scriptJquery('#photo_id').remove();
            //this.emptyTray();
          }.bind(this)).injectSeaoCustom(this.elements.menuTitle);

      //this.elements.menuTitle.appendText(')');
    }
    
  }
  this.emptyTray = function() {
    if(scriptJquery('#compose-photo-preview-image').length)
        scriptJquery('#compose-photo-preview-image').remove();
    scriptJquery('#compose-nested-comment-photo-body').css( 'display', 'block' );

    scriptJquery('#compose-nested-comment-photo-body').erase('height');
  }
  this.getTray = function() {
    if (!$type(this.elements.tray)) {
        try {
        this.elements.tray = scriptJquery(this.options.trayElement);
      } catch(err){  console.log(err); }
      if( !$type(this.options.trayElement)) {
        this.elements.tray = scriptJquery.crtEle('div',{
          'id' : 'compose-tray',
          'class' : 'compose-tray',
        }).css({
            'display' : 'block'
          })
        this.elements.tray.injectSeaoCustom(this.getForm());
        }
      }
    return this.elements.tray;
  }
  this.makeBody = function() {
    if( !this.elements.body ) {
      var tray = this.getTray();
      this.elements.body = scriptJquery.crtEle('div', {
        'id' : 'compose-nested-comment-photo-body',
        'class' : 'compose-body'
      }).injectSeaoCustom(tray);
    }
  }        
  this.getForm = function() {
    return this.elements.textarea;
  }
  this.signalPluginReady = function(state) {
    this.pluginReady = state;
  }
  this.ready = function() {
    this.signalPluginReady(true);
  //  this.getMenu().css('display', '');

//    var submitEl = scriptJquery(this.options.submitElement);
//    if( submitEl ) {
//      submitEl.css('display', '');
//    }
  }
  this.reset = function() {
    Object.entries(this.elements).forEach(function([key,element]) {
      if( $type(element) == 'element' && !this.persistentElements.contains(key) ) {
        element.remove();
        this.elements.erase(key);
      }
    }.bind(this));
    this.params = new Hash();
    this.elements = new Hash();
  }
  this.makeError = function(message, action) {
    if (!$type(action))
        action = 'empty';
    message = message || 'An error has occurred';
    message = this._lang(message);

    this.elements.error = scriptJquery.crtEle('div', {
        'id': 'nested-compose-photo-error',
        'class': 'compose-error',
        'html': message
    }).injectSeaoCustom(this.elements.body);
    }
  this.initialize();         
};
