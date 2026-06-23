 var tagAction = function(tag, tag_id) { 
        scriptJquery('#tag').val(tag);
        scriptJquery('#tag_id').val(tag_id);
        scriptJquery('#filter_form').submit();
    }
    
  var helpfulAction =  function(faq_id, viewer_id, helpful, option_id, count,statisticsHelpful,url) { 
        if (helpful == 1 && count != 0) {
            scriptJquery.mobile.activePage.find('#show_option_' + faq_id).css('display', 'block');
            scriptJquery.mobile.activePage.find('#showbox_' + faq_id).css('display', 'none');
        }

        if (option_id != '') {
            var helpful = 1;
        }

        if (helpful == 2 || option_id != '' || count == 0) {
            en4.core.request.send(scriptJquery.ajax({
                url: url,
                type: 'POST',
                dataType: 'html',
                data: {
                    'format': 'html',
                    'helpful': helpful,
                    'faq_id': faq_id,
                    'option_id': option_id,
                    'viewer_id': viewer_id,
                    'statisticsHelpful': statisticsHelpful
                },
                success: function(responseHTML) {
                    scriptJquery.mobile.activePage.find('#helpful_content_' + faq_id).html(responseHTML);
                    scriptJquery.mobile.activePage.find('#show_option_' + faq_id).popup('close');
                    scriptJquery.mobile.activePage.find('#showbox_' + faq_id).css('display', 'none');
                    scriptJquery.mobile.activePage.find('#showbox_' + faq_id).html('<div class="sucess_message" style="margin:0;"><i class="ui-icon ui-icon-ok"></i>Thanks for your feedback!</div>');
                    scriptJquery.mobile.activePage.find('#showbox_' + faq_id).css('display', 'block');
                }
            }));
        }
    }
