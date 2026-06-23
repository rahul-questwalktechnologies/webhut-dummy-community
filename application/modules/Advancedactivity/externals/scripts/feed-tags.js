/* $Id: feed-tags.js 2012-26-01 00:00:00Z SocialEngineAddOns Copyright 2011-2012 BigStep Technologies
Pvt. Ltd. $
 */

// Populate data
var maxRecipients =  20;
var Who_Are_You_Text=en4.core.language.translate('Who are you with?');
var addUserArray=new Array();
var to = {
  id : false,
  type : false,
  guid : false,
  title : false
};
 
var setContentTagUserAAF=function(){
  var toValues = scriptJquery('#toValues').value;
  if (scriptJquery('#toValues').value ==""){
    scriptJquery('#friendas_tag_body_aaf_content').html( '' );
  }else{
      
    var toValueArray = toValues.split(",");      
    if(toValueArray.length >0){
      var content ='&nbsp;'+en4.core.language.translate('with')+' '; 
      var id=toValueArray[0];
      var newString= '<a href="'+addUserArray[id]['url']+'">'+addUserArray[id]['label']+'</a>'; 
      content =  content+newString;
        
      if(toValueArray.length==2){                
        content =  content+'&nbsp;'+en4.core.language.translate('and')+'&nbsp;' 
        id=toValueArray[1]; 
        newString= '<a href="'+addUserArray[id]['url']+'">'+addUserArray[id]['label']+'</a>'; 
        content =  content+newString;
          
      }else if(toValueArray.length >2){
        content =  content+'&nbsp;'+en4.core.language.translate('and')+'&nbsp;' 
        newString= '<a href="javascript:void(0)">'+(parseInt(toValueArray.length) -
          1)+'&nbsp;'+en4.core.language.translate('others')+'</a>'; 
        content =  content+newString;
      }
      scriptJquery('#friendas_tag_body_aaf_content').html( content );
       var content_composer =scriptJquery("#friendas_tag_body_aaf_content").parent();
      content_composer.getFirst('span').innerHTML=' &mdash; '
      content_composer.getLast('span').innerHTML=".";
    }else{
      scriptJquery('#friendas_tag_body_aaf_content').html( "" );
      var content_composer =scriptJquery("#friendas_tag_body_aaf").parent();
      var removeContent=true;     
      content_composer.find('span').each(function(el){
        if(el.attr('class') != 'aaf_mdash' && el.attr('class') != 'aaf_dot'  && el.innerHTML !=''){
          removeContent=false;          
        }
      });
      if(removeContent){
        content_composer.getLast('span').empty();
        content_composer.getFirst('span').empty();
      }
    }
  }
  scriptJquery("#friendas_tag_body_aaf").focus();
}  
  
var removeFromToValue=function (id) {
  // code to change the values in the hidden field to have updated values
  // when recipients are removed.
  var toValues = scriptJquery('#toValues').val();
  var toValueArray = toValues.split(",");
  // var toValueIndex = "";

  var checkMulti = id.search(/,/);

  // check if we are removing multiple recipients
  if (checkMulti!=-1){
    var recipientsArray = id.split(",");
    for (var i = 0; i < recipientsArray.length; i++){
      removeToTagValueAAF(recipientsArray[i], toValueArray);
    }
  }
  else{
    removeToTagValueAAF(id, toValueArray);
  }

  // hide the wrapper for usernames if it is empty
  if (scriptJquery('#toValues').val()==""){
    scriptJquery('#toValues-wrapper').css('height', '0');
  }

  scriptJquery('#friendas_tag_body_aaf').disabled = false;
}

var removeToTagValueAAF=function(id, toValueArray){
  for (var i = 0; i < toValueArray.length; i++){
    if (toValueArray[i]==id) toValueIndex =i;
  }
   
  toValueArray.splice(toValueIndex, 1);
  scriptJquery('#toValues').val(toValueArray.join());
  
  //  addUserArray.splice(id,1);
  setTimeout("setContentTagUserAAF()",100);
}

var feedTagBindAAF= function(){
  var el=scriptJquery('#adv_post_container_tagging');
  if(el && el.css('display') == 'block') {
    el.css('display','none');
  }
  scriptJquery('#toValues-element').find('.tag').each(function(elemnt){
    elemnt.remove();
  });
  if(scriptJquery('#toValues').length)
    scriptJquery('#toValues').val('');
  if(scriptJquery('#friendas_tag_body_aaf_content').length)
    scriptJquery('#friendas_tag_body_aaf_content').html( "" );
  
  scriptJquery('#friendas_tag_body_aaf').selectize({
      maxItems: 1,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: false,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: en4.core.baseUrl + 'advancedactivity/friends/suggest',
          data: { 
            text: query,               
          },
          success: function (transformed) {
            callback(transformed);
          },
          error: function () {
            callback([]);
          }
        });
      },
      render: {
        option: function(item, escape) {
        var choice = scriptJquery.crtEle('li', {'class': 'autocompleter-choices1', 'id':item.label}).html(item.photo);
        scriptJquery.crtEle('div', {'class': 'autocompleter-choice1'}).html(item.label).appendTo(choice);
        scriptJquery.crtEle('input', {
          'type' : 'hidden',
          'value' : JSON.encode(item)
        }).appendTo(choice);
        return choice
        }
      },
      onItemAdd: function(value, $item) {
        // document.getElementById('resource_id').value = this.options[value].id;
        var data = JSON.decode(this.options[value].find('input').val());
        addUserArray[data.id]=new Array();
        addUserArray[data.id]['label']=data.label;
        addUserArray[data.id]['url']=data.url;
        setTimeout("setContentTagUserAAF()",100);           
      }
    });    
  
  new Composer.OverText(scriptJquery('#friendas_tag_body_aaf'), {
    'textOverride' : Who_Are_You_Text,
    'element' : 'label',
    'isPlainText' : true,
    'positionOptions' : {
      position: ( en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft' ),
      edge: ( en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft' ),
      offset: {
        x: ( en4.orientation == 'rtl' ? -4 : 4 ),
        y: 2
      }
    }
  });
}
var toogleTagWith=function(){
  var el=scriptJquery('#adv_post_container_tagging');
  if(el.css('display') == 'block') {
    el.css('display' , 'none');
    if(scriptJquery('#compose-checkin-container-checkin').length){
      scriptJquery('#compose-checkin-container-checkin').getFirst('label').focus();
    }
  } else {
    el.css('display' , 'block');
    if(composeInstance)
      composeInstance.focus();
    if(scriptJquery('#compose-checkin-container-checkin').length){
      scriptJquery('#compose-checkin-container-checkin').getFirst('label').focus();
    }
    ( function(){
      scriptJquery('#friendas_tag_body_aaf').focus();
    }).delay(100);
    scriptJquery('#friendas_tag_body_aaf').val('');
  }
}

en4.core.runonce.add(function() {
  feedTagBindAAF();
});
