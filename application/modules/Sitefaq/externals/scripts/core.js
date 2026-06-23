/* $Id: core.js 6590 2014-01-02 00:00:00Z SocialEngineAddOns Copyright 2013-2014 BigStep Technologies Pvt. Ltd. $ */

var tab_content_id_sitefaq = 0;
en4.sitefaq = {};

en4.sitefaq.ajaxTab = {
  click_elment_id: '',
  attachEvent: function(widget_id, params) {
    params.requestParams.content_id = widget_id;
    var element;

    scriptJquery('.tab_' + widget_id).each(function(i, el) {
      el = scriptJquery(el);
      if (el.prop('nodeName').toLowerCase() == 'li') {
        element = el;
        return;
      }
    });
    var onloadAdd = true;
    if (element.length) {
      if (element.data('addClickEvent', false))
        return;
      element.addEventListener('click', function() {
        if (en4.sitefaq.ajaxTab.click_elment_id == widget_id)
          return;
        en4.sitefaq.ajaxTab.click_elment_id = widget_id;
        en4.sitefaq.ajaxTab.sendReq(params);
      });
      element.data('addClickEvent', true);
      var attachOnLoadEvent = false;
      if (tab_content_id_sitefaq == widget_id) {
        attachOnLoadEvent = true;
      } else {
        scriptJquery('.tabs_parent').each(function(i, element) {
          element = scriptJquery(element);
          var addActiveTab = true;
          element.find('ul > li').each(function(i, el) {
            if (scriptJquery(el).hasClass('active')) {
              addActiveTab = false;
              return;
            }
          });
          element.find('#main_tabs').find('li:first-child').each(function(i, el) {
            el = scriptJquery(el); 
            if(el.parent('div') && el.parent('div').hasClass('tab_pulldown_contents')) 
              return;
            el.attr('class').split(' ').forEach(function(className) {
              className = className.trim();
              if (className.match(/^tab_[0-9]+$/) && className == "tab_" + widget_id) {
                attachOnLoadEvent = true;
                if (addActiveTab || tab_content_id_sitefaq == widget_id) {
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
      if (!attachOnLoadEvent)
        return;
      onloadAdd = false;

    }

    en4.core.runonce.add(function() {
      if (onloadAdd)
        params.requestParams.onloadAdd = true;
      en4.sitefaq.ajaxTab.click_elment_id = widget_id;
      en4.sitefaq.ajaxTab.sendReq(params);
    });
  },
  sendReq: function(params) {
    params.responseContainer.each(function(i, element) {
      element = scriptJquery(element);   
      if((typeof params.loading) == 'undefined' || params.loading==true){
       element.empty();
      scriptJquery.crtEle('div', {
        'class': 'document_profile_loading_image'
      }).appendTo(element);
      }
    });
    var url = en4.core.baseUrl + 'widget';

    if (params.requestUrl)
      url = params.requestUrl;

    var request = scriptJquery.ajax({
      url: url,
      data: Object.assign(params.requestParams, {
        format: 'html',
        subject: en4.core.subject.guid,
        is_ajax_load: true
      }),
      evalScripts: true,
      success: function(responseHTML) {
        params.responseContainer.each(function(i, container) {
          container = scriptJquery(container);
          container.empty();
          scriptJquery(responseHTML).appendTo(container);
          en4.core.runonce.trigger();
          Smoothbox.bind(container);
        });

      }
    });
    en4.core.request.send(request);
  }
};