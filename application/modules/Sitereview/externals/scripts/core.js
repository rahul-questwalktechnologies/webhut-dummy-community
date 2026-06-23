/* $Id: core.js 6590 2013-04-01 00:00:00Z SocialEngineAddOns Copyright 2012-2013 BigStep Technologies Pvt. Ltd. $ */

var tab_content_id_sitestore=0;
en4.sitereview ={  
  maps:[],
  infowindow:[],
  markers:[]
};
  
en4.sitereview.ajaxTab ={
  click_elment_id:'',
  attachEvent : function(widget_id,params){
    params.requestParams.content_id = widget_id;
    var element;
    
    scriptJquery('.tab_'+widget_id).each(function(i,el){
      if (scriptJquery(el).prop('nodeName') == 'li') {
        element =el;
        return;
      }
    });
    element = scriptJquery(element);
    var onloadAdd = true;
    if(element.length){
      if(element.data('addClickEvent',false))
        return;
      element.on('click',function(){
        if(en4.sitereview.ajaxTab.click_elment_id == widget_id)
          return;
        en4.sitereview.ajaxTab.click_elment_id = widget_id;
        en4.sitereview.ajaxTab.sendReq(params, widget_id);
      });
      element.data('addClickEvent',true);
      var attachOnLoadEvent = false; 
      if( tab_content_id_sitestore == widget_id){ 
        attachOnLoadEvent=true;
      }else{
        scriptJquery('.tabs_parent').each(function(i,element){
          var addActiveTab= true;
          element.find('ul > li').each(function(i,el){
            if(el.classList.contains('active')){
              addActiveTab = false;
              return;
            }
          }); 
          element.find('#main_tabs').find('li:first-child').each(function(i,el){
            el = scriptJquery(el);
            if(el.find('div') && el.find('div').hasClass('tab_pulldown_contents')) 
              return;  
            el.attr('class').split(' ').each(function(className){
              className = className.trim();
              if( className.match(/^tab_[0-9]+$/) && className =="tab_"+widget_id  ) {
                attachOnLoadEvent=true;
                if(addActiveTab || tab_content_id_sitestore == widget_id){
                  element.find('#main_tabs').find('ul > li').removeClass('active');
                  el.addClass('active');
                  element.parent().children('div.' + className).css('display', null);        
                }
                return;
              }
            });          
          });
        });
      }
      if(!attachOnLoadEvent)
        return;
      onloadAdd = false;
      
    }
      
    en4.core.runonce.add(function() {
      if(onloadAdd)
        params.requestParams.onloadAdd=true;
      en4.sitereview.ajaxTab.click_elment_id = widget_id;
      en4.sitereview.ajaxTab.sendReq(params, widget_id);
    });
    
    
  },
  sendReq: function(params, widget){
    scriptJquery(params.responseContainer)
    params.responseContainer.each(function(id,element){
      scriptJquery(element).empty();
      scriptJquery.crtEle('div', {      
        'class' : 'sr_profile_loading_image' 
      }).injectSeaoCustom(element);
    });
    var url = en4.core.baseUrl+'widget';
   
    if(params.requestUrl)
      url= params.requestUrl;
    
    if(params.pwa_status == true)
     var url = en4.core.baseUrl+'sitepwa/widget/index';
   
    var request = scriptJquery.ajax({
      dataType:'html',
      url : url,
      data : scriptJquery.extend(params.requestParams,{
        format : 'html',
        subject: en4.core.subject.guid,
        is_ajax_load:true
      }),
      evalScripts : true,
      error: function(err) {
        console.log(err);
      },
      success : function( responseHTML) {
        params.responseContainer.each(function(id,container){
          scriptJquery(container).empty();
        });
        params.responseContainer.each(function(id,container){
          scriptJquery(responseHTML).injectSeaoCustom(container);
          en4.core.runonce.trigger();
          Smoothbox.bind(container);
        });
      }
    });
    // request.send();
  }
};
var compareSiterivewContent;
var compareSiterivew = function(params) {
  this.listTypes={};
  this.scrollCarousel ={};
  this.listings={};
  this.activeType='lt1';
  this.initialize = function(params){
    this.compareDashboard =  this.setCompareDashboard();
    this.getListingsFromCookie();
    var self = this;
    Object.entries(this.listTypes).forEach(function([key,listType]) {
      var type = 'lt'+key;        
      self.createTab(key,listType);
      var  scrollContentList = scriptJquery('#ltList_'+type);  
      Object.entries(this.listTypes).forEach(function([key,contentList]) {
        self.setItem(scrollContentList,contentList); 
      });
      self.displayTabsContainer(type); 
      self.toggoleTabsContainer();
    });

    // Object.each(this.listTypes, function(listType, key){  
    //   var type = 'lt'+key;        
    //   self.createTab(key,listType); 
    //   // var  scrollContentList = scriptJquery('#ltList_'+type);    
    //   // Object.each(self.listings[type], function(contentList, key){   
    //   //   self.setItem(scrollContentList,contentList);          
    //   // });
    //   self.displayTabsContainer(type); 
    //   self.toggoleTabsContainer();
    // });
    
    this.getHideCampareBarCookie();
  }
  this.setCompareDashboard = function(){
    if(this.compareDashboard) return;
    var self = this;
    this.compareDashboard =  scriptJquery.crtEle('div', {
      'id' : 'sr_compare_dashboard',
    }).css('display','block');
    this.compareHeader =  scriptJquery.crtEle('div', {
      'id' : 'sr_compare_header',
    }).css('cursor','pointer');
    this.compareHeaderDown =  scriptJquery.crtEle('div', {
      'id' : 'sr_compareArrow',
    }).injectSeaoCustom(this.compareHeader);
    this.compareHeaderDown.click(self.toggoleTabsContainer.bind(this));

    this.compareBarHide =  scriptJquery.crtEle('div', {
      'id' : 'sr_compareBarHide',
      'class':'sr_compareBarHide',
      'title':en4.core.language.translate('Hide Compare Bar'),
    }).html('').injectSeaoCustom(this.compareHeader);
    this.compareBarHide.click(self.toggoleCompareBar.bind(this));

    this.compareHeader.injectSeaoCustom(this.compareDashboard);
    
    this.compareTabs =  scriptJquery.crtEle('div', {
      'id' : 'sr_compare_tabs',
      'class':'sr_ui_tabs'
    });
    
    this.compareTitle =  scriptJquery.crtEle('div', {
      'id' : 'sr_compareTitle',
    }).html(en4.core.language.translate('Compare')).injectSeaoCustom(this.compareTabs);
    
    this.tabsNav = scriptJquery.crtEle('ul', {
      'class':'sr_tabsNav sr_ui_tabs_nav sr_ui_widget_header sr_uiCornerAll' ,
    }).css('cursor','pointer').injectSeaoCustom(this.compareTabs)
    this.tabsContainer =  scriptJquery.crtEle('div', {
      'id' : 'sr_tabs_container'  
    }).injectSeaoCustom(this.compareTabs);
     
    this.compareTabs.injectSeaoCustom(this.compareDashboard);
    this.compareDashboard.injectSeaoCustom(document.body);
    this.compareDashboardMin = scriptJquery.crtEle('div', {
      'id' : 'sr_compare_dashboard_min',
      'class':'sr_compare_dashboard_min',
      'title':en4.core.language.translate('Show Compare Bar'),
    }).css('display','none').html('<span class="fleft">'+en4.core.language.translate('Compare')+'</span><i></i>');
    this.compareDashboardMin.click(self.toggoleCompareBar.bind(this));
    
    this.compareDashboardMin.injectSeaoCustom(document.body);
  }
  this.toggoleCompareBar = function(event){
    // var el =  scriptJquery(event.target);
    if(this.compareDashboardMin.css('display') =='none'){
      scriptJquery('#sr_compare_dashboard').css( 'display', 'none' ); 
      this.compareDashboardMin.css( 'display', 'block' );
      this.setHideCampareBarCookie(1);
    }else{
      this.compareDashboardMin.css( 'display', 'none' );
      scriptJquery('#sr_compare_dashboard').css( 'display', 'block' );
      this.setHideCampareBarCookie(0);
    }
  }
  this.toggoleTabsContainer= function(){
    if(this.compareHeaderDown.hasClass("down")){
      this.tabsContainer.css( 'display', 'none' );
      this.compareHeaderDown.removeClass('down');       
    }else {           
      this.tabsContainer.css( 'display', 'block' );
      this.compareHeaderDown.addClass('down');
    }
  }
  this.setCampareItem= function(event){
    var el =  scriptJquery(event.target);    
    var  list_id = el.attr('value');
    var typeContent= scriptJquery('#listingID'+list_id);    
    var type_id =typeContent.attr('class').substr(11);
    var type ="lt"+type_id;
    this.createTab(type_id,typeContent.html());


    var listUrl=scriptJquery('#listingUrl'+list_id).html();
    var listingImgSrc=scriptJquery('#listingImgSrc'+list_id).html();
    var title=el.attr('name');
    
    if(scriptJquery('#listing'+list_id).length){
      scriptJquery('#listing'+list_id).remove();  
    }
    var  scrollContentList = scriptJquery('#ltList_'+type);
    var contentList ={
      type :type,
      type_id : type_id,
      list_id :list_id,
      listTitile: title,
      listUrl: listUrl,
      imgSrc :listingImgSrc
    }
    this.setItem(scrollContentList,contentList);
    this.listings[type][list_id]=contentList;   
    this.setListingIntoCookie(type);
     
    this.displayTabsContainer(type);
  }
  this.setItem = function(scrollContentList , params){
    var self = this; 
    self.updateCompareButton(params.list_id, true);
    var scrollContentListItem = scriptJquery.crtEle('li', {
      'class':'ltItem' ,
      'id':'listing'+params.list_id,
      'styles' :{
        'display' : 'list-item'
      }      
    }).css('display','list-item');
    
    var compareThumb= scriptJquery.crtEle('div', {
      'class': 'compareThumb'
    });
    
    
    var compareThumbLink= scriptJquery.crtEle('a', {    
      'href' : params.listUrl 
    });
    
    scriptJquery.crtEle('img', {
      'src':params.imgSrc  
    }).injectSeaoCustom(compareThumbLink);
    
    compareThumbLink.injectSeaoCustom(compareThumb);
    
    compareThumb.injectSeaoCustom(scrollContentListItem);
    
    var compareItemTitle = scriptJquery.crtEle('span', {     
      'class': 'compareItemTitle'
    }).injectSeaoCustom(scrollContentListItem);
    scriptJquery.crtEle('a', {    
      'href' : params.listUrl,      
    }).html(params.listTitile).injectSeaoCustom(compareItemTitle);
    scriptJquery.crtEle('span', {
      'id':'removelisting'+params.list_id,
      'class': 'removeItem',
    }).html(params.type_id).injectSeaoCustom(scrollContentListItem).click(self.removeListingFromComparison.bind(this));

    compareItemTitle.injectSeaoCustom(scrollContentListItem); 
    
    scrollContentListItem.injectSeaoCustom(scrollContentList);
    // var horizontalScroll = this.scrollCarousel[params.type];
    // horizontalScroll.cacheElements(); 
    // if(horizontalScroll.elements.length > horizontalScroll.options.noOfItemPerPage){
    //   horizontalScroll.toNext();
    // }
    // horizontalScroll.resetScroll();
    var count = scrollContentList.find("li").length;
    scriptJquery('#numSelected_'+params.type).html( '('+count+')' );
  }
  this.createTab= function(type_id , title) {
  
    var type ='lt'+type_id; 
    if(scriptJquery('#ltList_'+type).length)
      return;
   
    var self = this;
    var choice = scriptJquery.crtEle('li', {
      'class': 'sr_uiStateDefault',
      'id': 'sr_compareTab_'+type,
      'rel': type,
      'rev' :title,
    });
    choice.click(self.displayTabsContainer.bind(this,type));
    
    var link= scriptJquery.crtEle('a', {
      'class': 'listingTypeCompare',
      'href' : 'javascript:void(0);'         
      
    }).html(title);
 
    scriptJquery.crtEle('span', {        
      'class' : 'numSelected',
      'id':'numSelected_'+type,
    }).html('(1)').injectSeaoCustom(link);
  
    link.injectSeaoCustom(choice);    
    choice.injectSeaoCustom(this.tabsNav);  
   
    var content= scriptJquery.crtEle('div', {
      'id' : 'tabContent_'+type,
      'class':'sr_tabsPanel sr_ui_tabs_panel sr_uiWidgetContent sr_uiCornerBottom'
    });
    
    var prevLink =  scriptJquery.crtEle('a', {  
      'id' : 'tabContentPreviousLink_'+type,
      'class': 'comparePrev compareBrowse compareLeft'
    }).injectSeaoCustom(content);
    
    var scrollContent= scriptJquery.crtEle('div', {    
      'id' :'sr_compareScroll_'+type,
      'class': 'sr_compareScroll'     
    });
    
    var nextLink= scriptJquery.crtEle('a', {      
      'id' : 'tabContentNextLink_'+type,
      'class': 'compareNext compareBrowse compareRight'
    });
    var scrollContentList = scriptJquery.crtEle('ul', {
      'class':'ltList',
      'id' : 'ltList_'+type            
    });
      
    scrollContentList.injectSeaoCustom(scrollContent);    
    scrollContent.injectSeaoCustom(content);
    
    nextLink.injectSeaoCustom(content);
    
    var rightSideContent= scriptJquery.crtEle('div', {
      'id' :'rightSideContent_'+type,
      'class': 'sr_compare_buttons'
    });
    
    scriptJquery.crtEle('button', {
      'id' :'compare_all_'+type,
      'class': 'sr_button',  
    }).html(en4.core.language.translate('Compare All')).injectSeaoCustom(rightSideContent).click(self.compareAll.bind(this,type_id));
    scriptJquery.crtEle('button', {
      'class': 'sr_button',         
    }).html(en4.core.language.translate('Remove All')).injectSeaoCustom(rightSideContent).click(self.removeAll.bind(this,type));
    
    rightSideContent.injectSeaoCustom(content);  
    content.injectSeaoCustom(this.tabsContainer); 

    // this.scrollCarousel[type] = new Fx.Scroll.Carousel('sr_compareScroll_'+type,{
    //   mode: 'horizontal',
    //   navs:{
    //     frwd:'tabContentNextLink_'+type,
    //     prev:'tabContentPreviousLink_'+type
    //   }
    // });

    this.listTypes[type_id]=title;
    if($type(this.listings[type]) == false){
      this.listings[type]={};
    }
  }
  this.displayTabsContainer=function(type){  
    this.compareHeaderDown.addClass('down');
    this.tabsContainer.css('display','block');

    this.tabsContainer.find('.sr_tabsPanel').css('display','none');       
    scriptJquery('#tabContent_'+type).css('display','block');
    
    scriptJquery('#sr_compare_tabs').find('ul > li').removeClass('sr_ui_tabs_selected sr_uiStateActive');  
    scriptJquery('#sr_compareTab_'+type).addClass('sr_ui_tabs_selected sr_uiStateActive');
  }
  this.compareAll= function(type_id){
    var type= "lt"+type_id;
    var compareCount= scriptJquery('#ltList_'+type).find("li").length;
    if (compareCount < 2) { 
      var el = scriptJquery('#compare_all_'+type); 
      var p_msg= scriptJquery.crtEle('p', {
        'class': 'comparisonMessage sr_tooltipBox'  // sr_uiTabsSelected             
      }).html(en4.core.language.translate('Please select more than one entry for the comparison.')).injectSeaoCustom(el,'before');
     
      p_msg.css('display','block');
      setTimeout(function(){ 
        p_msg.css('display','none');
        setTimeout(function(){ 
          p_msg.remove();
        },2000);
      },5000);
      
    }else{
      window.location.href = this.compareUrl+'/id/'+type_id+'/'+scriptJquery('#sr_compareTab_'+type).attr('rev');  
    }
  }
  this.removeListingFromComparison = function(event){   
    var el = scriptJquery(event.target);   
    var type,list_id,li_el;
    if(el.hasClass('removeListing')){
      list_id= el.attr('id').substr(18); 
      type_id = el.attr('rel');
      type ="lt"+type_id;
    }else if(el.hasClass('checkListing') && el.prop("tagName").toLowerCase() == 'input'){    
      list_id = el.attr('value');     
      var typeContent= scriptJquery('#listingID'+list_id);    
      var type_id =typeContent.attr('class').substr(11);
      type ="lt"+type_id;
    }else{
      type = "lt"+el.html();
      li_el= el.closest('li');
      list_id = li_el.attr('id').substring(7);
    }
    li_el = scriptJquery('#listing'+list_id);
    // li_el.fade('out');
    
    var self = this;
    setTimeout(function(){ 
      var count= scriptJquery('#ltList_'+type).find("li").length;
      if(count <=1){
        self.removeAll(type);
      }else{
        li_el.remove();        
        count = scriptJquery('#ltList_'+type).find("li").length;
        scriptJquery('#numSelected_'+type).html( '('+count+')' );
        delete self.listings[type][list_id];
        // var horizontalScroll = self.scrollCarousel[type];
        // horizontalScroll.cacheElements();
        // horizontalScroll.resetScroll();
        // if((horizontalScroll.elements.length > horizontalScroll.options.noOfItemPerPage && horizontalScroll.currentIndex > 0)|| horizontalScroll.currentIndex > 0){
        //   horizontalScroll.toPrevious();
        // }
        // if(horizontalScroll.currentIndex==0)
        //   horizontalScroll.resetScroll();
        self.setListingIntoCookie(type);      
      }    
    },500);
    self.updateCompareButton(list_id, false);
  }
  this.removeAll=function(type){
    var self = this;
    scriptJquery('#ltList_'+type).find("li").each(function(i,li_el){
      var list_id = scriptJquery(li_el).attr('id').substring(7);
      self.updateCompareButton(list_id, false);    
    });
    scriptJquery("#tabContent_"+type).remove();
    var els= this.tabsNav.find("li");
    var tab = scriptJquery("#sr_compareTab_"+type);
    for(i=0; i< els.length; i++){      
      if(scriptJquery(els[i]).attr('id') == tab.attr('id')){
        break;
      }
    }
    tab.remove();
    if(this.tabsNav.find("li").length <1){
      this.toggoleTabsContainer();
    }else{
      var nextType;
      if(i==0){
        nextType=scriptJquery(els[1]).attr('rel');
      } else {
        i =i-1;
        nextType=scriptJquery(els[i]).attr('rel');
      }
   
      this.displayTabsContainer(nextType);
    }
   
    delete this.listings[type]; 
    var type_id =type.substring(2);
    delete this.listTypes[type_id];   
    this.setListingIntoCookie(type);
  }
  this.getListingsFromCookie= function(){
    var cookiesSuffix='';
    if(en4.user.viewer.id){
      cookiesSuffix='_'+en4.user.viewer.id;
    }
    var listTypes= Cookie.read('srCompareListType'+cookiesSuffix);
   
    var lists = {};
    if(listTypes){
      listTypes = JSON.parse(listTypes);
      Object.entries(listTypes).forEach(function([key,value]) {
        var type= 'lt'+key;       
        cookiesName='srCompareList'+type+cookiesSuffix;    
        var listings=Cookie.read(cookiesName);       
        if(listings){
          lists[type]  = JSON.parse(listings);       
        }
      });

      this.listTypes=listTypes;      
      this.listings=lists;   
    }
  }
  this.setListingIntoCookie= function(type){
    var lists= this.listings[type];
    var cookiesSuffix='';
    var duration=1;
    if(en4.user.viewer.id){
      cookiesSuffix='_'+en4.user.viewer.id;
      duration=30;
    }
    cookiesName='srCompareList'+type+cookiesSuffix;
    Cookie.write(cookiesName, JSON.stringify(lists), {
      duration: duration //save for a day
    }); 
    Cookie.write('srCompareListType'+cookiesSuffix, JSON.stringify(this.listTypes), {
      duration: duration //save for a day
    }); 

  }
  this.getHideCampareBarCookie= function(){
    var cookiesSuffix='';
    if(en4.user.viewer.id){
      cookiesSuffix='_'+en4.user.viewer.id;
    }
    var falge= Cookie.read('srCompareBar'+cookiesSuffix);
    if(falge==1){
      this.toggoleCompareBar();     
    }
  } 
  this.setHideCampareBarCookie = function(falge){
    var cookiesSuffix='';
    var duration=1;
    if(en4.user.viewer.id){
      cookiesSuffix='_'+en4.user.viewer.id;
      duration=30;
    }
    cookiesName='srCompareBar'+cookiesSuffix;
    Cookie.write(cookiesName, falge, {
      duration: duration //save for a day
    }); 
  }
  this.compareButtonEvent=function(event){
    var el =  scriptJquery(event.target);
    if(el.is(':checked')){
      this.setCampareItem(event);
    }else{
      this.removeListingFromComparison(event);
    }
  }
  this.updateCompareButton = function(list_id, checked){
    scriptJquery('.compareButtonListing'+list_id).each(function(i,element){
      scriptJquery(element).prop('checked', checked);;
    });
  }
  this.updateCompareButtons=function(){
    var self = this;  

    Object.entries(this.listTypes).forEach(function([key,listType]) {
      var type = 'lt'+key;
        Object.entries(self.listings[type]).forEach(function([i,contentList]) {
          self.updateCompareButton(contentList.list_id, true); 
        });
    });
  }

  this.initialize(params);
};

en4.core.runonce.add(function() {
  compareSiterivewContent  = new compareSiterivew();
  // compareSiterivewContent  = compareSiterivew.initialize();
  compareSiterivewContent.compareUrl=en4.core.baseUrl+'compare';
});



/*
---

script: Fx.Scroll.Carousel.js

description: Extends Fx.Scroll to work like a carousel

license: MIT-style license.

authors: Ryan Florence



requires:
- more/1.2.4.2: [Fx.Scroll]

provides: [Fx.Scroll.Carousel]

...
   */


// Fx.Scroll.Carousel = function(element, options) {
	
//   this.__proto__ = new Fx.Scroll(options);
	
//   this.options= {
//     mode: 'horizontal',
//     childSelector: false,
//     loopOnScrollEnd: true,
//     noOfItemPerPage: 4,
//     noOfItemScroll:1,
//     navs:{
//       frwd:'sr_crousal_frwd',
//       prev:'sr_crousal_prev'
//     }
//   }
	
//   this.initialize= function(element, options){
//     this.parent(element, options);
//     this.cacheElements();
//     this.currentIndex = 0;
//     this.resetScroll();
//     var self=this;
//     scriptJquery(this.options.navs.frwd).on('click', function(){
//       self.toNext();  
//       self.resetScroll();
//     });
	
//     scriptJquery(this.options.navs.prev).on('click', function(){
//       self.toPrevious();
//       self.resetScroll();
//     });
//   }
	
//   this.cacheElements= function(){
//     var cs = this.options.childSelector;
//     if(cs){
//       els = this.element.find(cs);
//     } else if (this.options.mode == 'horizontal'){
//       els = this.element.find('.ltItem');
//     } else {
//       els = this.element.getChildren();
//     }
//     this.elements = els;
  
//     return this;
//   }
	
//   this.toNext= function(){
//     if(this.checkLink()) return this;
//     this.currentIndex = this.getNextIndex();
//     this.toElement(this.elements[this.currentIndex]);
//     this.fireEvent('next');
//     return this;
//   }
	
//   this.toPrevious= function(){
//     if(this.checkLink()) return this;
//     this.currentIndex = this.getPreviousIndex();
//     this.toElement(this.elements[this.currentIndex]);
//     this.fireEvent('previous');
//     return this;
//   }
	
//   this.getNextIndex= function(){
//     //this.currentIndex++;
//     this.currentIndex = this.currentIndex + this.options.noOfItemScroll;
//     if(this.currentIndex == this.elements.length || this.checkScroll()){
//       this.fireEvent('loop');
//       this.fireEvent('nextLoop');
//       return 0;
//     } else {
//       return this.currentIndex;
//     }
//   }
	
//   this.getPreviousIndex= function(){
//     //this.currentIndex--;
//     this.currentIndex = this.currentIndex- this.options.noOfItemScroll;   
//     var check = this.checkScroll();
//     if(this.currentIndex < 0 || check) {
//       this.fireEvent('loop');
//       this.fireEvent('previousLoop');
//       return (check) ? this.getOffsetIndex() : this.elements.length - 1;
//     } else {
//       return this.currentIndex;
//     }
//   }
	
//   this.getOffsetIndex= function(){   
//     var visible = (this.options.mode == 'horizontal') ? 
//     this.element.css('width').toInt() / this.elements[0].css('width').toInt() :
//     this.element.css('height').toInt() / this.elements[0].css('height').toInt();
//     return this.currentIndex + 1 - visible;
//   }
	
//   this.checkLink= function(){
//     return (this.timer && this.options.link == 'ignore');
//   }
	
//   this.checkScroll= function(){
//     if(!this.options.loopOnScrollEnd) return false;
//     if(this.options.mode == 'horizontal'){
//       var scroll = this.element.getScroll().x;
//       var total = this.element.getScrollSize().x - this.element.getSize().x;
//     } else {
//       var scroll = this.element.getScroll().y;
//       var total = this.element.getScrollSize().y - this.element.getSize().y;
//     }
//     return (scroll == total);
//   }
	
//   this.getCurrent= function(){
//     return this.elements[this.currentIndex];
//   }
//   this.resetScroll=function(){
//     if(this.elements.length <= this.options.noOfItemPerPage){
//       scriptJquery(this.options.navs.frwd).css( 'visibility', 'hidden' );
//       scriptJquery(this.options.navs.prev).css( 'visibility', 'hidden' );
//     }else{
//       var visibleflag='visible';
//       if(this.currentIndex == 0 || this.elements.length <= this.options.noOfItemPerPage ){
//         visibleflag = 'hidden';
//       }
//       scriptJquery(this.options.navs.prev).css( 'visibility', visibleflag );
//       visibleflag='visible';
//       if(((this.currentIndex + this.options.noOfItemPerPage) >= this.elements.length)  ){
//         visibleflag = 'hidden';
//       }
//       scriptJquery(this.options.navs.frwd).css( 'visibility', visibleflag );
//     }
//   }
	
// };

/**
 * @description dropdown Navigation
 * @param {String} id id of ul element with navigation lists
 * @param {Object} settings object with settings
 */


var NavigationSitereview = function () {
    var main = {
        obj_nav: scriptJquery('#'+arguments[0]) || scriptJquery("#nav"),
        settings: {
            show_delay: 0,
            hide_delay: 0,
            _ie6: /MSIE 6.+Win/.test(navigator.userAgent),
            _ie7: /MSIE 7.+Win/.test(navigator.userAgent)
        },
        init: function (obj, level) {
            obj.lists = obj.children();
            obj.lists.each(function (ind,el) {
                main.handlNavElement(el);
                if ((main.settings._ie6 || main.settings._ie7) && level) {
                    main.ieFixZIndex(el, ind, obj.lists.size());
                }
            });
            if (main.settings._ie6 && !level) {
                document.execCommand("BackgroundImageCache", false, true);
            }
        },
        handlNavElement: function (list) {
            if (list !== undefined) {
                list.onmouseover = function () {
                    main.fireNavEvent(this, true);
                };
                list.onmouseout = function () {
                    main.fireNavEvent(this, false);
                };
                if (scriptJquery(list).find("ul")) {
                    main.init(scriptJquery(list).find("ul"), true);
                }
            }
        },
        ieFixZIndex: function (el, i, l) {
            if (el.tagName.toString().toLowerCase().indexOf("iframe") == -1) {
                el.style.zIndex = l - i;
            } else {
                el.onmouseover = "null";
                el.onmouseout = "null";
            }
        },
        fireNavEvent: function (elm, ev) {
            elm = scriptJquery(elm);
            if (ev) {
                elm.addClass("over");
                elm.children().find("a").addClass("over");
                if (elm.children()[1]) {
                    main.show(elm.children()[1]);
                }
            } else {
                elm.removeClass("over");
                elm.find("a").removeClass("over");
                if (elm.children()[1]) {
                    main.hide(elm.children()[1]);
                }
            }
        },
        show: function (sub_elm) {
            sub_elm = scriptJquery(sub_elm);
            if (sub_elm.hide_time_id) {
                clearTimeout(sub_elm.hide_time_id);
            }
            sub_elm.show_time_id = setTimeout(function () {
                if (!sub_elm.hasClass("shown-sublist")) {
                    sub_elm.addClass("shown-sublist");
                }
            }, main.settings.show_delay);
        },
        hide: function (sub_elm) {
            sub_elm = scriptJquery(sub_elm);
            if (sub_elm.show_time_id) {
                clearTimeout(sub_elm.show_time_id);
            }
            sub_elm.hide_time_id = setTimeout(function () {
                if (sub_elm.hasClass("shown-sublist")) {
                    sub_elm.removeClass("shown-sublist");
                }
            }, main.settings.hide_delay);
        }
    };
    if (arguments[1]) {
        main.settings = scriptJquery.extend(main.settings, arguments[1]);
    }
    if (main.obj_nav) {
        main.init(main.obj_nav, false);
    }
};

function removeAdsWidget(widgetIdentity) {
  en4.core.request.send(scriptJquery.ajax({
    dataType:'json',
    url : en4.core.baseUrl+'sitereview/index/remove-ads-widget',
    data : {
      content_id : widgetIdentity,
      format : 'json'
    },
    success : function(responseJSON) {
      scriptJquery('#sitereview_ads_plugin_'+widgetIdentity).remove();
      if(scriptJquery(".tab_"+widgetIdentity).length) {
        scriptJquery(".tab_"+widgetIdentity).remove();
      }
    } 
  }));
}
