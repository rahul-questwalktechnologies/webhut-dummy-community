// this only use for lightbox not use in others
// we have remove baseY and using this in view.tpl and set dynamically line no 306
var Tagger = function(el, options){

  this.options = {
    // Local options
    title: false,
    description: false,
    transImage:
      en4.core.staticBaseUrl +
      "application/modules/Seaocore/externals/images/trans.gif",
    existingTags: [],
    tagListElement: false,
    linkElement: false,
    noTextTagHref: true,
    guid: false,
    enableCreate: false,
    enableDelete: false,
    baseY: 0,

    // Create
    createRequestOptions: {
      url: "",
      data: {
        format: "json",
      },
    },
    deleteRequestOptions: {
      url: "",
      data: {
        format: "json",
      },
    },

    // Cropper options
    cropOptions: {
      preset: [10, 10, 58, 58],
      min: [48, 48],
      max: [128, 128],
      handleSize: 8,
      opacity: 0.6,
      color: "#7389AE",
      border: "externals/moolasso/crop.gif",
    },

    // Autosuggest options
    suggestProto: "local",
    suggestParam: [],
    suggestOptions: {
      minLength: 0,
      maxChoices: 100,
      delay: 250,
      selectMode: "pick",
      //'autocompleteType': 'message',
      multiple: false,
      className: "message-autosuggest",
      filterSubset: true,
      tokenFormat: "object",
      tokenValueKey: "label",
      injectChoice: $empty,
      onPush: $empty,

      prefetchOnInit: true,
      alwaysOpen: true,
      ignoreKeys: true,
    },
  };

  this.initialize = function (el, options) {
    el = scriptJquery(el);

    if (el.prop("tagName").toLowerCase() != "img") {
      this.image = el.find("img");
    } else {
      this.image = el;
    }

    this.element = el;
    this.count = 0;

    this.options = scriptJquery.extend(this.options, options);
    //this.element.addEvent('')

    this.options.existingTags.each(this.addTag.bind(this));
  };

  this.begin = function () {
    if (!this.options.enableCreate) return;
    this.getCrop();
    this.getForm();
    this.getSuggest();
    this.fireEvent("onBegin");
  };

  this.end = function () {
    if (this.crop) {
      this.crop.destroy();
      delete this.crop;
    }
    if (this.form) {
      this.form.destroy();
      delete this.form;
    }
    if (this.suggest) {
      delete this.suggest;
    }
    this.fireEvent("onEnd");
  };

  this.getCrop = function () {
    if (!this.crop) {
      var options = $merge(this.options.cropOptions, {});
      this.crop = new Lasso.Crop(this.image, options);
      this.crop.addEvent("resize", this.onMove.bind(this));
      this.crop.refresh();
    }

    return this.crop;
  };

  this.getForm = function () {
    if (!this.form) {
      this.form = scriptJquery
        .crtEle("div", {
          id: "tagger_form",
          class: "tagger_form",
          styles: {
            position: "absolute",
            "z-index": "100000",
            width: "150px",
            //'height' : '300px'
          },
        })
        .insertAfter(this.element);

      // Title
      if (this.options.title) {
        scriptJquery
          .crtEle("div", {
            class: "media_photo_tagform_titlebar",
            html: this.options.title,
          })
          .appendTo(this.form);
      }

      // Container
      this.formContainer = scriptJquery
        .crtEle("div", {
          class: "media_photo_tagform_container",
        })
        .appendTo(this.form);

      // Description
      if (this.options.description) {
        scriptJquery
          .crtEle("div", {
            class: "media_photo_tagform_text",
            html: this.options.description,
          })
          .appendTo(this.formContainer);
      }

      // Input
      this.input = scriptJquery
        .crtEle("input", {
          id: "tagger_input",
          class: "tagger_input",
          type: "text",
          styles: {},
        })
        .appendTo(this.formContainer);

      // Choices
      this.choices = scriptJquery
        .crtEle("div", {
          class: "tagger_list",
        })
        .appendTo(this.formContainer);

      // Submit container
      var submitContainer = scriptJquery
        .crtEle("div", {
          class: "media_photo_tagform_submits",
        })
        .appendTo(this.formContainer);

      var self = this;
      scriptJquery
        .crtEle("a", {
          id: "tag_save",
          href: "javascript:void(0);",
          html: en4.core.language.translate("Save"),
          events: {
            click: function () {
              var data = {}; //JSON.decode(choice.find('input').value);
              data.label = self.input.val();
              if ($type(data.label) && data.label != "") {
                data.extra = self.coords;
                self.createTag(data);
              }
            },
          },
        })
        .appendTo(submitContainer);

      scriptJquery
        .crtEle("a", {
          id: "tag_cancel",
          href: "javascript:void(0);",
          html: en4.core.language.translate("Cancel"),
          events: {
            click: function () {
              this.end();
            }.bind(this),
          },
        })
        .appendTo(submitContainer);

      this.input.focus();
    }

    return this.form;
  };

  this.getSuggest = function () {
    if (!this.suggest) {

      this.choices = scriptJquery.crtEle('ul', {
        'class':'tag-autosuggest',
        'tabindex' : "0",
      }).insertAfter(this.element);

      var self = this;
      var options = {
        disabledSuggest: true,
        response: function(event, ui ) {
          if(self.choices)
            self.choices.html("");
          
          if(typeof ui.content === "undefined"){
            return false;
          }
          ui.content.forEach((token)=>{
            var choice = scriptJquery.crtEle('li', {
              'class': 'autocompleter-choices',
              'id': token.guid,
              'tabindex' : "-1"
            }).html(token.photo || '');

            scriptJquery.crtEle('div', {
              'class' : 'autocompleter-choice'
            }).html(token.label).appendTo(choice);

            scriptJquery.crtEle('input', {
              'type' : 'hidden',
              'value' : JSON.stringify(token)
            }).appendTo(choice);
            
            choice.data('autocompleteChoice', token);
            
            choice.click(function(e){
              options.select.call(this,e);
            });
            choice.appendTo(self.choices);

          });
        },
        select: function(event) { 
          var data = JSON.parse(choice.find("input").val());
          data.extra = self.coords;
          self.createTag(data);

          self.choices.remove();
          delete self.choices;
        },
        close: function(event, ui ) {
          if(self.choices)
            self.choices.remove();
          delete self.choices;
        },
      };
      if( this.options.suggestProto == 'local' ) {
        options['source'] = this.options.suggestParam;
        this.suggest = this.getHiddenInput().autocomplete(options);
      } else if( this.options.suggestProto == 'request.json' ) {
        options['source'] = function(request, response) { 
            if(self.cache[request.term]){
               response(self.cache[request.term]);
            } else {
              scriptJquery.ajax({
                url: self.options.suggestOptions.url,
                dataTyp: 'json',
                method: 'post',
                data: scriptJquery.extend({ value: request.term },self.options.suggestOptions.data),
                success: function (transformed) {
                  transformed = scriptJquery.parseJSON(transformed);
                  response(transformed);
                  self.cache[request.term] = transformed;
                },
                error: function () {
                    response([]);
                }
            });
          }
        };
        this.suggest = this.getHiddenInput().autocomplete(options);
      }
    }

    return this.suggest;
  };

  this.getTagList = function () {
    if (!this.tagList) {
      if (!this.options.tagListElement) {
        this.tagList = scriptJquery
          .crtEle("div", {
            class: "tag_list",
          })
          .insertAfter(this.element);
      } else {
        this.tagList = scriptJquery(this.options.tagListElement);
      }
    }

    return this.tagList;
  };

  this.onMove = function (coords) {
    this.coords = coords;
    var pos = { x: 0, y: 0 }; //this.element.getPosition();
    var form = this.getForm();
    form.css({
      top: pos.y + coords.y + 20,
      left: pos.x + coords.x + coords.w + 20,
    });
  };

  // Tagging stuff

  this.addTag = function (params) {
    // Required: id, text, x, y, w, h

    if ("object" != $type(params)) {
      //alert('This entry has already been tagged.');
      return;
    }
    // we have remove baseY and using this in view.tpl and set dynamically
    var baseX = 0,
      baseY = 0,
      baseW = 0,
      baseH = 0;
    baseY = this.options.baseY;
    this.options.baseY = 0;

    ["x", "y", "w", "h"].each(function (key) {
      params.extra[key] = parseInt(params.extra[key]);
    });

    if (this.options.noTextTagHref && params.tag_type == "core_tag") {
      delete params.href;
    }

    // Make tag
    var tag = scriptJquery
      .crtEle("div", {
        id: "tag_" + params.id,
        class: "tag_div",
        html:
          '<img src="' +
          this.options.transImage +
          '" width="100%" height="100%" />',
        styles: {
          position: "absolute",
          width: params.extra.w,
          height: params.extra.h,
          top: baseY + params.extra.y,
          left: baseX + params.extra.x,
        },
        events: {
          mouseover: function () {
            this.showTag(params.id);
          }.bind(this),
          mouseout: function () {
            this.hideTag(params.id);
          }.bind(this),
        },
      })
      .insertAfter(this.element);

    // Make label
    // Note: we need to use visibility hidden to position correctly in IE
    var label = scriptJquery
      .crtEle("span", {
        id: "tag_label_" + params.id,
        class: "tag_label",
        html: params.text,
        styles: {
          position: "absolute",
        },
      })
      .insertAfter(this.element);

    var labelPos = {};
    labelPos.top = baseY + params.extra.y + tag.getSize().y;
    labelPos.left = Math.round(
      baseX + params.extra.x + tag.getSize().x / 2 - label.getSize().x / 2
    );

    if (this.element.getSize().y < labelPos.top.toInt() + 20) {
      labelPos.top = baseY + params.extra.y - label.getSize().y;
    }

    label.css(labelPos);

    this.hideTag(params.id);

    var isFirst = !$type(this.count) || this.count == 0;
    this.getTagList().css("display", "");

    // Make list
    if (!isFirst)
      scriptJquery
        .crtEle("span", {
          id: "tag_comma_" + params.id,
          class: "tag_comma",
          html: ",",
        })
        .appendTo(this.getTagList());

    // Make other thingy
    var info = scriptJquery
      .crtEle("span", {
        id: "tag_info_" + params.id,
        class: "tag_info media_tag_listcontainer",
      })
      .appendTo(this.getTagList());

    var activator = scriptJquery
      .crtEle("a", {
        id: "tag_activator_" + params.id,
        class: "tag_activator",
        href: params.href || null,
        html: params.text,
        events: {
          mouseover: function () {
            this.showTag(params.id);
          }.bind(this),
          mouseout: function () {
            this.hideTag(params.id);
          }.bind(this),
        },
      })
      .appendTo(info);

    // Delete
    if (this.checkCanRemove(params.id)) {
      info.appendText(" (");
      var destroyer = scriptJquery
        .crtEle("a", {
          id: "tag_destroyer_" + params.id,
          class: "tag_destroyer albums_tag_delete",
          href: "javascript:void(0);",
          html: en4.core.language.translate("delete"),
          events: {
            click: function () {
              this.removeTag(params.id);
            }.bind(this),
          },
        })
        .appendTo(info);
      info.appendText(")");
    }

    this.count++;
  };

  this.createTag = function (params) {
    if (!this.options.enableCreate) return;

    // Send request
    var requestOptions = scriptJquery.extend(
      this.options.createRequestOptions,
      {
        data: scriptJquery.extend(params, {}),
        onComplete: function (responseJSON) {
          this.addTag(responseJSON);
        }.bind(this),
      }
    );
    var request = scriptJquery.ajax(requestOptions);
    // request.send();

    // End tagging
    this.end();
  };

  this.removeTag = function (id) {
    if (!this.checkCanRemove(id)) return;

    // Remove from frontend
    var next = scriptJquery("tag_info_" + id).next();
    if (next && next.html().trim() == ",") next.remove();
    scriptJquery("tag_" + id).remove();
    scriptJquery("tag_label_" + id).remove();
    scriptJquery("tag_info_" + id).remove();
    this.count--;

    // Send request
    var requestOptions = scriptJquery.extend(this.options.deleteRequestOptions, {
      data: {
        tagmap_id: id,
      },
      success: function (responseJSON) {}.bind(this),
    });
    var request = scriptJquery.ajax(requestOptions);
    // request.send();
  };

  this.checkCanRemove = function (id) {
    // Check if can remove
    var tagData;
    this.options.existingTags.each(function (datum) {
      if (datum.tagmap_id == id) {
        tagData = datum;
      }
    });

    if (this.options.enableDelete) return true;

    if (tagData) {
      if (tagData.tag_type + "_" + tagData.tag_id == this.options.guid)
        return true;
      if (tagData.tagger_type + "_" + tagData.tagger_id == this.options.guid)
        return true;
    }

    return false;
  };

  this.showTag = function (id) {
    scriptJquery("#" + "tag_" + id) /*.addClass('tag_div')*/
      .removeClass("tag_div_hidden");
    scriptJquery("#" + "tag_label_" + id) /*.addClass('tag_label')*/
      .removeClass("tag_label_hidden");
  };

  this.hideTag = function (id) {
    if (scriptJquery("#" + "tag_" + id).length)
      scriptJquery("#" + "tag_" + id).addClass(
        "tag_div_hidden"
      ) /*.removeClass('tag_div')*/;
    if (scriptJquery("#" + "tag_label_" + id).length)
      scriptJquery("#" + "tag_label_" + id).addClass(
        "tag_label_hidden"
      ) /*.removeClass('tag_label')*/;
  };

  this.initialize(el, options);
};
