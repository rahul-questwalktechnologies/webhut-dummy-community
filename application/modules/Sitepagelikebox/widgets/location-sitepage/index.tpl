<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagelikebox
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-10-10 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
  $this->headLink()
  	->prependStylesheet($this->layout()->staticBaseUrl.'application/modules/Sitepage/externals/styles/sitepage-tooltip.css');
?>
<script type="text/javascript">

  var contentinformtion;
  var page_showtitle;
  var globalContentElement = en4.seaocore.getDomElements('content');
  if(contentinformtion == 0) {
		if(scriptJquery('#'+globalContentElement).find('.layout_activity_feed').length) {
			scriptJquery('#'+globalContentElement).find('.layout_activity_feed').css('display','none');
		}
		if(scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').length) {
			scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').css('display','none');
		}
		if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').length) {
			scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').css('display','none');
		}

		if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').length) {
			scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').css('display','none');
		}
  }
</script>

<?php
//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>

<?php $sitepage=$this->sitepage;  ?>
<script type="text/javascript">
  var myLatlng;
  function initialize() {
    var myLatlng = new google.maps.LatLng(<?php echo $this->location->latitude; ?>,<?php echo $this->location->longitude; ?>);
    var myOptions = {
      zoom: <?php echo $this->location->zoom; ?> ,
      center: myLatlng,
      navigationControl: true,
      mapTypeId: google.maps.MapTypeId.ROADMAP
    }

    var map = new google.maps.Map(document.getElementById("map_canvas"), myOptions);

    var contentString = '<div id="content">'+
      '<div id="siteNotice">'+
      '</div>'+''+
				'<div class="splb_mtt">'+
		    	"<?php echo $this->string()->escapeJavascript($sitepage->getTitle())?>"+
	      '</div>'+
				'<div class="splb_mtl">'+
					"<?php echo $this->string()->escapeJavascript( $this->location->location); ?>"+
		     '</div>'+
      '</div>';


    var infowindow = new google.maps.InfoWindow({
      content: contentString ,
      size: new google.maps.Size(250,50)
    });

    var marker = new google.maps.Marker({
      position: myLatlng,
      map: map,
      title: "<?php echo str_replace('"', ' ',$sitepage->getTitle())?>"
    });
    google.maps.event.addListener(marker, 'click', function() {
      infowindow.open(map,marker);
    });


    scriptJquery('#map_likebox_active').on('click', function() {  
      google.maps.event.trigger(map, 'resize');
      map.setZoom(<?php echo $this->location->zoom; ?> );
      map.setCenter(myLatlng);
    });
  

    google.maps.event.addListener(map, 'click', function() {
      infowindow.close();
			google.maps.event.trigger(map, 'resize');
      map.setZoom(<?php echo $this->location->zoom; ?> );
      map.setCenter(myLatlng);
    });


  }

</script>
<div id="map_canvas"></div>


<style type="text/css">
  #map_canvas {
    width: 100%;
    height: 300px;
    margin:0 auto;
  }
  #map_canvas > div{
    position: static !important;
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
<script type="text/javascript">
  window.addEventListener('DOMContentLoaded',function(){
    initialize();
  });
</script>


	<script type="text/javascript">
	 //prev_tab_id = '<?php //echo $this->content_id; ?>';
	 scriptJquery('.tab_<?php echo $this->identity_temp; ?>').on('click', function()
	 {
	    if(page_showtitle != 0) {
	    	if(scriptJquery('#profile_status').length) {
			  	scriptJquery('#profile_status').html("<h2><?php echo $this->string()->escapeJavascript($this->sitepage->getTitle())?><?php echo $this->translate(' &raquo; Map ');?></h2>");
	    	}
				if(scriptJquery('#layout_map').length) {
				  scriptJquery('#layout_map').css('display','block');
				}
	  	}
	  	if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_photorecent_sitepage').length) {
				scriptJquery('#'+globalContentElement).find('.layout_sitepage_photorecent_sitepage').css('display','none');
			}
	    if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').length) {
					 scriptJquery('#'+globalContentElement).find('.layout_sitepage_location_sitepage').css('display','block');
			}
			if(scriptJquery('#'+globalContentElement).find('.layout_activity_feed').length) {
				scriptJquery('#'+globalContentElement).find('.layout_activity_feed').css('display','none');
			}
			if(scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').length) {
				scriptJquery('#'+globalContentElement).find('.layout_core_profile_links').css('display','none');
			}
			if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').length) {
				scriptJquery('#'+globalContentElement).find('.layout_sitepage_info_sitepage').css('display','none');
			}
			if(scriptJquery('#'+globalContentElement).find('.layout_sitepage_overview_sitepage').length) {
				scriptJquery('#'+globalContentElement).find('.layout_sitepage_overview_sitepage').css('display','none');
		  }
	  	scriptJquery('#'+'id_' + <?php echo $this->content_id ?>).css('display', "block");
	    if (document.getElementById('id_' + prev_tab_id) != null && prev_tab_id != 0 && prev_tab_id != '<?php echo $this->content_id; ?>') {
	      scriptJquery('#'+globalContentElement).find('.'+ prev_tab_class).css('display','none');
	    }
	    prev_tab_id = '<?php echo $this->content_id; ?>';
	  	prev_tab_class = 'layout_sitepage_location_sitepage';

	    if(page_showtitle == 1 ) {
				setLeftLayoutForPage(); 
	    } else if(page_showtitle == 0 ) {
			    if (scriptJquery('.layout_left').length){
			      scriptJquery('.layout_left').css('display', 'none');
			      if(scriptJquery('#thumb_icon').length) {
			       scriptJquery('#thumb_icon').css('display','block');
			      }
			    }		
				  if (scriptJquery('.layout_right').length){
		      scriptJquery('.layout_right').css('display', 'none');
		      if(scriptJquery('#thumb_icon').length) {
		       scriptJquery('#thumb_icon').css('display','block');
		      }
	   	 	}
	    }
	  });
	</script>