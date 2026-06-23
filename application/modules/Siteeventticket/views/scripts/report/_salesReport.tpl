<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventticket
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _salesReport.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<div class="layout_middle">
  <?php

$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');

?>

  <div class="siteevent_dashboard_content">
    <div id="show_tab_content">

      <script type="text/javascript">
        var maxRecipients = 10;

        function removeFromToValue(id, elmentValue, element) {
          // code to change the values in the hidden field to have updated values
          // when recipients are removed.
          var toValues = scriptJquery('#'+elmentValue).val();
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
          if (scriptJquery('#'+elmentValue).val() == "") {
            scriptJquery('#'+elmentValue + '-wrapper').css('height', '0');
            scriptJquery('#'+elmentValue + '-wrapper').css('display', 'none');
          }
          scriptJquery('#'+element).attr('disabled' ,false);
        }

        function removeToValue(id, toValueArray, elmentValue) {
          for (var i = 0; i < toValueArray.length; i++) {
            if (toValueArray[i] == id)
              toValueIndex = i;
          }
          toValueArray.splice(toValueIndex, 1);
          scriptJquery('#'+elmentValue).val(toValueArray.join());
        }

        var packageRequest;
        var eventidsAutocomplete;
        var ticketidsAutocomplete;
        en4.core.runonce.add(function () {

          eventidsAutocomplete = scriptJquery('#event_name').selectize({
            maxItems: 1,
            valueField: 'label',
            labelField: 'label',
            searchField: 'label',
            create: true,
                render: {
                option: function(token, escape) {
                      content = content + `
                           <li class="" item_url= "${token.item_url}" 'id': '${token.label}' >
                           ${token.photo}
                           <div>
                           ${token.label}
                           </div>
                           </li>
                            `;
                                
                    }
                
           },
            onShow: function () {
                if (scriptJquery('#event_ids-wrapper').length) {
                    scriptJquery('#event_ids-wrapper').css('display','block');
                  }

                  if (scriptJquery('#'+this.options.elementValues).val().split(',').length >= maxRecipients) {
                    this.element.disabled = true;
                  }
                  eventidsAutocomplete.setOptions({
                    'postData': {'event_ids': scriptJquery('#event_ids').val()}
                  });
                  ticketidsAutocomplete.setOptions({
                    'postData': {'event_ids': scriptJquery('#event_ids').val(), 'select_event': scriptJquery('#select_event').val(), 'ticket_ids': scriptJquery('#ticket_ids').val()}
                  });
            },
          load: function(query, callback) {
            if (!query.length) return callback();
            scriptJquery.ajax({
              url: '<?php echo $this->url(array('module' => 'siteeventticket', 'controller' => 'report', 'action' => 'suggestevents'), 'default', true) ?>',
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
                      content = content + `
                           <li class="" item_url= "${token.item_url}" 'id': '${token.label}' >
                           ${token.photo}
                           <div>
                           ${token.label}
                           </div>
                           </li>
                            `;
                                
                    }
                
           },
            onShow: function () {
              if (scriptJquery('#ticket_ids-wrapper').length) {
                  scriptJquery('#ticket_ids-wrapper').css('display','block');
                }

                if (scriptJquery('#'+this.options.elementValues).val().split(',').length >= maxRecipients) {
                  this.element.disabled = true;
                }

                ticketidsAutocomplete.setOptions({
                  'postData': {'event_ids': scriptJquery('#event_ids').val(), 'select_event': scriptJquery('#select_event').val(), 'ticket_ids': scriptJquery('#ticket_ids').val()}
                });
            },
          load: function(query, callback) {
            if (!query.length) return callback();
            scriptJquery.ajax({
              url: '<?php echo $this->url(array('module' => 'siteeventticket', 'controller' => 'report', 'action' => 'suggesttickets'), 'default', true) ?>',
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
  })

      </script>

      <script type="text/javascript">

        en4.core.runonce.add(function ()
        {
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

          monthList = [];

          if (scriptJquery('#start_cal-minute').length)
            scriptJquery('#start_cal-minute').css('display','none');
          if (scriptJquery('#start_cal-ampm').length)
            scriptJquery('#start_cal-ampm').css('display','none');
          if (scriptJquery('#start_cal-hour').length)
            scriptJquery('#start_cal-hour').css('display','none');
          if (scriptJquery('#end_cal-minute').length)
            scriptJquery('#end_cal-minute').css('display','none');
          if (scriptJquery('#end_cal-ampm').length)
            scriptJquery('#end_cal-ampm').css('display','none');
          if (scriptJquery('#end_cal-hour').length)
            scriptJquery('#end_cal-hour').css('display','none');
          if (scriptJquery('#event_name-wrapper').length)
            scriptJquery('#event_name-wrapper').css('display','none');

          var empty = '<?php echo $this->empty; ?>';
          var no_ads = '<?php echo $this->no_ads ?>';

          form = scriptJquery('#event_report_form');
          form.attr("method", "get");
          var e3 = scriptJquery('#ticket_name-wrapper');
          e3.css('display', 'none');

          var e4 = scriptJquery('#event_name-wrapper');
          e4.css('display', 'none');

          var e5 = scriptJquery('#select_ticket-wrapper');
          e5.css('display', 'none');

          var e6 = scriptJquery('#event_ids-wrapper');
          e6.css('display', 'none');

          var e7 = scriptJquery('#ticket_ids-wrapper');
          e7.css('display', 'none');

          oneventChange(scriptJquery('#select_event'));
          onticketChange(scriptJquery('#select_ticket'));
          onChangeTime(scriptJquery('#time_summary'));
          onchangeFormat(scriptJquery('#format_report'));

          // display message tip
          if (empty == 1) {
            if (no_ads == 1) {
              scriptJquery('#tip2').css('display','block');
            } else {
              scriptJquery('#tip').css('display','block');
            }
          }

        });

        function oneventChange(formElement) {
          var e1 = formElement.val();
          if (e1 == 'all' || e1 == 'current_event')
          {
            scriptJquery('#event_name-wrapper').css('display', 'none');

            if (scriptJquery('#event_ids').val())
            {
              scriptJquery('#event_ids').val(null);
              scriptJquery('#event_ids-element').find('.tag').remove();

              eventidsAutocomplete.setOptions({
                'postData': {'event_ids': scriptJquery('#event_ids').val()}
              });

              ticketidsAutocomplete.setOptions({
                'postData': {'event_ids': scriptJquery('#event_ids').val(), 'select_event': scriptJquery('#select_event').val(), 'ticket_ids': scriptJquery('#ticket_ids').val()}
              });
            }

            if (scriptJquery('#ticket_ids').val())
            {
              scriptJquery('#ticket_ids').val(null);
              scriptJquery('#ticket_ids-element').find('.tag').remove();

              ticketidsAutocomplete.setOptions({
                'postData': {'event_ids': scriptJquery('#event_ids').val(), 'select_event': scriptJquery('#select_event').val(), 'ticket_ids': scriptJquery('#ticket_ids').val()}
              });
            }

          }
          else {
            scriptJquery('#event_name-wrapper').css('display', 'block');

            if (scriptJquery('#ticket_ids').val())
            {
              scriptJquery('#ticket_ids').val(null);
              scriptJquery('#ticket_ids-element').find('.tag').remove();

              ticketidsAutocomplete.setOptions({
                'postData': {'event_ids': scriptJquery('#event_ids').val(), 'select_event': scriptJquery('#select_event').val(), 'ticket_ids': scriptJquery('#ticket_ids').val()}
              });
            }
          }
        }

        function onreportDependChange(formElement) {
          var e1 = formElement.val();
          if (e1 == 'order') {
            scriptJquery('#select_ticket-wrapper').css('display', 'none');
            scriptJquery('#ticket_name-wrapper').css('display', 'none');

          }
          else if (e1 == 'ticket') {
            scriptJquery('#select_ticket-wrapper').css('display', 'block');
          }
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

          form = scriptJquery('#event_report_form');
          if (formElement.val() == 1) {
            scriptJquery('#tip').css('display','none');
          }
        }

      </script>

      <div class="tip" id = 'tip' style='display:none;'>
        <span>
          <?php echo $this->translate("There are no activities found in the selected date range.") ?>
        </span>
      </div>
      <div class="tip" id ='tip2' style='display:none;'>
        <span>
          <?php echo $this->translate("No orders have been placed on your site yet.") ?>
        </span>
      </div>
      <br />
      <div>
        <?php echo $this->reportform->render($this) ?>
      </div>    
      <div id="report_loading_image"></div>
    </div> 
  </div> 
</div>
</div>