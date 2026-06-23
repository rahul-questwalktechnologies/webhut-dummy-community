/* $Id: core_feedbackbutton.js 2010-07-08 9:40:21Z SocialEngineAddOns Copyright 2009-2010 BigStep Technologies Pvt. Ltd. $ */
var FeedbackHandler = function (options) {

  this.options =  {
    debug : false,
    baseUrl : "",
    feedback_text : '',
    enableFeedback : "",
    stylecolor : '',
    mouseovercolor : '',
    classname : ''
  };
  this.initialize = function(options) {

    // console.error("initialize params ")
    // console.error( options )
    this.options = Object.assign(this.options, params)
    //Object.assign(options, params)
    //console.error("This is initialize method now")
    this.rooms = new Hash();
  };
  var options = Object.assign(this.options, options);
  
  this.start =  function(options) {    

    var mouseovercolortemp = this.options.stylecolor;
    var mouseoutcolortemp = this.options.mouseovercolor;
    var baseurl = this.options.baseUrl;
    var globalContentElement = en4.seaocore.getDomElements('content');
    
    var ele = scriptJquery.crtEle('a', {
      'id': 'test232',
    'href' : baseurl + '/feedbacks/create',     
    'class' : this.options.classname,  
    });
    ele.mouseover(function(){
    ele.css("background-color", mouseoutcolortemp);
    });
    ele.mouseout(function(){
    ele.css("background-color", mouseovercolortemp);
    });
    ele.css('background-color',this.options.stylecolor);
    ele.html(this.options.feedback_text);
    ele.appendTo( this.container || scriptJquery('#' + globalContentElement) || document.body);      
  }     

  //this.initialize(options)
};