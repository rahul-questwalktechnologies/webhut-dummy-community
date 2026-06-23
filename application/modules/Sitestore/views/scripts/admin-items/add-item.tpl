<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-store.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>
<script type="text/javascript">
  en4.core.runonce.add(function()
  {
    const temp = scriptJquery('#title').selectize({
      maxItems: 1,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: false,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('module' => 'sitestore', 'controller' => 'items', 'action' => 'getitem'), 'admin_default', true) ?>',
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
          return '<ul class="selective-dropdown-list">'
          + '<li>'+item.photo+'<span class="selective-dropdown-list-title">'+ item.label + '</span>'+'</li> '
          + '</ul>';
        }
      },
      onItemAdd: function(value, $item) {
        scriptJquery('#resource_id').val(this.options[value].id);            
      }
    });
  });
</script>
<script type="text/javascript">


  // en4.core.runonce.add(function()
  // {
  //   en4.core.runonce.add(function init()
  //   {
  //     monthList = [];
  //     myCal = new Calendar({ 'start_cal[date]': 'M d Y', 'end_cal[date]' : 'M d Y' }, {
  //       classes: ['event_calendar'],
  //       pad: 0,
  //       direction: 0
  //     });
  //   });
  // });


  // en4.core.runonce.add(function(){

  //   // check end date and make it the same date if it's too
  //   cal_starttime.calendars[0].start = new Date( scriptJquery('#starttime-date').value );
  //   // redraw calendar
  //   cal_starttime.navigate(cal_starttime.calendars[0], 'm', 1);
  //   cal_starttime.navigate(cal_starttime.calendars[0], 'm', -1);

  //   cal_starttime_onHideStart();
  //   // cal_endtime_onHideStart();
  // });

  // var cal_starttime_onHideStart = function(){
  //   // check end date and make it the same date if it's too
  //   cal_endtime.calendars[0].start = new Date( scriptJquery('#starttime-date').value );
  //   // redraw calendar
  //   cal_endtime.navigate(cal_endtime.calendars[0], 'm', 1);
  //   cal_endtime.navigate(cal_endtime.calendars[0], 'm', -1);
  // }
  // var cal_endtime_onHideStart = function(){
  //   // check start date and make it the same date if it's too
  //   cal_starttime.calendars[0].end = new Date( scriptJquery('#endtime-date').value );
  //   // redraw calendar
  //   cal_starttime.navigate(cal_starttime.calendars[0], 'm', 1);
  //   cal_starttime.navigate(cal_starttime.calendars[0], 'm', -1);
  // }

  window.addEventListener('DOMContentLoaded', function() {
    const CALENDER_DATE_FORMAT = "mm/dd/yy";
    const startDateEl = scriptJquery('#starttime-date');
    const endDateEl = scriptJquery('#endtime-date');
    console.log(scriptJquery('#starttime-date'));
    startDateEl.attr('type', 'text').datepicker({
      dateFormat: CALENDER_DATE_FORMAT,
      minDate: startDateEl.val()
    }).on('change', function(ev) {
      endDateEl.datepicker('option', 'minDate', startDateEl.val());
    });

    endDateEl.attr('type', 'text').datepicker({
      dateFormat: CALENDER_DATE_FORMAT,
      minDate: endDateEl.val()
    }).on('change', function(ev) {
      startDateEl.datepicker('option', 'maxDate', endDateEl.val());
    });
    if(document.getElementById('starttime-minute')) {
      document.getElementById('starttime-minute').style.display= 'none';
    }
    if(document.getElementById('starttime-ampm')) {
      document.getElementById('starttime-ampm').style.display= 'none';
    }
    if(document.getElementById('starttime-hour')) {
      document.getElementById('starttime-hour').style.display= 'none';
    }

    //End date work
    if(document.getElementById('endtime-minute')) {
      document.getElementById('endtime-minute').style.display= 'none';
    }
    if(document.getElementById('endtime-ampm')) {
      document.getElementById('endtime-ampm').style.display= 'none';
    }
    if(document.getElementById('endtime-hour')) {
      document.getElementById('endtime-hour').style.display= 'none';
    }
    ///// End End date work

  });
</script>
<div class="settings global_form_popup">
  <?php echo $this->form->setAttrib('class', 'global_form')->render($this) ?>
  <?php //echo $this->form->render($this) ?>
</div>
