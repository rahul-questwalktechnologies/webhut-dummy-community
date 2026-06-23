<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitetagcheckin/externals/styles/style_sitetagcheckin.css');

  $apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
   $this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<?php if( $this->form ): ?>
	<div class="stcheckin_advanced_search global_form_box">
  	<?php echo $this->form->render($this) ?>
	</div>	
  <div class="" id="eventlocation_location_pops_loding_image" style="display: none;">
	<img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' />
	<?php //echo $this->translate("Loading ...") ?>
</div>
<?php endif ?>

<script type="text/javascript">
  var flag = '<?php echo $this->advanced_search; ?>';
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
    if (navigator.geolocation) {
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
	
  	if (document.getElementById('category_id').options[document.getElementById('category_id').selectedIndex] == undefined || document.getElementById('category_id').options[document.getElementById('category_id').selectedIndex].value == 0) { 
			document.getElementById('category_id').value = 0;
		}
		var  formElements = scriptJquery('#filter_form');
		var url = en4.core.baseUrl + 'widget/index/mod/sitetagcheckin/name/bylocation-event';
		var parms = jQuery(formElements).serialize();

		var param = (parms ? parms + '&' : '') + 'is_ajax=1&format=html';
		scriptJquery('#eventlocation_location_pops_loding_image').css('display','');
		en4.core.request.send(scriptJquery.ajax({
			method : 'post',
			'url' : url,
			'data' : param,
			success :function(responseHTML) {
				scriptJquery('#eventlocation_location_pops_loding_image').css('display','none');
				scriptJquery('#eventlocation_map_container_topbar').css('display','block');
				scriptJquery('#eventlocation_location_map_anchor').parent().html(responseHTML);
				setMarker();
			  en4.core.runonce.trigger();
				document.getElementById('eventlocation_map_container').style.visibility = 'visible'; 
				if (document.getElementById('seaocore_browse_list')) {
					var elementStartY = scriptJquery('#eventlocation_map').getPosition().x ;
					var offsetWidth = document.getElementById('eventlocation_map_container').offsetWidth;
					var actualRightPostion = window.getSize().x - (elementStartY + offsetWidth);
				}
			}
		}), {
         "force":true
    });
	}

	function locationPage() {
		var  sitepage_location = document.getElementById('sitepage_location');

		if (document.getElementById('Latitude').value) {
			document.getElementById('Latitude').value = 0;
		}
		
		if(document.getElementById('Longitude').value) {
			document.getElementById('Longitude').value = 0;
		}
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
// 			if (document.getElementById('sitepage_postalcode'))
// 			document.getElementById('sitepage_postalcode').value = '';
			if (document.getElementById('sitepage_country'))
			document.getElementById('sitepage_country').value = '';
			if (document.getElementById('sitepage_state'))
			document.getElementById('sitepage_state').value = '';
			if (document.getElementById('sitepage_city'))
			document.getElementById('sitepage_city').value = '';
			if (document.getElementById('profile_type'))
			document.getElementById('profile_type').value = '';
			if (document.getElementById('orderby'))
			document.getElementById('orderby').value = '';
			if (document.getElementById('category_id'))
			document.getElementById('category_id').value = 0;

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

<script type="text/javascript">
  // var cal_starttime_onHideStart = function(){
  //   // check end date and make it the same date if it's too
  //   cal_endtime.calendars[0].start = new Date( document.getElementById('starttime-date').value );
  //   // redraw calendar
  //   cal_endtime.navigate(cal_endtime.calendars[0], 'm', 1);
  //   cal_endtime.navigate(cal_endtime.calendars[0], 'm', -1);
  // }
  // var cal_endtime_onHideStart = function(){
  //   // check start date and make it the same date if it's too
  //   cal_starttime.calendars[0].end = new Date( document.getElementById('endtime-date').value );
  //   // redraw calendar
  //   cal_starttime.navigate(cal_starttime.calendars[0], 'm', 1);
  //   cal_starttime.navigate(cal_starttime.calendars[0], 'm', -1);
  // }
    window.addEventListener('DOMContentLoaded', function() {
    if(document.getElementById('endtime-minute')) {
      document.getElementById('endtime-minute').style.display= 'none';
    }
    
    if(document.getElementById('endtime-ampm')) {
      document.getElementById('endtime-ampm').style.display= 'none';
    }
    
    if(document.getElementById('endtime-hour')) {
      document.getElementById('endtime-hour').style.display= 'none';
    }
    
    if(document.getElementById('starttime-minute')) {
      document.getElementById('starttime-minute').style.display= 'none';
    }
    
    if(document.getElementById('starttime-ampm')) {
      document.getElementById('starttime-ampm').style.display= 'none';
    }
    
    if(document.getElementById('starttime-hour')) {
      document.getElementById('starttime-hour').style.display= 'none';
    }
  });
  
	if(document.getElementById('endtime-minute')) {
		document.getElementById('endtime-minute').style.display= 'none';
	}
	
	if(document.getElementById('endtime-ampm')) {
		document.getElementById('endtime-ampm').style.display= 'none';
	}
	
	if(document.getElementById('endtime-hour')) {
		document.getElementById('endtime-hour').style.display= 'none';
	}
	
	if(document.getElementById('starttime-minute')) {
		document.getElementById('starttime-minute').style.display= 'none';
	}
	
	if(document.getElementById('starttime-ampm')) {
		document.getElementById('starttime-ampm').style.display= 'none';
	}
	
	if(document.getElementById('starttime-hour')) {
		document.getElementById('starttime-hour').style.display= 'none';
	}
</script>