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
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/scripts/core.js');
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/core.js');
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()
        ->prependStylesheet($baseUrl . 'application/modules/Seaocore/externals/styles/styles.css');
?>
<?php
$dateFormat = $this->locale()->useDateLocaleFormat();
$calendarFormatString = trim(preg_replace('/\w/', '$0/', $dateFormat), '/');
$calendarFormatString = str_replace('y', 'Y', $calendarFormatString);
?>

<script type="text/javascript">
    seao_dateFormat = '<?php echo $this->locale()->useDateLocaleFormat(); ?>';
    var showMarkerInDate = "<?php echo $this->showMarkerInDate ?>";
    en4.core.runonce.add(function()
    {
        en4.core.runonce.add(function init()
        {
            monthList = [];
            myCal = new Calendar({'start_cal[date]': '<?php echo $calendarFormatString; ?>', 'end_cal[date]': '<?php echo $calendarFormatString; ?>'}, {
                classes: ['event_calendar'],
                pad: 0,
                direction: 0
            });
        });
    });


    en4.core.runonce.add(function() {
        if (scriptJquery('#starttimesearchsiteevent-minute').length && scriptJquery('#endtimesearchsiteevent-minute').length) {
            scriptJquery('#starttimesearchsiteevent-minute').remove();
            scriptJquery('#endtimesearchsiteevent-minute').remove();
        }
        if (scriptJquery('#starttimesearchsiteevent-ampm').length && scriptJquery('#endtimesearchsiteevent-ampm').length) {
            scriptJquery('#starttimesearchsiteevent-ampm').remove();
            scriptJquery('#endtimesearchsiteevent-ampm').remove();
        }
        if (scriptJquery('#starttimesearchsiteevent-hour').length && scriptJquery('#endtimesearchsiteevent-hour').length) {
            scriptJquery('#starttimesearchsiteevent-hour').remove();
            scriptJquery('#endtimesearchsiteevent-hour').remove();
        }

        if (scriptJquery('#calendar_output_span_starttimesearchsiteevent-date').length) {
            scriptJquery('#calendar_output_span_starttimesearchsiteevent-date').attr('style','display:none');
        }

        if (scriptJquery('#calendar_output_span_endtimesearchsiteevent-date').length) {
            scriptJquery('#calendar_output_span_endtimesearchsiteevent-date').attr('style','display:none');
        }

        if (scriptJquery('#starttimesearchsiteevent-date').length) {
            scriptJquery('#starttimesearchsiteevent-date').attr('type', 'text');
        }

        if (scriptJquery('#endtimesearchsiteevent-date').length) {
            scriptJquery('#endtimesearchsiteevent-date').attr('type', 'text');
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
        formElements.each(function(i,el) {
            var field_style = scriptJquery(el).css('display');
            if (field_style == 'none') {
                scriptJquery(el).remove();
            }
        });

        // if (Browser.Engine.trident) {
            // document.getElementById('filter_form').submit();
        // } else {
            scriptJquery('#filter_form').submit();
        // }
    }
    en4.core.runonce.add(function() {
        scriptJquery('#filter_form input[type=text]').each(function(f) {
            if (scriptJquery(f).val() == '' && scriptJquery(f).id.match(/\min$/)) {
                new OverText(f, {'textOverride': 'min', 'element': 'span'});
                //scriptJquery(f).set('class', 'integer_field_unselected');
            }
            if (scriptJquery(f).val() == '' && scriptJquery(f).id.match(/\max$/)) {
                new OverText(f, {'textOverride': 'max', 'element': 'span'});
                //f.set('class', 'integer_field_unselected');
            }
        });
    });
    window.addEventListener('onChangeFields', function() {
        var firstSep = scriptJquery('li.browse-separator-wrapper')[0];
        var lastSep;
        var nextEl = firstSep;
        var allHidden = true;
        do {
            nextEl = nextEl.getNext();
            if (nextEl.children('class') == 'browse-separator-wrapper') {
                lastSep = nextEl;
                nextEl = false;
            } else {
                allHidden = allHidden && (nextEl.getStyle('display') == 'none');
            }
        } while (nextEl);
        if (lastSep) {
            lastSep.css('display', (allHidden ? 'none' : ''));
        }
    });
</script>

<?php
//if(empty($this->siteevent_post)){return;}
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array(
        //'topLevelId' => (int) @$this->topLevelId,
        //'topLevelValue' => (int) @$this->topLevelValue
))
?>

<?php if ($this->viewType == 'horizontal'): ?>
    <div class="seaocore_searchform_criteria seaocore_searchform_criteria_horizontal <?php
    if ($this->whatWhereWithinmile) {
        echo "seaocore_searchform_criteria_advanced";
    }
    ?>">
             <?php
             if ($this->siteevent_post == 'enabled') {
                 echo $this->form->render($this);
             } else {
                 return;
             }
             ?>
    </div>
    <?php else: ?>
    <div class="seaocore_searchform_criteria">
        <?php
        if ($this->siteevent_post == 'enabled') {
            echo $this->form->render($this);
        } else {
            return;
        }
        ?>
    </div>
<?php endif; ?>

<script type="text/javascript">

    var viewType = '<?php echo $this->viewType; ?>';
    var whatWhereWithinmile = <?php echo $this->whatWhereWithinmile; ?>;

<?php if (isset($_GET['search']) || isset($_GET['location'])): ?>
        var advancedSearch = 1;
<?php else: ?>
        var advancedSearch = <?php echo $this->advancedSearch; ?>;
<?php endif; ?>

    if (viewType == 'horizontal' && whatWhereWithinmile == 1) {

        function advancedSearchLists(showFields, domeReady) {

            var fieldElements = new Array('siteevent_street', 'siteevent_city', 'siteevent_state', 'siteevent_country', 'orderby', 'show', 'showEventType', 'category_id', 'subcategory_id', 'subsubcategory_id', 'has_photo', 'has_review', 'starttimesearchsiteevent', 'endtimesearchsiteevent', 'minmax_slider', 'venue_name', 'event_time', 'has_free_price', 'eventType');

            var fieldsStatus = 'none';
            if (showFields == 1) {
                var fieldsStatus = 'block';
            }

            if (scriptJquery('#integer-wrapper').length) {
                if (domeReady == 1) {
                    scriptJquery('#integer-wrapper').css('display', fieldsStatus);
                }
                else {
                    scriptJquery('#integer-wrapper').toggle();
                }
            }

            for (i = 0; i < fieldElements.length; i++) {
                if (scriptJquery('#'+fieldElements[i] + '-label')) {
                    if (domeReady == 1) {
                        scriptJquery('#'+fieldElements[i] + '-label').parent().css('display', fieldsStatus);
                    }
                    else {                        
                        
                        scriptJquery('#'+fieldElements[i] + '-label').parent().toggle();
                        showFields = scriptJquery('#'+fieldElements[i] + '-label').parent().css('display') == 'block';
                    }
                }
                
                if((fieldElements[i] == 'subcategory_id') &&  (scriptJquery('#subcategory_id-wrapper')) && domeReady != 1 && scriptJquery('#category_id').val() != 0) {
                    scriptJquery('#'+fieldElements[i] + '-wrapper').toggle();
                }

                if((fieldElements[i] == 'subsubcategory_id') &&  (scriptJquery('#subsubcategory_id-wrapper')) && domeReady != 1 && scriptJquery('#subcategory_id').val() != 0) {
                    scriptJquery('#'+fieldElements[i] + '-wrapper').toggle();
                }
                
            }

            if (showFields == 1) {
                scriptJquery("#filter_form").find(".field_toggle").each(function(el){
                    if(scriptJquery(this).parent('li')) {
                         scriptJquery(this).parent('li').removeClass('dnone');
                    }
                 });
            }else{
                scriptJquery("#filter_form").find(".field_toggle").each(function(el){
                    if(scriptJquery(this).parent('li')) {
                        scriptJquery(this).parent('li').removeClass('dnone').addClass('dnone');
                    }
                 });
            } 
            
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

        advancedSearchLists(advancedSearch, 1);
    }
  
    var module = '<?php echo Zend_Controller_Front::getInstance()->getRequest()->getModuleName()?>';
  
    if (module != 'siteadvsearch') {
      var globalContentElement = en4.seaocore.getDomElements('content');
			scriptJquery('#'+globalContentElement).find('.browsesiteevents_criteria').on('keypress', function(e) {
					if (e.key != 'Enter')
							return;
					searchSiteevents();
			});	
    }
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
            changeFields(scriptJquery('#profile_type'));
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
                    scriptJquery('#subcategory_id' + '-wrapper').attr('style','display:none');
                    clear(scriptJquery('#subcategory_id'));
                    scriptJquery('#subcategory_id').val(0);
                    scriptJquery('#categoryname').val(siteevent_categories_slug[element_value]);

                case 'subcat_dependency':
                    scriptJquery('#subsubcategory_id' + '-wrapper').attr('style','display:none');
                    clear(scriptJquery('#subsubcategory_id'));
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

        var url = '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'review', 'action' => 'categories', 'showAllCategories' => $this->showAllCategories), "default", true); ?>';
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
        for (var i = (element[0].options.length - 1); i >= 0; i--) {
            element[0].options[ i ] = null;
        }
    }

<?php if (!empty($this->categoryInSearchForm) && !empty($this->categoryInSearchForm->display)): ?>
        var search_category_id, search_subcategory_id, search_subsubcategory_id;
       en4.core.runonce.add(function() {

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
<?php endif; ?>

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

    en4.core.runonce.add(function()
    {
    if(scriptJquery('#search').length) {
      var contentAutocomplete = scriptJquery('#search').selectize({
        maxItems: 1,
        valueField: 'id',
        labelField: 'label',
        searchField: 'label',
        render: {
          option: function(item, escape) {
            if (item.id == 'stopevent') {
              return `<div id=${item.id} class="autocompleter-choicess" siteevent_url=${item.siteevent_url} onclick="javascript:SeemoreSearch()">See More Results for ${item.label}</div>`;
            }
            if (typeof item.label != 'undefined') {
              let content = `<div id=${item.id} siteevent_url=${item.siteevent_url} onclick="javascript:getPageResults('${item.siteevent_url}')" class="autocompleter-choices">`;
              if (typeof item.photo != 'undefined') {
                content += `<span class="autocompleter-choice">${item.photo}</span>`;  
              }
              content += `<span class="autocompleter-choice">${item.label}</span></div>`;
              return content;
            }
          }
        },
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: '<?php echo $this->url(array('action' => 'get-search-events'), "siteevent_general", true) ?>',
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
  
    scriptJquery(contentAutocomplete).on('change', function(e) { 
      let selected_element = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue())[0];
      let title = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue()).text();
      scriptJquery('#search').val(title);
      if (selected_element) {
        let ele = document.getElementById(selected_element.getAttribute('data-value'));
        if(selected_element && ele) {
          var url = ele.getAttribute('siteevent_url');
          if (url == 'seeMoreLink') {
            SeemoreSearch();
          }
          else {
            window.location.href=url;
          }
        }
      }
    });
  
  });

    function SeemoreSearch() {
        scriptJquery('#stopevent').off('click');
        var url = '<?php echo $this->url(array('action' => 'index'), "siteevent_general", true); ?>';
        window.location.href = url + "?search=" + encodeURIComponent(scriptJquery('#search').val());
    }

    function getPageResultsSearch(url) {
        if (url != 'null') {
            if (url == 'seeMoreLink') {
                SeemoreSearch();
            }
            else {
                window.location.href = url;
            }
        }
    }

    en4.core.runonce.add(function() {
			if (scriptJquery('#location').length) {
//					var autocomplete = new google.maps.places.Autocomplete(document.getElementById('location'));
//					google.maps.event.addListener(autocomplete, 'place_changed', function() {
//							var place = autocomplete.getPlace();
//							if (!place.geometry) {
//									return;
//							}
//
//							var myLocationDetails = {'latitude': place.geometry.location.lat(), 'longitude': place.geometry.location.lng(), 'location': document.getElementById('location').value, 'locationmiles': document.getElementById('locationmiles').value};
//							if (document.getElementById('Latitude') && document.getElementById('Longitude')) {
//									document.getElementById('Latitude').value = place.geometry.location.lat();
//									document.getElementById('Longitude').value = place.geometry.location.lng()
//							}
//							
//							en4.seaocore.locationBased.setLocationCookies(myLocationDetails);
//
//					});

					var params = {
							'detactLocation': <?php echo $this->locationDetection; ?>,
							'fieldName': 'location',
							'noSendReq': 1,
							'locationmilesFieldName': 'locationmiles',
							'locationmiles': <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationdefaultmiles', 1000); ?>,
							'reloadPage': 1,
					};
					en4.seaocore.locationBased.startReq(params);
			}
			    locationAutoSuggest('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.countrycities'); ?>', 'location', 'siteevent_city');
    });
    
    function showRadiusTip() {
    
      var url = '<?php echo $this->url(array('action' => 'show-radius-tip'), "siteevent_general", true); ?>';
      Smoothbox.open(url);
    }
        

    
</script>