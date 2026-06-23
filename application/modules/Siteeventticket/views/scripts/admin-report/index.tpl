<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventticket
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<style type="text/css">
  select{
    float:left;
    margin-right:10px;
  }
</style>
<?php
$this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Core/externals/scripts/composer.js');
?>
<?php
// $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'externals/calendar/calendar.compat.js');
// $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'externals/calendar/styles.css');
?>
<?php

$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');

?>

<script type="text/javascript">
  var maxRecipients = 10;

  function removeFromToValue(id, elmentValue, element) {
    // code to change the values in the hidden field to have updated values
    // when recipients are removed.
    var toValues = scriptJquery("#"+elmentValue).val();
    var toValueArray = toValues.split(",");
    var toValueIndex = "";

    var checkMulti = id.search(/,/);

    // check if we are removing multiple recipients
    if (checkMulti != -1) {
      var recipientsArray = id.split(",");
      for (var i = 0; i < recipientsArray.length; i++) {
        removeToValue(recipientsArray[i], toValueArray, elmentValue);
      }
    } else {
      removeToValue(id, toValueArray, elmentValue);
    }

    // hide the wrapper for element if it is empty
    if (scriptJquery("#"+elmentValue).val() == "") {
      scriptJquery("#"+elmentValue + '-wrapper').css('height', '0');
      scriptJquery("#"+elmentValue + '-wrapper').css('display', 'none');
    }
    scriptJquery("#"+element).prop('disabled', false);
  }

  function removeToValue(id, toValueArray, elmentValue) {
    for (var i = 0; i < toValueArray.length; i++) {
      if (toValueArray[i] == id)
        toValueIndex = i;
    }
    toValueArray.splice(toValueIndex, 1);
    scriptJquery("#"+elmentValue).val(toValueArray.join());
  }

  var packageRequest;
  var eventidsAutocomplete;
  var ticketidsAutocomplete;
  en4.core.runonce.add(function() {

    eventidsAutocomplete = scriptJquery('#event_name').selectize({
        maxItems: 1,
        valueField: 'label',
        labelField: 'label',
        searchField: 'label',
        create: true,
        render: {
        option: function(token, escape) {
                     var content = '';
                            content = content + `
                       <li class="selectize-search" >
                       ${token.photo}
                       <div>
                       ${token.label}
                       </div>
                       <input type="hidden" value="${token}"/>
                       </li>
                        `;
                    return content;
            }
       },
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('module' => 'siteeventticket', 'controller' => 'report', 'action' => 'suggestevents'), 'admin_default', true) ?>',
          data: { text: query },
          success: function (token) {
            callback(token);
          },
          error: function () {
            callback([]);
          }
        });
      }
    });

    ticketidsAutocomplete = scriptJquery('#ticket_name').selectize({
        maxItems: 1,
        valueField: 'label',
        labelField: 'label',
        searchField: 'label',
        create: true,
        render: {
          option: function(token, escape) {
                       var content = '';
                              content = content + `
                         <li class="selectize-search" >
                         ${token.photo}
                         <div>
                         ${token.label}
                         </div>
                         <input type="hidden" value="${token}"/>
                         </li>
                          `;
                      return content;
              }
         }, 
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: '<?php echo $this->url(array('module' => 'siteeventticket', 'controller' => 'report', 'action' => 'suggesttickets'), 'admin_default', true) ?>',
            data: { text: query },
            success: function (token) {
              callback(token);
            },
            error: function () {
              callback([]);
            }
          });
        }
      });
  });
</script>

<script type="text/javascript">

  window.addEventListener('DOMContentLoaded', function(){
    const CALENDER_DATE_FORMAT = "dd/mm/yy";
    const startDateEl = scriptJquery('#start_cal-date');
    const endDateEl = scriptJquery('#end_cal-date');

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
    scriptJquery('#start_cal-minute').css('display','none');
    if (scriptJquery('#start_cal-ampm').length)
      scriptJquery('#start_cal-ampm').css('display','none');
    scriptJquery('#start_cal-hour').css('display','none');
    scriptJquery('#end_cal-minute').css('display','none');
    if (scriptJquery('#end_cal-ampm').length)
      scriptJquery('#end_cal-ampm').css('display','none');
    scriptJquery('#end_cal-hour').css('display','none');

    var empty = '<?php echo $this->empty; ?>';
    var no_ads = '<?php echo $this->no_ads ?>';

    form = scriptJquery('#adminreport_form');
    form.attr("method", "get");

    var e3 = scriptJquery('#event_name-wrapper');
    e3.css('display', 'none');

    var e4 = scriptJquery('#event_ids-wrapper');
    e4.css('display', 'none');

<?php if ( !empty($this->reportType) ) : ?>
  //      var e5 = scriptJquery('#select_ticket-wrapper');
  //      e5.css('display', 'none');

      var e6 = scriptJquery('#ticket_name-wrapper');
      e6.css('display', 'none');

      var e7 = scriptJquery('#ticket_ids-wrapper');
      e7.css('display', 'none');
<?php endif; ?>

    oneventChange(scriptJquery('#select_event'));
    onChangeTime(scriptJquery('#time_summary'));
    onchangeFormat(scriptJquery('#format_report'));
<?php if ( !empty($this->reportType) ) : ?>
      onticketChange(scriptJquery('#select_ticket'));
<?php endif; ?>

    // display message tip
    if (empty == 1) {
      if (no_ads == 1)
        scriptJquery('#tip2').css('display','block');
      else
        scriptJquery('#tip').css('display','block');
    }
  });

  function oneventChange(formElement) {
    var e1 = formElement.val();
    if (e1 == 'all')
    {
      scriptJquery('#event_name-wrapper').css('display', 'none');

      if (scriptJquery('#event_ids').val())
      {
        scriptJquery('#event_ids').val(null);
        scriptJquery('#event_ids-element').find('.tag').remove();

        eventidsAutocomplete.setOptions({
          'postData': {'event_ids': scriptJquery('#event_ids').val()}
        });

<?php if ( empty($this->reportType) ) : ?>
          ticketidsAutocomplete.setOptions({
            'postData': {'event_ids': scriptJquery('#event_ids').val(), 'select_event': scriptJquery('#select_event').val()}
          });
<?php else: ?>
          ticketidsAutocomplete.setOptions({
            'postData': {'event_ids': scriptJquery('#event_ids').val(), 'select_event': scriptJquery('#select_event').val(), 'ticket_ids': scriptJquery('#ticket_ids').val()}
          });
<?php endif; ?>
      }
    }
    else if (e1 == 'specific_event')
      scriptJquery('#event_name-wrapper').css('display', 'block');

<?php if ( !empty($this->reportType) ) : ?>
      if (scriptJquery('#ticket_ids').val())
      {
        scriptJquery('#ticket_ids').val(null);
        scriptJquery('#ticket_ids-element').find('.tag').remove();

        ticketidsAutocomplete.setOptions({
          'postData': {'event_ids': scriptJquery('#event_ids').val(), 'select_event': scriptJquery('#select_event').val(), 'ticket_ids': scriptJquery('#ticket_ids').val()}
        });
      }
<?php endif; ?>
  }

  function onticketChange(formElement) {
    var e1 = formElement.val();
    if (e1 == 'all') {
      scriptJquery('#ticket_name-wrapper').css('display', 'none');
      if (scriptJquery('#ticket_ids').val())
      {
        scriptJquery('#ticket_ids').val(null);
        scriptJquery('#ticket_ids-element').find('.tag').remove();

        ticketidsAutocomplete.setOptions({
          'postData': {'event_ids': scriptJquery('#event_ids').val(), 'select_event': scriptJquery('#select_event').val(), 'ticket_ids': scriptJquery('#ticket_ids').val()}
        });
      }
    }
    else if (e1 == 'specific_ticket') {
      scriptJquery('#ticket_name-wrapper').css('display', 'block');
    }
  }

  function onChangeTime(formElement) {

    if (formElement.val() == 'Monthly') {
      scriptJquery('#start_group').css('display', 'block');
      scriptJquery('#end_group').css('display', 'block');
      scriptJquery('#time_group2').css('display', 'none');
    }
    else if (formElement.val() == 'Daily') {
      scriptJquery('#start_group').css('display', 'none');
      scriptJquery('#end_group').css('display', 'none');
      scriptJquery('#time_group2').css('display', 'block');
    }

  }

  function onchangeFormat(formElement) {
    form = scriptJquery('#adminreport_form');
    if (formElement.val() == 1) {
      scriptJquery('#tip').css('display','none');
    }
  }

</script>

<h2 class="fleft">
  <?php echo 'Advanced Events Plugin'; ?>
</h2>


<?php if ( engine_count($this->navigation) ): ?>
  <div class='seaocore_admin_tabs'>
    <?php
    // Render the menu
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
  </div>
<?php endif; ?>
<?php if ( engine_count($this->navigationGeneral) ): ?>
  <div class='seaocore_admin_tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigationGeneral)->render() ?>
  </div>
<?php endif; ?>
<?php if ( !empty($this->tempReportForm) ): ?>
  <div class='tabs'>
    <ul class="navigation">
      <li class="<?php echo empty($this->reportType) ? 'active' : '' ?>">
        <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'siteeventticket', 'controller' => 'report', 'type' => 0), 'Order Wise Sales Report') ?>
      </li>
      <li class="<?php echo!empty($this->reportType) ? 'active' : '' ?>">
        <?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'siteeventticket', 'controller' => 'report', 'type' => 1), 'Ticket Wise Sales Report') ?>
      </li>
    </ul>
  </div>

  <div class="tip" id = 'tip' style='display:none;'>
    <span>
      <?php echo "There are no activities found in the selected date range." ?>
    </span>
  </div>
  <div class="tip" id ='tip2' style='display:none;'>
    <span>
      <?php echo "No orders have been placed on your site yet." ?>
    </span>
  </div>
  <br />
  <?php
  if ( !empty($this->reportType) ):
    $this->reportform->setTitle("Ticket Wise Sales Report");
    $this->reportform->setDescription("Here, you may view performance report of tickets sold from the events on your site. You can also view the performance of sales of any desired ticket from all or any desired events. Report can be viewed over multiple durations and time intervals. Reports can also be viewed for any desired order status. You can also export and save the report.");
  endif;
  ?>
  <div class="seaocore_settings_form">
    <div class="settings">
  <?php echo $this->reportform->render($this) ?>
    </div>
  </div>	
<?php endif; ?>