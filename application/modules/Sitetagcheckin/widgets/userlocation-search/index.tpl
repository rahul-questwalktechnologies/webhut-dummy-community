<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitetagcheckin
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h3><?php echo $this->translate('Browse Members by Locations') ?></h3>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitetagcheckin/externals/styles/style_sitetagcheckin.css');

  $apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
   $this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<?php
  /* Include the common user-end field switching javascript */
  echo $this->partial('_jsSwitch.tpl', 'sitetagcheckin', array(
    'topLevelId' => (int) @$this->topLevelId,
    'topLevelValue' => (int) @$this->topLevelValue
  ))
?>

<script type="text/javascript">
  en4.core.runonce.add(function() {
    var url = '<?php echo $this->url() ?>';
    var requestActive = false;
    var browseContainer, formElement, page, totalUsers, userCount, currentSearchParams;

    formElement = scriptJquery('.field_search_criteria');
    browseContainer = scriptJquery('#browsemembers_results');

    // On search
    formElement.on('submit', function(event) {
      return false;
      //event.stop();
      //searchMembers();
    });

    var searchMembers = window.searchMembers = function() {
      if( requestActive ) return;
      requestActive = true;

      currentSearchParams = formElement.serialize();

      var param = (currentSearchParams ? currentSearchParams + '&' : '') + 'ajax=1&format=html';

      var request = scriptJquery.ajax({
        url: url,
        complete: function(requestTree) {
          requestTree = scriptJquery(requestTree);
          browseContainer.empty();
          requestTree.injectSeaoCustom(browseContainer);
          requestActive = false;
          Smoothbox.bind();
        }
      });
      en4.core.request.send(request);
    }

    var browseMembersViewMore = window.browseMembersViewMore = function() {
      if( requestActive ) return;
      scriptJquery('#browsemembers_loading').css('display', '');
      scriptJquery('#browsemembers_viewmore').css('display', 'none');

      var param = (currentSearchParams ? currentSearchParams + '&' : '') + 'ajax=1&format=html&page=' + (parseInt(page) + 1);

      var request = scriptJquery.ajax({
        url: url,
        complete: function(requestTree) {
          requestTree = scriptJquery(requestTree);
          browseContainer.empty();
          requestTree.injectSeaoCustom(browseContainer);
          requestActive = false;
          Smoothbox.bind();
        }
      });
      en4.core.request.send(request);
    }

    window.addEventListener('onChangeFields', function() {
      var firstSep = scriptJquery('li.browse-separator-wrapper');
      var lastSep;
      var nextEl = firstSep;
      var allHidden = true;
      do {
        nextEl = nextEl.nextAll()[0];
        if( nextEl.attr('class') == 'browse-separator-wrapper' ) {
          lastSep = nextEl;
          nextEl = false;
        } else {
          allHidden = allHidden && ( nextEl.style.display == 'none' );
        }
      } while( nextEl );
      if( lastSep ) {
        lastSep.css('display', (allHidden ? 'none' : ''));
      }
    });
  });
</script>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
  en4.core.runonce.add(function() {

    if(document.getElementById('displayname')) {
      var contentAutocomplete = scriptJquery('#displayname').selectize({
        maxItems: 1,
        valueField: 'id',
        labelField: 'label',
        searchField: 'label',
        render: {
          option: function(item, escape) {
            if (typeof item.label != 'undefined') {
              return `<div id=${item.id} class="autocompleter-choices1">
                <span class="autocompleter-choice1">${item.photo}</span>
                <span class="autocompleter-choice1">${item.label}</span>
              </div>`;
            }
          }
        },
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: '<?php echo $this->url(array('module' => 'sitetagcheckin', 'controller' => 'location', 'action' => 'getmember'), 'default', true) ?>',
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
      document.getElementById('user_id').value = this.value;
    });
  
  });
</script>

<?php if( $this->form ): ?>
	<div class="stcheckin_advanced_search stcheckin_advanced_member_search global_form_box">
  	<?php echo $this->form->render($this) ?>
	</div>
  <div class="" id="eventlocation_location_pops_loding_image" style="display: none;">
	<img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' />
	<?php //echo $this->translate("Loading ...") ?>
</div>
<?php endif ?>
<script type="text/javascript">
  var flag = '<?php echo $this->advanced_search; ?>';
  var mapShow = '<?php echo $this->mapShow; ?>';
  var mapGetDirection;
  var myLatlng;
	window.addEventListener('DOMContentLoaded', function() {
	  if(document.getElementById('sitepage_location').value == '') {
			submiForm();
		}
		
		if (scriptJquery('.browse-separator-wrapper').length) {
			scriptJquery('.browse-separator-wrapper').css("display",'none');
		}
	
	  scriptJquery('#eventlocation_location_pops_loding_image').injectSeaoCustom(document.getElementById('done-element'));
	  
	  
		new google.maps.places.Autocomplete(document.getElementById('sitepage_location'));
    if (navigator.geolocation && mapShow) {
      navigator.geolocation.getCurrentPosition(function(position){
			var lat = position.coords.latitude;
			var lng = position.coords.longitude;
			
			var myLatlng = new google.maps.LatLng(lat,lng);
			
			var myOptions = {
				zoom: 8 ,
				center: myLatlng,
				navigationControl: true,
				mapTypeId: google.maps.MapTypeId.ROADMAP
			}

			mapGetDirection = new google.maps.Map(document.getElementById("eventlocation_location_map_none"), myOptions);
    
        if(!position.address) {
          var service = new google.maps.places.PlacesService(mapGetDirection);
          var request = {
            location: new google.maps.LatLng(lat,lng), 
            radius: 500
          };
          
          service.search(request, function(results, status) { 
            if (status  ==  'OK') {
              var index = 0;
              var radian = 3.141592653589793/ 180;
              var my_distance = 1000; 
              for (var i = 0; i < results.length; i++){
              var R = 6371; // km
              var lat2 = results[i].geometry.location.lat();
              var lon2 = results[i].geometry.location.lng(); 
              var dLat = (lat2-lat) * radian;
              var dLon = (lon2-lng) * radian;
              var lat1 = lat * radian;
              var lat2 = lat2 * radian;

              var a = Math.sin(dLat/2) * Math.sin(dLat/2) +
                Math.sin(dLon/2) * Math.sin(dLon/2) * Math.cos(lat1) * Math.cos(lat2); 
              var c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1-a)); 
              var d = R * c;
              if(d < my_distance) {
                index = i;
                my_distance = d;
              }
            }      
           
              document.getElementById('sitepage_location').value = (results[index].vicinity) ? results[index].vicinity :'';
              document.getElementById('Latitude').value = lat;
              document.getElementById('Longitude').value = lng;
              document.getElementById('locationmiles').value = 1000;
              
              //form submit by ajax
              submiForm();
            } 
          });
        } else {
          var delimiter = (position.address && position.address.street !=  '' && position.address.city !=  '') ? ', ' : '';
          var location = (position.address) ? (position.address.street + delimiter + position.address.city) : '';
          document.getElementById('sitepage_location').value = location;
					document.getElementById('Latitude').value = lat;
					document.getElementById('Longitude').value = lng;
					document.getElementById('locationmiles').value = 1000;
          //form submit by ajax
          submiForm();
        }
      });
    } else {
			submiForm();
		}

		advancedSearchEvents(flag);
		
	});

	function submiForm() {
	
//   	if (document.getElementById('category_id').options[document.getElementById('category_id').selectedIndex] == undefined || document.getElementById('category_id').options[document.getElementById('category_id').selectedIndex].value == 0) { 
// 			document.getElementById('category_id').value = 0;
// 		}

    var mapShow = '<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitetagcheckin.mapshow', 1); ?>';
		var  formElements = scriptJquery('#filter_form');
		var url = en4.core.baseUrl + 'widget/index/mod/sitetagcheckin/name/bylocation-user';
		var parms = formElements.serialize(); 

		var param = (parms ? parms + '&' : '') + 'is_ajax=1&format=html';
		document.getElementById('eventlocation_location_pops_loding_image').style.display ='';
		en4.core.request.send(scriptJquery.ajax({
			method : 'post',
			'url' : url,
			'data' : param,
			success :function(responseHTML) {
				document.getElementById('eventlocation_location_pops_loding_image').style.display ='none';
				if (mapShow)
					document.getElementById('eventlocation_map_container_topbar').style.display ='block';
					
				scriptJquery('#eventlocation_location_map_anchor').parent().html(responseHTML);
				if (mapShow)
					setMarker();
			  en4.core.runonce.trigger();
			  if (mapShow)
					document.getElementById('eventlocation_map_container').style.visibility = 'visible'; 
				if (document.getElementById('seaocore_browse_list')) {
					if (mapShow) {
						var elementStartY = scriptJquery('#eventlocation_map').getPosition().x ;
						var offsetWidth = document.getElementById('eventlocation_map_container').offsetWidth;
						var actualRightPostion = window.getSize().x - (elementStartY + offsetWidth);
					}
				}
				switchview(<?php echo $this->defaultView ?>);
			}
		}));
	}

	function locationPage() {
		var  sitepage_location = document.getElementById('sitepage_location');
var autocomplete = new google.maps.places.Autocomplete(document.getElementById('sitepage_location'));
                google.maps.event.addListener(autocomplete, 'place_changed', function () {
                    var place = autocomplete.getPlace();
                    if (!place.geometry) {
                        return;
                    }

                    document.getElementById('Latitude').value = place.geometry.location.lat();
                    document.getElementById('Longitude').value = place.geometry.location.lng();
                    
                });
                
                
//		if (document.getElementById('Latitude').value) {
//			document.getElementById('Latitude').value = 0;
//		}
//		
//		if(document.getElementById('Longitude').value) {
//			document.getElementById('Longitude').value = 0;
//		}
	}
	
	function locationSearch() {

	  var  formElements = document.getElementById('filter_form');
    formElements.addEventListener('submit', function(event) { 
      event.preventDefault();
      event.stopPropagation();
      submiForm();
    });
  }

	function advancedSearchEvents() {
	
		if (flag == 0) {
		  if (document.getElementById('fieldset-grp2'))
				document.getElementById('fieldset-grp2').style.display = 'none';
				
			if (document.getElementById('fieldset-grp1'))
				document.getElementById('fieldset-grp1').style.display = 'none';
				
			flag = 1;
			document.getElementById('advanced_search').value = 0;
			if (document.getElementById('sitepage_street'))
			document.getElementById('sitepage_street').value = '';
			if (document.getElementById('sitepage_country'))
			document.getElementById('sitepage_country').value = '';
			if (document.getElementById('sitepage_state'))
			document.getElementById('sitepage_state').value = '';
			if (document.getElementById('sitepage_city'))
			document.getElementById('sitepage_city').value = '';
			if (document.getElementById('profile_type'))
			document.getElementById('profile_type').value = '';
			changeFields(document.getElementById('profile_type'));
			if (document.getElementById('orderby'))
			document.getElementById('orderby').value = '';
		} else {
		  if (document.getElementById('fieldset-grp2'))
				document.getElementById('fieldset-grp2').style.display = 'block';
				
			if (document.getElementById('fieldset-grp1'))
				document.getElementById('fieldset-grp1').style.display = 'block';
				
			flag = 0;
			document.getElementById('advanced_search').value = 1;
		}
  }
</script>

<div id="eventlocation_location_map_none" style="display: none;"></div>
