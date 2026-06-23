<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-special-events.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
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

        var myElement = scriptJquery.crtEle("span");

        myElement.id = "tospan_" + name + "_" + toID;
        myElement.html(name + " <a href='javascript:void(0);' onclick='this.parentNode.remove();removeFromToValue(\"" + toID + "\", \"" + 'toValues' + "\");'>x</a>");

        myElement.addClass("tag");

        document.getElementById('toValues-element').appendChild(myElement);
        this.trigger('push');
    }

    window.addEventListener('DOMContentLoaded', function() {

        var element =  window.parent.currentEditingElement;
        element = scriptJquery(element);
        var content_id;
        if (element.attr('id').indexOf('admin_content_new_') !== 0 && element.attr('id').indexOf('admin_content_') === 0) {
            content_id = element.attr('id').replace('admin_content_', '');
        }

        var request = en4.core.request.send(scriptJquery.ajax({
            'url': '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'settings', 'action' => 'get-widget-params'), "admin_default"); ?>',
            'method': 'get',
            'dataType':'json',
            'data': {
                'format': 'json',
                'content_id': content_id,
            },

            success: function(responseJSON) {

                for (i = 0; i < responseJSON.toValuesArray.length; i++) {
                    doPushSpan(responseJSON.toValuesArray[i].title, responseJSON.toValuesArray[i].id);
                }

                scriptJquery('#toValues').val(responseJSON.toValuesString);               
            }
        }));


    });

    function removeFromToValue(id) {
        // code to change the values in the hidden field to have updated values
        // when recipients are removed.
        var toValues = scriptJquery('#toValues').val();
        var toValueArray = toValues.split(",");
        var toValueIndex = "";

        var checkMulti = id.search(/,/);
        if (toValueArray.length == 1) {
            scriptJquery('#toValues-wrapper').attr('style','display:none');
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

        scriptJquery('#event_ids').prop('disabled',false);
    }

    function removeToValue(id, toValueArray) {
        for (var i = 0; i < toValueArray.length; i++) {
            if (toValueArray[i] == id)
                toValueIndex = i;
        }

        toValueArray.splice(toValueIndex, 1);
        scriptJquery('#toValues').val(toValueArray.join());
    }


    en4.core.runonce.add(function () {

        if(document.getElementById('event_ids')) {
            var contentAutocomplete = scriptJquery('#event_ids').selectize({
                maxItems: 10,
                valueField: 'label',
                labelField: 'label',
                searchField: 'label',
                render: {
                    option: function(item, escape) {
                        if (typeof item.label != 'undefined') {
                            let content = `<div id=${item.id} class="autocompleter-choices1">`
                            if (typeof item.photo != 'undefined') {
                                content += `<span class="autocompleter-choice1">${item.photo}</span>`;
                            }
                            content += `<span class="autocompleter-choice1">${item.label}</span></div>`;
                            return content;
                        }
                    }
                },
                onItemAdd: function(value, $item) {
                    var current_values = scriptJquery('#toValues').val();
                    if(!current_values) current_values = this.options[value].id;
                    else current_values += "," + this.options[value].id;
                    scriptJquery('#toValues').val(current_values);
                    if (scriptJquery('#toValues').val().split(',').length >= 10) {
                        scriptJquery('#editor_title').prop('disabled', true);
                    }
                    if (scriptJquery('#toValues-wrapper').length) {
                        scriptJquery('#toValues-wrapper').attr('style','display:block');
                    }
                },
                load: function(query, callback) {
                    if (!query.length) return callback();
                    scriptJquery.ajax({
                        url: '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'admin-settings', 'action' => 'get-events'), 'default', true) ?>',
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
        }

        new Composer.OverText(scriptJquery('#event_ids'), {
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
        
    });

</script>

<div class="form-wrapper">
    <div class="form-label"></div>
    <div id="event_ids-element" class="form-element">
        <?php echo "Start typing the name of the Event."; ?>
        <input type="text" style="width:300px;" class="text" value="" id="event_ids" name="event_ids">
    </div>
</div>