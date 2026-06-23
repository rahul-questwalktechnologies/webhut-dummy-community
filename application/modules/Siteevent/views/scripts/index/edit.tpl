<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php  
	$this->headTranslate(array('edit','Date & Time', 'on the following days', 'Specific dates and times are set for this event.', 'Start time should be greater than the current time.', 'End time should be greater than the Start time.'));
?>

<?php
$cateDependencyArray = Engine_Api::_()->getDbTable('categories', 'siteevent')->getCatDependancyArray();
$subCateDependencyArray = Engine_Api::_()->getDbTable('categories', 'siteevent')->getSubCatDependancyArray();
$this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/scripts/core.js')
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/scripts/_commonFunctions.js');

$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');

?>

<?php
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()
        ->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey")
?>
<!--WE ARE NOT USING STATIC BASE URL BECAUSE SOCIAL ENGINE ALSO NOT USE FOR THIS JS-->
<!--CHECK HERE Engine_View_Helper_TinyMce => protected function _renderScript()-->
<?php $this->tinyMCESEAO()->addJS(); ?>

<script type="text/javascript">
    var editFullEventDate = '<?php echo (bool) $this->editFullEventDate; ?>';

    en4.core.runonce.add(function()
    {
        checkDraft();

        if(document.getElementById('host')) {
          scriptJquery('#host').selectize({
            maxItems: 1,
            valueField: 'label',
            labelField: 'label',
            searchField: 'label',
            render: {
              option: function(item, escape) {
                if (typeof item.label != 'undefined') {
                  let content = `<div id=${item.id} class="autocompleter-choices1">`;
                  if (typeof item.photo != 'undefined') {
                    content += `<span class="autocompleter-choice1">${item.photo}</span>`;  
                  }
                  content += `<span class="autocompleter-choice1">${item.label}</span></div>`;
                  return content;
                }
              }
            },
            onItemAdd: function(value, $item) {
                document.getElementById('user_id').value = this.options[value].id;
            },
            load: function(query, callback) {
              if (!query.length) return callback();
              scriptJquery.ajax({
                url: '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'index', 'action' => 'get-member'), 'default', true) ?>',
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

    });

    function checkDraft() {
        if (scriptJquery('#draft').length) {
            if (scriptJquery('#draft').val() == 1) {
                scriptJquery("#search-wrapper").attr('style','display:none');
                scriptJquery("#search")[0].checked = false;
            } else {
                scriptJquery("#search-wrapper").attr('style','display:block');
                scriptJquery("#search")[0].checked = true;
            }
        }
    }

    var makeRichTextarea = function(element_id) {
        <?php
        echo $this->tinyMCESEAO()->render(array('element_id' => 'element_id',
            'language' => $this->language,
            'directionality' => $this->directionality,
            'upload_url' => $this->upload_url));
        ?>
    }

    window.addEventListener('DOMContentLoaded', function() {
        if (scriptJquery('#host_body').length) {
            makeRichTextarea('host_body');
        }

        if (scriptJquery('#overview-wrapper').length) {
            makeRichTextarea('overview');
        }

    });
</script>

<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array(
        //'topLevelId' => (int) @$this->topLevelId,
        //'topLevelValue' => (int) @$this->topLevelValue
))
?>

<?php include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/_DashboardNavigation.tpl'; ?>
<div class="siteevent_dashboard_content">

        <?php echo $this->partial('application/modules/Siteevent/views/scripts/dashboard/header.tpl', array('siteevent' => $this->siteevent)); ?>
    <div class="siteevent_event_form">
        <?php
        if (!$this->editFullEventDate && $this->form->starttime) {
            $this->form->removeElement('starttime');
        }
        echo $this->form->render();
        ?>
    </div>	
</div>
</div>
<?php
if (!$this->editFullEventDate):

    $startDateTimeInfo = explode(" ", $this->startdate);
    $startdate = $startDateTimeInfo[0];
    $startTimeInfo = explode(":", $startDateTimeInfo[1]);
    $startHours = $startTimeInfo[0];
    $startMinutes = $startTimeInfo[1];
    if (isset($startTimeInfo[2]))
        $startAMPM = $startTimeInfo[2];
    ?>
    <div style="display:none;" id="siteevent_editstarttime">
        <div class="form-wrapper" id="starttime-wrapper" title="<?php echo $this->translate("Sorry, you cannot edit the event start time as, either some of the site members has joined your event or some tickets has been purchased by your event guests."); ?>">
          <div class="form-label" id="starttime-label"><label class="optional" for="starttime"><?php echo $this->translate('Start Time'); ?></label></div>
            <div class="form-element" id="starttime-element">
                <div style="display:inline" class="event_calendar_container"><button type="button" class="event_calendar disabled"></button><input type="hidden" id="starttime" class="" value="<?php echo $this->startdate_hidden; ?>" name="starttime" readonly="">
                    <input type="hidden" id="starttime-date" class="" value="<?php echo $startdate; ?>" name="starttime-date" readonly="">
                    <span id="calendar_output_span_starttime-date" class="calendar_output_span"><?php echo $startdate; ?></span></div>

                <select disabled="disabled" id="starttime-hour">
                    <option label="" value="<?php echo $startHours; ?>"><?php echo $startHours; ?></option>

                </select><select disabled="disabled" id="starttime-minute">

                    <option label="00" value="<?php echo $startMinutes; ?>"><?php echo $startMinutes; ?></option>

                </select>
                <?php if (!$this->locale()->useMilitaryTime()): ?>
                    <select disabled="disabled" id="starttime-ampm">  

                        <option label="PM" value="<?php echo $startAMPM; ?>"><?php echo $startAMPM; ?></option>
                    </select>
                <?php endif; ?>
            </div>   
        </div>
    </div>
<?php endif; ?>
<?php $coreSettings = Engine_Api::_()->getApi('settings', 'core');?>
<script type="text/javascript">
    
    en4.core.runonce.add(function()
    {

        if(document.getElementById('tags')) {
          var contentAutocomplete = scriptJquery('#tags').selectize({
            valueField: 'label',
            labelField: 'label',
            searchField: 'label',
            create: true,
            render: {
              option: function(item, escape) {
                if (typeof item.label != 'undefined') {
                  let content = `<div class="autocompleter-choices1">`;
                  content += `<span class="autocompleter-choice1">${item.label}</span></div>`;
                  return content;
                }
              }
            },
            load: function(query, callback) {
              if (!query.length) return callback();
              scriptJquery.ajax({
                // url: '<?php echo $this->url(array('module' => 'seaocore', 'controller' => 'index', 'action' => 'tag-suggest', 'resourceType' => 'siteevent_event'), 'default', true) ?>',
                url: '<?php echo $this->url(array('controller' => 'tag', 'action' => 'suggest'), 'default', true) ?>',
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

    });
    
//    var eventRepeat = '<?php //echo (bool) Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.repeat', 1); ?>';
//    var eventRepeatParams = '<?php echo $this->siteevent->repeat_params; ?>';
//    if (eventRepeat == 0 && eventRepeatParams == '' && scriptJquery('#eventrepeat_id-wrapper').length) {
//        scriptJquery('#eventrepeat_id-wrapper').attr('style','display:none');
//    }

    <?php if (!$this->editFullEventDate): ?>

            scriptJquery(scriptJquery('#siteevent_editstarttime').html()).reverse().appendTo(scriptJquery('#endtime-wrapper'), 'before');
    <?php endif; ?>

    var prefieldForm = function() {
        <?php
        $defaultProfileId = "0_0_" . $this->defaultProfileId;
        foreach ($this->form->getSubForms() as $subForm) {
            foreach ($subForm->getElements() as $element) {

                $elementGetName = $element->getName();
                $elementGetValue = $element->getValue();
                $elementGetType = $element->getType();

                if ($elementGetName != $defaultProfileId && $elementGetName != '' && $elementGetName != null && $elementGetValue != '' && $elementGetValue != null) {

                    if (!is_array($elementGetValue) && $elementGetType == 'Engine_Form_Element_Radio') {
                        ?>
                                scriptJquery('#<?php echo $elementGetName . "-" . $elementGetValue ?>').checked = 1;
                    <?php } elseif (!is_array($elementGetValue) && $elementGetType == 'Engine_Form_Element_Checkbox') { ?>
                                scriptJquery('#<?php echo $elementGetName ?>').checked = <?php echo $elementGetValue ?>;
                        <?php
                    } elseif (is_array($elementGetValue) && ($elementGetType == 'Engine_Form_Element_MultiCheckbox' || $elementGetType == 'Fields_Form_Element_Ethnicity' || $elementGetType == 'Fields_Form_Element_LookingFor' || $elementGetType == Fields_Form_Element_PartnerGender)) {
                        foreach ($elementGetValue as $key => $value) {
                            ?>
                                    scriptJquery('#<?php echo $elementGetName . "-" . $value ?>').checked = 1;
                            <?php
                        }
                    } elseif (is_array($elementGetValue) && $elementGetType == 'Engine_Form_Element_Multiselect') {
                        foreach ($elementGetValue as $key => $value) {
                            $key_temp = array_search($value, array_keys($element->options));
                            if ($key !== FALSE) {
                                ?>
                                        scriptJquery('#<?php echo $elementGetName ?>').options['<?php echo $key_temp ?>'].selected = 1;
                                <?php
                            }
                        }
                    } elseif (!is_array($elementGetValue) && ($elementGetType == 'Engine_Form_Element_Text' || $elementGetType == 'Engine_Form_Element_Textarea' || $elementGetType == 'Fields_Form_Element_AboutMe' || $elementGetType == 'Fields_Form_Element_Aim' || $elementGetType == 'Fields_Form_Element_City' || $elementGetType == 'Fields_Form_Element_Facebook' || $elementGetType == 'Fields_Form_Element_FirstName' || $elementGetType == 'Fields_Form_Element_Interests' || $elementGetType == 'Fields_Form_Element_LastName' || $elementGetType == 'Fields_Form_Element_Location' || $elementGetType == 'Fields_Form_Element_Twitter' || $elementGetType == 'Fields_Form_Element_Website' || $elementGetType == 'Fields_Form_Element_ZipCode')) {
                        ?>
                                scriptJquery('#<?php echo $elementGetName ?>').val("<?php echo $this->string()->escapeJavascript($elementGetValue, false) ?>");
                    <?php } elseif (!is_array($elementGetValue) && $elementGetType != 'Engine_Form_Element_Date' && $elementGetType != 'Fields_Form_Element_Birthdate' && $elementGetType != 'Engine_Form_Element_Heading') { ?>
                                scriptJquery('#<?php echo $elementGetName ?>').val("<?php echo $this->string()->escapeJavascript($elementGetValue, false) ?>");
                        <?php
                    }
                }
            }
        }
        ?>
    }
    var subcatid = '<?php echo $this->subcategory_id; ?>';

    var cateDependencyArray = '<?php echo json_encode($cateDependencyArray); ?>';

    var submitformajax = 0;
    var show_subcat = 1;
    var cateDependencyArray = new Array();
    var subCateDependencyArray = new Array();
    <?php foreach ($cateDependencyArray as $cat) : ?>
        cateDependencyArray.push(<?php echo $cat ?>);
    <?php endforeach; ?>
    <?php foreach ($subCateDependencyArray as $cat) : ?>
        subCateDependencyArray.push(<?php echo $cat ?>);
    <?php endforeach; ?>

    <?php if (!Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.categoryedit', 1) && !empty($this->siteevent->category_id)) : ?>
        show_subcat = 0;
    <?php endif; ?>

    window.addEventListener('DOMContentLoaded', function() {
        <?php if ($this->profileType): ?>
            scriptJquery('#<?php echo '0_0_' . $this->defaultProfileId ?>').val(<?php echo $this->profileType ?>);
            changeFields(scriptJquery('#<?php echo '0_0_' . $this->defaultProfileId ?>'));
        <?php endif; ?>

        var eventCreate = en4.siteevent.create;
        <?php if($coreSettings->getSetting('siteevent.onlineevent.allow', 1) == 1 || $this->siteevent->is_online == 1) : ?>
        //ADD A LINK WITH VENUE NAME FIELD:
        var newdiv = document.createElement('div');
        var language = '<?php echo $this->string()->escapeJavascript($this->translate('online event')) ?>';
        newdiv.id = 'online_event';
        newdiv.innerHTML = ('<?php echo $this->string()->escapeJavascript($this->translate('Running an ')) ?>' + "<a href='javascript:void(0);' name='online_event' onclick='en4.siteevent.create.is_online(true);return false;' >" + language + "</a>?<br />");

        if (scriptJquery('#venue_name-element').length) {
            scriptJquery(newdiv).appendTo(scriptJquery('#venue_name-element'), 'bottom');
            if (scriptJquery('#online_events-wrapper').length)
                scriptJquery('#online_events-wrapper').css('display', 'none');
        }
        <?php endif;?>
//    if(document.getElementById('location'))
//    var autocomplete = new google.maps.places.Autocomplete(document.getElementById('location'));

        //IF EVENT IS ONLINE THEN HIDE THE LOCATION
        <?php if ($this->siteevent->is_online == 1): ?>
            if (scriptJquery('#venue_name-wrapper').length)
                scriptJquery('#venue_name-wrapper').css('display', 'none');
            if (scriptJquery('#location-wrapper').length)
                scriptJquery('#location-wrapper').css('display', 'none');
            //scriptJquery('#location_map-wrapper').css('display', 'none');
            if (scriptJquery('#online_events-wrapper').length)
                scriptJquery('#online_events-wrapper').css('display', 'block');
        <?php endif; ?>

        initializeCalendarOnEdit();
    });

    var getProfileType = function(category_id) {

        var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'siteevent')->getMapping('profile_type')); ?>;
        for (i = 0; i < mapping.length; i++) {
            if (mapping[i].category_id == category_id)
                return mapping[i].profile_type;
        }
        return 0;
    }

    var defaultProfileId = '<?php echo '0_0_' . $this->defaultProfileId ?>' + '-wrapper';
    if ($type(scriptJquery('#'+defaultProfileId)) && typeof scriptJquery('#'+defaultProfileId) != 'undefined') {
        scriptJquery('#'+defaultProfileId).css('display', 'none');
    }

    var subcategories = function(category_id, subcatid, subcatname, subsubcatid)
    {
        if (subcatid > 0) {
            changesubcategory(subcatid, subsubcatid);
        }
        if (!engine_in_array(cateDependencyArray, category_id)) {
            if (scriptJquery('#subcategory_id-wrapper').length)
                scriptJquery('#subcategory_id-wrapper').attr('style','display:none');
            if (scriptJquery('#subcategory_id-label').length)
                scriptJquery('#subcategory_id-label').attr('style','display:none');
            if (scriptJquery('#buttons-wrapper').length) {
                scriptJquery('#buttons-wrapper').attr('style','display:block');
            }
            return;
        }
        if (scriptJquery('#subsubcategory_backgroundimage').length)
            scriptJquery('#subcategory_backgroundimage').attr('style','display:block');
        if (scriptJquery('#subcategory_id').length)
            scriptJquery('#subcategory_id').attr('style','display:none');
        if (scriptJquery('#subsubcategory_id').length)
            scriptJquery('#subsubcategory_id').attr('style','display:none');
        if (scriptJquery('#subcategory_id-label').length)
            scriptJquery('#subcategory_id-label').attr('style','display:none');
        if (scriptJquery('#subcategory_backgroundimage').length)
            scriptJquery('#subcategory_backgroundimage').html('<div class="form-label"></div><div  class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Siteevent/externals/images/loading.gif" /></center></div>');


        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper').attr('style','display:none');
        }
        if (scriptJquery('#subsubcategory_id-wrapper').length)
            scriptJquery('#subsubcategory_id-wrapper').attr('style','display:none');
        if (scriptJquery('#subsubcategory_id-label').length)
            scriptJquery('#subsubcategory_id-label').attr('style','display:none');
        var url = '<?php echo $this->url(array('action' => 'sub-category'), 'siteevent_general', true); ?>';
        en4.core.request.send(scriptJquery.ajax({
            url: url,
            dataType:'json',
            data: {
                format: 'json',
                category_id_temp: category_id
            },
            success: function(responseJSON) {
                if (scriptJquery('#buttons-wrapper').length) {
                    scriptJquery('#buttons-wrapper').attr('style','display:block');
                }
                if (scriptJquery('#subcategory_backgroundimage').length)
                    scriptJquery('#subcategory_backgroundimage').attr('style','display:none');

                clear('subcategory_id');
                var subcatss = responseJSON.subcats;
                addOption(scriptJquery('#subcategory_id')[0], " ", '0');
                for (i = 0; i < subcatss.length; i++) {
                    addOption(scriptJquery('#subcategory_id')[0], subcatss[i]['category_name'], subcatss[i]['category_id']);
                    if (show_subcat == 0) {
                        if (scriptJquery('#subcategory_id').length)
                            scriptJquery('#subcategory_id').prop('disabled',true);
                        if (scriptJquery('#subsubcategory_id').length)
                            scriptJquery('#subsubcategory_id').prop('disabled',true);
                    }
                    if (scriptJquery('#subcategory_id').length) {
                        scriptJquery('#subcategory_id').val('<?php echo $this->siteevent->subcategory_id; ?>');
                    }
                }

                if (category_id == 0) {
                    clear('subcategory_id');
                    if (scriptJquery('#subcategory_id').length)
                        scriptJquery('#subcategory_id').attr('style','display:none');
                    if (scriptJquery('#subcategory_id-label').length)
                        scriptJquery('#subcategory_id-label').attr('style','display:none');
                }
            }
        }), {
            "force": true
        });
    };
    function engine_in_array(ArrayofCategories, value) {
        for (var i = 0; i < ArrayofCategories.length; i++) {
            if (ArrayofCategories[i] == value) {
                return true;
            }
        }
        return false;
    }
    
    var changesubcategory = function(subcatid, subsubcatid)
    {
        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper').attr('style','display:none');
        }

        if (!engine_in_array(subCateDependencyArray, subcatid)) {
            if (scriptJquery('#subsubcategory_id-wrapper').length)
                scriptJquery('#subsubcategory_id-wrapper').attr('style','display:none');
            if (scriptJquery('#subsubcategory_id-label').length)
                scriptJquery('#subsubcategory_id-label').attr('style','display:none');
            if (scriptJquery('#buttons-wrapper').length) {
                scriptJquery('#buttons-wrapper').attr('style','display:block');
            }
            return;
        }
        if (scriptJquery('#subsubcategory_backgroundimage').length)
            scriptJquery('#subsubcategory_backgroundimage').attr('style','display:block');
        if (scriptJquery('#subsubcategory_id').length)
            scriptJquery('#subsubcategory_id').attr('style','display:none');
        if (scriptJquery('#subsubcategory_id-label').length)
            scriptJquery('#subsubcategory_id-label').attr('style','display:none');
        if (scriptJquery('#subsubcategory_backgroundimage').length)
            scriptJquery('#subsubcategory_backgroundimage').html('<div class="form-label"></div><div  class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Siteevent/externals/images/loading.gif" /></center></div>');


        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper').attr('style','display:none');
        }
        var url = '<?php echo $this->url(array('action' => 'subsub-category'), 'siteevent_general', true); ?>';
        var request = en4.core.request.send(scriptJquery.ajax({
            url: url,
            dataType:'json',
            data: {
                format: 'json',
                subcategory_id_temp: subcatid
            },
            success: function(responseJSON) {
                if (scriptJquery('#buttons-wrapper').length) {
                    scriptJquery('#buttons-wrapper').attr('style','display:block');
                }
                if (scriptJquery('#subsubcategory_backgroundimage').length)
                    scriptJquery('#subsubcategory_backgroundimage').attr('style','display:none');

                clear('subsubcategory_id');
                var subsubcatss = responseJSON.subsubcats;
                if (scriptJquery('#subsubcategory_id').length) {
                    addSubOption(scriptJquery('#subsubcategory_id')[0], " ", '0');
                    for (i = 0; i < subsubcatss.length; i++) {
                        addSubOption(scriptJquery('#subsubcategory_id')[0], subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
                        if (scriptJquery('#subsubcategory_id').length) {
                            scriptJquery('#subsubcategory_id').val('<?php echo $this->siteevent->subsubcategory_id; ?>');
                        }
                    }
                }
            }
        }));
    };

    function clear(ddName)
    {
        if (document.getElementById(ddName)) {
            for (var i = (document.getElementById(ddName).options.length - 1); i >= 0; i--)
            {
                document.getElementById(ddName).options[ i ] = null;
            }
        }
    }
    function addOption(selectbox, text, value)
    {
        if (scriptJquery('#subcategory_id').length) {
            var optn = document.createElement("OPTION");
            optn.text = text;
            optn.value = value;

            if (optn.text != '' && optn.value != '') {
                if (scriptJquery('#subcategory_id').length)
                    scriptJquery('#subcategory_id').attr('style','display:block');
                if (scriptJquery('#subcategory_id-wrapper').length)
                    scriptJquery('#subcategory_id-wrapper').attr('style','display:block');
                if (scriptJquery('#subcategory_id-label').length)
                    scriptJquery('#subcategory_id-label').attr('style','display:block');
                selectbox.options.add(optn);
            } else {
                if (scriptJquery('#subcategory_id').length)
                    scriptJquery('#subcategory_id').attr('style','display:none');
                if (scriptJquery('#subcategory_id-wrapper').length)
                    scriptJquery('#subcategory_id-wrapper').attr('style','display:none');
                if (scriptJquery('#subcategory_id-label').length)
                    scriptJquery('#subcategory_id-label').attr('style','display:none');
                selectbox.options.add(optn);
            }
        }
    }

    var cat = '<?php echo $this->category_id ?>';
    if (cat != '') {
        subcatid = '<?php echo $this->subcategory_id; ?>';
        subsubcatid = '<?php echo $this->subsubcategory_id; ?>';
        var subcatname = '<?php echo $this->subcategory_name; ?>';
        subcategories(cat, subcatid, subcatname, subsubcatid);
    }
    function addSubOption(selectbox, text, value)
    {
        if (scriptJquery('#subsubcategory_id').length) {
            var optn = document.createElement("OPTION");
            optn.text = text;
            optn.value = value;
            if (optn.text != '' && optn.value != '') {
                if (scriptJquery('#subsubcategory_id').length)
                    scriptJquery('#subsubcategory_id').attr('style','display:block');
                if (scriptJquery('#subsubcategory_id-wrapper').length)
                    scriptJquery('#subsubcategory_id-wrapper').attr('style','display:block');
                if (scriptJquery('#subsubcategory_id-label').length)
                    scriptJquery('#subsubcategory_id-label').attr('style','display:block');
                selectbox.options.add(optn);
            } else {
                if (scriptJquery('#subsubcategory_id').length)
                    scriptJquery('#subsubcategory_id').attr('style','display:none');
                if (scriptJquery('#subsubcategory_id-wrapper').length)
                    scriptJquery('#subsubcategory_id-wrapper').attr('style','display:none');
                if (scriptJquery('#subsubcategory_id-label').length)
                    scriptJquery('#subsubcategory_id-label').attr('style','display:none');
                selectbox.options.add(optn);
            }
        }
    }
</script>

<script type="text/javascript">
    seao_dateFormat = '<?php echo $this->locale()->useDateLocaleFormat(); ?>';
    <?php if (!$this->editFullEventDate): ?>
        if (scriptJquery('#eventrepeat_id-wrapper').length)
            scriptJquery('#eventrepeat_id-wrapper').attr('style','display:none');
    <?php endif; ?>    

    var initializeCalendarOnEdit = function() {
        const CALENDER_DATE_FORMAT = "dd/mm/yy";
        const startDateEl = scriptJquery('#startdate-date');
        const endDateEl = scriptJquery('#endtime-date');

        startDateEl.attr('type', 'text').datepicker({
          dateFormat: CALENDER_DATE_FORMAT,
          minDate: startDateEl.val()
        }).on('change', function(ev) {
          endDateEl.datepicker('option', 'minDate', startDateEl.val());
        });
    }
   
   window.addEventListener('DOMContentLoaded', function() {
   showGuestLists('<?php echo $this->guest_lists;?>');
   });
    
        function showGuestLists(option) {
      
      if(scriptJquery('#guest_lists-wrapper').length) {
        if(option == 0) {
           scriptJquery('#guest_lists-wrapper').attr('style','display:block');
        }
        else {
          scriptJquery('#guest_lists-wrapper').attr('style','display:none');
        }
      }
    }
</script>
<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function() {

      const CALENDER_DATE_FORMAT = "dd/mm/yy";
      const startDateEl = scriptJquery('#starttime-date');
      const endDateEl = scriptJquery('#endtime-date');
      var seaoDate = '<?php echo $this->startdate;  ?>';
      let objectDate = new Date();
      let day = objectDate.getDate();
      let month = objectDate.getMonth()+1;
      let year = objectDate.getFullYear();
      let format = month + "/" + day + "/" + year;
      startDateEl.datepicker('option', 'minDate', format);
      endDateEl.datepicker('option', 'minDate', format);
      startDateEl.attr('type', 'text').datepicker({
        dateFormat: CALENDER_DATE_FORMAT,
        minDate: '<?php echo $this->start_date;  ?>',
      }).on('change', function(ev) {
        endDateEl.datepicker('option', 'minDate', startDateEl.val());
      });

      endDateEl.attr('type', 'text').datepicker({
        dateFormat: CALENDER_DATE_FORMAT,
        minDate: seaoDate
      }).on('change', function(ev) {
        startDateEl.datepicker('option', 'maxDate', endDateEl.val());
      });

      
    });
</script>