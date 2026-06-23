var fiterbydate_active = 0; en4.siteeventcommon=1;
//GET THE MEMBER LIST ACCORDING TO THE MEMBER RSVP.
var membersRsvp =  function(memberRsvp, event_occurrence) {
  
   event_occurrence = event_occurrence || 0;
    rsvp = memberRsvp;
    //CHECK EITHER TO SHOW ALL EVENTS OR ONLY EVENT OCCURENCE EVENT.  
    
    scriptJquery('#lists_popup_content').html('<div class="siteevent_profile_loading_image"></div>');
    en4.core.request.send(scriptJquery.ajax({
         'url' : siteeventContentUrl,
         'dataType':'html',
         'method':'post',
        'data' : scriptJquery.extend({
            'format' : 'html',
            'subject' : en4.core.subject.guid,           
            'rsvp': rsvp,
            'is_ajax_load':1,
            occurrence_id: occurrence_id
                    
  })
    }), {
        'element' : scriptJquery('#lists_popup_content') != null ? scriptJquery('#lists_popup_content').parent().parent() : scriptJquery('#siteevent_profile_members_anchor').parent()
    });
  
}


//PAGINATE THE EVENT MEMBERS
var paginateEventMembers = function(page) { 
    
  if(scriptJquery('#lists_popup_content').length) {
    scriptJquery('#lists_popup_content').addClass('siteevent_carousel_loader');
    scriptJquery('#lists_popup_content').css('height', '252px');
  }
   en4.core.request.send(scriptJquery.ajax({
      'url' : siteeventContentUrl,
      'dataType':'html',
      'method':'post',
      'data' : scriptJquery.extend({
        'format' : 'html',
        'subject' : en4.core.subject.guid,        
        'page' : page,
        'is_ajax_load':1,
        rsvp: rsvp,
        occurrence_id: occurrence_id
      }),
    }), {
      'element' : scriptJquery('#lists_popup_content') != null ? scriptJquery('#lists_popup_content').parent().parent() : scriptJquery('#siteevent_profile_members_anchor').parent()
    });
}


//Filter GUEST LIST VIA DATE FILTER

var filterGuestByDate = function() {
  if(typeof totalMembersOccurrence != 'undefined')
    totalMembersOccurrence = 0;
  fiterbydate_active = 1;
  scriptJquery('#show_eventOccurrences').html('<div class="siteevent_profile_loading_image"></div>');
  if( scriptJquery('#pagination_container'))
    scriptJquery('#pagination_container').attr('style','display:none');
  var request = en4.core.request.send(scriptJquery.ajax({
      'url' : en4.core.baseUrl + 'widget/index/mod/siteeventrepeat/name/occurrences',
      'dataType':'html',
      'method':'post',
      'data' : scriptJquery.extend(requestParams, {
        'format' : 'html',
        'subject' : en4.core.subject.guid,        
        'page' : 1,
        'is_ajax_load':1,
        firstStartDate: scriptJquery('#starttime-date').val(),
        lastStartDate: scriptJquery('#endtime-date').val(),
        pagination: 1
      }),
      success : function(responseHTML) {
        fiterbydate_active = 0;
        scriptJquery('#show_eventOccurrences').html(responseHTML);
        Smoothbox.bind(scriptJquery('#show_eventOccurrences'));
        en4.core.runonce.trigger();
      }
    }));
}

 var initializeCalendar = function() {  
    
     // check end date and make it the same date if it's too
    const CALENDER_DATE_FORMAT = "dd/mm/yy";
    const startDateEl = scriptJquery('#starttime-date');

    cal_endtime.attr('type', 'text').datepicker({
      dateFormat: CALENDER_DATE_FORMAT,
      minDate: startDateEl.val()
    }).on('change', function(ev) {
      cal_starttime.datepicker('option', 'minDate', startDateEl.val());
    });

    cal_starttime.attr('type', 'text').datepicker({
      dateFormat: CALENDER_DATE_FORMAT,
      minDate: endDateEl.val()
    }).on('change', function(ev) {
      cal_endtime.datepicker('option', 'maxDate', startDateEl.val());
    });
  }
  var cal_starttime_onHideStart = function() {
        const CALENDER_DATE_FORMAT = "dd/mm/yy";
        const startDateEl = scriptJquery('#startdate-date');
        const endDateEl = scriptJquery('#endtime-date');

        cal_endtime.attr('type', 'text').datepicker({
          dateFormat: CALENDER_DATE_FORMAT,
          minDate: startDateEl.val()
        }).on('change', function(ev) {
          cal_endtime.datepicker('option', 'minDate', startDateEl.val());
        });

        endDateEl.attr('type', 'text').datepicker({
          dateFormat: CALENDER_DATE_FORMAT,
          minDate: endDateEl.val()
        }).on('change', function(ev) {
          startDateEl.datepicker('option', 'maxDate', endDateEl.val());
        });
    var cal_bound_start = seao_getstarttime(scriptJquery('#starttime-date').val());
    var cal_bound_end = seao_getstarttime(scriptJquery('#endtime-date').val());

    //CHECK IF THE END TIME IS LESS THEN THE START TIME THEN CHANGE IT TO THE START TIME.
     var startdatetime = new Date(cal_bound_start);
     var enddatetime = new Date(cal_bound_end);
     if(startdatetime.getTime() > enddatetime.getTime()) {
       scriptJquery('#endtime-date').val(scriptJquery('#starttime-date').val());
       scriptJquery('#calendar_output_span_endtime-date').html(scriptJquery('#endtime-date').val());
       cal_endtime.changed(cal_endtime.calendars[0]);
     }
  }
 