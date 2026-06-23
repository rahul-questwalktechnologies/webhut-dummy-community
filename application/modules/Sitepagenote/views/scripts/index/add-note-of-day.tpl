<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagenote
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-note-of-day.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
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
    /// End End date work

  });
</script>

<div class="settings global_form_popup"> 
  <?php echo $this->form->render($this) ?>
</div>
