<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepageevent
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitepageevent/externals/styles/style_sitepageevent.css');
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitepage/externals/styles/sitepage-tooltip.css');
 
//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>

<?php $latitude = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.map.latitude', 0); ?>
<?php $longitude = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.map.longitude', 0); ?>
<?php $defaultZoom = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.map.zoom', 1); ?>

<script type="text/javascript">

  var current_page = '<?php echo $this->current_page; ?>';
   var paginatePageLocations = function(page) {
  
		var  formElements = scriptJquery('#filter_form');

		var data = {};
    formElements.serializeArray().forEach((item)=>{
      data[item.name] = item.value;
    }); 

		var parms = jsonToQueryString(JSON.parse(JSON.stringify(data)))

		var param = (parms ? parms + '&' : '') + 'is_ajax=1&format=html&page=' + page;
		
		document.getElementById('page_location_loding_image').style.display ='';
    var url = en4.core.baseUrl + 'widget/index/mod/sitepageevent/name/bylocation-event';
    clearOverlays();
    gmarkers = [];
    en4.core.request.send(scriptJquery.ajax({
//       'url' : url,
//       'data' : {
//         'format' : 'html',
//         'page' : page,
//         'is_ajax' : 1
//       },
      method : 'post',
			'url' : url,
			'data' : param,
      success :function(responseHTML) {
				document.getElementById('page_location_loding_image').style.display = 'none';
				scriptJquery('#eventlocation_location_map_anchor').parent().html(responseHTML);
				//if (mapShow) 
				setMarker();
      }
    })/*, {
      'element' : document.getElementById('eventlocation_location_map_anchor').getParent()
    }*/
    );
  }
</script>
<script type="text/javascript">
	
	function jsonToQueryString(json) {
  	return Object.keys(json).map(function(key) {
    	return encodeURIComponent(key) + '=' +
      encodeURIComponent(json[key]);
    }).join('&');   
 	}

  var pageAction = function(page) {
		paginatePageLocations(page);
  }
</script>

<?php if (empty($this->is_ajax)) : ?>
<div class="eventlocation_browse_location" id="eventlocation_browse_location" >
	<?php if (engine_count($this->paginator) > 0): ?>
		<div class="eventlocation_map_container_right" id ="eventlocation_map_container_right"></div>
		<div id="eventlocation_map_container" class="eventlocation_map_container absolute" style="visibility:hidden;">
			<div class="eventlocation_map_container_topbar" id='eventlocation_map_container_topbar' style ='display:none;'>
				<a id="largemap" href="javascript:void(0);" onclick="smallLargeMap(1)" class="bold fleft">&laquo; <?php echo $this->translate('Large Map'); ?></a>
				<a id="smallmap" href="javascript:void(0);" onclick="smallLargeMap(0)" class="bold fleft"><?php echo $this->translate('Small Map'); ?> &raquo;</a>
			</div>

			<div class="eventlocation_map_container_map_area fleft seaocore_map" id="eventlocation_map">
				<div class="eventlocation_map_content" id="eventlocation_browse_map_canvas" ></div>
				<?php $siteTitle = Engine_Api::_()->getApi('settings', 'core')->core_general_site_title; ?>
				<?php if (!empty($siteTitle)) : ?>
					<div class="seaocore_map_info"><?php echo "Locations on "; ?><a href="" target="_blank"><?php echo $siteTitle; ?></a></div>
				<?php endif; ?>
			</div>
		</div>
	<?php endif; ?>

	<div class="eventlocation_map_container_list" id="eventlocation_content_content">
<?php endif; ?>

  <a id="eventlocation_location_map_anchor" class="pabsolute"></a>
		<?php if (engine_count($this->paginator) > 0): ?>
			<ul class="seaocore_browse_list" id="seaocore_browse_list"><?php if (!empty($this->is_ajax)) : ?>	
				<?php foreach ($this->paginator as $item): ?>
				<?php if(!empty($item->location) || !empty($this->locationVariable)) :  ?>
					<li>
						<div class="seaocore_browse_list_photo">
							<?php echo $this->htmlLink($item->getHref(), $this->itemPhoto($item, 'thumb.normal'), array('title' => $item->getTitle(), 'target' => '_parent', 'class' => !empty($item->location)? "marker_photo_".$item->event_id :'un_location_eventlocation')); ?>
						</div>

						<div class='seaocore_browse_list_info'>
							<div class="seaocore_browse_list_info_title">
								<?php echo $this->htmlLink($item->getHref(), $item->getTitle(), array('title'
									=> $item->getTitle(), 'target' => '_parent', 'class' =>!empty($item->location)? "marker_".$item->event_id :'un_location_eventlocation'));
								//echo $this->htmlLink($item->getHref(), $item->title) ?>
								<div class="fright">
									<?php if (($item->price>0)): ?>
										<span>
											<?php echo $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Sitepage/externals/images/sponsored.png', '', array('class' => 'icon', 'title' => $this->translate('Sponsored'))) ?>
										</span>	
									<?php endif; ?>
									<?php if ($item->featured == 1): ?>
										<span>
											<?php echo $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Sitepage/externals/images/sitepage_goldmedal1.gif', '', array('class' => 'icon', 'title' => $this->translate('Featured'))) ?>
										</span>	
									<?php endif; ?>
								</div>
							</div>
							<div class="seaocore_browse_list_info_date">
									<?php echo $this->translate("in ") . $this->htmlLink(Engine_Api::_()->sitepage()->getHref($item->page_id, $item->owner_id, $item->getSlug()),  $item->page_title) ?>
							</div>
							<div class="seaocore_browse_list_info_date">
							<?php echo $this->translate('Led by %s', $this->htmlLink($item->getOwner(), $item->getOwner()->getTitle())) ?>
								<?php echo $this->timestamp($item->creation_date) ?>	            
								-	            
								<?php echo $this->translate(array('%s view', '%s views', $item->view_count ), $this->locale()->toNumber($item->view_count )) ?>							
								-
								<?php echo $this->translate(array('%s guest', '%s guests', $item->member_count ), $this->locale()->toNumber($item->member_count )) ?>	            
							</div>
							<?php if(!empty($item->location)): ?>
								<div class="seaocore_browse_list_info_date">	
								<?php  echo $this->translate("Location: "); echo $this->translate($item->location); ?>
								- <b>
										<?php if (!empty($this->mobile)) : ?>
											<?php echo  $this->htmlLink(array('route' => 'seaocore_viewmap', "id" => $item->seao_locationid, 'resouce_type' => 'page_event', 'is_mobile' => $this->mobile), $this->translate("Get Directions"), array('target' => '_blank')) ; ?>
										<?php else: ?>
											<?php if (!empty($this->is_ajax)) : ?>
												<?php echo  $this->htmlLink(array('route' => 'seaocore_viewmap', "id" => $item->seao_locationid, 'resouce_type' => 'page_event'), $this->translate("Get Directions"), array('onclick' => 'owner(this);return false')) ; ?>
												<?php else : ?>
													<?php echo  $this->htmlLink(array('route' => 'seaocore_viewmap', "id" => $item->seao_locationid, 'resouce_type' => 'page_event'), $this->translate("Get Directions"), array('class' => 'smoothbox')) ; ?>
												<?php endif; ?>
										<?php endif; ?>
									</b>
								</div>	
							<?php endif; ?>
							<?php if (!empty($item->description)): ?>
								<div class="seaocore_browse_list_info_blurb">
									<?php echo $this->viewMore($item->description); ?><br />
								</div>
							<?php endif; ?>
						</div>
					</li>
				<?php endif; ?>
				<?php endforeach; ?>
			</ul>
			<div class="clr eventlocation_browse_location_paging" style="margin-top:10px;">
				<?php echo $this->paginationControl($this->paginator, null, array("pagination/pagination.tpl", "sitepageevent"), array("orderby" => $this->orderby)); ?>
				<?php if( engine_count($this->paginator) > 1 ): ?>
					<div class="fleft" id="page_location_loding_image" style="display: none;margin:5px;">
						<img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' alt="" />
					</div>
				<?php endif; ?>
			</div>	
			<?php endif; ?>
		<?php else: ?>
			<div class="tip">
				<span><?php echo $this->translate('Nobody has created a page event with that criteria.'); ?></span>
			</div>
		<?php endif; ?>
		<?php if (empty($this->is_ajax)) : ?>
	</div>
</div>

<script type="text/javascript" >

  /* moo style */
  window.addEventListener('DOMContentLoaded',function() {
    //smallLargeMap(1);
    var globalContentElement = en4.seaocore.getDomElements('content');

    var Clientwidth = document.getElementById(globalContentElement).getElementsByClassName("layout_sitepageevent_location_search")[0].clientWidth;

		var offsetWidth = document.getElementById('eventlocation_map_container').offsetWidth;

		scriptJquery('#eventlocation_browse_map_canvas').css("height",offsetWidth);

    if (document.getElementById("smallmap"))
    	document.getElementById("smallmap").style.display = "none";
    if (document.getElementById('eventlocation_map_right'))
			scriptJquery('#eventlocation_map_right').css('display','none');

    <?php if($this->paginator->count() > 0):?>
				initialize();
    <?php endif;?>
  });
  
	if (scriptJquery('#seaocore_browse_list').length) {

		var elementStartY = document.getElementById('eventlocation_map').offsetLeft;
		var offsetWidth = document.getElementById('eventlocation_map_container').offsetWidth;
		var actualRightPostion = window.innerWidth - (elementStartY + offsetWidth);


		function setMapContent () {

			if (!document.getElementById('seaocore_browse_list')) {
				return;
			}
			
			var element=document.getElementById("eventlocation_map_container");
			if (element.offsetHeight > document.getElementById('seaocore_browse_list').offsetHeight) {
				if(!element.classList.contains('absolute')) {
					element.classList.add('absolute');
					element.classList.remove('fixed');
				if(element.classList.contains('bottom'))
					element.classList.remove('bottom');
				}
				return;
			}
			
			var elementPostionStartY = document.getElementById('seaocore_browse_list').offsetTop ;
			var elementPostionStartX = document.getElementById('eventlocation_map_container').offsetLeft;
			var elementPostionEndY = elementPostionStartY + document.getElementById('seaocore_browse_list').offsetHeight - element.offsetHeight;

			if( ((elementPostionEndY) < document.body.scrollTop)) {
				if(element.classList.contains('absolute'))
					element.classList.remove('absolute');
				if(element.classList.contains('fixed'))
					element.classList.remove('fixed');
				if(!element.classList.contains('bottom'))
					element.classList.add('bottom');
			} 
			else if(((elementPostionStartY)  < document.body.scrollTop)) {
				if(element.classList.contains('absolute'))
					element.classList.remove('absolute');
				if(!element.classList.contains('fixed'))
					element.classList.add('fixed');
				if(element.classList.contains('bottom'))
					element.classList.remove('bottom');
					element.setStyle("right",actualRightPostion);
					element.setStyle("width",offsetWidth);
			}
			else if(!element.classList.contains('absolute')) {
				element.classList.add('absolute');
				element.classList.remove('fixed');
				if(element.classList.contains('bottom'))
					element.classList.remove('bottom');
			}
		}

		window.addEventListener('scroll', function () {
			setMapContent();
		});
		
	}

  function smallLargeMap(option) {
		if(option == '1') {
		  scriptJquery('#eventlocation_browse_map_canvas').css("height",'400px');
			document.getElementById("largemap").style.display = "none";
			document.getElementById("smallmap").style.display = "block";
			if(!scriptJquery('#eventlocation_map_container').hasClass('eventlocation_map_container_exp'))
				scriptJquery('#eventlocation_map_container').addClass('eventlocation_map_container_exp');
		} else {
		scriptJquery('#eventlocation_browse_map_canvas').css("height",offsetWidth);
			document.getElementById("largemap").style.display = "block";
			document.getElementById("smallmap").style.display = "none";
			if(scriptJquery('#eventlocation_map_container').hasClass('eventlocation_map_container_exp'))
				scriptJquery('#eventlocation_map_container').removeClass('eventlocation_map_container_exp');
			
		}
		setMapContent();
		google.maps.event.trigger(map, 'resize');
	}
</script>
  <script type="text/javascript" >
	function owner(thisobj) {
		var Obj_Url = thisobj.href ;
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
  function createMarker(latlng, name, html,title_page, page_id) {
    var contentString = html;
    if(name ==0) {
      var marker = new google.maps.Marker({
        position: latlng,
        map: map,
        title: title_page,
       // page_id : page_id,
        animation: google.maps.Animation.DROP,
        zIndex: Math.round(latlng.lat()*-100000)<<5
      });
    }
    else {
      var marker =new google.maps.Marker({
        position: latlng,
        map: map,
        title: title_page,
        //page_id: page_id,
        draggable: false,
        animation: google.maps.Animation.BOUNCE
      });
    }

    gmarkers.push(marker); 
    google.maps.event.addListener(marker, 'click', function() {
			google.maps.event.trigger(map, 'resize');
			map.setCenter(marker.position);
			//map.setZoom(<?php //echo '5'; ?> );
      infoBubbles.open(map,marker);
      infoBubbles.setContent(contentString);
    });

    //Show tooltip on the mouse over.
	   Array.from(document.getElementsByClassName('marker_' + page_id)).forEach(function(locationMarker) {
			locationMarker.addEventListener('mouseover',function(event) {
				google.maps.event.trigger(map, 'resize');
				map.setCenter(marker.position);
				infoBubbles.open(map,marker);
				infoBubbles.setContent(contentString);
			});			
    });
    
    //Show tooltip on the mouse over.
	  Array.from(document.getElementsByClassName('marker_photo_' + page_id)).forEach(function(locationMarker) {
			locationMarker.addEventListener('mouseover',function(event) {
				google.maps.event.trigger(map, 'resize');
				map.setCenter(marker.position);
				infoBubbles.open(map,marker);
				infoBubbles.setContent(contentString);
			});
    });
  }

  function initialize() {

    // create the map
    var myOptions = {
      zoom: <?php echo '1';?>,
      center: new google.maps.LatLng(0, 0),
      //  mapTypeControl: true,
      // mapTypeControlOptions: {style: google.maps.MapTypeControlStyle.DROPDOWN_MENU},
      navigationControl: true,
      mapTypeId: google.maps.MapTypeId.ROADMAP
    }
    
    map = new google.maps.Map(document.getElementById("eventlocation_browse_map_canvas"),
    myOptions);

    google.maps.event.addListener(map, 'click', function() {
      <?php if( $this->paginator->count() > 0): ?>
				infoBubbles.close();
      <?php endif; ?>
    });
    setMarker();

  }
  
	function clearOverlays() {
		infoBubbles.close();
		google.maps.event.trigger(map, 'resize');

		if (gmarkers) {
			for (var i = 0; i < gmarkers.length; i++ ) {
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
    if (bounds &&  bounds.center_lat &&  bounds.center_lng) {
      maplocation.setCenter(new google.maps.LatLng( bounds.center_lat,  bounds.center_lng), 4);
    } else {
      maplocation.setCenter(new google.maps.LatLng(lat, lng), 4);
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
		backgroundColor: '<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.tooltip.bgcolor', '#ffffff');?>',
		borderRadius: 5,
		arrowSize: 10,
		borderWidth: 1,
		borderColor: '#2c2c2c',
		disableAutoPan: true,
		hideCloseButton: false,
		arrowPosition: 50,
		backgroundClassName: 'sitetag_checkin_map_tip',
		arrowStyle: 0
	});
</script>

<style type="text/css">
#eventlocation_browse_map_canvas {
  width: 100% !important;
  height: 400px;
  float: left;
}
#eventlocation_browse_map_canvas > div{
  height: 300px;
}
#infoPanel {
  float: left;
  margin-left: 10px;
}
#infoPanel div {
  margin-bottom: 5px;
}
</style>
<?php endif; ?>

<script type="text/javascript" >

function setMarker() { 
clearOverlays();

<?php if (engine_count($this->paginator) > 0) : ?>
<?php foreach ($this->paginator as $location) : ?>
<?php if (!empty($location->location)) : ?>
	// obtain the attribues of each marker
	var lat = '<?php echo $location->latitude ?>';
	var lng = '<?php echo $location->longitude  ?>';
	var point = new google.maps.LatLng(lat,lng);
	var page_id = '<?php echo  $location->event_id;  ?>';
	var sponsored = 0;
	// create the marker

	<?php $page_id = $location->event_id; ?>
	var contentString = '<div id="content">'+
		'<div id="siteNotice">'+
		'</div>'+'  <ul class="sitepages_locationdetails"><li>'+

		'<div class="sitepages_locationdetails_info_title">'+
		'<?php echo $this->htmlLink($location->getHref(), $this->string()->escapeJavascript($location->getTitle()), array('title' => $this->string()->escapeJavascript($location->getTitle()), 'target' => '_parent')); ?>'+ '<div class="clr"></div>'+ '</div>'+

		'<div class="sitepages_locationdetails_photo" >'+
		'<?php echo $this->htmlLink($location->getHref(), $this->itemPhoto($location, 'thumb.icon'), array('title' => $this->string()->escapeJavascript($location->getTitle()), 'target' => '_parent')); ?>'+
		'</div>'+
				'<div class="sitepages_locationdetails_info">'+
					'<div class="sitepages_locationdetails_info_date">'+
						"<?php  $this->translate("Location: "); echo $this->string()->escapeJavascript($location->location); ?> "+
					'</div>'+
					'</div>'+
					
		'<div class="clr"></div>'+
		' </li></ul>'+
		'</div>';
	  var marker = createMarker(point,sponsored,contentString,"<?php echo str_replace('"',' ',$location->getTitle()); ?>", page_id);
<?php endif; ?>
<?php   endforeach; ?>
scriptJquery('#eventlocation_map_container').css('display','block');
google.maps.event.trigger(map, 'resize');
<?php else: ?>
scriptJquery('#eventlocation_map_container').css('display','none');
<?php endif; ?>
//  markerClusterer = new MarkerClusterer(map, gmarkers, {
//  });
<?php //if (!empty($this->locations)): ?>
	//setMapCenterZoomPoint(<?php //echo json_encode(Engine_Api::_()->seaocore()->getProfileMapBounds($this->locations));?>,map);
<?php //endif; ?>

 //$$('.un_location_eventlocation').each(function(el) { 
   scriptJquery('.un_location_eventlocation').on('mouseover',function(event) {
    infoBubbles.close();
    });
  //  });
}

</script>