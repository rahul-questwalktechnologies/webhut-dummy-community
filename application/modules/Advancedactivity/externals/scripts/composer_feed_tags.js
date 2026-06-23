
/* $Id: composer_photo.js 9572 2011-12-27 23:41:06Z john $ */



(function () { // START NAMESPACE
  var $ = 'id' in document ? document.id : window.$;

  Composer.Plugin.AafFeedTags = function(options){

    this.__proto__ = new Composer.Plugin.Interface(options);

    this.name = 'feed-tag';
    this.suggest = null;
    this.addUserArray = new Array();
    this.options = {
      title: 'Tag Friends',
      lang: {}
    };
    this.initialize = function (options) {
      this.elements = new Hash(this.elements);
      this.params = new Hash(this.params);
      this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
      // this.parent(options);

    }
    this.makeActivator = function () {
      if (!this.elements.activator) {
        var self = this;
        this.elements.activator = scriptJquery.crtEle('span', {
          'id': 'compose-' + this.getName() + '-activator',
          'class': 'adv_post_add_user compose-activator',
          'href': 'javascript:void(0);',
          // 'html': ,
          // 'events': {
          //   'click': function () {
          //     self.activate();
          //     setTimeout(function () {
          //       self.toggleTagWith()
          //     }, 100);
          //   }.bind(this)
          // }
        }).html('<span>' + this._lang(this.options.title) + '</span>')
        .injectSeaoCustom(this.getComposer().getActivatorContent().find(".aaf_activaor_end"), "before")
        .click(function () {
              self.activate();
              setTimeout(function () {
                self.toggleTagWith()
              }, 100);
            }.bind(this));
        create_tooltip(this).injectSeaoCustom(this.elements.activator);
        this.setActivatorPositions();
      }
    }
    this.attach = function () {
      this.makeActivator();
      this.getComposer().elements.body.on('focus', function () {
        if (scriptJquery('#adv_post_container_tagging').length) {
          scriptJquery('#adv_post_container_tagging').css('display', 'none');
        }
      }.bind(this));
      return this;
    }
    this.activate = function () {
      if (this.elements.taggingCountContainer)
        return;
      this.elements.taggingContainer = scriptJquery.crtEle('div', {
        'id': 'adv_post_container_tagging',
        'class': 'adv_post_container_tagging',
        'title': 'Who are you with?'
      }).css('display','none').injectSeaoCustom(scriptJquery('#compose-tray'), 'after');
      this.elements.taggedWrapper = scriptJquery.crtEle('div', {
        'id': 'tagged-wrapper',
        'class': 'form-wrapper',
      }).injectSeaoCustom(this.elements.taggingContainer);
      this.elements.taggedLabel = scriptJquery.crtEle('div', {
        'id': 'tagged-label',
        'class': 'form-label',
      }).html(en4.core.language.translate('With')).injectSeaoCustom(this.elements.taggedWrapper);
      this.elements.taggedElement = scriptJquery.crtEle('div', {
        'id': 'tagged-element',
        'class': 'form-element',
      }).css('height','0px').injectSeaoCustom(this.elements.taggedWrapper);
      console.log(this.elements.taggedElement,'tagged-element');

      this.elements.inputHidden = scriptJquery.crtEle('input', {
        'id': 'tagged_freinds_ids',
        'name': 'tagged_freinds_ids',
        'type': 'hidden',
        'value': ''
      }).injectSeaoCustom(this.elements.taggingContainer);
      this.elements.taggedTextWrapper = scriptJquery.crtEle('div', {
        'id': 'tagged-text-wapeer',
        'class': 'tagged-text-wapeer',
      }).css('height','0px').injectSeaoCustom(this.elements.taggingContainer);
      this.elements.input = scriptJquery.crtEle('input', {
        'id': 'friendas_tag_body_aaf',
        'name': 'friendas_tag_body_aaf',
        'placeholder': 'Who are you with?',
        'type': 'text',
        'autocomplete': 'off',
        'class': 'compose-textarea'
      }).injectSeaoCustom(this.elements.taggedTextWrapper);
      if (scriptJquery('#compose-checkin-composer-display').length) {
        this.elements.taggingCountContainer = scriptJquery.crtEle('div', {
          'class': 'adv_post_container_tagged_cont'
        }).injectSeaoCustom(scriptJquery('#compose-checkin-composer-display'), 'before');
      } else {
        this.elements.taggingCountContainer = scriptJquery.crtEle('div', {
          'class': 'adv_post_container_tagged_cont'
        }).injectSeaoCustom(scriptJquery('#composer_preview_display_tray'));
      }

      this.elements.taggingMDash = scriptJquery.crtEle('span', {
        'class': 'friendas_tag_body_aaf_content',
        'id': 'friendas_tag_body_aaf_content'
      }).injectSeaoCustom(this.elements.taggingCountContainer);
      this.getSuggest();
    }
    this.deactivate = function () {
      if (this.elements.taggingCountContainer)
        this.elements.taggingCountContainer.remove();
      this.elements.taggingCountContainer = null;
      this.resetMdashMdot();
      if (scriptJquery('#adv_post_container_tagging').length) {
          scriptJquery('#adv_post_container_tagging').css('display', 'none');
      }
    }
    this.getSuggest = function () {
      var el = scriptJquery('#adv_post_container_tagging');
      if (el && el.css('display') == 'block') {
        el.css('display','none');
      }
      try {
        this.elements.taggedElement.find('.tag').each(function (elemnt) {
          elemnt.remove();
        });
      } catch (e) {
        console.log(e);
      }
      if (this.elements.inputHidden)
        this.elements.inputHidden.val('');
      if (scriptJquery('#friendas_tag_body_aaf_content').length)
        scriptJquery('#friendas_tag_body_aaf_content').html( "" );
      var self = this;
      scriptJquery(this.elements.input).selectize({
      maxItems: 10,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: false,
      render: {
        option: function(item, escape) {
         return `<div>
         <span class="option-image">${item.photo}</span>
         <span class="option-label">${item.label}</span>
         </div>`;
       }
     },
     onItemAdd: function(value, $item) {
      if(value in this.options) {
        // document.getElementById('tagged_freinds_ids').value += "," + this.options[value].id;
          var data = this.options[value];
          if (self.elements.inputHidden.val().split(',').indexOf("" + data.id) == -1) {
            self.elements.inputHidden.val(self.elements.inputHidden.val() ? self.elements.inputHidden.val() + ',' + data.id : data.id);
            self.addUserArray[data.id] = new Array();
            self.addUserArray[data.id]['label'] = data.label;
            self.addUserArray[data.id]['url'] = data.url;
            // $item.remove();
            scriptJquery('#friendas_tag_body_aaf-selectized').attr('placeholder','Who are you with?');
            self.doPushTag(data.label, data.id, 'tagged_freinds_ids', true);
            setTimeout(function () {
              self.setContentTagUserAAF()
            }, 100);
          } else {
            self.elements.input.val("");
          }
          this.clear();
          this.clearOptions();
        }
    },
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: en4.core.baseUrl + 'advancedactivity/friends/suggest',
          data: { value: query },
          success: function (token) {
            var choice = scriptJquery.crtEle('li', {
            'class': 'autocompleter-choices',
            // 'html': token.photo,
            'id': token.label
          }).html(token.photo);
          scriptJquery.crtEle('div', {
            // 'html': this.markQueryValue(token.label),
            'class': 'autocompleter-choice'
          }).html(token.label).injectSeaoCustom(choice);
          scriptJquery.crtEle('input', {
            'type': 'hidden',
            'value': JSON.stringify(token)
          }).injectSeaoCustom(choice);
          // this.addChoiceEvents(choice).injectSeaoCustom(this.choices);
          // choice.data('autocompleteChoice', token);
          //   var choice = scriptJquery.crtEle('li', {'class': 'autocompleter-choices1', 'id':token.label}).html(token.photo);
          //   scriptJquery.crtEle('div', {'class': 'autocompleter-choice1'}).html(token.label).appendTo(choice);
            choice.appendTo(this.choices);
            choice.data('autocompleteChoice', token);
            callback(token)

          },
          error: function () {
            callback([]);
          }
        });
      },
      // onItemRemove: function(value) {
      //   console.log(value,'value')
      // }
    });
    }
    this.setContentTagUserAAF = function () {
      var toValues = this.elements.inputHidden.val();
      if (toValues == "") {
        scriptJquery('#friendas_tag_body_aaf_content').html( '' );
        this.__proto__.resetMdashMdot.call(this);
      } else {
        var toValueArray = toValues.split(",");
        if (toValueArray.length > 0) {
          this.__proto__.resetMdashMdot.call(this);
          var content = '&nbsp;' + en4.core.language.translate('with') + ' ';
          var id = toValueArray[0];
          var newString = '<a href="' + this.addUserArray[id]['url'] + '">' + this.addUserArray[id]['label'] + '</a>';
          content = content + newString;

          if (toValueArray.length == 2) {
            content = content + '&nbsp;' + en4.core.language.translate('and') + '&nbsp;'
            id = toValueArray[1];
            newString = '<a href="' + this.addUserArray[id]['url'] + '">' + this.addUserArray[id]['label'] + '</a>';
            content = content + newString;

          } else if (toValueArray.length > 2) {
            content = content + '&nbsp;' + en4.core.language.translate('and') + '&nbsp;'
            newString = '<a href="javascript:void(0)">' + (parseInt(toValueArray.length) -
                    1) + '&nbsp;' + en4.core.language.translate('others') + '</a>';
            content = content + newString;
          }
          scriptJquery('#friendas_tag_body_aaf_content').html( content );
        } else {
          scriptJquery('#friendas_tag_body_aaf_content').html( "" );
          this.__proto__.resetMdashMdot.call(this);
        }
      }
      scriptJquery('#composer_preview_display_tray').removeClass('dnone');
      this.elements.input.focus();
      this.elements.input.val('');
    }
    this.toggleTagWith = function () {
      var el = scriptJquery('#adv_post_container_tagging');
      if (el.css('display') == 'block') {
        el.css('display','none');
        if (scriptJquery('#compose-checkin-container-checkin').length) {
          scriptJquery('#compose-checkin-container-checkin').first('label').focus();
        }
        composeInstance.focus();
      } else {
        el.css('display','block');
        if (scriptJquery('#compose-checkin-container-checkin').length) {
          scriptJquery('#compose-checkin-container-checkin').first('label').focus();
        }
        setTimeout(function () {
          scriptJquery('#friendas_tag_body_aaf').focus();
        }.bind(this),100);
        scriptJquery('#friendas_tag_body_aaf').val('');
      }
    }
    this.doPushTag = function (name, toID, newItem, hideLoc) {
      var self = this;
      var tagElement = scriptJquery.crtEle("span");
      tagElement.attr("id","tospan_" + name + "_" + toID);
      tagElement.html(name);
      tagElement.attr('title',en4.core.language.translate('You are with ') + name + '.');
      const aEl = scriptJquery.crtEle('a', {
        // 'html': 'x',
        'href': 'javascript:void(0);',
        'class': 'autocompleter-choice',
        'title': en4.core.language.translate('Remove'),
        // 'events': {
        //   'click': function (e) {
        //     if (e.target.parent())
        //       e.target.parent().remove();
        //     self.removeTaggedFriend(toID, hideLoc);
        //   }.bind(self)
        // }
      }).html('x').click(function (e) {
            if (scriptJquery(e.target).parent())
              scriptJquery(e.target).parent().remove();
            self.removeTaggedFriend(toID, hideLoc);
          }.bind(self))
      .injectSeaoCustom(tagElement);

      scriptJquery('#tagged-wrapper').css('height', 'auto');
      tagElement.addClass("tag");
      tagElement.injectSeaoCustom(this.elements.taggedElement);
      // this.trigger('push');
    }
    this.removeTaggedFriend = function (id) {
      console.log(id);
      id = "" + id;
      var toValues = this.elements.inputHidden.val();
      var toValueArray = toValues.split(",");
      var checkMulti = id.search(/,/);
      if (checkMulti != -1) {
        var recipientsArray = id.split(",");
        for (var i = 0; i < recipientsArray.length; i++) {
          this.removeToTagValueAAF(recipientsArray[i], toValueArray);
        }
      } else {
        this.removeToTagValueAAF(id, toValueArray);
      }
      if (this.elements.inputHidden.val() == "") {
        scriptJquery('#tagged-wrapper').css('height', '0');
      }
      scriptJquery('#friendas_tag_body_aaf').disabled = false;
    }
    this.removeToTagValueAAF = function (id, toValueArray) {
      for (var i = 0; i < toValueArray.length; i++) {
        if (toValueArray[i] == id)
          toValueIndex = i;
      }
      toValueArray.splice(toValueIndex, 1);
      this.elements.inputHidden.val(toValueArray.join());
      var self = this;
      setTimeout(function () {
        self.setContentTagUserAAF()
      }, 100);
    }
  };



})(); // END NAMESPACE
