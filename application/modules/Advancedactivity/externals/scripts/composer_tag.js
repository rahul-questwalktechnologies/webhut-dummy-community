
/* $Id: composer_tag.js 9572 2011-12-27 23:41:06Z john $ */



(function() { // START NAMESPACE
var $ = 'id' in document ? document.id : window.$;


Composer.Plugin.Aaftag = function(options){

  this.__proto__ = new Composer.Plugin.Interface({});

  this.name = 'tag';

  this.options = {
    'enabled' : false,
    requestOptions : {},
    'suggestOptions' : {
      'minLength': 0,
      'maxChoices' : 9,
      'delay' : 250,
      'selectMode': 'pick',
      'multiple': false,
      'filterSubset' : true,
      'tokenFormat' : 'object',
      'tokenValueKey' : 'label',
      'injectChoice': function(){},
      'onPush' : function(){},

      'prefetchOnInit' : true,
      'alwaysOpen' : false,
      'ignoreKeys' : true
    }
  };

  this.initialize = function(options) {
    this.params = new Hash(this.params);
    this.__proto__.initialize.call(this,options);
  }

  this.suggest = false;

  this.attach = function() {
    if(!this.options.enabled ) return;
      this.__proto__.attach.call(this);

    // Poll for links
    /*
    this.interval = (function() {
      this.poll();
    }).periodical(250, this);
    */
    var self = this;
    this.getComposer().elements.body.on('keydown',function (event) {
        // if (self.suggest && self.suggest.visible && event) {
        //   self.suggest.onCommand(event);
        //   if (self.suggest.stopKeysEvent){
        //     event.stop();
        //     return;
        //   }
        // }
        self.monitor.bind(self)(event);
      }
    );

    this.getComposer().elements.body.on('keypress', this.monitor.bind(this));
    this.getComposer().elements.body.on('click', this.monitor.bind(this));
    this.getComposer().getForm().on('editorSubmit', this.submit.bind(this));
    this.getComposer().getForm().on('editorExtractTag', this.extractTag.bind(this));

    this.getComposer().getForm().on('editorHighlighter', this.highlight.bind(this));

    
    this.monitorLastContent = '';
    this.monitorLastMatch = '';
    this.monitorLastKeyPress = $time();
    this.getComposer().elements.body.on('keypress', function() {
      this.monitorLastKeyPress = $time();
    }.bind(this));
    
    return this;
  };

  this.detach = function() {
    if( !this.options.enabled ) return;
    this.__proto__.detach.call(this);
    this.getComposer().elements.body.off('keypress', this.monitor.bind(this));
    this.getComposer().elements.body.off('click', this.monitor.bind(this));
    this.getComposer().getForm().off('editorSubmit', this.submit.bind(this));
    this.getComposer().getForm().off('editorExtractTag', this.extractTag.bind(this));

    this.getComposer().getForm().off('editorHighlighter', this.highlight.bind(this));

    if( this.interval ) clearInterval(this.interval);
    return this;
  }

  this.activate = function(){};

  this.deactivate = function(){};

  this.poll = function() {};

  this.monitor = function(e) {

    this.getComposer().getCaretCoordinates();
    // seems like we have to do this stupid delay or otherwise the last key
    // doesn't get in the content
    setTimeout(function() {

      var content = this.getComposer().getContent();
      content = content.replace(/&nbsp;/g, ' ');
      if (!content) {
        return;
      }
      this.caretPosition = document.getElementById('advanced_activity_body').value.length;
      // this.caretPosition = this.getComposer().getCaretPosition();
      content = content.substring(0, this.caretPosition);
      var currentIndex = content.lastIndexOf('@');
      if (currentIndex === -1) {
        return this.endSuggest();
      }

      var value = content.replace(/\n/gi, ' ');
      if (currentIndex > 0 && value.substr((currentIndex - 1), 1) !== ' ') {
        return this.endSuggest();
      }

      var segment = content.substring(currentIndex + 1, this.caretPosition).trim();
      // Check next space
      var spaceIndex = segment.indexOf(' ');
      if (spaceIndex > -1) {
        segment = segment.substring(0, spaceIndex);
      }

      if( segment == '' ) {
        this.endSuggest();
        return;
      }
      this.doSuggest(segment);

    }.bind(this),5);

  };

  this.doSuggest = function(text) {
    this.currentText = text;
    var suggest = this.getSuggest();
    var input = this.getHiddenInput();
    input.val(text);
    suggest.autocomplete('search').autocomplete( "widget" ).addClass("d-none");
  };

  this.endSuggest = function() {
    this.currentText = '';
    this.positions = {};
    if( this.suggest ) {
      this.getSuggest().remove();
      delete this.suggest;
    }
    if(this.choices && this.choices.length){
      this.choices.remove();
      delete this.choices;
    }
  }

  this.getHiddenInput = function() {
    if( !this.hiddenInput ) {
      this.hiddenInput =scriptJquery.crtEle('input', {
        'type' : 'text',
      }).css({
          'display' : 'none'
      }).appendTo(scriptJquery(document.body));
    }
    return this.hiddenInput;
  }
  this.cache = {};
  this.getSuggest = function() {
    if( !this.suggest ) {
      var width = this.getComposer().elements.body.width();
      this.choices = scriptJquery.crtEle('ul', {
        'class':'tag-autosuggest',
        'tabindex' : "0",
      }).css({
          'width' : (width-2 )+ 'px'
      }).insertAfter(this.getComposer().elements.body);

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
          var data = JSON.parse(scriptJquery(this).find('input').val());
          var replaceString = '@' + self.currentText;
          //var newString = '&nbsp;<span class="qq111 aaf_feed_composer_highlight_tag" rel="'+data.guid+'" rev="'+data.label+'" >'+data.label+'</span>&nbsp;';
          // var newString = '<span class="aaf_feed_composer_highlight_tag" rel="'+data.guid+'" rev="'+data.label+'" >'+data.label+'</span>';
          //var contentTest = self.getComposer().getContent();
          //contentTest = contentTest.replace(replaceString, newString);

          /*this.replaceTextInPosition = function (text, search, replace, pos) {
            var pos2 = text.substr(0, pos).lastIndexOf(search);
            pos = pos2 < 0 ? pos : pos2;
            var t1 = text.substr(0, pos);
            var t2 = text.substr(pos + search.length);
            return t1 + replace + t2;
          };*/

          var content = self.replaceTextInPosition( self.getComposer().getContent(), replaceString, data.label, self.caretPosition );
          // var hiddenTag = self.getComposer().hiddenBody.val() + '#tags@;' + data.guid + '@;'
          //   + data.label + '#';

          var hiddenTag = self.getComposer().hiddenBody.val()
                  .replace(replaceString, '#tags@;' + data.guid + '@;' + data.label + '#  ')
                  .replace(/\r/g, " <br />");
          self.getComposer().hiddenBody.val(hiddenTag);

          var test = self.getComposer().setContent(content);
          self.getComposer().setCaretPosition(self.caretPosition + 1 - replaceString.length + data.label.length);
          //self.getComposer().highlighterBody.html('<span class="qq22 aaf_feed_composer_highlight_tag" rel="'+data.guid+'" rev="'+data.label+'" >' + content + '</span>');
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

  this.replaceTextInPosition = function (text, search, replace, pos) {
    var pos2 = text.substr(0, pos).lastIndexOf(search);
    pos = pos2 < 0 ? pos : pos2;
    var t1 = text.substr(0, pos);
    var t2 = text.substr(pos + search.length);
    return t1 + replace + t2;
  };


  this.highlight = function () {

    if (activity_type != 1)
      return;
    var text = this.getComposer().hiddenBody.val(), newStr = this.getComposer().highlighterSegment, tagReg = /#tags@;\w+@;[^\#]+#/gim;
    var tagMatch = text.match(tagReg);

    if (tagMatch == null)
    {
      return;
    }

    var textSplit = text.split(tagReg);
    var tagLabel = new Array();
    var len = tagMatch.length;
    for (var i = 0; i < len; ++i)
    {
      tagLabel[i] = tagMatch[i].replace(/^#tags+@;\w+@;/, '').replace(/\#$/, '').trim();
    }

    var highlighterSegment = '';
    var highlighterText = '';
    for (var i = 0; i < len; ++i)
    {
      var indexOfLabel = newStr.indexOf(tagLabel[i]);
      if (indexOfLabel > -1) {
        textSplit[i] = newStr.substr(0, indexOfLabel);
        newStr = newStr.substr(indexOfLabel + tagLabel[i].length);
      } else {
        tagMatch[i] = tagLabel[i] = '';
      }

      var subText = textSplit[i] || '';
      highlighterSegment += subText + tagMatch[i];
      if (tagLabel[i]) {
        var newString = this.getComposer().getHighlightString(tagLabel[i]);
        highlighterText += subText + newString;
      }
    }

    var tagConvertedStr = '';
    if (i > 0) {
      tagConvertedStr = newStr.replace(tagLabel[i - 1], '');
      highlighterSegment += tagConvertedStr;
      highlighterText += tagConvertedStr;
    }

    this.getComposer().highlighterSegment = highlighterSegment;
    this.getComposer().highlighterText = highlighterText.replace(/<iframe/gim, '&lt;iframe')
            .replace(/<\/iframe>/gim, '&lt;/iframe&gt;')
            .replace(/<style/gim, '&lt;style')
            .replace(/<\/style>/gim, '&lt;/style&gt;')
            .replace(/<img/gim, '&lt;img')
            .replace(/\n/g, '<br />')
            .replace(/(#hashtags)@([^\#]+)#/gim, '<a href="$1@$2@">#$2</a>')
            .replace(/­/gim, '');

  }


  this.extractTag = function () {

    var tagText = this.getComposer().tagText;
    var tagRegex = /#tags@;\w+@;[^\#]+#/gim;
    var tagContent = this.getComposer().hiddenBody.val();
    var tagMatch = tagContent.match(tagRegex);
    if (tagMatch === null) {
      return;
    }

    var tempText = '';
    var hiddenTags = '';
    var tagRel = new Array();
    var tagLabel = new Array();
    var tagsArray = tagContent.split(tagRegex);
    var matchCount = tagMatch.length;
    for (var i = 0; i < matchCount; ++i) {

      tagRel[i] = tagMatch[i].replace(/^#tags+@;/, '').replace(/@;\w+\#$/, '').trim();
      tagLabel[i] = tagMatch[i].replace(/^#tags+@;\w+@;/, '').replace(/\#$/, '').trim();
      //tagLabel[i] = tagMatch[i].replace(/^@userTags+:\w+:/, '').replace(/\@$/, '').trim();
      var tagIndex = tagText.indexOf(tagLabel[i]);
      if (tagIndex > -1) {
        tagsArray[i] = tagText.substr(0, tagIndex);
        tagText = tagText.substr(tagIndex + tagLabel[i].length);
      } else {
        tagMatch[i] = tagLabel[i] = '';
      }

      var subText = tagsArray[i] || '';
      hiddenTags += tagMatch[i];
      if (tagLabel[i] && tagRel[i]) {
        // extract user tags
        tempText += subText + '<span class="qq33 aaf_feed_composer_highlight_tag" rel="' + tagRel[i] + '" rev="' + tagLabel[i] + '" >' + tagLabel[i] + '</span>';
      }

    }

    var tempString = '';
    if (i > 0) {
      tempString = tagText.replace(tagLabel[i - 1], '');
      tempText += tempString;
    }
    this.getComposer().tagText = tempText;
    this.getComposer().hiddenTags = hiddenTags;

  };

  this.submit = function (){
    this.makeFormInputs({
      tag: this.getAAFTagsFromComposer()
    });
  };

  this.getAAFTagsFromComposer = function () {

    var composerTags = new Array(), text = this.getComposer().hiddenBody.val(), tagReg = /#tags@;\w+@;[^\#]+#/gim;
    var tagMatch = text.match(tagReg);
    if (tagMatch == null) {
      return ''; // there is no composer
    }
    var tagLabel = new Array();
    var len = tagMatch.length;
    for ( var i = 0; i < tagMatch.length; i++ ) {
      var tag = tagMatch[i];
      tagLabel[i] = tag.replace(/^#tags+@;\w+@;/, '').replace(/\#$/, '');
      var guid = tag.replace(tag.replace(/^#tags+@;\w+@;/, ''), '');
      guid = guid.replace(/^#tags+@;/, '').replace(/@;$/, '');
      composerTags[i] = guid + '=' + encodeURIComponent( tagLabel[i].trim() );
    }
    return composerTags.join('&');
  };

  this.getTagsFromComposer = function () {
    this.filterTagsFromComposer();
    var composerTags = new Hash();
    var body = this.getComposer().highlighterBody;
    body.find('.aaf_feed_composer_highlight_tag').each(function (e) {
      var tag = scriptJquery(this);
      composerTags[tag.attr('rel')] = tag.text();
    });
    return scriptJquery.param(composerTags.getClean());
  };

  this.filterTagsFromComposer = function () {
    var body = this.getComposer().elements.body;
    body.find('.aaf_feed_composer_highlight_tag').each(function (e) {
      var tag = scriptJquery(this);
      if (tag.text() != tag.attr('rev')) {
        tag.removeClass('aaf_feed_composer_highlight_tag');
      }
    });
  };

  this.makeFormInputs = function(data) {
    Object.entries(data).forEach(function([key,value]) {
      this.setFormInputValue(key, value);
    }.bind(this));
  };
  this.setFormInputValue = function(key, value) {

    var elName = 'composerForm' + key.replace(/\b[a-z]/g, function(match){
      return match.toUpperCase();
    });
    var composerObj = this.getComposer();
    if (composerObj.elements.has(elName)) {
      composerObj.elements.get(elName).remove();
    }
    composerObj.elements.set(elName, scriptJquery.crtEle('input', {
      'type' : 'hidden',
      'name' : 'composer[' + key + ']',
      'value' : value || ''
    }).appendTo(composerObj.getInputArea()));
    composerObj.elements.get(elName).val(value);
  };
  this.setHiddenTags = function (tagsData) {
    var composer = this.getComposer();
    var text = '';
    for (var i = 0; i < tagsData.length; i++) {
      text += '@tags:' + tagsData[i].user_id + ':' + tagsData[i].label + '@';
    }
    composer.hiddenBody.val(text);
  }
  this.initialize(options);
};

})(); // END NAMESPACE
