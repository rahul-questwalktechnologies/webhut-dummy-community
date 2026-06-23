<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagemusic
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-music-of-day.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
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
