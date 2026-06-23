<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/core.js');
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<?php $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/styles.css'); ?>
<script type="text/javascript">
    var pageAction = function (page) {
        scriptJquery('#page').val(page);
        scriptJquery('#filter_form').submit();
    };
<?php if (!empty($this->categoryInSearchForm) && !empty($this->categoryInSearchForm->display)): ?>
        var search_category_id, search_subcategory_id, search_subsubcategory_id;
        en4.core.runonce.add(function () {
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
        if (document.getElementById('subcat_' + cat_id)) {
            if (document.getElementById('subcat_' + cat_id).style.display == 'block') {
                document.getElementById('subcat_' + cat_id).style.display = 'none';
                document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitevideo/externals/images/bullet-right.png';
            }
            else if (document.getElementById('subcat_' + cat_id).style.display == '') {
                document.getElementById('subcat_' + cat_id).style.display = 'none';
                document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitevideo/externals/images/bullet-right.png';
            }
            else {
                document.getElementById('subcat_' + cat_id).style.display = 'block';
                document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitevideo/externals/images/bullet-bottom.png';
            }
        }
    }

    var searchSitevideos = function () {

        var formElements = scriptJquery('#filter_form').find('li');
        formElements.each(function (i, el) {
            var field_style = el.style.display;
            if (field_style == 'none') {
                el.remove();
            }
        });

        if (en4.seaocore.browser.msieversion()) {
            document.getElementById('filter_form').submit();
        } else {
            scriptJquery('#filter_form').submit();
        }
    };

    en4.core.runonce.add(function () {
        scriptJquery('#filter_form input[type=text]').each(function (i, f) {
            if (f.value == '' && f.id.match(/\min$/)) {
                new OverText(f, {'textOverride': 'min', 'element': 'span'});
                //f.attr('class', 'integer_field_unselected');
            }
            if (f.value == '' && f.id.match(/\max$/)) {
                new OverText(f, {'textOverride': 'max', 'element': 'span'});
                //f.attr('class', 'integer_field_unselected');
            }
        });
    });
     scriptJquery(window).on('onChangeFields', function () {
        var firstSep = scriptJquery('li.browse-separator-wrapper')[0];
        firstSep = scriptJquery(firstSep)
        var lastSep;
        var nextEl = firstSep;
        var allHidden = true;
        do {
            if (!nextEl)
                return false;
            nextEl = nextEl.next();
            if (nextEl.attr('class') == 'browse-separator-wrapper') {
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
echo $this->partial('_jsSwitch.tpl', 'seaocore', array());
?>
<?php if ($this->viewType == 'horizontal'): ?>
    <div class="seaocore_searchform_criteria <?php
    if ($this->whatWhereWithinmile): echo "seaocore_searchform_criteria_advanced";
    endif;
    if ($this->viewType == 'horizontal'): echo " seaocore_search_horizontal";
    endif;
    ?>">
             <?php echo $this->form->render($this); ?>
    </div>
<?php else: ?>
    <div class="seaocore_searchform_criteria">
        <?php echo $this->form->render($this); ?>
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

            var fieldElements = new Array('video_street', 'video_city', 'video_state', 'video_country', 'orderby', 'category_id', 'view_view');
            var fieldsStatus = 'none';

            if (showFields == 1) {
                var fieldsStatus = 'block';
            }

            for (i = 0; i < fieldElements.length; i++) {
                if (document.getElementById(fieldElements[i] + '-label')) {
                    if (domeReady == 1) {
                        document.getElementById(fieldElements[i] + '-label').parentNode.style.display = fieldsStatus;
                    }
                    else {
                        scriptJquery('#'+fieldElements[i] + '-label').parent().toggle();
                    }
                }

                if ((fieldElements[i] == 'subcategory_id') && (scriptJquery('#subcategory_id-wrapper').length) && domeReady != 1 && scriptJquery('#category_id').val() != 0) {
                    scriptJquery('#'+fieldElements[i] + '-wrapper').toggle();
                }

                if ((fieldElements[i] == 'subsubcategory_id') && (scriptJquery('#subsubcategory_id-wrapper').length) && domeReady != 1 && scriptJquery('#subcategory_id').val() != 0) {
                    scriptJquery('#'+fieldElements[i] + '-wrapper').toggle();
                }

            }
        }

        if (showFields == 1) {
            scriptJquery("#filter_form").find(".field_toggle").each(function (i, el) {
                el = scriptJquery(el);
                if (el.parents('li')) {
                    el.parents('li').removeClass('dnone');
                }
            });
        } else {
            scriptJquery("#filter_form").find(".field_toggle").each(function (i, el) {
                el = scriptJquery(el);
                if (el.parents('li')) {
                    el.parents('li').removeClass('dnone').addClass('dnone');
                }
            });
        }

        advancedSearchLists(advancedSearch, 1);
    }

    var module = '<?php echo Zend_Controller_Front::getInstance()->getRequest()->getModuleName() ?>';
    if (module != 'siteadvsearch') {
        var globalContentElement = en4.seaocore.getDomElements('content');
        scriptJquery('#'+globalContentElement).find('.browsesitevideos_criteria').on('keypress', function (e) {
            if (e.key != 'Enter')
                return;
            searchSitevideos();
        });
    }

    en4.core.runonce.add(function()
    {
        if(document.getElementById('search')) {
            var contentAutocomplete = scriptJquery('#search').selectize({
                maxItems: 1,
                valueField: 'id',
                labelField: 'label',
                searchField: 'label',
                render: {
                  option: function(item, escape) {
                    if (item.id == 'stopevent') {
                      return `<div id=${item.id} class="autocompleter-choicess" sitevideo_url=${item.sitevideo_url} onclick="javascript:Seemore(${item.label})">See More Results for ${item.label}</div>`;
                    }
                    if (typeof item.label != undefined) {
                      return `<div id=${item.id} sitevideo_url=${item.sitevideo_url} onclick="javascript:getPageResults('${item.sitevideo_url}')" class="autocompleter-choices1">
                        <span class="autocompleter-choice1">${item.label}</span>
                      </div>`;
                    }
                  }
                },
                load: function(query, callback) {
                  if (!query.length) return callback();
                  scriptJquery.ajax({
                    url: '<?php echo $this->url(array('action' => 'get-search-videos'), "sitevideo_video_general", true) ?>',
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

            scriptJquery(contentAutocomplete).on('change', function(e) { 
                let selected_element = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue())[0];
                let title = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue()).text();
                document.getElementById('search').value = title;
                if (selected_element) {
                    let ele = document.getElementById(selected_element.getAttribute('data-value'));
                    if(selected_element && ele) {
                        var url = ele.getAttribute('sitevideo_url');
                        if (url == 'seeMoreLink') {
                            Seemore(title);
                        }
                        else {
                            window.location.href=url;
                        }
                    }
                }
            });
        }

    });

    function Seemore() {
        scriptJquery('#stopevent').off('click');
        var url = '<?php echo $this->url(array('action' => 'browse'), "sitevideo_video_general", true); ?>';
        window.location.href = url + "?search=" + encodeURIComponent(scriptJquery('#search').val());
    }

    function getPageResults(url) {
        if (url != 'null') {
            if (url == 'seeMoreLink') {
                Seemore();
            }
            else {
                window.location.href = url;
            }
        }
    }

    en4.core.runonce.add(function () {
        if (scriptJquery('#location').length) {
            var params = {
                'detactLocation': <?php echo $this->locationDetection; ?>,
                'fieldName': 'location',
                'noSendReq': 1,
                'locationmilesFieldName': 'locationmiles',
                'locationmiles': <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationdefaultmiles', 1000); ?>,
                'reloadPage': 1
            };
            en4.seaocore.locationBased.startReq(params);
        }

        locationAutoSuggest('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.countrycities'); ?>', 'location', 'video_city');
    });

    var profile_type = 0;
    var previous_mapped_level = 0;
    var sitevideo_categories_slug = <?php echo json_encode($this->categories_slug); ?>;

    function showCustomFields(cat_value, cat_level) {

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

    var getProfileType = function (category_id) {
        var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbtable('videoCategories', 'sitevideo')->getMapping(array('category_id', 'profile_type'))); ?>;
        
        for (i = 0; i < mapping.length; i++) {
            if (mapping[i].category_id == category_id)
                return mapping[i].profile_type;
        }
        return 0;
    }

    function clear(element)
    {
        for (var i = (element.options.length - 1); i >= 0; i--) {
            element.options[ i ] = null;
        }
    }

    function addOptions(element_value, element_type, element_updated, domready) {

        var element = document.getElementById(element_updated);
        if (domready == 0) {
            switch (element_type) {
                case 'cat_dependency':
                    scriptJquery('#subcategory_id' + '-wrapper')[0].style.display = 'none';
                    clear(document.getElementById('subcategory_id'));
                    scriptJquery('#subcategory_id').val(0);
                    scriptJquery('#categoryname').val(sitevideo_categories_slug[element_value]);

                case 'subcat_dependency':
                    scriptJquery('#subsubcategory_id' + '-wrapper')[0].style.display = 'none';
                    clear(document.getElementById('subsubcategory_id'));
                    scriptJquery('#subsubcategory_id')[0].value = 0;
                    scriptJquery('#subsubcategoryname')[0].value = '';
                    if (element_type == 'subcat_dependency')
                        scriptJquery('#subcategoryname')[0].value = sitevideo_categories_slug[element_value];
                    else
                        scriptJquery('#subcategoryname')[0].value = '';
            }
        }

        if (element_value <= 0)
            return;

        var url = '<?php echo $this->url(array('module' => 'sitevideo', 'controller' => 'video', 'action' => 'get-video-categories', 'showAllCategories' => $this->showAllCategories), "default", true); ?>';
        en4.core.request.send(scriptJquery.ajax({
            url: url,
            data: {
                format: 'json',
                element_value: element_value,
                element_type: element_type
            },
            success: function (responseJSON) {
                var categories = responseJSON.categories;
                var option = document.createElement("OPTION");
                option.text = "";
                option.value = 0;
                element.options.add(option);
                for (i = 0; i < categories.length; i++) {
                    var option = document.createElement("OPTION");
                    option.text = categories[i]['category_name'];
                    option.value = categories[i]['category_id'];
                    element.options.add(option);
                    sitevideo_categories_slug[categories[i]['category_id']] = categories[i]['category_slug'];
                }

                if (categories.length > 0)
                    document.getElementById(element_updated + '-wrapper').style.display = 'inline-block';
                else
                    document.getElementById(element_updated + '-wrapper').style.display = 'none';

                if (domready == 1) {
                    var value = 0;
                    if (element_updated == 'category_id') {
                        value = search_category_id;
                    } else if (element_updated == 'subcategory_id') {
                        value = search_subcategory_id;
                    } else {
                        value = search_subsubcategory_id;
                    }
                    document.getElementById(element_updated).value = value;
                }
            }

        }), {'force': true});
    }
</script>