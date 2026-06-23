<?php
	include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/common_style_css.tpl';
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitepage/externals/styles/sitepage-tooltip.css');
	$this->headScript()->appendFile($this->layout()->staticBaseUrl . "application/modules/Seaocore/externals/scripts/infobubble.js");
	$postedBy = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.postedby', 1);
	$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
	$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
	$latitude = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.map.latitude', 0);
	$longitude = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.map.longitude', 0);
	$defaultZoom = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.map.zoom', 1);

?>

<script type="text/javascript">

  var current_page = '<?php echo $this->current_page; ?>';
  var paginatePageLocations = function(page) {

		var  formElements = document.getElementById('filter_form');		
		var data = {};
    scriptJquery('#filter_form').serializeArray().forEach((item)=>{
      data[item.name] = item.value;
    }); 

		var parms = jsonToQueryString(JSON.parse(JSON.stringify(data)))
		var param = (parms ? parms + '&' : '') + 'is_ajax=1&format=html&page=' + page;
		document.getElementById('page_location_loding_image').style.display ='';
    var url = en4.core.baseUrl + 'widget/index/mod/sitepage/name/browselocation-sitepage';
    clearOverlays();
    gmarkers = [];
    en4.core.request.send(scriptJquery.ajax({
      method : 'post',
      dataType : 'html',
			'url' : url,
			'data' : param,
      success :function(responseHTML) {
				document.getElementById('page_location_loding_image').style.display ='none';
				var r = scriptJquery(responseHTML);
				scriptJquery('#sitepage_browselocation_w_mapped_data').html( r.html() );
				//document.getElementById('sitepage_location_map_anchor').parentNode.innerHTML = responseHTML;
				setMarker();
      }
    }));
  }

  var pageAction = function(page) {
		paginatePageLocations(page);
  }
</script>

<?php if (empty($this->is_ajax)) : ?> <!-- line 48 48 48 -->
	<div class="sitepage_browse_location" id="sitepage_browse_location" >
<?php endif; ?>

	<?php if (empty($this->is_ajax)) : ?>
		<?php if (engine_count($this->paginator) > 0): ?>
			<div class="sitepage_map_container_right" id ="sitepage_map_container_right"></div>
			<div id="sitepage_map_container" class="sitepage_map_container absolute" style="visibility:hidden;">
				<div class="sitepage_map_container_topbar" id='sitepage_map_container_topbar' style ='display:none;'>
					<a id="largemap" href="javascript:void(0);" onclick="smallLargeMap(1)" class="bold fleft">&laquo; <?php echo $this->translate('Large Map'); ?></a>
					<a id="smallmap" href="javascript:void(0);" onclick="smallLargeMap(0)" class="bold fleft"><?php echo $this->translate('Small Map'); ?> &raquo;</a>
				</div>

				<div class="sitepage_map_container_map_area fleft seaocore_map" id="sitepagelocation_map">
					<div class="sitepage_map_content" id="sitepagelocation_browse_map_canvas" ></div>
					<?php $siteTitle = Engine_Api::_()->getApi('settings', 'core')->core_general_site_title; ?>
					<?php if (!empty($siteTitle)) : ?>
					  <div class="seaocore_map_info"><?php echo $this->translate("Locations on %s","<a href='' target='_blank'>$siteTitle</a>");?></div>
					<?php endif; ?>
				</div>
			</div>
		<?php endif; ?>
	<?php endif; ?>

	<?php if (empty($this->is_ajax)) : ?> <!-- line 72 72 72 -->
		<div class="sitepage_map_container_list" id="sitepage_browselocation_w_mapped_data">
	<?php endif; ?>

		  <a id="sitepage_location_map_anchor" class="pabsolute"></a>
			<?php if (engine_count($this->paginator) > 0): ?>
				<ul class="seaocore_browse_list" id="seaocore_browse_list">
					<?php if (!empty($this->is_ajax)) : ?>
						<li style="border:none">
							<p><?php echo $this->translate(array('%s page found.', '%s pages found.', $this->paginator->getTotalItemCount()),$this->locale()->toNumber( $this->paginator->getTotalItemCount())) ?></p>
						</li>
						<?php foreach ($this->paginator as $item): ?>
							<?php if(!empty($item->location) || !empty($this->locationVariable)) : ?>
								<li>
									<div class="seaocore_browse_list_photo">
										<?php echo $this->htmlLink($item->getHref(), $this->itemPhoto($item, 'thumb.normal'), array('title' => $item->getTitle(), 'target' => '_parent', 'class' => !empty($item->location)? "marker_photo_".$item->page_id :'un_location_sitepage')); ?>
									</div>
									<div class='seaocore_browse_list_info'>
										<div class='seaocore_browse_list_info_title'>
											<span>
												<?php if( !empty($item->closed) ): ?>
													<img alt="close" src='<?php echo $this->layout()->staticBaseUrl;?>application/modules/Sitepage/externals/images/close.png'/>
												<?php endif;?>  
												<?php if (!empty($item->sponsored)): ?>
													<?php echo $this->htmlImage($this->layout()->staticBaseUrl.'application/modules/Seaocore/externals/images/sponsored.png', '', array('class' => 'icon', 'title' => $this->translate('Sponsored'))) ?>
												<?php endif; ?>
												<?php if (!empty($item->featured)): ?>
													<?php echo $this->htmlImage($this->layout()->staticBaseUrl.'application/modules/Seaocore/externals/images/featured.gif', '', array('class' => 'icon', 'title' => $this->translate('Featured'))) ?>
												<?php endif; ?>
											</span>
											<?php
												echo $this->htmlLink($item->getHref(), $item->getTitle(), array('title' => $item->getTitle(), 'target' => '_parent', 'class' =>!empty($item->location)? "marker_".$item->page_id :'un_location_sitepage'));
											?>
									  </div>
										<div class='seaocore_browse_list_info_date'>
											<?php echo $this->timestamp(strtotime($item->creation_date)) ?>
											<?php if($item->show_name) :?>
												<?php if($postedBy):?>
													- <?php echo $this->translate('posted by'); ?>
													<?php echo $this->htmlLink($item->getOwner()->getHref(), $item->getOwner()->getTitle()) ?>,
												<?php endif;?>
											<?php endif;?>
											<?php 
												$statistics = '';										
												$statistics .= $this->translate(array('%s like', '%s likes', $item->like_count), $this->locale()->toNumber($item->like_count)).', ';
												$statistics .= $this->translate(array('%s follower', '%s followers', $item->follow_count), $this->locale()->toNumber($item->follow_count)).', ';
												if(Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitepagemember')) {
													$memberTitle = Engine_Api::_()->getApi('settings', 'core')->getSetting( 'pagemember.member.title' , 1);
													if ($item->member_title && $memberTitle) {
															echo $item->member_count . ' ' .  $item->member_title.', ';
													} else {
														$statistics .= $this->translate(array('%s member', '%s members', $item->member_count), $this->locale()->toNumber($item->member_count)).', ';
													}
												}
												if(Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitepagereview')) {
													$statistics .= $this->translate(array('%s review', '%s reviews', $item->review_count), $this->locale()->toNumber($item->review_count)).', ';
												}										
												$statistics .= $this->translate(array('%s comment', '%s comments', $item->comment_count), $this->locale()->toNumber($item->comment_count)).', ';
												$statistics .= $this->translate(array('%s view', '%s views', $item->view_count), $this->locale()->toNumber($item->view_count)).', ';
												$statistics = trim($statistics);
												$statistics = rtrim($statistics, ',');
											?>
											<?php echo $statistics; ?>
									  </div>
										<?php if((!empty($item->location) && $this->enableLocation) || (!empty($item->price) && $this->enablePrice) ): ?>
											<div class="seaocore_browse_list_info_date">
												<?php if(!empty($item->price) && $this->enablePrice): ?>
													<?php
														echo $this->translate("Price: "); 
														echo Engine_Api::_()->sitepage()->getPriceWithCurrency($item->price);  
													?>
												<?php endif; ?>
												<?php if((!empty($item->location) && $this->enableLocation) && (!empty($item->price ) && $this->enablePrice)): ?>
													<?php echo $this->translate(", "); ?>
												<?php endif; ?>
												<?php if(!empty($item->location) && $this->enableLocation): ?>
													<?php
														echo $this->translate("Location: "); echo $this->translate($item->location);
														$location_id = Engine_Api::_()->getDbTable('locations', 'sitepage')->getLocationId($item->page_id, $item->location);
													?>
													- 
													<b>
														<?php if (!empty($this->mobile)) : ?>
															<?php echo  $this->htmlLink(array('route' => 'seaocore_viewmap', "id" => $item->page_id, 'resouce_type' => 'sitepage_page', 'location_id' => $location_id, 'flag' => 'map', 'is_mobile' => $this->mobile), $this->translate("Get Directions"), array('target' => '_blank')) ; ?>
														<?php else: ?>
															<?php if (!empty($this->is_ajax)) : ?>
																<?php echo  $this->htmlLink(array('route' => 'seaocore_viewmap', "id" => $item->page_id, 'resouce_type' => 'sitepage_page', 'location_id' => $location_id, 'flag' => 'map'), $this->translate("Get Directions"), array('onclick' => 'owner(this);return false')) ; ?>
															<?php else : ?>
																<?php echo  $this->htmlLink(array('route' => 'seaocore_viewmap', "id" => $item->page_id, 'resouce_type' => 'sitepage_page', 'location_id' => $location_id, 'flag' => 'map'), $this->translate("Get Directions"), array('class' => 'smoothbox')) ; ?>
															<?php endif; ?>
														<?php endif; ?>
													</b>
												<?php endif; ?>
											</div>
											<?php if (!empty($item->distance) && isset($item->distance)): ?>
												<div class="seaocore_browse_list_info_stat seaocore_txt_light">
													<?php if (!Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.proximity.search.kilometer')): ?>
														<?php echo $this->translate("approximately <b>%s</b> miles", round($item->distance, 2)); ?>
													<?php else: ?>
														<?php $distance = (1 / 0.621371192) * $item->distance; echo $this->translate("approximately <b>%s</b> kilometers", round($distance, 2)); ?>
													<?php endif; ?>
												</div>
											<?php endif; ?>
							  		<?php endif; ?>
										<?php if (!empty($item->body)): ?>
											<div class="seaocore_browse_list_info_blurb">
												<?php echo $this->viewMore($item->body) ?>
											</div>
										<?php elseif (!empty($item->description)): ?>
											<div class="seaocore_browse_list_info_blurb">
												<?php echo $this->viewMore($item->description) ?>
											</div>
										<?php endif; ?>
									</div>
								</li>
							<?php endif; ?>
						<?php endforeach; ?>
					<?php endif; ?>
				</ul>
				<div class="clr sitepage_browse_location_paging" style="margin-top:10px;">
					<?php echo $this->paginationControl($this->result, null, array("pagination/pagination.tpl", "sitepage"), array("orderby" => $this->orderby)); ?>
					<?php if( engine_count($this->paginator) > 1 ): ?>
						<div class="fleft" id="page_location_loding_image" style="display: none;margin:5px;">
							<img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' alt="" />
						</div>
					<?php endif; ?>
				</div>
			<?php else: ?>
				<div class="tip"> 
					<span><?php echo $this->translate('Nobody has created a page with that criteria.'); ?></span>
				</div>
			<?php endif; ?>

	<?php if (empty($this->is_ajax)) : ?> <!-- line 72 72 72 -->
		</div>
	<?php endif; ?>
<?php if (empty($this->is_ajax)) : ?> <!-- line 48 48 48 -->
	</div>
<?php endif; ?>

<?php if (empty($this->is_ajax)) : ?>

	<script type="text/javascript" >

	  window.addEventListener('DOMContentLoaded',function() {

	    var globalContentElement = en4.seaocore.getDomElements('content');
	    var Clientwidth = document.getElementById(globalContentElement).getElementsByClassName("layout_sitepage_browselocation_sitepage")[0].clientWidth;
			var offsetWidth = document.getElementById('sitepage_map_container').offsetWidth;
			document.getElementById('sitepagelocation_browse_map_canvas').style.height = offsetWidth;
	    if (document.getElementById("smallmap"))
		    document.getElementById("smallmap").style.display = "none";
	    if (document.getElementById('sitepage_map_right'))
				document.getElementById('sitepage_map_right').style.display = 'none';
	    <?php if($this->paginator->count()>0):?>
				<?php if( $this->enableLocation): ?>
					initialize();
				<?php endif; ?>  
	    <?php endif;?>
	  });
	  
		if (document.getElementById('seaocore_browse_list')) {

			var elementStartY = document.getElementById('sitepagelocation_map').offsetLeft ;
			var offsetWidth = document.getElementById('sitepage_map_container').offsetWidth;
			var actualRightPostion = window.innerWidth - (elementStartY + offsetWidth);

			function setMapContent () {

				if (!document.getElementById('seaocore_browse_list')) {
					return;
				}
				var element=document.getElementById("sitepage_map_container");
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
				var elementPostionStartX = document.getElementById('sitepage_map_container').offsetLeft ;
				var elementPostionEndY = elementPostionStartY + document.getElementById('seaocore_browse_list').offsetHeight - element.offsetHeight;

				if( ((elementPostionEndY) < document.body.scrollTop)) {
					if(element.classList.contains('absolute'))
						element.classList.remove('absolute');
					if(element.classList.contains('fixed'))
						element.classList.remove('fixed');
					if(!element.classList.contains('bottom'))
						element.classList.add('bottom');
				} else if(((elementPostionStartY)  < document.body.scrollTop)) {

					if(element.classList.contains('absolute'))
						element.classList.remove('absolute');
					if(!element.classList.contains('fixed'))
						element.classList.add('fixed');
					if(element.classList.contains('bottom'))
						element.classList.remove('bottom');
						element.style.right = actualRightPostion;
						element.style.width = offsetWidth;
				} else if(!element.classList.contains('absolute')) {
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
			  document.getElementById('sitepagelocation_browse_map_canvas').style.height = '400px';
				document.getElementById("largemap").style.display = "none";
				document.getElementById("smallmap").style.display = "block";
				if(!document.getElementById('sitepage_map_container').classList.contains('sitepage_map_container_exp'))
					document.getElementById('sitepage_map_container').classList.add('sitepage_map_container_exp');
			} else {
			document.getElementById('sitepagelocation_browse_map_canvas').style.height = offsetWidth;
				document.getElementById("largemap").style.display = "block";
				document.getElementById("smallmap").style.display = "none";
				if(document.getElementById('sitepage_map_container').classList.contains('sitepage_map_container_exp'))
					document.getElementById('sitepage_map_container').classList.remove('sitepage_map_container_exp');
				
			}
			setMapContent();
			google.maps.event.trigger(map, 'resize');
		}
		function owner(thisobj) {
			var Obj_Url = thisobj.href ;
			Smoothbox.open(Obj_Url);
		}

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
	    } else {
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
	      center: new google.maps.LatLng(<?php echo $latitude ?>,<?php echo $longitude ?>),
	      //  mapTypeControl: true,
	      // mapTypeControlOptions: {style: google.maps.MapTypeControlStyle.DROPDOWN_MENU},
	      navigationControl: true,
	      mapTypeId: google.maps.MapTypeId.ROADMAP
	    }
	    
	    map = new google.maps.Map(document.getElementById("sitepagelocation_browse_map_canvas"),
	    myOptions);

	    google.maps.event.addListener(map, 'click', function() {
	      <?php if( $this->enableLocation && $this->paginator->count() > 0): ?>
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
			//backgroundClassName: 'sitetag_checkin_map_tip',
			arrowStyle: 0
		});

		function jsonToQueryString(json) {
		  return Object.keys(json).map(function(key) {
		    return encodeURIComponent(key) + '=' +
		      encodeURIComponent(json[key]);
		    }).join('&');   
		 }

	</script>

	<style type="text/css">
	  #sitepagelocation_browse_map_canvas {
	    width: 100% !important;
	    height: 400px;
	    float: left;
	  }
	  #sitepagelocation_browse_map_canvas > div{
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
		<?php if (engine_count($this->locations) > 0) : ?>

			<?php foreach ($this->locations as $location) : ?>

				// obtain the attribues of each marker
				var lat = <?php echo $location->latitude ?>;
				var lng =<?php echo $location->longitude  ?>;
				var point = new google.maps.LatLng(lat,lng);
				var page_id = <?php echo $this->sitepage[$location->page_id]->page_id  ?>;
				<?php if(!empty ($enableBouce)):?>
				var sponsored = <?php echo $this->sitepage[$location->page_id]->sponsored ?>
				<?php else:?>
				var sponsored =0;
				<?php endif; ?>
				// create the marker

				<?php $page_id = $this->sitepage[$location->page_id]->page_id; ?>
				var contentString = 
				'<div id="content">' +
					'<div id="siteNotice"></div>' + 
					'<ul class="sitepages_locationdetails">' + 
						'<li>' +
							'<div class="sitepages_locationdetails_info_title">'+
								'<a href="<?php echo $this->url(array('page_url' => Engine_Api::_()->sitepage()->getPageUrl($page_id)), 'sitepage_entry_view', true) ?>">'+"<?php echo  $this->string()->escapeJavascript($this->sitepage[$location->page_id]->getTitle()); ?>"+'</a>'+
								'<div class="fright">'+
									'<span >'+
										<?php if ($this->sitepage[$location->page_id]->featured == 1): ?>
											'<?php echo $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Sitepage/externals/images/sitepage_goldmedal1.gif', '', array('class' => 'icon', 'title' =>  $this->string()->escapeJavascript($this->translate('Featured')))) ?>' +
										<?php endif; ?>
									'</span>'+
									'<span>'+
										<?php if ($this->sitepage[$location->page_id]->sponsored == 1): ?>
											'<?php echo $this->htmlImage($this->layout()->staticBaseUrl . 'application/modules/Sitepage/externals/images/sponsored.png', '', array('class' => 'icon', 'title' =>  $this->string()->escapeJavascript($this->translate('Sponsored')))) ?>' +
										<?php endif; ?>
									'</span>'+
								'</div>'+
								'<div class="clr"></div>'+
							'</div>'+

							'<div class="sitepages_locationdetails_photo" >'+
								'<?php echo $this->htmlLink(Engine_Api::_()->sitepage()->getHref($this->sitepage[$location->page_id]->page_id, $this->sitepage[$location->page_id]->owner_id,$this->sitepage[$location->page_id]->getSlug()), $this->itemPhoto($this->sitepage[$location->page_id], 'thumb.icon')) ?>'+
							'</div>'+

							'<div class="sitepages_locationdetails_info">'+
								<?php if ($this->ratngShow): ?>
									<?php if (($this->sitepage[$location->page_id]->rating > 0)): ?>
										'<span class="clr">'+
											<?php for ($x = 1; $x <= $this->sitepage[$location->page_id]->rating; $x++): ?>
												'<span class="rating_star_generic rating_star"></span>'+
											<?php endfor; ?>
											<?php if ((round($this->sitepage[$location->page_id]->rating) - $this->sitepage[$location->page_id]->rating) > 0): ?>
												'<span class="rating_star_generic rating_star_half"></span>'+
											<?php endif; ?>
										'</span>'+
									<?php endif; ?>
								<?php endif; ?>
								'<div class="sitepages_locationdetails_info_date">'+
									"<?php  $this->translate("Location: "); echo $this->string()->escapeJavascript($location->location); ?> "+
								'</div>'+
							'</div>'+
							'<div class="clr"></div>'+
						'</li>' +
					'</ul>'+
				'</div>';

				var marker = createMarker(point,sponsored,contentString,"<?php echo str_replace('"',' ',$this->sitepage[$location->page_id]->getTitle()); ?>", page_id);

			<?php endforeach; ?>

			document.getElementById('sitepage_map_container').style.display = 'block';
			google.maps.event.trigger(map, 'resize');
		<?php else: ?>
			document.getElementById('sitepage_map_container').style.display = 'none';
		<?php endif; ?>
		//  markerClusterer = new MarkerClusterer(map, gmarkers, {
		//  });
		<?php if (engine_count($this->locations) > 0): ?>
			setMapCenterZoomPoint(<?php echo json_encode(Engine_Api::_()->seaocore()->getProfileMapBounds($this->locations));?>,map);
		<?php endif; ?>

		   scriptJquery('.un_location_sitepage').on('mouseover',function(event) {
		    infoBubbles.close();
		    });
	}
</script>