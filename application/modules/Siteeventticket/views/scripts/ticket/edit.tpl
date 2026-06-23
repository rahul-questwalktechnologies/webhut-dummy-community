<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventticket
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<!--TAX MANDATORY MESSAGE DISPLAY-->
<?php if ($this->taxMandatoryMessage): ?> 
  <div class="tip"><span>
      <?php echo $this->translate('Admin has set the Tax as mandatory, you need to set tax rate before ticket creation. Please set tax rate %1$shere%2$s', '<a href =' . $this->url(array('controller' => 'tax', 'action' => 'index', 'event_id' => $this->event_id), 'siteeventticket_tax_general') . ' >', '</a>') ?></span>
  </div>
  <?php return;
endif;
?>

<script type="text/javascript">
  SmoothboxSEAO.addScriptFiles.push("<?php echo $this->layout()->staticBaseUrl . 'externals/calendar/calendar.compat.js' ?>");
  SmoothboxSEAO.addStylesheets.push("<?php echo $this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/calendar/styles.css' ?>");

en4.core.runonce.add(function () {
  //  DISPLAY END TIME OPTIONS
  showCustomEndTimeOption();
  
  //  FORM SUBMIT & DISPLAY THE RESPONSE html
  scriptJquery("#siteeventticket_add_quick").off('submit').on('submit', function (e) {
    e.stopPropagation();
    en4.core.request.send(scriptJquery.ajax({
      'format':'html',
      'url': en4.core.baseUrl + 'siteeventticket/ticket/edit/event_id/<?php echo $this->event_id ?>/ticket_id/<?php echo $this->ticket_id ?>',
      'method': 'POST',
      'data': scriptJquery("#siteeventticket_add_quick").serializeArray() + '&format=html&seaoSmoothbox=1',
      evalScripts: true,
      success: function (responseHTML) {
        scriptJquery('.seao_smoothbox_lightbox_content_html').html(responseHTML);
        en4.core.runonce.trigger();
        SmoothboxSEAO.doAutoResize();
      }
     })
    );
  });
});

  function showCustomEndTimeOption()
  {
    if (scriptJquery('#sell_endtime-wrapper').length) {
      if (scriptJquery('#is_same_end_date-1').is(':checked')) {
        scriptJquery('#sell_endtime-wrapper').css('display','none');
      }
      else {
        scriptJquery('#sell_endtime-wrapper').css('display','block');
      }
    }
  }

</script>

<div class="siteevent_event_form">
<?php echo $this->form->render($this); ?>
</div>

<!--JS FOR CALENDAR => DISABLE CALENDAR ELEMENTS -->
<script type="text/javascript">

//CALENDAR WORK FOR TICKET START-END DATE  
  en4.core.runonce.add(function () {
    const CALENDER_DATE_FORMAT = "dd/mm/yy";
    const startDateEl = scriptJquery('#sell_starttime-date');
    const endDateEl = scriptJquery('#sell_endtime-date');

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

  });

</script>
