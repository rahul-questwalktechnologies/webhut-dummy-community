<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: export-report.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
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
    if(scriptJquery('#start_cal-minute')) {
      scriptJquery('#start_cal-minute').css('display','none');
    }
    if(scriptJquery('#starttime-ampm')) {
      scriptJquery('#starttime-ampm').css('display','none');
    }
    if(scriptJquery('#start_cal-hour')) {
      scriptJquery('#start_cal-hour').css('display','none');
    }

    //End date work
    if(scriptJquery('#end_cal-minute')) {
      scriptJquery('#end_cal-minute').css('display','none');
    }
    if(scriptJquery('#endtime-ampm')) {
      scriptJquery('#endtime-ampm').css('display','none');
    }
    if(scriptJquery('#end_cal-hour')) {
      scriptJquery('#end_cal-hour').css('display','none');
    }
    /// End End date work

    var empty = '<?php echo $this->empty ?>';
    var prefield = '<?php echo $this->prefield ?>';

    form = document.getElementById('report_form');
    if (form) {
      form.setAttribute("method","get");
    }
  
    if(prefield == 1) {
      onChangeTime(document.getElementById('time_summary'));
      onchangeFormat(document.getElementById('format_report'));

      // display message tip
      if(empty == 1) {
        document.getElementById('tip').style.display= 'block';
      }
    }
  });

  // on changing the time column in the report form
  function onChangeTime(formElement) {
    if(formElement.value == 'Monthly') {
      scriptJquery('#start_group').css('display', 'block');
      scriptJquery('#end_group').css('display', 'block');
      scriptJquery('#time_group2').css('display', 'none');
    }
    else if(formElement.value == 'Daily') {
      scriptJquery('#start_group').css('display', 'none');
      scriptJquery('#end_group').css('display', 'none');
      scriptJquery('#time_group2').css('display', 'block');
    }
  }
    
  // on changing the report format column in the report form
  function onchangeFormat(formElement) {
    form = document.getElementById('report_form');
    if(formElement.value == 1) {
      document.getElementById('tip').style.display= 'none';
    }
  }
    
</script>
<div class="generic_layout_container layout_middle">
<div class="generic_layout_container layout_core_content">
<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/payment_navigation_views.tpl'; ?>

<div class="layout_middle">
  <?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/edit_tabs.tpl'; ?>
  <div class="sitepage_edit_content border0" style="margin-bottom:0px;">
    <div class="sitepage_edit_header">
      <?php echo $this->htmlLink(Engine_Api::_()->sitepage()->getHref($this->sitepage->page_id, $this->sitepage->owner_id, $this->sitepage->getSlug()),$this->translate('VIEW_PAGE')) ?>
      <?php if($this->sitepage->draft == 0) echo $this->htmlLink(array('route' => 'sitepage_publish', 'page_id' => $this->sitepage->page_id), $this->translate('Mark As Live'), array('class'=>'smoothbox')) ?>
      <h3><?php echo $this->translate('Dashboard: ') . $this->sitepage->title; ?></h3>
    </div>
    <div id="show_tab_content"> 
      <div class="tip" id ='tip' style='display:none;'>
        <span>
          <?php echo $this->translate("There are no activities found in the selected date range.") ?>
        </span>
      </div> 
      <?php echo $this->reportform->render($this) ?>
    </div>
  </div>
</div>
     </div>
</div>