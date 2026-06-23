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
//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<?php 
include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/common_style_css.tpl';
?>
<?php
//if(empty($this->sitepage_post)){return;}
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array(
        //'topLevelId' => (int) @$this->topLevelId,
        //'topLevelValue' => (int) @$this->topLevelValue
))
?>
<?php if( $this->form ): ?>
  <div class="global_form_box sitepage_advanced_search_form">
    <?php echo $this->form->render($this) ?>
  </div>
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
		
		if (scriptJquery('.browse-separator-wrapper').length) {
			scriptJquery('.browse-separator-wrapper').css("display",'none');
		}
	
	  scriptJquery('#page_location_pops_loding_image').after(scriptJquery('#done-element'));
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

			mapGetDirection = new google.maps.Map(document.getElementById("sitepage_location_map_none"), myOptions);
    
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

		advancedSearchSitepages(flag);

	  setTimeout(() => {
		  if(document.getElementById('sitepage_location')) {
				if(document.getElementById('sitepage_location').value == '') {
					submiForm();
				} 
			} else {
				submiForm();
			}
		}, 1000);

		
	});

  function jsonToQueryString(json) {
    return Object.keys(json).map(function(key) {
      return encodeURIComponent(key) + '=' +
        encodeURIComponent(json[key]);
      }).join('&');   
   }

	function submiForm() {
		if (document.getElementById('category_id')) {
			if (document.getElementById('category_id').options[document.getElementById('category_id').selectedIndex].value == 0) { 
				document.getElementById('category').value = 0;
			}
		}
		var  formElements = scriptJquery('#filter_form');
		var url = en4.core.baseUrl + 'widget/index/mod/sitepage/name/browselocation-sitepage'; 

		var data = {};
    scriptJquery('#filter_form').serializeArray().forEach((item)=>{
      data[item.name] = item.value;
    }); 

		var parms = jsonToQueryString(JSON.parse(JSON.stringify(data)))

		var param = (parms ? parms + '&' : '') + 'is_ajax=1&format=html';
		document.getElementById('page_location_pops_loding_image').style.display ='';
		en4.core.request.send(scriptJquery.ajax({
			method : 'POST',
			dataType : 'html',
			'url' : url,
			'data' : param,
			success : function(responseHTML) {
				document.getElementById('page_location_pops_loding_image').style.display ='none';
				document.getElementById('sitepage_map_container_topbar').style.display ='block';
				var r = scriptJquery(responseHTML);
				scriptJquery('#sitepage_browselocation_w_mapped_data').html( r.html() );
				//scriptJquery('#sitepage_location_map_anchor').parent().html(responseHTML);
				setMarker();
			  en4.core.runonce.trigger();
				document.getElementById('sitepage_map_container').style.visibility = 'visible';
				if (document.getElementById('seaocore_browse_list')) {
					var elementStartY = document.getElementById('sitepagelocation_map').offsetLeft ;
					var offsetWidth = document.getElementById('sitepage_map_container').offsetWidth;
					var actualRightPostion = window.innerWidth - (elementStartY + offsetWidth);
				}
			}
		}), {
         "force":true
    });
	}

	function locationPage() {
		var  sitepage_location = document.getElementById('sitepage_location');
		
// 		if (document.getElementById('sitepage_location').value) {
// 			document.getElementById('sitepage_location') = 0; 
// 	  }
	  
		if (document.getElementById('Latitude').value) {
			document.getElementById('Latitude').value = 0;
		}
		
		if(document.getElementById('Longitude').value) {
			document.getElementById('Longitude').value = 0;
		}
	}
	
	function locationSearch() {
    submiForm();
	  // var  formElements = scriptJquery('#filter_form');
    // formElements.on('submit', function(event) { 
    //   event.preventDefault();
    //   event.stopPropagation();
    //   submiForm();
    // });
  }

	function advancedSearchSitepages() {
	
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
			changeFields(document.getElementById('profile_type'));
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

<?php //$row = Engine_Api::_()->getDbTable('searchformsetting', 'seaocore')->getFieldsOptions('sitepage', 'category_id');
//if(!empty($row->display)):
?>
<script type="text/javascript">
    
	var getProfileType = function(category_id) {
		var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('profilemaps', 'sitepage')->getMapping()); ?>;
		for(i = 0; i < mapping.length; i++) {
			if(mapping[i].category_id == category_id)
				return mapping[i].profile_type;
		}
		return 0;
	}        
    
  var form;

  var location_subcategoryies = function(category_id, sub, subcatname, subsubcat) {

	  if(document.getElementById('filter_form')) {
	    form=document.getElementById('filter_form');
	  } else if(document.getElementById('filter_form_category')){
			form=document.getElementById('filter_form_category');
		}

    if(document.getElementById('category_id') && form.elements['category_id']){
      form.elements['category_id'].value = '<?php echo $this->category_id;?>';
    }

    if(document.getElementById('subcategory_id') && form.elements['subcategory_id']){
      form.elements['subcategory_id'].value = '<?php echo $this->subcategory_id;?>';
    }

    if(document.getElementById('subsubcategory_id') && form.elements['subsubcategory_id']){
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

  	var url = '<?php echo $this->url(array('action' => 'subcategory'), 'sitepage_general', true);?>';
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
        addOption(document.getElementById('subcategory_id')," ", '0');
        for (i=0; i< subcatss.length; i++) {
          addOption(document.getElementById('subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);  
          //document.getElementById('subcategory_id').value = sub;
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
          document.getElementById('subcategory_id').style.display = 'none';
          document.getElementById('subcategory_id-label').style.display = 'none';
          document.getElementById('subsubcategory_id').style.display = 'none';
          document.getElementById('subsubcategory_id-label').style.display = 'none';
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
      document.getElementById('subcategory_id').style.display = 'inline-block';
      document.getElementById('subcategory_id-label').style.display = 'inline-block';
      selectbox.options.add(optn);
    }
    else {
      document.getElementById('subcategory_id').style.display = 'none';
      document.getElementById('subcategory_id-label').style.display = 'none';
      selectbox.options.add(optn);
    }
  }
  
	var changesubcategory = function(subcatid, subsubcat, subcatname) {
	
		var url = '<?php echo $this->url(array('action' => 'subsubcategory'), 'sitepage_general', true);?>';
		var request = scriptJquery.ajax({
			url : url,
			dataType : 'json',
			data : {
				format : 'json',
				subcategory_id_temp : subcatid
			},
			success : function(responseJSON) {
				clear('subsubcategory_id');
				var  subsubcatss = responseJSON.subsubcats;
				addSubOption(document.getElementById('subsubcategory_id')," ", '0');
				for (i=0; i< subsubcatss.length; i++) {
					addSubOption(document.getElementById('subsubcategory_id'), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
					if(form.elements['subsubcategory_id'])
					form.elements['subsubcategory_id'].value = subsubcat;
					if(form.elements['subsubcategory'])
					form.elements['subsubcategory'].value = subsubcat;
					if(document.getElementById('subsubcategory_id')) {
						document.getElementById('subsubcategory_id').value = subsubcat;
					}
				}
				form.elements['subcategory'].value = subcatid;
				form.elements['subcategoryname'].value = subcatname;

				if(subcatid == 0) {
					clear('subsubcategory_id');
					if(document.getElementById('subsubcategory_id-label'))
					document.getElementById('subsubcategory_id-label').style.display = 'none';
				}
			}
		});
		en4.core.request.send(request);
	};

	function addSubOption(selectbox,text,value ) {
		var optn = document.createElement("OPTION");
		optn.text = text;
		optn.value = value;
		
		if(optn.text != '' && optn.value != '') {
			document.getElementById('subsubcategory_id').style.display = 'block';
				if(document.getElementById('subsubcategory_id-wrapper'))
				document.getElementById('subsubcategory_id-wrapper').style.display = 'inline-block';
				if(document.getElementById('subsubcategory_id-label'))
				document.getElementById('subsubcategory_id-label').style.display = 'inline-block';
			selectbox.options.add(optn);
		} 
		else {
			document.getElementById('subsubcategory_id').style.display = 'none';
				if(document.getElementById('subsubcategory_id-wrapper'))
				document.getElementById('subsubcategory_id-wrapper').style.display = 'none';
				if(document.getElementById('subsubcategory_id-label'))
				document.getElementById('subsubcategory_id-label').style.display = 'none';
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
<div id="sitepage_location_map_none" style="display: none;"></div>

<script type="text/javascript">
</script>
