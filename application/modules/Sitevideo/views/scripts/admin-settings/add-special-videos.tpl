<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-special-videos.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">

    function doPushSpan(name, toID) {

        var myElement = `<span id="tospan_" + ${name} + "_" + ${toID}> ${name} + " <a href='javascript:void(0);' onclick='this.parentNode.remove();removeFromToValue(\ "" + ${toID} + "\ ", \ " + 'toValues' + "\ ");'>x</a>"</span>`;

        myElement.id = "tospan_" + name + "_" + toID;
        myElement.innerHTML = '';

        scriptJquery(myElement).addClass("tag");

        document.getElementById('toValues-element').appendChild(myElement);
        this.trigger('push');
    }

    window.addEventListener('DOMContentLoaded', function(){

        var element = window.parent.currentEditingElement;
        var content_id;
        if (element.getAttribute('id').indexOf('admin_content_new_') !== 0 && element.getAttribute('id').indexOf('admin_content_') === 0) {
            content_id = element.getAttribute('id').replace('admin_content_', '');
        }

        var request = scriptJquery.ajax({
            url: '<?php echo $this->url(array('module' => 'sitevideo', 'controller' => 'settings', 'action' => 'get-video-widget-params'), "admin_default"); ?>',
            method: 'get',
            data: {
                format: 'json',
                content_id: content_id,
            },
            //responseTree, responseElements, responseHTML, responseJavaScript
            success: function(responseJSON) {

                for (i = 0; i < responseJSON.toValuesArray.length; i++) {
                    doPushSpan(responseJSON.toValuesArray[i].title, responseJSON.toValuesArray[i].id);
                }

                scriptJquery('#toValues').val(responseJSON.toValuesString);


//                scriptJquery('#starttime-date')[0].value = responseJSON.startDate;
//                scriptJquery('#calendar_output_span_starttime-date').innerHTML = responseJSON.startDate;
//                scriptJquery('#starttime-hour')[0].value = responseJSON.startHour;
//                scriptJquery('#starttime-minute')[0].value = responseJSON.startMinute;
//                scriptJquery('#starttime-ampm')[0].value = responseJSON.startAMPM;
//                
//                scriptJquery('#endtime-date')[0].value = responseJSON.endDate;
//                scriptJquery('#calendar_output_span_endtime-date').innerHTML = responseJSON.endDate;
//                scriptJquery('#endtime-hour')[0].value = responseJSON.endHour;
//                scriptJquery('#endtime-minute')[0].value = responseJSON.endMinute;
//                scriptJquery('#endtime-ampm')[0].value = responseJSON.endAMPM;                
            }
        });
        
        en4.core.request.send(request);

    });

    function removeFromToValue(id) {
        // code to change the values in the hidden field to have updated values
        // when recipients are removed.
        var toValues = scriptJquery('#toValues').val();
        var toValueArray = toValues.split(",");
        var toValueIndex = "";

        var checkMulti = id.search(/,/);
        if (toValueArray.length == 1) {
            scriptJquery('#toValues-wrapper')[0].style.display = 'none';
        }
        // check if we are removing multiple recipients
        if (checkMulti != -1) {
            var recipientsArray = id.split(",");
            for (var i = 0; i < recipientsArray.length; i++) {
                removeToValue(recipientsArray[i], toValueArray);
            }
        }
        else {
            removeToValue(id, toValueArray);
        }

        // hide the wrapper for usernames if it is empty
        if (scriptJquery('#toValues').val() == "") {
            scriptJquery('#toValues-wrapper').css('height', '0');
        }

        scriptJquery('#video_ids').prop('disabled', false);
    }

    function removeToValue(id, toValueArray) {
        for (var i = 0; i < toValueArray.length; i++) {
            if (toValueArray[i] == id)
                toValueIndex = i;
        }

        toValueArray.splice(toValueIndex, 1);
        scriptJquery('#toValues').val(toValueArray.join());
    }

    en4.core.runonce.add(function()
    {
        if(document.getElementById('video_ids')) {
            var contentAutocomplete = scriptJquery('#video_ids').selectize({
                maxItems: 10,
                valueField: 'id',
                labelField: 'label',
                searchField: 'label',
                render: {
                    option: function(item, escape) {
                        if (typeof item.label != 'undefined') {
                            return `<div id=${item.id} class="autocompleter-choices1">
                            <span class="autocompleter-choice1">${item.label}</span>
                          </div>`;
                        }
                    }
                },
                onItemAdd: function(value, $item) {
                    var current_values = scriptJquery('#video_ids').val();
                    if(!current_values) current_values = this.options[value].id;
                    else current_values += "," + this.options[value].id;
                    scriptJquery('#video_ids').val(current_values);
                    if (scriptJquery('#toValues-wrapper').length) {
                        scriptJquery('#toValues-wrapper')[0].style.display = 'block';
                    }
                },
                load: function(query, callback) {
                    if (!query.length) return callback();
                      scriptJquery.ajax({
                        url: '<?php echo $this->url(array('module' => 'sitevideo', 'controller' => 'admin-settings', 'action' => 'get-videos'), 'default', true) ?>',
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

            new Composer.OverText(scriptJquery('#video_ids'), {
                'textOverride': '<?php echo $this->translate('Start typing...') ?>',
                'element': 'label',
                'isPlainText': true,
                'positionOptions': {
                    position: (en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft'),
                    edge: (en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft'),
                    offset: {
                        x: (en4.orientation == 'rtl' ? -4 : 4),
                        y: 2
                    }
                }
            });

        }

    });

</script>

<div class="form-wrapper">
    <div class="form-label"></div>
    <div id="event_ids-element" class="form-element">
        <?php echo "Start typing the name of the Video."; ?>
        <input type="text" style="width:300px;" class="text" value="" id="video_ids" name="video_ids">
    </div>
</div>