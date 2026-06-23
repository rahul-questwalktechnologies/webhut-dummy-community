
/* $Id: composer_photo.js 9930 2013-02-18 21:02:11Z jung $ */

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Nestedcomment
 * @copyright  Copyright 2014-2015 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: composer_photo.js 2014-11-07 00:00:00 SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

(function() { // START NAMESPACE
    var $ = 'id' in document ? document.id : window.$;



    ComposerNestedComment.Plugin.Photo = function(options){
        this.__proto__ = new ComposerNestedComment.Plugin.Interface(options);
        this.name = 'photo';
        this.options = {
            title: 'Add Photo',
            lang: {},
            requestOptions: false,
            fancyUploadEnabled: true,
            fancyUploadOptions: {}
        };
        this.initialize = function(options) {
            this.elements = new Hash(this.elements);
            this.params = new Hash(this.params);
            this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
        }
        this.attach = function() {
            this.__proto__.attach.call(this);
            this.__proto__.makeActivator.call(this);
            return this;
        }
        this.detach = function() {
            this.__proto__.detach.call(this);
            return this;
        }
        this.activate = function() {
            if (this.active)
                return;
            this.__proto__.activate.call(this);
            this.makeMenu();
            this.makeBody();
            

            // Generate form
            var fullUrl = this.options.requestOptions.url;

            // Try to init fancyupload
            if (this.options.fancyUploadEnabled && this.options.fancyUploadOptions) {
                
                if(typeof composeInstanceComment.getForm().comment_id != 'undefined' && composeInstanceComment.getForm().comment_id.value) {
                   if(scriptJquery('#close_edit_box-'+ composeInstanceComment.getForm().comment_id.value))
                   scriptJquery('#close_edit_box-'+ composeInstanceComment.getForm().comment_id.value).css( 'display', 'none' );
               }
                this.elements.formFancyContainer = scriptJquery.crtEle('div', {
                    // 'styles': {
                        //'display' : 'none',
                        // 'visibility': 'hidden'
                    // }
                }).css('visibility','visible').injectSeaoCustom(this.elements.body);

                // This is the browse button
                var randomId = 'compose-photo-form-fancy-file-' + Math.random().toString(36).slice(2);
                this.elements.formFancyFile = scriptJquery.crtEle('a', {
                    'href': 'javascript:void(0);',
                    'id': randomId,
                    'class': 'buttonlink compose-photo-form-fancy-file',
                    // 'html': this._lang('Select File')
                }).html(this._lang('Select File')).injectSeaoCustom(this.elements.formFancyContainer);

                // This is the list
                this.elements.formFancyList = scriptJquery.crtEle('div', {
                    // 'styles': {
                    //     'display': 'none'
                    // }
                }).css('display','none').injectSeaoCustom(this.elements.formFancyContainer);

                var composerInstance = this;
                var uploadedPhotoId = "";
                var isImageUploaded = false;
                var myDropzone = new Dropzone("#"+randomId, {
                    url: fullUrl, 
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
                        if(scriptJquery('#nested-compose-photo-menu').length)
                            scriptJquery('#nested-compose-photo-menu').css( 'display', 'none' );
                        composerInstance.makeLoading('invisible');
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
        }
        this.deactivate = function() {
            if (!this.active)
                return;
            this.__proto__.deactivate.call(this);
        }
        this.doProcessResponse = function(responseJSON) {
            // An error occurred
            if (($type(responseJSON) != 'hash' && $type(responseJSON) != 'object') || $type(responseJSON.src) != 'string' || $type(parseInt(responseJSON.photo_id)) != 'number') {
                //this.elements.body.empty();
                this.makeError(this._lang('Unable to upload photo. Please click cancel and try again'), 'empty');
                return;
                //throw "unable to upload image";
            }

            // Success
            this.params.set('rawParams', responseJSON);
            this.params.set('photo_id', responseJSON.photo_id);
            this.elements.preview = scriptJquery.crtEle('img', {
                'id': 'compose-photo-preview-image',
                'class': 'compose-preview-image',
                'src' : responseJSON.src
                // 'onload': this.doImageLoaded.bind(this)
            }).load(function() {
                this.doImageLoaded();
              }.bind(this));
            if(scriptJquery('#nested-compose-photo-menu').length)
                scriptJquery('#nested-compose-photo-menu').css( 'display', 'block' );
        }
        this.doImageLoaded = function() {
            //compose-photo-error
            if (scriptJquery('#compose-photo-error').length) {
                scriptJquery('#compose-photo-error').remove();
            }

            if (this.elements.loading)
                this.elements.loading.remove();
            if (this.elements.formFancyContainer)
                this.elements.formFancyContainer.remove();
            this.elements.preview.attr('width', '');
            this.elements.preview.attr('height' , '');
            this.elements.preview.injectSeaoCustom(this.elements.body);
            this.makeFormInputs();
        }
        this.makeFormInputs = function() {
            this.ready();
            this.__proto__.makeFormInputs.call(this,{
                'photo_id': this.params.photo_id
            });
        }
    this.initialize(options);
    };



})(); // END NAMESPACE
