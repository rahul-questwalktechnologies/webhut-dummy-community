<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagevideo
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-video-of-day.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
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

  var cal_starttime_onHideStart = function(){
    // check end date and make it the same date if it's too
    cal_endtime.calendars[0].start = new Date( $('starttime-date').value );
    // redraw calendar
    cal_endtime.navigate(cal_endtime.calendars[0], 'm', 1);
    cal_endtime.navigate(cal_endtime.calendars[0], 'm', -1);
  }
  var cal_endtime_onHideStart = function(){
    // check start date and make it the same date if it's too
    cal_starttime.calendars[0].end = new Date( $('endtime-date').value );
    // redraw calendar
    cal_starttime.navigate(cal_starttime.calendars[0], 'm', 1);
    cal_starttime.navigate(cal_starttime.calendars[0], 'm', -1);
  }

  window.addEventListener('DOMContentLoaded', function() {
    if(scriptJquery('#starttime-minute').length) {
      scriptJquery('#starttime-minute').css('display','none');
    }
    if(scriptJquery('#starttime-ampm').length) {
      scriptJquery('#starttime-ampm').css('display','none');
    }
    if(scriptJquery('#starttime-hour').length) {
      scriptJquery('#starttime-hour').css('display','none');
    }

    //End date work
    if(scriptJquery('#endtime-minute').length) {
      scriptJquery('#endtime-minute').css('display','none');
    }
    if(scriptJquery('#endtime-ampm').length) {
      scriptJquery('#endtime-ampm').css('display','none');
    }
    if(scriptJquery('#endtime-hour').length) {
      scriptJquery('#endtime-hour').css('display','none');
    }
    ///// End End date work

  });
</script>
<div class="settings global_form_popup"> 
  <?php echo $this->form->render($this) ?>
</div>
