var Siteusercoverphoto = function(options) {

    this.options = {
        element : null,
        buttons : 'siteusercoverphoto_cover_options',
        photoUrl : '',
        positionUrl : '',
        position : { top : 0, left : 0 }
    }
    this.block= null,
    this.buttons= null,
    this.element= null,
    this.changeButton= null,
    this.saveButton= null,
    this.editFontColor= 0,
    this.contentFullWidth= 0,
    this.options = scriptJquery.extend(this.options,options);
    this.block = this.options.block;
    this.initialize = function (options) {
        if (this.options.block == null) {
            return;
        }
        this.getCoverPhoto(0,this);
    }
    this.attach= function () {
        var self = this;
        if (!scriptJquery('#'+this.options.buttons).length) {
            return;
        }
        this.element = self.block.find('.cover_photo:first');
        this.buttons = scriptJquery('#'+this.options.buttons);
        this.saveButton = this.buttons.find('.save-button:first');
        this.editButton = this.buttons.find('.edit-button:first');
        if (this.saveButton) {
            this.saveButton.find('.positions-save:first').on('click', function () {
                self.reposition.save();
            });
            this.saveButton.find('.positions-cancel:first').on('click', function () {
                self.reposition.stop(1);
            });
        }
    }
    this.get= function (type) {
        if (type == 'block') {
            return this.block;
        }
        return this.element;
    }
    this.getButton= function (type) {
        if (type == 'save') {
            return this.saveButton;
        }
        return this.editButton;
    }
    this.getCoverPhoto= function (canRepostion,defaultCover) {
        var self = this;
        scriptJquery.ajax({
            method: 'get',
            url: self.options.photoUrl,
            dataType : 'html',
            data: {
                format: 'html',
                subject: en4.core.subject.guid,
                editFontColor: self.options.editFontColor,
                contentFullWidth: self.options.contentFullWidth,
                showContent: self.options.showContent
            },
            success: function (responseHTML) {
                if ( responseHTML.length <= 0) {
                  return;
                }
                self.block.html(responseHTML);
                Smoothbox.bind(self.block);
                self.attach();
                if (canRepostion === 0) {
                  return;
                }
                self.options.position = {
                    top: 0,
                    left : 0
                };
                Smoothbox.close();
                setTimeout(function () {
                    self.reposition.start(defaultCover)
                }, '1000');
            }
        });
    }
    this.reposition = {
        drag: null,
        active: false,
        start: function () {
            if (this.active) {
                return;
            }
            var self = document.seaoCoverPhoto;
            var cover = self.get();
            this.active = true;
            //self.getButton().fireEvent('click');
            self.getButton().addClass('dnone');
            self.buttons.addClass('siteuser_cover_options_btm');
            self.getButton('save').removeClass('dnone');
            if (self.options.columnHeight && self.block.find('.cover_photo_wap')) {
                self.block.css('height', self.options.columnHeight + 'px');
            }
            self.block.find('.cover_tip_wrap').removeClass('dnone');
            cover.addClass('draggable');
            var cont = cover.parents();
            var verticalLimit = parseInt(cover.offsetHeight) - parseInt(cont.offsetHeight);
            var horizontalLimit = parseInt(cover.offsetWidth) - parseInt(cont.offsetWidth);
            var limit = {
                x: [0, 0],
                y: [0, 0]
            };
            if (verticalLimit > 0) {
                limit.y = [-verticalLimit, 0]
            }
            if (horizontalLimit > 0) {
                limit.x = [-horizontalLimit, 0]
            }
            //Drag Photo on cover
            scriptJqueryUIMin('#user_cover_image').dragncrop({instruction: true});
            scriptJquery('#user_cover_image').css('z-index', '99');
        
        },
        stop: function () {
            var self = document.seaoCoverPhoto;
            // self.reposition.drag.detach();
            self.getButton('save').addClass('dnone');
            self.block.find('.cover_tip_wrap').addClass('dnone');
            self.buttons.removeClass('sitegroup_cover_options_btm');
            self.getButton().removeClass('dnone');
            self.get().removeClass('draggable');
            scriptJquery('.dragncrop-instruction').remove();
            scriptJquery('#user_cover_image').css('z-index', '');
            self.reposition.drag = null;
            self.reposition.active = false;
        },
        save : function () {
          if (!this.active) {
            return;
          }
          var self = document.seaoCoverPhoto;
          var current = this;
          self.options.position.top = parseInt(scriptJquery('#user_cover_image').css('top'), 10);
          self.options.position.left = parseInt(scriptJquery('#user_cover_image').css('left'), 10);
          scriptJquery.ajax({
            method : 'get',
            url : self.options.positionUrl,
            dataType : 'json',
            data : {
              format : 'json',  
              'position' : self.options.position
            },
            success:function () {
                self.reposition.stop(1);
                scriptJquery('.dragncrop-instruction').remove();
                scriptJquery('#user_cover_image').css('z-index', '');
            }
          });
        }
    }
    this.initialize(options);
    return this;
};


function showPulDownOptions() {
    scriptJquery('.div.tabs_alt').css({ 'z-index': 9 });
    var parent = scriptJquery('#siteuser_cover_settings_options_pulldown').parent('.seaocore_profile_option_btn');
    var el = scriptJquery('#others_button_dropdown');
    if (document.getElementById('siteuser_cover_settings_options_pulldown').style.display == 'none') {
        document.getElementById('siteuser_cover_settings_options_pulldown').style.display = "block";
    } else {
        document.getElementById('siteuser_cover_settings_options_pulldown').style.display = "none";
        scriptJquery('div.tabs_alt').css({ 'z-index': 12, });
    }
    if (document.getElementById('siteuser_cover_settings_pulldown')) {
        document.getElementById('siteuser_cover_settings_pulldown').style.display = "none";
    }
}

function showSettingsOptions() {
    scriptJquery('.div.tabs_alt').css({
        'z-index': 9,
    });
    var parent = scriptJquery('#siteuser_cover_settings_pulldown').parent('.seaocore_profile_settings_btn');
    var el = scriptJquery('#setting_button_dropdown');
    if (document.getElementById('siteuser_cover_settings_pulldown').style.display == 'none') {
        document.getElementById('siteuser_cover_settings_pulldown').style.display = "block";
    } else {
        document.getElementById('siteuser_cover_settings_pulldown').style.display = "none";
        scriptJquery('.div.tabs_alt').css({
          'z-index': 12,
        });
    }
    if (document.getElementById('siteuser_cover_settings_options_pulldown')) {
        document.getElementById('siteuser_cover_settings_options_pulldown').style.display = "none";
    }
}
