<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-album-of-day.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
// $this->headScript()
//         ->appendFile($this->layout()->staticBaseUrl . 'externals/calendar/calendar.compat.js');
// $this->headLink()
//         ->appendStylesheet($this->layout()->staticBaseUrl . 'externals/calendar/styles.css');
?>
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

  window.addEventListener('DOMContentLoaded', function() {
    const CALENDER_DATE_FORMAT = "dd/mm/yy";
    const startDateEl = scriptJquery('#starttime-date');
    const endDateEl = scriptJquery('#endtime-date');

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
      startDateEl.datepicker('option', 'maxnDate', endDateEl.val());
    });

  });

  window.addEventListener('DOMContentLoaded', function(){
    if(scriptJquery('#starttime-minute')) {
      scriptJquery('#starttime-minute').css('display','none');
    }
    if(scriptJquery('#starttime-ampm')) {
      scriptJquery('#starttime-ampm').css('display','none');
    }
    if(scriptJquery('#starttime-hour')) {
      scriptJquery('#starttime-hour').css('display','none');
    }

    //End date work
    if(scriptJquery('#endtime-minute')) {
      scriptJquery('#endtime-minute').css('display','none');
    }
    if(scriptJquery('#endtime-ampm')) {
      scriptJquery('#endtime-ampm').css('display','none');
    }
    if(scriptJquery('#endtime-hour')) {
      scriptJquery('#endtime-hour').css('display','none');
    }
    /// End End date work

  });
</script>
<div class="settings global_form_popup"> 
  <?php echo $this->form->render($this) ?>
</div>
