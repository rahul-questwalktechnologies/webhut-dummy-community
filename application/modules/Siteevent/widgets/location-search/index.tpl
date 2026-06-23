<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent.css');
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/scripts/core.js');
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/core.js');
?>
<?php
$dateFormat = $this->locale()->useDateLocaleFormat();
$calendarFormatString = trim(preg_replace('/\w/', '$0/', $dateFormat), '/');
$calendarFormatString = str_replace('y', 'Y', $calendarFormatString);
?>
<script type="text/javascript">
    var showMarkerInDate = "<?php echo $this->showMarkerInDate ?>";
    seao_dateFormat = '<?php echo $this->locale()->useDateLocaleFormat(); ?>';

    window.addEventListener('DOMContentLoaded', function() {
        if (scriptJquery('#starttime-minute').length && scriptJquery('#endtime-minute').length) {
            scriptJquery('#starttime-minute').remove();
            scriptJquery('#endtime-minute').remove();
        }
        if (scriptJquery('#starttime-ampm').length && scriptJquery('#endtime-ampm').length) {
            scriptJquery('#starttime-ampm').remove();
            scriptJquery('#endtime-ampm').remove();
        }
        if (scriptJquery('#starttime-hour').length && scriptJquery('#endtime-hour').length) {
            scriptJquery('#starttime-hour').remove();
            scriptJquery('#endtime-hour').remove();
        }

        if (scriptJquery('#calendar_output_span_starttime-date').length) {
            scriptJquery('#calendar_output_span_starttime-date').attr('style','display:none');
        }

        if (scriptJquery('#calendar_output_span_endtime-date').length) {
            scriptJquery('#calendar_output_span_endtime-date').attr('style','display:none');
        }

        if (scriptJquery('#starttime-date').length) {
            scriptJquery('#starttime-date').attr('type', 'text');
        }

        if (scriptJquery('#endtime-date').length) {
            scriptJquery('#endtime-date').attr('type', 'text');
        }

    });
</script>

<script type="text/javascript">

    var pageAction = function(page) {
        scriptJquery('#page').val(page);
        scriptJquery('#filter_form').submit();
    }

    var searchSiteevents = function() {
        var formElements = scriptJquery('#filter_form').find('li');
        formElements.each(function(i, el) {
            var field_style = scriptJquery(el).style.display;
            if (field_style == 'none') {
                scriptJquery(el).remove();
            }
        });

        if (en4.seaocore.browser.msieversion()) {
            scriptJquery('#filter_form').submit();
        } else {
            scriptJquery('#filter_form').submit();
        }
    }

    en4.core.runonce.add(function() {
        scriptJquery('#filter_form input[type=text]').each(function(i, f) {
            if (scriptJquery(f).val() == '' && scriptJquery(f).attr('id').match(/\min$/)) {
                new OverText(f, {'textOverride': 'min', 'element': 'span'});
            }
            if (scriptJquery(f).val() == '' && scriptJquery(f).attr('id').match(/\max$/)) {
                new OverText(f, {'textOverride': 'max', 'element': 'span'});
            }
        });
    });

    window.addEventListener('onChangeFields', function() {
        var firstSep = scriptJquery('li.browse-separator-wrapper');
        var lastSep;
        var nextEl = firstSep;
        var allHidden = true;
        do {
            nextEl = nextEl.getNext();
            if (nextEl.children('class') == 'browse-separator-wrapper') {
                lastSep = nextEl;
                nextEl = false;
            } else {
                allHidden = allHidden && (nextEl.css('display') == 'none');
            }
        } while (nextEl);
        if (lastSep) {
            lastSep.css('display', (allHidden ? 'none' : ''));
        }
    });
</script>
<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array());
?>

<?php if ($this->form): ?>
    <?php echo $this->form->setAttrib('class', 'global_form_box siteevent_advanced_search_form')->render($this) ?>
    <div class="" id="page_location_pops_loding_image" style="display: none;">
        <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' />
        <?php //echo $this->translate("Loading ...") ?>
    </div>
<?php endif ?>

<script type="text/javascript">
    var flag = '<?php echo $this->advanced_search; ?>';
    var mapGetDirection;
    var myLatlng;

    window.addEventListener('DOMContentLoaded', function() {
        if (scriptJquery('#location').val() == '') {
            submiForm();
        }

        if (scriptJquery('.browse-separator-wrapper').length) {
            scriptJquery('.browse-separator-wrapper').css("display", 'none');
        }

        scriptJquery('#page_location_pops_loding_image').insertAfter(scriptJquery('#done-element'));

//        var autocomplete = new google.maps.places.Autocomplete(document.getElementById('location'));
//        google.maps.event.addListener(autocomplete, 'place_changed', function() {
//            var place = autocomplete.getPlace();
//            if (!place.geometry) {
//                return;
//            }
//
//            var myLocationDetails = {'latitude': place.geometry.location.lat(), 'longitude': place.geometry.location.lng(), 'location': document.getElementById('location').value, 'locationmiles': document.getElementById('locationmiles').value};
//            if (document.getElementById('Latitude') && document.getElementById('Longitude')) {
//                document.getElementById('Latitude').value = place.geometry.location.lat();
//                document.getElementById('Longitude').value = place.geometry.location.lng()
//            }
//
//            en4.seaocore.locationBased.setLocationCookies(myLocationDetails);
//
//        });
        
        locationAutoSuggest('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.countrycities'); ?>', 'location', 'siteevent_city');

        var params = {
            'detactLocation': <?php echo $this->locationDetection; ?>,
            'fieldName': 'location',
            //'noSendReq':1,
            'locationmiles': <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationdefaultmiles', 1000); ?>,
        };
        params.callBack = function() {
            submiForm();
            advancedSearchLists(flag);
        };
        en4.seaocore.locationBased.startReq(params);
        //}
    });

    function submiForm() {

        if (scriptJquery('#category_id').length) {
            if (document.getElementById('category_id').options[document.getElementById('category_id').selectedIndex].value == 0) {
                scriptJquery('#category_id').val(0);
            }
        }

        var formElements = scriptJquery('#filter_form');
        //var url = en4.core.baseUrl + 'widget/index/mod/siteevent/name/browselocation-siteevent'; 
        var url = en4.core.baseUrl + 'widget/index/content_id/<?php echo sprintf('%d', $this->identity) ?>';
        var parms = formElements.serialize();

        var param = (parms ? parms + '&' : '') + 'is_ajax=1&format=html';
        scriptJquery('#page_location_pops_loding_image').css('display', '');
        en4.core.request.send(scriptJquery.ajax({
            method: 'post',
            dataType:'html',
            'url': url,
            'data': param,
            success: function(responseHTML) {
                scriptJquery('#page_location_pops_loding_image').css('display', 'none');;
                if(scriptJquery('#list_map_container_topbar').length)
                    scriptJquery('#list_map_container_topbar').attr('style','display:block');
                scriptJquery('#list_location_map_anchor').parent().html(responseHTML);
                setMarker();
                en4.core.runonce.trigger();
                if(scriptJquery('#list_map_container').length)
                scriptJquery('#list_map_container').attr('visibility', 'visible');
                if (scriptJquery('#seaocore_browse_list').length) {
                    var elementStartY = document.getElementById('listlocation_map').offsetLeft;
                    var offsetWidth = document.getElementById('list_map_container').offsetWidth;
                    var actualRightPostion = window.innerWidth - (elementStartY + offsetWidth);
                }
                if(scriptJquery('#list_location_map_anchor').length)
                    Smoothbox.bind(scriptJquery('#list_location_map_anchor').parent());
            }
        }), {
            "force": true
        });
    }

    function locationPage() {
        var list_location = scriptJquery('#location');

        if (scriptJquery('#Latitude').val()) {
            scriptJquery('#Latitude').val(0);
        }

        if (scriptJquery('#Longitude').val()) {
            scriptJquery('#Longitude').val(0);
        }
    }

    function locationSearch() {

        var formElements = scriptJquery('#filter_form');
        formElements.on('submit', function(event) {
            event.preventDefault();
            submiForm();
        });
    }

    function advancedSearchLists() {

        if (flag == 0) {
            if (scriptJquery('#fieldset-grp2').length)
                scriptJquery('#fieldset-grp2').attr('style','display:none');

            if (scriptJquery('#fieldset-grp1').length)
                scriptJquery('#fieldset-grp1').attr('style','display:none');

            flag = 1;
            scriptJquery('#advanced_search').val(0);
            if (scriptJquery('#siteevent_street').length)
                scriptJquery('#siteevent_street').val('');
            if (scriptJquery('#siteevent_country').length)
                scriptJquery('#siteevent_country').val('');
            if (scriptJquery('#siteevent_state').length)
                scriptJquery('#siteevent_state').val('');
            if (scriptJquery('#siteevent_city').length)
                scriptJquery('#siteevent_city').val('');
            if (scriptJquery('#profile_type').length)
                scriptJquery('#profile_type').val('');
            changeFields(document.getElementById('profile_type'));
            if (scriptJquery('#orderby').length)
                scriptJquery('#orderby').val('starttime');
            if (scriptJquery('#category_id').length)
                scriptJquery('#category_id').val(0)

        }
        else {
            if (scriptJquery('#fieldset-grp2').length)
                scriptJquery('#fieldset-grp2').attr('style','display:block');
            if (scriptJquery('#fieldset-grp1').length)
                scriptJquery('#fieldset-grp1').attr('style','display:block');
            flag = 0;
            scriptJquery('#advanced_search').val(1);

            var showSlider = '<?php echo $this->widgetSettings['priceFieldType']; ?>';
            var priceAllow = <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.price', 0); ?>;
            if (showSlider == 'slider' && priceAllow) {
                <?php
                $currency_symbol = Engine_Api::_()->siteevent()->getCurrencySymbol();
                $minPrice = ($this->widgetSettings['minPrice']) ? $this->widgetSettings['minPrice'] : 0;
                $maxPrice = ($this->widgetSettings['maxPrice']) ? $this->widgetSettings['maxPrice'] : 999;
                $searchMinPrice = Zend_Controller_Front::getInstance()->getRequest()->getParam('minPrice');
                $searchMaxPrice = Zend_Controller_Front::getInstance()->getRequest()->getParam('maxPrice');
                ?>
                var mySlideA = new Slider(scriptJquery('#slider_minmax_gutter_m'), scriptJquery('#slider_minmax_minKnobA'), scriptJquery('#slider_bkg_img'), {
                    start: <?php echo $minPrice ?>,
                    end: <?php echo $maxPrice ?>,
                    offset: 8,
                    snap: false,
                    onChange: function(pos) {
                        scriptJquery('#minPrice').val(pos.minpos);
                        scriptJquery('#maxPrice').val(pos.maxpos);
                        scriptJquery('#slider_minmax_min').html('<?php echo $currency_symbol; ?> ' + pos.minpos);
                        scriptJquery('#slider_minmax_max').html('<?php echo $currency_symbol; ?> ' + pos.maxpos);
                    }
                },
                scriptJquery('#slider_minmax_maxKnobA')).setMin(<?php echo ($searchMinPrice) ? $searchMinPrice : $minPrice ?>).setMax(<?php echo ($searchMaxPrice) ? $searchMaxPrice : $maxPrice ?>);
            }
        }
    }
</script>

<script type="text/javascript">

    var profile_type = 0;
    var previous_mapped_level = 0;
    var siteevent_categories_slug = <?php echo json_encode($this->categories_slug); ?>;
    function showFields(cat_value, cat_level) {

        if (cat_level == 1 || (previous_mapped_level >= cat_level && previous_mapped_level != 1) || (profile_type == null || profile_type == '' || profile_type == 0)) {
            profile_type = getProfileType(cat_value);
            if (profile_type == 0) {
                profile_type = '';
            } else {
                previous_mapped_level = cat_level;
            }
            scriptJquery('#profile_type').val(profile_type);
            changeFields(document.getElementById('profile_type'));
        }
    }

    var getProfileType = function(category_id) {
        var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'siteevent')->getMapping('profile_type')); ?>;
        for (i = 0; i < mapping.length; i++) {
            if (mapping[i].category_id == category_id)
                return mapping[i].profile_type;
        }
        return 0;
    }

    function addOptions(element_value, element_type, element_updated, domready) {

        var element = scriptJquery('#'+element_updated);
        if (domready == 0) {
            switch (element_type) {
                case 'cat_dependency':
                    scriptJquery('#subcategory_id' + '-wrapper').css('display', 'none');
                    clear(document.getElementById('subcategory_id'));
                    scriptJquery('#subcategory_id').val(0);
                    scriptJquery('#categoryname').val(siteevent_categories_slug[element_value]);

                case 'subcat_dependency':
                    scriptJquery('#subsubcategory_id' + '-wrapper').css('display', 'none');
                    clear(document.getElementById('subsubcategory_id'));
                    scriptJquery('#subsubcategory_id').val(0);
                    scriptJquery('#subsubcategoryname').val('');
                    if (element_type == 'subcat_dependency')
                        scriptJquery('#subcategoryname').val(siteevent_categories_slug[element_value]);
                    else
                        scriptJquery('#subcategoryname').val('');
            }
        }

        if (element_value <= 0)
            return;

        var url = '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'review', 'action' => 'categories'), "default", true); ?>';
        en4.core.request.send(scriptJquery.ajax({
            url: url,
            dataType:'json',
            data: {
                format: 'json',
                element_value: element_value,
                element_type: element_type
            },
            success: function(responseJSON) {
                var categories = responseJSON.categories;
                var option = document.createElement("OPTION");
                option.text = "";
                option.value = 0;
                element = element[0];
                element[0].options.add(option);
                for (i = 0; i < categories.length; i++) {
                    var option = document.createElement("OPTION");
                    option.text = categories[i]['category_name'];
                    option.value = categories[i]['category_id'];
                    element[0].options.add(option);
                    siteevent_categories_slug[categories[i]['category_id']] = categories[i]['category_slug'];
                }

                if (categories.length > 0)
                    scriptJquery('#'+element_updated + '-wrapper').attr('style','display:inline-block');
                else
                    scriptJquery('#'+element_updated + '-wrapper').attr('style','display:none');

                if (domready == 1) {
                    var value = 0;
                    if (element_updated == 'category_id') {
                        value = search_category_id;
                    } else if (element_updated == 'subcategory_id') {
                        value = search_subcategory_id;
                    } else {
                        value = search_subsubcategory_id;
                    }
                    scriptJquery('#'+element_updated).val(value);
                }
            }

        }), {'force': true});
    }

    function clear(element)
    {
        for (var i = (element.options.length - 1); i >= 0; i--) {
            element[0].options[ i ] = null;
        }
    }

    var search_category_id, search_subcategory_id, search_subsubcategory_id;
    window.addEventListener('DOMContentLoaded', function() {

        search_category_id = '<?php echo $this->category_id ?>';

        if (search_category_id != 0) {

            addOptions(search_category_id, 'cat_dependency', 'subcategory_id', 1);

            search_subcategory_id = '<?php echo $this->subcategory_id ?>';

            if (search_subcategory_id != 0) {
                search_subsubcategory_id = '<?php echo $this->subsubcategory_id ?>';
                addOptions(search_subcategory_id, 'subcat_dependency', 'subsubcategory_id', 1);
            }
        }
    });

    function show_subcat(cat_id)
    {
        if (scriptJquery('#subcat_' + cat_id).length) {
            if (scriptJquery('#subcat_' + cat_id).css('display') == 'block') {
                scriptJquery('#subcat_' + cat_id).css('display', 'none');
                scriptJquery('#img_' + cat_id).attr('src', '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Siteevent/externals/images/bullet-right.png');
            }
            else if (scriptJquery('#subcat_' + cat_id).css('display') == '') {
                scriptJquery('#subcat_' + cat_id).css('display', 'none');
                scriptJquery('#img_' + cat_id).attr('src', '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Siteevent/externals/images/bullet-right.png');
            }
            else {
                scriptJquery('#subcat_' + cat_id).css('display', 'block');
                scriptJquery('#img_' + cat_id).attr('src', '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Siteevent/externals/images/bullet-bottom.png');
            }
        }
    }
</script>
<div id="siteevent_location_map_none" style="display: none;"></div>