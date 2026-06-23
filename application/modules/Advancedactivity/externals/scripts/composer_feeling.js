
/* $Id: composer_photo.js 9572 2011-12-27 23:41:06Z john $ */



(function () { // START NAMESPACE
  var $ = 'id' in document ? document.id : window.$;
  Composer.Plugin.AafFeeling = function(options){

    this.__proto__ = new Composer.Plugin.Interface(options);

    this.name= 'feeling';

    this.options= {
      title: 'Feeling/Activity',
      lang: {}
    };
    this.preAutoSuggest= [];
    this.call_empty_suggest= false;
    this.add_location= false;
    this.navigator_location_shared= false;
    this.listAutoSuggest= false;
    this.selectedListData= null;
    this.selectedFeelingData= null;
    this.initialize= function (options) {
      this.elements = new Hash(this.elements);
      // this.params = new Hash(this.params);
      // this.parent(options);
      this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));

    }
    this.makeActivator= function () {
      if (!this.elements.activator) {
        this.elements.activator = scriptJquery.crtEle('span', {
          'id': 'compose-' + this.getName() + '-activator',
          'class': 'adv-post-feeling compose-activator',
          'href': 'javascript:void(0);',
          // 'html': '<span>' + this._lang(this.options.title) + '</span>',
          // 'events': {
          //   'click': this.feelingToogle.bind(this)
          // }
        })
        this.elements.activator.html('<span>' + this._lang(this.options.title) + '</span>').injectSeaoCustom(this.getComposer().getActivatorContent().find(".aaf_activaor_end"), "before");
        this.elements.activator.click(function(e) {
          e.preventDefault();
          this.feelingToogle();
        }.bind(this));
        create_tooltip(this).injectSeaoCustom(this.elements.activator);
        this.setActivatorPositions();
      }
    }
    this.attach= function () {
      if (!this.elements.feeling) {
        var composer = this.getComposer();
        this.makeActivator();
        var composer_tray = composer.getTray();
        this.elements.container = scriptJquery.crtEle('div', {
          'id': 'compose-' + this.getName() + '-container-feeling',
          'class': 'adv_post_container_feeling dnone',
          'title': this._lang('What are you doing?'),
          'style': {

          }
        });
        this.elements.contentdisplay = scriptJquery.crtEle('div', {
          'id': 'compose-' + this.getName() + '-container-display',
          'class': 'dnone',
          'title': this._lang('What are you doing?')
        });
        this.elements.contentdisplay.injectSeaoCustom(this.elements.container);

        this.elements.feelingListDisplay = scriptJquery.crtEle('div', {
          'class': 'composer-feeling-list-display',
        });
        this.elements.feelingListDisplay.injectSeaoCustom(this.elements.contentdisplay);

        this.elements.feelingContainer = scriptJquery.crtEle('div', {
          'class': 'composer-feeling-container',
        });
        this.elements.feelingContainer.injectSeaoCustom(this.elements.contentdisplay);

        this.elements.input = scriptJquery.crtEle('input', {
          'type': 'text',
          'id': 'compose-' + this.getName(),
          'name': 'compose-' + this.getName(),
          'placeholder': this._lang('What are you doing?'),
          'class': 'compose-textarea'
        });
        this.elements.input.injectSeaoCustom(this.elements.feelingContainer);

        this.elements.feelingClose = scriptJquery.crtEle('a', {
          'html': '',
          'class': 'compose-feeling-remove'
        });
        this.elements.feelingClose.injectSeaoCustom(this.elements.feelingContainer);
        this.elements.input.on('input', this.removeFeelingChild.bind(this));
        this.elements.feelingClose.on('click', this.resetData.bind(this));

        this.elements.feelingListContainer = scriptJquery.crtEle('div', {
          'class': 'composer-feeling-list-container',
        });
        this.elements.feelingListContainer.injectSeaoCustom(this.elements.container);

        this.elements.listInput = scriptJquery.crtEle('input', {
          'type': 'text',
          'id': 'compose-list-' + this.getName(),
          'name': 'compose-list-' + this.getName(),
          'placeholder': this._lang('What are you doing?'),
          'class': 'compose-textarea'
        });
        this.elements.listInput.injectSeaoCustom(this.elements.feelingListContainer);


        this.elements.container.injectSeaoCustom(scriptJquery('#'+composer_tray.selector), "before");
        // scriptJquery('#'+composer_tray.selector).css('display','block');
        var self = this;
        this.elements.comnposerTrydisplay = scriptJquery.crtEle('span', {
          'id': 'compose-' + this.getName() + '-composer-display',
          'class': 'compose-feeling-display',
        });
        this.elements.comnposerTrydisplay.injectSeaoCustom(scriptJquery('#composer_preview_display_tray'), 'top');
        //Stop to load click functionality
        // this.elements.comnposerTrydisplay.on('click', this.showContentdisplay.bind(this));
        // Submit

        scriptJquery(composer).on('editorSubmit', this.submit).bind(this);
        this.setPreChoices();
        // After Submit
        scriptJquery(composer).on('editorSubmitAfter', this.submitAfter).bind(this);
        scriptJquery(composer).on('editorReset', this.resetcontent).bind(this);
      }
      return this;
    }
    this.setPreChoices = function () {
      var self = this;
      var request = scriptJquery.ajax({
        'url': en4.core.baseUrl + 'advancedactivity/feeling/getpre-choices',
        'method': 'post',
        dataType:'json',
        'data': {
          'format': 'json',
        },
        'success': function (responseJSON) {
          self.preAutoSuggest = responseJSON;
          self.setListAutoSuggest(responseJSON.parent);
        }
      });
      
    }
    this.reset= function () {
    }
    this.detach= function () {
      return this;
    }
    this.activate= function () {
    }
    this.deactivate= function () {
      this.submitAfter();
      this.resetcontent();
    }
    this.resetcontent= function () {
      this.resetData();
      this.elements.container.addClass('dnone');
    }
    this.feelingToogle= function () {
      if(this.elements.comnposerTrydisplay){
        this.elements.comnposerTrydisplay.injectSeaoCustom(scriptJquery('#composer_preview_display_tray'), 'top');
        // this.elements.comnposerTrydisplay.on('click', this.showContentdisplay.bind(this));
      }
      if (!this.elements.container.hasClass("dnone") && !this.selectedListData) {
        this.resetcontent();
      } else {
        this.elements.container.removeClass('dnone');
        // this.elements.listInput.focus();
      }

    }
    this.getEmptySuggest= function () {
      if (this.call_empty_suggest)
        return;
      this.elements.input.focus();
      if (this.suggest && this.suggest.element.value == '') {
        this.suggest.queryValue = ' ';
        this.suggest.prefetch();
      }

      this.call_empty_suggest = true;
    }
    this.setListAutoSuggest= function (lists) {
      this.listSuggestContener = scriptJquery.crtEle('div', {
        'class': 'feeling-autosuggest-container',
        'id': 'feeling-list-autosuggest-container',
      });

      this.listChoicesSliderArea = scriptJquery.crtEle('div', {
        'class': 'feeling-autosuggest-wapper'
      });

      this.listChoices = scriptJquery.crtEle('ul', {
        'class': 'feeling-autosuggest',
      });
      this.listChoices.injectSeaoCustom(this.listChoicesSliderArea);

      this.listChoicesSliderArea.injectSeaoCustom(this.listSuggestContener);
      
      this.cus = scriptJquery.crtEle('div', {
        'class': 'clr'
      });
      this.cus.injectSeaoCustom(this.listSuggestContener);
      var self = this;

      this.listSuggestContener.injectSeaoCustom(this.elements.listInput, 'after');
      // this.listScroller = new SEAOMooVerticalScroll(this.listChoicesSliderArea, this.listChoices, {});
      var options =  scriptJquery("#compose-list-feeling").selectize({
        maxItems: 1,
        options: lists,
        labelField: "title",
        valueField: "title",
        searchField: ["title"],
        dataAttr:'test-title',
        render: {
          option: function(item, escape) {
            return "<div id='"+item.id+"' url='"+item.url+"' tagline='"+item.tagline+"' ><img src='"+item.url+"' alt='flag' />&nbsp;" + escape(item.title) + "</div>";
          },
          item: function(item, escape) {
            return "<div id='"+item.id+"' title='"+item.title+"' value='"+item.id+"' tagline='"+item.tagline+"' >" + escape(item.title) + "</div>";
          }
        },
        // plugins: ["optgroup_columns"],
        onItemAdd: function(value, $item) {
                  self.setFeelingList($item);
                  self.getSuggest($item)
            },
      });

    }
    this.getSuggest= function (data) {

      // if (this.suggest) {
         // scriptJquery("#compose-feeling").selectize()[0].selectize.options='';
      // }


      var preload = this.preAutoSuggest.child[data.attr('id')];
      if (!this.suggest) {
        this.suggestContener = scriptJquery.crtEle('div', {
          'class': 'feeling-autosuggest-container dnone',
          'id': 'feeling-autosuggest-container',
        });

        this.choicesSliderArea = scriptJquery.crtEle('div', {
          'class': 'feeling-autosuggest-wapper'
        });

        this.choices = scriptJquery.crtEle('ul', {
          'class': 'feeling-autosuggest',
        }).injectSeaoCustom(this.choicesSliderArea);

        this.choicesSliderArea.injectSeaoCustom(this.suggestContener);
        scriptJquery.crtEle('div', {
          'class': 'clr'
        }).injectSeaoCustom(this.suggestContener);


        this.suggestContener.injectSeaoCustom(this.elements.input, 'after');
        // if (!this.scroller) {
        //   this.scroller = new SEAOMooVerticalScroll(this.choicesSliderArea, this.choices, {});
        // }
      }
        var self = this;
        // if (this.suggest){
        // scriptJquery('#compose-feeling').parents('.composer-feeling-container').find('.selectize-control').remove();
        // } 
        // if (this.suggest){ 
        // this.selectize.destroy();}
        // scriptJquery('.selectize-control compose-textarea single').destroy();

       this.suggest  =  scriptJquery("#compose-feeling").selectize({
          maxItems: 1,
          persist: false,

          options: preload,
          labelField: "title",
          valueField: "title",
          titleField: "title",
          searchField: ["title"],
          create: false,
          render: {
            option: function(item, escape) {
              return "<div><img src='"+item.url+"' alt='flag' />&nbsp;" + escape(item.title) + "</div>";
            },
            item: function(item, escape) {
              return "<div id='"+item.id+"' title='"+item.title+"' value='"+item.id+"' url='"+item.url+"' >" + escape(item.title) + "</div>";
            }
          },
          onItemAdd: function(value, $item) {
            self.setFeeling($item);
              },
        });

      return this.suggest;
    }
    this.setFeelingList= function (data) {
      this.selectedListData = data;
      if (!data.attr('tagline')) {
        this.elements.input.attr('placeholder', this._lang('What are you ' + data.html() + '?'));
      } else {
        this.elements.input.attr('placeholder', data.attr('tagline'));
      }
      this.elements.input.value = '';
      var self = this;
      this.elements.contentdisplay.removeClass('dnone');
      this.elements.feelingListContainer.addClass('dnone');

      this.elements.listFeelingspan = scriptJquery.crtEle('span', {
        'class': 'tag',
        // 'html': data.title,
        'id': 'parent_feeling_id',
        'feeling_id': data.attr('id'),
        // 'events': {
        //   'click': this.removeFeeling.bind(this)
        // }
      });
      this.elements.listFeelingspan.html(data.html()).injectSeaoCustom(this.elements.feelingListDisplay);
        this.elements.listFeelingspan.click(function(e) {
          e.preventDefault();
          this.removeFeeling();
        }.bind(this));

      // this.getSuggest();
      // var tokens = this.preAutoSuggest.child[data[0].dataset.value];
      // this.suggest.tokens = tokens;
      // this.suggest.update(tokens);
      // this.elements.input.focus();
    }
    this.showContentdisplay= function () {
      this.elements.contentdisplay.removeClass('dnone');
      this.elements.input.focus();
      // this.suggest.prefetch();
    }
    this.setFeeling= function (data) {
      var self = this;
      this.selectedFeelingData = data;
      this.elements.input.value = data.title;
      this.elements.feelingContainer.addClass('feeling_added');
      this.elements.contentdisplay.addClass('dnone');

      var content = ' ' + this.selectedListData.html() + '  ';
      this.elements.comnposerTrydisplay.html(content);
      var content = '<a id="child_feeling" href = "javascript:void(0)">' + data.html() + '</a>' + '  ';
      this.elements.comnposerTrydisplay.html(' <img id="child_feeling_image" src="' + data.attr('url') + '" height="20px" width="20px" />' + this.elements.comnposerTrydisplay.html() + ' ' + content);
      this.elements.comnposerTrydisplay.attr('style','display:block');

      this.setMdashMdot();
      this.getComposer().focus();
      this.getComposer().pluginReady = true;
      var submitEl = scriptJquery(this.getComposer().options.submitElement);
      if (submitEl) {
        submitEl.css('display', '');
      }
      scriptJquery('#compose-feeling-activator').addClass('active');
    }
    this.removeFeeling= function () {
      if (!this.selectedListData) {
        return;
      }
      this.elements.feelingListContainer.removeClass('dnone');
      this.elements.contentdisplay.addClass('dnone');
      this.elements.feelingListDisplay.empty();
      this.elements.input.val('');
      this.selectedListData = null;
      this.selectedFeelingData = null;
      this.elements.comnposerTrydisplay.empty();
      this.elements.comnposerTrydisplay.attr('style','display:none');
      scriptJquery('#compose-feeling-selectized').attr('placeholder','');
      this.elements.listInput.focus();
      this.elements.input.attr('placeholder', this._lang('What are you doing?'));
      this.resetMdashMdot();

    }
    this.removeFeelingChild= function () {
      if (!this.selectedFeelingData) {
        return;
      }
      this.elements.feelingContainer.removeClass('feeling_added');
      if (!this.selectedListData.tagline) {
        this.elements.input.attr('placeholder', this._lang('What are you ' + this.selectedListData.html() + '?'));
      } else {
        this.elements.input.attr('placeholder', this.selectedListData.tagline);
      }
      this.selectedFeelingData = null;
      this.elements.comnposerTrydisplay.empty();
      this.elements.comnposerTrydisplay.attr('style','display:none');
      this.elements.input.focus();
      this.resetMdashMdot();
      this.getComposer().signalPluginReady(false);
      scriptJquery('#compose-feeling-activator').removeClass('active');
    }
    this.resetData= function () {
      this.removeFeelingChild();
      this.removeFeeling();
      this.elements.comnposerTrydisplay.empty();
      this.elements.comnposerTrydisplay.attr('style','display:none');
      this.resetMdashMdot();
    }
    // this.customeditorSubmit=function() {
    //   this.submit();
    // }
    this.submit= function () {
      if (this.selectedListData != null && this.selectedFeelingData != null) {
        this.makeFormInputs({
          parent: this.selectedListData.attr('id')
        });
        this.makeFormInputs({
          child: this.selectedFeelingData.attr('id')
        });
        this.makeFormInputs({
          type: this.selectedFeelingData.attr('type')
        });
        this.makeFormInputs({
          childtitle: this.selectedFeelingData.attr('title')
        });
      }
    }
    this.submitAfter= function () {

      if (this.elements.container && this.elements.container.hasClass("dblock")) {
        this.elements.container.removeClass("dblock").addClass("dnone")
      }
      if (scriptJquery('#composer-input-feeling-childtitle').length) {
        scriptJquery('#composer-input-feeling-childtitle').remove();
      }
      if (scriptJquery('#composer-input-feeling-child').length) {
        scriptJquery('#composer-input-feeling-child').remove();
      }
      if (scriptJquery('#composer-input-feeling-parent').length) {
        scriptJquery('#composer-input-feeling-parent').remove();
      }
      if (scriptJquery('#composer-input-feeling-type').length) {
        scriptJquery('#composer-input-feeling-type').remove();
      }
    }
    this.makeFormInputs= function (data) {
      
      for (let [key, value] of Object.entries(new Hash(data))) {
        this.setFormInputValue(key, value);
      }
      // new Hash(data).each(function (value, key) {
      //   this.setFormInputValue(key, value);
      // }.bind(this));
    }

    // make feeling hidden input and set value into composer form
    this.setFormInputValue= function (key, value) {
      var elName = 'aafComposerForm' + key.toUpperCase();
      var composerObj = this.getComposer();
      if (composerObj.elements.has(elName))
        composerObj.elements.children(elName).remove();
      // composerObj.elements.attr(elName, 
        scriptJquery.crtEle('input', {
        'type': 'hidden',
        'name': 'composer[feeling][' + key + ']',
        'id': 'composer-input-feeling-' + key,
        'value': value || ''
      }).injectSeaoCustom(composerObj.getInputArea());
      // composerObj.elements.children(elName).val(value);
    }

  };
})(); // END NAMESPACE
