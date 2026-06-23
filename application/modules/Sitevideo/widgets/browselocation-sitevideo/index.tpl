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
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitevideo/externals/scripts/core.js'); ?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/favourite.js'); ?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/like.js'); ?>
<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()->appendStylesheet($baseUrl . 'application/modules/Seaocore/externals/styles/styles.css');
$this->headLink()->appendStylesheet($baseUrl . 'application/modules/Sitevideo/externals/styles/style_sitevideo.css');
?>
<?php if (!$this->is_ajax): ?>
    <script type="text/javascript">

        var pageAction = function (page) {
            scriptJquery('#page').val(page);
            paginatePageLocations(page);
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
        }

        en4.core.runonce.add(function () {
            scriptJquery('#filter_form input[type=text]').each(function (i, f) {
                if (f.value == '' && f.id.match(/\min$/)) {
                    new OverText(f, {'textOverride': 'min', 'element': 'span'});
                }
                if (f.value == '' && f.id.match(/\max$/)) {
                    new OverText(f, {'textOverride': 'max', 'element': 'span'});
                }
            });
        });

        window.addEventListener('onChangeFields', function () {
            var firstSep = scriptJquery('li.browse-separator-wrapper');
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
    <?php if ($this->form): ?>
        <?php echo $this->form->setAttrib('class', 'global_form_box sitevideo_advanced_search_form')->render($this) ?>
        <div class="" id="page_location_pops_loding_image" style="display: none;">
            <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' />
            <?php //echo $this->translate("Loading ...")  ?>
        </div>
    <?php endif ?>

    <script type="text/javascript">
        var flag = '<?php echo $this->advanced_search; ?>';
        var mapGetDirection;
        var myLatlng;

        window.addEventListener('DOMContentLoaded', function(){

            if (document.getElementById('location').value == '') {
                submiForm();
            }

            if (scriptJquery('.browse-separator-wrapper').length) {
                scriptJquery('.browse-separator-wrapper').css("display", 'none');
            }

            scriptJquery('#page_location_pops_loding_image').insertAfter(scriptJquery('#done-element'));

            locationAutoSuggest('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.countrycities'); ?>', 'location', 'video_city');

            var params = {
                'detactLocation': <?php echo $this->locationDetection; ?>,
                'fieldName': 'location',
                'locationmiles': <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationdefaultmiles', 1000); ?>,
            };
            params.callBack = function () {
                submiForm();
                advancedSearchLists(flag);
            };
            en4.seaocore.locationBased.startReq(params);
            //}
        });

        function submiForm() {

            if (scriptJquery('#category_id').length) {
                if ( scriptJquery('#category_id').val() == '0' ) {
                    scriptJquery('#category_id').val(0);
                }
            }

            var formElements = scriptJquery('#filter_form');
            var url = en4.core.baseUrl + 'widget/index/content_id/<?php echo sprintf('%d', $this->identity) ?>';
            var parms = formElements.serialize();

            var param = (parms ? parms + '&' : '') + 'is_ajax=1&format=html';
            document.getElementById('page_location_pops_loding_image').style.display = '';
            en4.core.request.send(scriptJquery.ajax({
                method: 'post',
                'url': url,
                'data': param,
                success: function (responseHTML) {
                    document.getElementById('page_location_pops_loding_image').style.display = 'none';
                    if (scriptJquery('#list_map_container_topbar').length)
                        scriptJquery('#list_map_container_topbar').css('display','block');
                    scriptJquery('#list_location_map_anchor').parent().html(responseHTML);
                    setMarker();
                    en4.core.runonce.trigger();
                    if (scriptJquery('#list_map_container').length)
                        scriptJquery('#list_map_container')[0].style.visibility = 'visible';
                    if (scriptJquery('#seaocore_browse_list').length) {
                        var elementStartY = document.getElementById('listlocation_map').offsetLeft;
                        var offsetWidth = document.getElementById('list_map_container').offsetWidth;
                        var actualRightPostion = window.innerWidth - (elementStartY + offsetWidth);
                    }
                    if (document.getElementById('list_location_map_anchor'))
                        Smoothbox.bind(scriptJquery('#list_location_map_anchor').parent()[0]);
                }
            }), {
                "force": true
            });
        }

        function locationPage() {
            var list_location = document.getElementById('location');

            if (document.getElementById('Latitude').value) {
                document.getElementById('Latitude').value = 0;
            }

            if (document.getElementById('Longitude').value) {
                document.getElementById('Longitude').value = 0;
            }
        }

        function locationSearch() {

            var formElements = scriptJquery('#filter_form');
            formElements.on('submit', function (event) {
                event.preventDefault();
                submiForm();
            });
        }

        function advancedSearchLists() {

            if (flag == 0) {
                if (scriptJquery('#fieldset-grp2').length)
                    scriptJquery('#fieldset-grp2').css('display','none');

                if (scriptJquery('#fieldset-grp1').length)
                    scriptJquery('#fieldset-grp1').css('display','none');

                flag = 1;
                scriptJquery('#advanced_search').val(0);
                if (scriptJquery('#video_street').length)
                    scriptJquery('#video_street').val('');
                if (scriptJquery('#video_country').length)
                    scriptJquery('#video_country').val('');
                if (scriptJquery('#video_state').length)
                    scriptJquery('#video_state').val('');
                if (scriptJquery('#video_city').length)
                    scriptJquery('#video_city').val('');
                if (scriptJquery('#profile_type').length)
                    scriptJquery('#profile_type').val('');
                changeFields(document.getElementById('profile_type'));
                if (scriptJquery('#orderby').length)
                    scriptJquery('#orderby').val('starttime');
                if (scriptJquery('#category_id').length)
                    scriptJquery('#category_id').val(0);

            }
            else {
                if (scriptJquery('#fieldset-grp2').length)
                    scriptJquery('#fieldset-grp2').css('display','block');
                if (scriptJquery('#fieldset-grp1').length)
                    scriptJquery('#fieldset-grp1').css('display','block');
                flag = 0;
                document.getElementById('advanced_search').value = 1;

            }
        }
    </script>

    <script type="text/javascript">

        var profile_type = 0;
        var previous_mapped_level = 0;
        var video_categories_slug = <?php echo json_encode($this->categories_slug); ?>;
        function showFields(cat_value, cat_level) {

            if (cat_level == 1 || (previous_mapped_level >= cat_level && previous_mapped_level != 1) || (profile_type == null || profile_type == '' || profile_type == 0)) {
                profile_type = getProfileType(cat_value);
                if (profile_type == 0) {
                    profile_type = '';
                } else {
                    previous_mapped_level = cat_level;
                }
                document.getElementById('profile_type').value = profile_type;
                changeFields(document.getElementById('profile_type'));
            }
        }

        var getProfileType = function (category_id) {
            var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('videoCategories', 'sitevideo')->getMapping('profile_type')); ?>;
            for (i = 0; i < mapping.length; i++) {
                if (mapping[i].category_id == category_id)
                    return mapping[i].profile_type;
            }
            return 0;
        }

        function addOptions(element_value, element_type, element_updated, domready) {

            var element = document.getElementById(element_updated);
            if (domready == 0) {
                switch (element_type) {
                    case 'cat_dependency':
                        scriptJquery('#subcategory_id' + '-wrapper').css('display','none');
                        clear(document.getElementById('subcategory_id'));
                        document.getElementById('subcategory_id').value = 0;
                        document.getElementById('categoryname').value = video_categories_slug[element_value];

                    case 'subcat_dependency':
                        scriptJquery('#subsubcategory_id' + '-wrapper').css('display','none');
                        clear(document.getElementById('subsubcategory_id'));
                        document.getElementById('subsubcategory_id').value = 0;
                        document.getElementById('subsubcategoryname').value = '';
                        if (element_type == 'subcat_dependency')
                            document.getElementById('subcategoryname').value = video_categories_slug[element_value];
                        else
                            document.getElementById('subcategoryname').value = '';
                }
            }

            if (element_value <= 0)
                return;

            var url = '<?php echo $this->url(array('module' => 'sitevideo', 'controller' => 'video', 'action' => 'categories'), "default", true); ?>';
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
                        video_categories_slug[categories[i]['category_id']] = categories[i]['category_slug'];
                    }

                    if (categories.length > 0)
                        scriptJquery('#'+element_updated + '-wrapper')[0].style.display = 'inline-block';
                    else
                        scriptJquery('#'+element_updated + '-wrapper').css('display','none');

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

        function clear(element)
        {
            for (var i = (element.options.length - 1); i >= 0; i--) {
                element.options[ i ] = null;
            }
        }

        var search_category_id, search_subcategory_id, search_subsubcategory_id;
        window.addEventListener('DOMContentLoaded', function(){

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
                    document.getElementById('subcat_' + cat_id).style.display == 'block'
                    document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitevideo/externals/images/bullet-bottom.png';
                }
            }
        }
    </script>
    <div id="video_location_map_none" style="display: none;"></div>
<?php endif; ?>
<?php
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()
        ->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");

$latitude = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.map.latitude', 0);
$longitude = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.map.longitude', 0);
?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitevideo/externals/scripts/core.js') ?>

<script type="text/javascript">

    var current_page = '<?php echo $this->current_page; ?>';

    var paginatePageLocations = function (page) {

        var formElements = scriptJquery('#filter_form');
        var parms = formElements.serialize();
        var param = (parms ? parms + '&' : '') + 'is_ajax=1&format=html&page=' + page;
        document.getElementById('page_location_loding_image').style.display = '';
        //var url = en4.core.baseUrl + 'widget/index/mod/sitevideo/name/browselocation-sitevideo';
        var url = en4.core.baseUrl + 'widget/index/content_id/<?php echo sprintf('%d', $this->identity) ?>';
        clearOverlays();
        gmarkers = [];

        en4.core.request.send(scriptJquery.ajax({
            method: 'post',
            'url': url,
            'data': param,
            success: function (responseHTML) {
                document.getElementById('page_location_loding_image').style.display = 'none';
                scriptJquery('#list_location_map_anchor').parent().html(responseHTML);
                setMarker();
            }
        }));
    };

</script>

<?php $locationEnabled = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.video.location', 0); ?>
<?php if (empty($this->is_ajax)) : ?>
    <div class="list_browse_location" id="list_browse_location" >
        <?php if (engine_count($this->paginator) > 0): ?>
            <div class="list_map_container_right" id ="list_map_container_right"></div>
            <div id="list_map_container" class="list_map_container absolute" style="visibility:hidden;">
                <div class="list_map_container_topbar" id='list_map_container_topbar' style ='display:none;'>
                    <a id="largemap" href="javascript:void(0);" onclick="smallLargeMap(1)" class="bold fleft">&laquo; <?php echo $this->translate('Large Map'); ?></a>
                    <a id="smallmap" href="javascript:void(0);" onclick="smallLargeMap(0)" class="bold fleft"><?php echo $this->translate('Small Map'); ?> &raquo;</a>
                </div>

                <div class="list_map_container_map_area fleft seaocore_map" id="listlocation_map">
                    <div class="list_map_content" id="listlocation_browse_map_canvas" ></div>
                    <?php $siteTitle = Engine_Api::_()->getApi('settings', 'core')->core_general_site_title; ?>
                    <?php if (!empty($siteTitle)) : ?>
                        <div class="seaocore_map_info"><?php echo $this->translate("Locations on %s", "<a href='' target='_blank'>$siteTitle</a>"); ?></div>
                    <?php endif; ?>
                </div>
            </div>
        <?php endif; ?>
        <div class="list_map_container_list" id="list_content_content">
        <?php endif; ?>
        <a id="list_location_map_anchor" class="pabsolute"></a>
        <?php if (engine_count($this->paginator) > 0): ?>
            <div class="sitevideo_browse_list" id="seaocore_browse_list"><?php if (!empty($this->is_ajax)) : ?>
              <div style="border-bottom-width: 1px; padding: 5px;">
                <?php echo $this->translate(array('%s video found.', '%s videos found.', $this->totalresults), $this->locale()->toNumber($this->totalresults)) ?>
              </div>
              <?php include_once APPLICATION_PATH . '/application/modules/Sitevideo/views/scripts/video/_list_view.tpl'; ?>
            </div>

            <div class="clr sitevideo_browse_location_paging mtop10">
                <?php echo $this->paginationControl($this->paginator, null, array("pagination/pagination.tpl", "sitevideo"), array("orderby" => $this->orderby)); ?>
                <?php if (engine_count($this->paginator) > 1): ?>
                    <div class="fleft" id="page_location_loding_image" style="display: none;margin:5px;">
                        <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' alt="" />
                    </div>
                <?php endif; ?>
            </div>
            <?php endif; ?>
        <?php else: ?>
            <div class="tip"> 
                <span><?php echo $this->translate("No videos have been posted yet."); ?></span>
            </div>
        <?php endif; ?>
        <?php if (empty($this->is_ajax)) : ?>
        </div>
    </div>

    <script type="text/javascript" >

        /* moo style */
        window.addEventListener('DOMContentLoaded', function(){
            //smallLargeMap(1);
            var globalContentElement = en4.seaocore.getDomElements('content');
            var Clientwidth = document.getElementById(globalContentElement).getElementsByClassName("layout_sitevideo_browselocation_sitevideo")[0].clientWidth;

            var offsetWidth = '';
            if (scriptJquery('#list_map_container').length)
                offsetWidth = document.getElementById('list_map_container').offsetWidth;
            if (scriptJquery('#listlocation_browse_map_canvas').length)
                scriptJquery('#listlocation_browse_map_canvas').css("height", offsetWidth);

            if (document.getElementById("smallmap"))
                document.getElementById("smallmap").style.display = "none";
            if (scriptJquery('#list_map_right').length)
                scriptJquery('#list_map_right')[0].style.display = 'none';

            <?php if ($this->paginator->count() > 0): ?>
                <?php if ($this->enableLocation): ?>
                    initialize();
                <?php endif; ?>
            <?php endif; ?>

        });

        if (scriptJquery('#seaocore_browse_list').length) {

            var elementStartY = scriptJquery('#listlocation_map').offset().left;
            var offsetWidth = scriptJquery('#list_map_container').width();
            var actualRightPostion = window.innerWidth - (elementStartY + offsetWidth);

            window.addEventListener('scroll', function () {
                setMapContent();
            });
            
            function setMapContent() {

                if (!document.getElementById('seaocore_browse_list')) {
                    return;
                }

                var element = scriptJquery("#list_map_container");
                if (element[0].offsetHeight > document.getElementById('seaocore_browse_list').offsetHeight) {
                    if (!element.hasClass('absolute')) {
                        element.addClass('absolute');
                        element.removeClass('fixed');
                        if (element.hasClass('bottom'))
                            element.removeClass('bottom');
                    }
                    return;
                }

                var elementPostionStartY = scriptJquery('#seaocore_browse_list').offset().top;
                var elementPostionStartX = scriptJquery('#list_map_container').offset().left;
                var elementPostionEndY = elementPostionStartY + document.getElementById('seaocore_browse_list').offsetHeight - element[0].offsetHeight;

                if (((elementPostionEndY) < scriptJquery(window).scrollTop())) {
                    if (element.hasClass('absolute'))
                        element.removeClass('absolute');
                    if (element.hasClass('fixed'))
                        element.removeClass('fixed');
                    if (!element.hasClass('bottom'))
                        element.addClass('bottom');
                }
                else if (((elementPostionStartY) < scriptJquery(window).scrollTop())) {
                    if (element.hasClass('absolute'))
                        element.removeClass('absolute');
                    if (!element.hasClass('fixed'))
                        element.addClass('fixed');
                    if (element.hasClass('bottom'))
                        element.removeClass('bottom');
                    element.css("right", actualRightPostion);
                    element.css("width", offsetWidth);
                }
                else if (!element.hasClass('absolute')) {
                    element.addClass('absolute');
                    element.removeClass('fixed');
                    if (element.hasClass('bottom'))
                        element.removeClass('bottom');
                }
            }

        }


        function smallLargeMap(option) {
            if (option == '1') {
                scriptJquery('#listlocation_browse_map_canvas').css("height", '400px');
                document.getElementById("largemap").style.display = "none";
                document.getElementById("smallmap").style.display = "block";
                if (!scriptJquery('#list_map_container').hasClass('list_map_container_exp'))
                    scriptJquery('#list_map_container').addClass('list_map_container_exp');
            } else {
                scriptJquery('#listlocation_browse_map_canvas').css("height", offsetWidth);
                document.getElementById("largemap").style.display = "block";
                document.getElementById("smallmap").style.display = "none";
                if (scriptJquery('#list_map_container').hasClass('list_map_container_exp'))
                    scriptJquery('#list_map_container').removeClass('list_map_container_exp');

            }
            setMapContent();
            google.maps.event.trigger(map, 'resize');
        }
    </script>

    <script type="text/javascript" >
        function owner(thisobj) {
            var Obj_Url = thisobj.href;
            Smoothbox.open(Obj_Url);
        }
    </script>

<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . "application/modules/Seaocore/externals/scripts/infobubble.js");
?>

    <script type="text/javascript" >
        //<![CDATA[
        // this variable will collect the html which will eventually be placed in the side_bar
        var side_bar_html = "";

        // arrays to hold copies of the markers and html used by the side_bar
        // because the function closure trick doesnt work there
        var gmarkers = [];
        var infoBubbles;
        var markerClusterer = null;
        // global "map" variable
        var map = null;
        // A function to create the marker and set up the event window function
        function createMarker(latlng, name, html, title_page, page_id) {
            var contentString = html;
            if (name == 0) {
                var marker = new google.maps.Marker({
                    position: latlng,
                    map: map,
                    title: title_page,
                    // page_id : page_id,
                    animation: google.maps.Animation.DROP,
                    zIndex: Math.round(latlng.lat() * -100000) << 5
                });
            }
            else {
                var marker = new google.maps.Marker({
                    position: latlng,
                    map: map,
                    title: title_page,
                    //page_id: page_id,
                    draggable: false,
                    animation: google.maps.Animation.BOUNCE
                });
            }

            gmarkers.push(marker);
            google.maps.event.addListener(marker, 'click', function () {
                google.maps.event.trigger(map, 'resize');
                map.setCenter(marker.position);
                //map.setZoom(<?php //echo '5';           ?> );
                infoBubbles.open(map, marker);
                infoBubbles.setContent(contentString);
            });

            //Show tooltip on the mouse over.
            Array.from(document.getElementsByClassName('marker_' + page_id)).forEach(function(locationMarker) {
                locationMarker.addEventListener('mouseover', function (event) {
                    google.maps.event.trigger(map, 'resize');
                    map.setCenter(marker.position);
                    infoBubbles.open(map, marker);
                    infoBubbles.setContent(contentString);
                });
            });

            //Show tooltip on the mouse over.
            Array.from(document.getElementsByClassName('marker_photo_' + page_id)).forEach(function(locationMarker) {
                locationMarker.addEventListener('mouseover', function (event) {
                    google.maps.event.trigger(map, 'resize');
                    map.setCenter(marker.position);
                    infoBubbles.open(map, marker);
                    infoBubbles.setContent(contentString);
                });
            });
        }

        function initialize() {

            // create the map
            var myOptions = {
                zoom: <?php echo '1'; ?>,
                center: new google.maps.LatLng(<?php echo $latitude ?>,<?php echo $longitude ?>),
                //  mapTypeControl: true,
                // mapTypeControlOptions: {style: google.maps.MapTypeControlStyle.DROPDOWN_MENU},
                navigationControl: true,
                mapTypeId: google.maps.MapTypeId.ROADMAP
            }

            map = new google.maps.Map(document.getElementById("listlocation_browse_map_canvas"),
                    myOptions);

            google.maps.event.addListener(map, 'click', function () {
    <?php if ($this->enableLocation && $this->paginator->count() > 0): ?>
                    infoBubbles.close();
    <?php endif; ?>
            });
            setMarker();

        }

        function clearOverlays() {
            infoBubbles.close();
            google.maps.event.trigger(map, 'resize');

            if (gmarkers) {
                for (var i = 0; i < gmarkers.length; i++) {
                    gmarkers[i].setMap(null);
                }
            }
            if (markerClusterer) {
                markerClusterer.clearMarkers();
            }
        }

        function setMapCenterZoomPoint(bounds, maplocation) {
            if (bounds && bounds.min_lat && bounds.min_lng && bounds.max_lat && bounds.max_lng) {
                var bds = new google.maps.LatLngBounds(new google.maps.LatLng(bounds.min_lat, bounds.min_lng), new google.maps.LatLng(bounds.max_lat, bounds.max_lng));
            }
            if (bounds && bounds.center_lat && bounds.center_lng) {
                maplocation.setCenter(new google.maps.LatLng(bounds.center_lat, bounds.center_lng), 4);
            } else {
                //maplocation.setCenter(new google.maps.LatLng(lat, lng), 4);
            }
            if (bds) {
                maplocation.setCenter(bds.getCenter());
                maplocation.fitBounds(bds);
            }
        }

        infoBubbles = new InfoBubble({
            maxWidth: 400,
            maxHeight: 400,
            shadowStyle: 1,
            padding: 0,
            backgroundColor: '<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.tooltip.bgcolor', '#ffffff'); ?>',
            borderRadius: 5,
            arrowSize: 10,
            borderWidth: 1,
            borderColor: '#2c2c2c',
            disableAutoPan: true,
            hideCloseButton: false,
            arrowPosition: 50,
            //backgroundClassName: 'sitetag_checkin_map_tip',
            arrowStyle: 0
        });
    </script>
<?php endif; ?>

<script type="text/javascript" >

    function setMarker() {

<?php if (engine_count($this->locations) > 0) : ?>

    <?php foreach ($this->locations as $location) : ?>
                // obtain the attribues of each marker
                var lat = <?php echo $location->latitude ?>;
                var lng =<?php echo $location->longitude ?>;
                var point = new google.maps.LatLng(lat, lng);
                var page_id = <?php echo $this->list[$location->video_id]->video_id ?>;
        <?php if (!empty($enableBouce)): ?>
                    var sponsored = <?php echo $this->list[$location->video_id]->sponsored ?>
        <?php else: ?>
                    var sponsored = 0;
        <?php endif; ?>
                // create the marker
                var contentString = "<?php
        echo $this->string()->escapeJavascript($this->partial('application/modules/Sitevideo/views/scripts/_mapInfoWindowContent.tpl', array(
                    'sitevideo' => $this->list[$location->video_id]
                )), false);
        ?>";
                var marker = createMarker(point, sponsored, contentString, '', page_id);

    <?php endforeach; ?>
            if (scriptJquery('#list_map_container').length)
                scriptJquery('#list_map_container').css('display','block');
            google.maps.event.trigger(map, 'resize');

<?php endif; ?>
        //  markerClusterer = new MarkerClusterer(map, gmarkers, {
        //  });
<?php if (engine_count($this->locations) > 0): ?>
            setMapCenterZoomPoint(<?php echo json_encode(Engine_Api::_()->seaocore()->getProfileMapBounds($this->locations)); ?>, map);
<?php endif; ?>

        //scriptJquery('.un_location_list').each(function(el) { 
        scriptJquery('.un_location_list').on('mouseover', function (event) {
            infoBubbles.close();
        });
        //  });
    }
</script>
