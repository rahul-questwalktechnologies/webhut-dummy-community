/* $Id: composer_hashtag.js 2016-01-25 00:00:00Z SocialEngineAddOns Copyright 2016-2017 BigStep Technologies Pvt.Ltd. $ */

//UPGRADE_MODIFICATIONS_START

Composer.Plugin.Sitehashtag = function(options){
  this.__proto__ = new Composer.Plugin.Interface(options);
  this.name = 'hashtag',
  this.hashRegExp = /\B(#[^\s[!\"\#$%&'()*+,\-.\/\\:;<=>?@\[\]\^`{|}~]+)/g,
  this.options = {
    'enabled': false
  }
  this.initialize = function(options) {
    this.params = new Hash(this.params);
    this.__proto__.initialize.call(this,scriptJquery.extend(options,this.__proto__.options));
    // this.parent(options);
  }
  this.attach = function() {
    if (!this.options.enabled)
      return;
    this.__proto__.attach.call(this);
    // this.parent();
    this.getComposer().getForm().on('editorHighlighter', this.highlight.bind(this));
    return this;
  }
  this.detach = function() {
    if (!this.options.enabled)
      return;
    this.__proto__.detach.call(this);
    // this.parent();
    this.getComposer().getForm().off('editorHighlighter', this.highlight.bind(this));
    return this;
  }
  this.highlight = function() {

    if (typeof activity_type != 'undefined' && activity_type != 1)
      return;
    var content = this.getComposer().highlighterText;
    content = content.replace(/\<span\>\<\/span\>/ig, '');
    var matches = content.match(this.hashRegExp);
    if (!matches) {
      return;
    }
    var hashSplit = content.split(this.hashRegExp);
    var newcontent = '';
    var i = 0;
    var noIgnore = true;
    for (i; i < hashSplit.length; i++) {
      var subset = hashSplit[i] || '';
      if (subset.indexOf('#') === 0 && noIgnore) {
        newcontent += this.getHashTagString(subset);
        noIgnore = false;
        continue;
      }
      noIgnore = true;
      newcontent += subset;
    }

    this.getComposer().highlighterText = newcontent;
  }
  this.getHashTagString = function(text) {
    return this.getComposer().getHighlightString(text);
  }
  this.initialize(options);

};

//UPGRADE_MODIFICATIONS_ENDS
