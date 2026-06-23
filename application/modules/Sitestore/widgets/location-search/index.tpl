<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<?php 
include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/common_style_css.tpl';
?>
<?php
//if(empty($this->sitestore_post)){return;}
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array(
        //'topLevelId' => (int) @$this->topLevelId,
        //'topLevelValue' => (int) @$this->topLevelValue
))
?>
<?php if( $this->form ): ?>
  <div class="global_form_box sitestore_advanced_search_form">
    <?php echo $this->form->render($this) ?>
  </div>
  <div class="" id="store_location_pops_loding_image" style="display: none;">
	<img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' />
	<?php //echo $this->translate("Loading ...") ?>
</div>
<?php endif ?>

<script type="text/javascript">
  var flag = '<?php echo $this->advanced_search; ?>';
  var mapGetDirection;
  var myLatlng;
	window.addEventListener('DOMContentLoaded', function() {
	
	  if(document.getElementById('sitestore_location').value == '') {
			submiForm();
		}
		
		if (scriptJquery('.browse-separator-wrapper').length){
			scriptJquery('.browse-separator-wrapper').css("display",'none');
		}
	
	  scriptJquery('#store_location_pops_loding_image').after(scriptJquery('#done-element'));
		new google.maps.places.Autocomplete(document.getElementById('sitestore_location'));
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

			mapGetDirection = new google.maps.Map(document.getElementById("sitestore_location_map_none"), myOptions);
    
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
           
              document.getElementById('sitestore_location').value = (results[index].vicinity) ? results[index].vicinity :'';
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
          document.getElementById('sitestore_location').value = location;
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

		advancedSearchSitestores(flag);
		
	});

	function submiForm() { 
	
  	if (document.getElementById('category_id').options[document.getElementById('category_id').selectedIndex].value == 0) { 
			document.getElementById('category').value = 0;
		}
		var  formElements = document.getElementById('filter_form');
		var url = en4.core.baseUrl + 'widget/index/mod/sitestore/name/browselocation-sitestore'; 
		var parms = scriptJquery(formElements).serialize(); 

		var param = (parms ? parms + '&' : '') + 'is_ajax=1&format=html';
		document.getElementById('store_location_pops_loding_image').style.display ='';
		en4.core.request.send(scriptJquery.ajax({
			method : 'post',
			'url' : url,
			'data' : param,
			success : function(responseHTML) {
				document.getElementById('store_location_pops_loding_image').style.display ='none';
				scriptJquery('#sitestore_map_container_topbar').css( 'display', 'block' );                                             
				scriptJquery('#sitestore_location_map_anchor').parent().html(responseHTML);
				setMarker();
			  en4.core.runonce.trigger();
				scriptJquery('#sitestore_map_container').css( 'visibility', 'visible' );                                             
				if (scriptJquery('#seaocore_browse_list').length)                                                  {
					var elementStartY = scriptJquery('#sitestorelocation_map').get(0).offsetLeft ;
					var offsetWidth = scriptJquery('#sitestore_map_container').get(0).offsetWidth;
					var actualRightPostion = window.innerWidth - (elementStartY + offsetWidth);
				}
			}
		}), {
         "force":true
    });
	}

	function locationStore() {
		var  sitestore_location = document.getElementById('sitestore_location');
		
// 		if (document.getElementById('sitestore_location').value) {
// 			document.getElementById('sitestore_location') = 0; 
// 	  }
	  
		if (document.getElementById('Latitude').value) {
			document.getElementById('Latitude').value = 0;
		}
		
		if(document.getElementById('Longitude').value) {
			document.getElementById('Longitude').value = 0;
		}
	}
	
	function locationSearch() {

	  var  formElements = document.getElementById('filter_form');
    // formElements.addEventListener('submit', function(event) { 
      // event.stopPropagation();
      submiForm();
    // });
    return true;
  }

	function advancedSearchSitestores() {
	
		if (flag == 0) {
		  if (scriptJquery('#fieldset-grp2').length)                                                 
				scriptJquery('#fieldset-grp2').css( 'display', 'none' );                                             
				
			if (scriptJquery('#fieldset-grp1').length)                                                 
				scriptJquery('#fieldset-grp1').css( 'display', 'none' );                                             
				
			flag = 1;
			scriptJquery('#advanced_search').val(0);
			if (scriptJquery('#sitestore_street').length)                                                 
			scriptJquery('#sitestore_street').val('');
// 			if (scriptJquery('#sitestore_postalcode').length)                                                 
// 			scriptJquery('#sitestore_postalcode').value = '';
			if (scriptJquery('#sitestore_country').length)                                                 
			scriptJquery('#sitestore_country').val('');
			if (scriptJquery('#sitestore_state').length)                                                 
			scriptJquery('#sitestore_state').val('');
			if (scriptJquery('#sitestore_city').length)                                                 
			scriptJquery('#sitestore_city').val('');
			if (scriptJquery('#profile_type').length)                                                 
			scriptJquery('#profile_type').val('');
			changeFields(scriptJquery('#profile_type'));
			if (scriptJquery('#orderby').length)                                                 
			scriptJquery('#orderby').val('');
			if (scriptJquery('#category_id').length)                                                 
			scriptJquery('#category_id').val(0);

		} else {
		  if (scriptJquery('#fieldset-grp2').length)                                                 
				scriptJquery('#fieldset-grp2').css( 'display', 'block' );                                             
				
			if (scriptJquery('#fieldset-grp1').length)                                                 
				scriptJquery('#fieldset-grp1').css( 'display', 'block' );                                             
				
			flag = 0;
			scriptJquery('#advanced_search').val(1);
		}
  }
</script>

<?php //$row = Engine_Api::_()->getDbTable('searchformsetting', 'seaocore')->getFieldsOptions('sitestore', 'category_id');
//if(!empty($row->display)):
?>
<script type="text/javascript">
  var form;

  var location_subcategoryies = function(category_id, sub, subcatname, subsubcat) {

	  if(scriptJquery('#filter_form').length) {
	    form=document.getElementById('filter_form');
	  } else if(scriptJquery('#filter_form_category').length)                                                 {
			form=document.getElementById('filter_form_category');
		}

    if(scriptJquery('#category_id').length &&form.elements['category_id']){
      form.elements['category_id'].value = '<?php echo $this->category_id;?>';
    }

    if(scriptJquery('#subcategory_id').length && form.elements['subcategory_id']){
      form.elements['subcategory_id'].value = '<?php echo $this->subcategory_id;?>';
    }

    if(scriptJquery('#subsubcategory_id').length && form.elements['subsubcategory_id']){
      form.elements['subsubcategory_id'].value = '<?php echo $this->subsubcategory_id;?>';
    }
    
    if(category_id != '' && form.elements['category_id']){
      form.elements['category_id'].value = category_id;
    }

    if(category_id != 0) {
      if(sub == '') {
				sub=0;
				subsubcat = 0;
      }
      changesubcategory(sub, subsubcat, subcatname);
    }

  	var url = '<?php echo $this->url(array('action' => 'subcategory'), 'sitestore_general', true);?>';
    en4.core.request.send(scriptJquery.ajax({      	
      url : url,
      dataType : 'json',
      data : {
        format : 'json',
        category_id_temp : category_id
      },
      success : function(responseJSON) {
      	clear('subcategory_id');
        var  subcatss = responseJSON.subcats;        
        addOption(scriptJquery('#subcategory_id')[0]," ", '0');
        for (i=0; i< subcatss.length; i++) {
          addOption(scriptJquery('#subcategory_id')[0], subcatss[i]['category_name'], subcatss[i]['category_id']);  
          //scriptJquery('#subcategory_id').value = sub;
          //form.elements['subcategory'].value = sub;
        	form.elements['categoryname'].value = subcatss[i]['categoryname_temp'];
          form.elements['category'].value = category_id;
          form.elements['subcategory_id'].value = sub;
          //form.elements['subcategory'].value = sub;
//           if(form.elements['subsubcategory'])
//           form.elements['subsubcategory'].value = subsubcat;
//           if(form.elements['subsubcategory_id'])
//           form.elements['subsubcategory_id'].value = subsubcat;
        }

        if(subcatss.length == 0) {
	      	form.elements['categoryname'].value = 0;
        }

        if(category_id == 0) {
          clear('subcategory_id');
          clear('subsubcategory_id');
          scriptJquery('#subcategory_id').css( 'display', 'none' );                                             
          scriptJquery('#subcategory_id-label').css( 'display', 'none' );                                             
          scriptJquery('#subsubcategory_id').css( 'display', 'none' );                                             
          scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );                                             
        }
      }
    }));
  };

  function clear(ddName) {
    for (var i = (document.getElementById(ddName).options.length-1); i >= 0; i--) {
      document.getElementById(ddName).options[ i ]=null; 	      
    }
  }

  function addOption(selectbox,text,value ) {
    var optn = document.createElement("OPTION");
    optn.text = text;
    optn.value = value;

    if(optn.text != '' && optn.value != '') {
      scriptJquery('#subcategory_id').css( 'display', 'inline-block' );                                            
      scriptJquery('#subcategory_id-label').css( 'display', 'inline-block' );                                            
      selectbox.options.add(optn);
    }
    else {
      scriptJquery('#subcategory_id').css( 'display', 'none' );                                             
      scriptJquery('#subcategory_id-label').css( 'display', 'none' );                                             
      selectbox.options.add(optn);
    }
  }
  
	var changesubcategory = function(subcatid, subsubcat, subcatname) {
	
		var url = '<?php echo $this->url(array('action' => 'subsubcategory'), 'sitestore_general', true);?>';
		var request = scriptJquery.ajax({
			url : url,
			data : {
				format : 'json',
				subcategory_id_temp : subcatid
			},
			success : function(responseJSON) {
				clear('subsubcategory_id');
				var  subsubcatss = responseJSON.subsubcats;
				addSubOption(scriptJquery('#subsubcategory_id')[0]," ", '0');
				for (i=0; i< subsubcatss.length; i++) {
					addSubOption(scriptJquery('#subsubcategory_id')[0], subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
					if(form.elements['subsubcategory_id'])
					form.elements['subsubcategory_id'].value = subsubcat;
					if(form.elements['subsubcategory'])
					form.elements['subsubcategory'].value = subsubcat;
					if(scriptJquery('#subsubcategory_id').length){
						scriptJquery('#subsubcategory_id').val(subsubcat);
					}
				}
				form.elements['subcategory'].value = subcatid;
				form.elements['subcategoryname'].value = subcatname;

				if(subcatid == 0) {
					clear('subsubcategory_id');
					if(scriptJquery('#subsubcategory_id-label').length)                                                 
					scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );                                             
				}
			}
		});
		// request.send();
	};

	function addSubOption(selectbox,text,value ) {
		var optn = document.createElement("OPTION");
		optn.text = text;
		optn.value = value;
		
		if(optn.text != '' && optn.value != '') {
			scriptJquery('#subsubcategory_id').css( 'display', 'block' );                                             
				if(scriptJquery('#subsubcategory_id-wrapper').length)scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'inline-block' );                                            
				if(scriptJquery('#subsubcategory_id-label').length)scriptJquery('#subsubcategory_id-label').css( 'display', 'inline-block' );                                            
			selectbox.options.add(optn);
		} 
		else {
			scriptJquery('#subsubcategory_id').css( 'display', 'none' );                                             
				if(scriptJquery('#subsubcategory_id-wrapper').length)scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'none' );                                             
				if(scriptJquery('#subsubcategory_id-label').length)scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );                                             
			selectbox.options.add(optn);
		}
	}

  var cat = '<?php echo $this->category_id ?>';

  if(cat != '') {
    var sub = '<?php echo $this->subcategory_id; ?>';
    var subcatname = '<?php echo $this->subcategory_name; ?>';
    var subsubcat = '<?php echo $this->subsubcategory_id; ?>';

    location_subcategoryies(cat, sub, subcatname,subsubcat);
  }
</script>

<?php //endif;?>
<div id="sitestore_location_map_none" style="display: none;"></div>

<script type="text/javascript">
</script>
