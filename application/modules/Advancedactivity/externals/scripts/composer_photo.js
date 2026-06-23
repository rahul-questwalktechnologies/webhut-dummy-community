
/* $Id: composer_photo.js 9572 2011-12-27 23:41:06Z john $ */



(function() { // START NAMESPACE
  var $ = 'id' in document ? document.id : window.$;



  Composer.Plugin.Photo = function(options){

  this.__proto__ = new Composer.Plugin.Interface(options);

    this.name = 'photo';

    this.options = {
      title : 'Add Photo',
      lang : {},
      requestOptions : false,
      fancyUploadEnabled : true,
      fancyUploadOptions : {}
    };

    this.initialize = function(options) {
      this.elements = new Hash(this.elements);
      this.params = new Hash(this.params);
    this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
      // this.parent(options);
      window._composePhotoResponse = false;
    }

    this.attach = function() {
    this.__proto__.attach.call(this);
      // this.parent();
      this.makeActivator();
      return this;
    },

    this.detach = function() {
    this.__proto__.detach.call(this);
      // this.parent();
      return this;
    },

    this.activate = function() {
      if( this.active ) return;
        this.__proto__.activate.call(this);

      // this.parent();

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
        'name' : 'Filedata',
        'events' : {
          'change' : this.doRequest.bind(this)
        }
      }).injectSeaoCustom(this.elements.form);

      // Try to init fancyupload
      if(!DetectMobileQuick() && this.options.fancyUploadEnabled && this.options.fancyUploadOptions ) {
        this.elements.formFancyContainer = scriptJquery.crtEle('div', {
          'styles' : {
            //'display' : 'none',
            'visibility' : 'hidden'
          }
        }).injectSeaoCustom(this.elements.body);

        // This is the browse button
        this.elements.formFancyFile = scriptJquery.crtEle('a', {
          'href' : 'javascript:void(0);',
          'id' : 'compose-photo-form-fancy-file',
          'class' : 'buttonlink',
          'html' : this._lang('Select File')
        }).injectSeaoCustom(this.elements.formFancyContainer);
        
        // This is the status
        this.elements.formFancyStatus = scriptJquery.crtEle('div', {
          'html' : 
          '<div style="display:none;">\n\
  <div class="demo-status-overall" id="demo-status-overall" style="display:none;">\n\
    <div class="overall-title"></div>\n\
    <img src="" class="progress overall-progress" />\n\
  </div>\n\
  <div class="demo-status-current" id="demo-status-current" style="display:none;">\n\
    <div class="current-title"></div>\n\
    <img src="" class="progress current-progress" />\n\
  </div>\n\
  <div class="current-text"></div>\n\
</div>'
        }).injectSeaoCustom(this.elements.formFancyContainer);

        // This is the list
        this.elements.formFancyList = scriptJquery.crtEle('div', {
          'styles' : {
            'display' : 'none'
          }
        }).injectSeaoCustom(this.elements.formFancyContainer);

        var self = this;
        var opts = scriptJquery.extend({
          policyFile : ('https:' == document.location.protocol ? 'https://' : 'http://')
          + document.location.host
          + en4.core.baseUrl + 'cross-domain',
          url : fullUrl,
          appendCookieData: true,
          multiple : false,
          typeFilter: {
            'Images (*.jpg, *.jpeg, *.gif, *.png)': '*.jpg; *.jpeg; *.gif; *.png'
          },
          target : this.elements.formFancyFile,
          container : self.elements.body,
          // Events
          onLoad : function() {
            self.elements.formFancyContainer.css('display', '');
            self.elements.formFancyContainer.css('visibility', 'visible');
            //self.elements.form.css('display', 'none');
            self.elements.form.remove();
            this.target.on({
              click: function() {
                return false;
              },
              mouseenter: function() {
                this.addClass('hover');
              },
              mouseleave: function() {
                this.removeClass('hover');
                this.blur();
              },
              mousedown: function() {
                this.focus();
              }
            });
          },
          onSelectSuccess : function() {
            self.makeLoading('invisible');
            //scriptJquery('#demo-status-overall').css('display', '');
            this.start();
          },
          onFileSuccess : function(file, response) {
            var json = new Hash(JSON.decode(response, true) || {});
            self.doProcessResponse(json);
          }
        }, this.options.fancyUploadOptions);

        try {
          this.elements.formFancyUpload = new FancyUpload2(this.elements.formFancyStatus, this.elements.formFancyList, opts);
        } catch( e ) {
        //if( $type(console) ) console.log(e);
        }
      }

      if(DetectMobileQuick() ) {
        this.elements.formSubmit = scriptJquery.crtEle('button', {
          'id' : 'compose-photo-form-submit',
          'class' : 'compose-form-submit',
          // 'html' : 'Attach',
          // 'events' : {
          //   'click' : function(e) {
          //     e.preventDefault();
          //     this.elements.formSubmit.css('display','none');
          //     this.doRequest();           
          //   }.bind(this)
          // }
        }).html('Attach').injectSeaoCustom(this.elements.body);
        this.elements.formSubmit.click(function(e) {
              e.preventDefault();
              this.elements.formSubmit.css('display','none');
              this.doRequest();           
            }.bind(this));
      }
    },

    this.deactivate = function() {
      if( !this.active ) return;
      // this.parent();
      this.__proto__.deactivate.call(this);

    },
    // Getting into the core stuff now
    this.doRequest = function() {
      this.elements.iframe = new IFrame({
        'name' : 'composePhotoFrame',
        'src' : 'javascript:false;',
        'styles' : {
          'display' : 'none'
        },
        'events' : {
          'load' : function() {
            if(window._composePhotoResponse != false)
             this.doProcessResponse(window._composePhotoResponse);
            window._composePhotoResponse = false;
          }.bind(this)
        }
      }).injectSeaoCustom(this.elements.body);

      window._composePhotoResponse = false;
      this.elements.form.set('target', 'composePhotoFrame');

      // Submit and then destroy form
      this.elements.form.submit();
      this.elements.form.remove();

      // Start loading screen
      this.makeLoading();
      if(this.elements.formSubmit)
        this.elements.formSubmit.style.display='none';
    }

    this.doProcessResponse = function(responseJSON) {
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
      this.elements.preview = Asset.image(responseJSON.src, {
        'id' : 'compose-photo-preview-image',
        'class' : 'compose-preview-image',
        'onload' : this.doImageLoaded.bind(this)
      });
    }

    this.doImageLoaded = function() {
      if( this.elements.loading ) this.elements.loading.remove();
      if( this.elements.formFancyContainer ) this.elements.formFancyContainer.remove();
      this.elements.preview.erase('width');
      this.elements.preview.erase('height');
      this.elements.preview.injectSeaoCustom(this.elements.body);
      this.makeFormInputs();
    }

    this.makeFormInputs = function() {
      this.ready();
      this.parent({
        'photo_id' : this.params.photo_id
      });
    }

  }



})(); // END NAMESPACE
