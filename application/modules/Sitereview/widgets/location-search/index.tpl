<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php
	$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitereview/externals/styles/style_sitereview.css');
?>

<script type="text/javascript">

  var pageAction =function(page) {
    scriptJquery('#page').val(page);
    scriptJquery('#filter_form').submit();
  }

  var searchSitereviews = function() {
		var formElements = scriptJquery('#filter_form').find('li');
		formElements.each( function(i,el) {
			// var field_style = el.style.display;
      var field_style = scriptJquery(el).css('display');
			if(field_style == 'none') {
				scriptJquery(el).remove();
			}
		});

    // if( Browser.Engine.trident ) {
    //   document.getElementById('filter_form').submit();
    // } else {
      scriptJquery('#filter_form').submit();
   // }
  }
  
  en4.core.runonce.add(function(){
    scriptJquery('#filter_form input[type=text]').each(function(i, f) {
      if (f.value == '' && f.id.match(/\min$/)) {
        new OverText(f, {'textOverride':'min','element':'span'});
      }
      if (f.value == '' && f.id.match(/\max$/)) {
        new OverText(f, {'textOverride':'max','element':'span'});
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
      if(nextEl.attr('class') == 'browse-separator-wrapper' || nextEl.attr('class') == 'browse-range-wrapper') {
        lastSep = nextEl;
        nextEl = false;
      } else {
        allHidden = allHidden && ( nextEl.css('display') == 'none' );
      }
    } while( nextEl );
    if( lastSep ) {
      lastSep.css('display', (allHidden ? 'none' : ''));
    }
  });
</script>
<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array());
?>

<?php if( $this->form ): ?>
  <div class="global_form_box sitereview_advanced_search_form">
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
	
	  scriptJquery('#page_location_pops_loding_image').insertAfter(scriptJquery('#done-element'));
		new google.maps.places.Autocomplete(document.getElementById('location'));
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

			mapGetDirection = new google.maps.Map(document.getElementById("sitereview_location_map_none"), myOptions);
    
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
           
              document.getElementById('location').value = (results[index].vicinity) ? results[index].vicinity :'';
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
          document.getElementById('location').value = location;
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

		advancedSearchLists(flag);

    setTimeout(() => {
      if(document.getElementById('location').value == '') {
        submiForm();
      }
    }, 2000);
		
	});

	function submiForm() {
	
		if (scriptJquery('#category_id').length) {
			if (document.getElementById('category_id').options[document.getElementById('category_id').selectedIndex].value == 0) { 
				document.getElementById('category_id').value = 0;
			}
		}
		var listingtype_id = '<?php echo $this->listingtype_id; ?>';
		var  formElements = scriptJquery('#filter_form');
		var url = en4.core.baseUrl + 'widget/index/mod/sitereview/name/browselocation-sitereview'; 
		var parms = formElements.serialize(); 

		var param = (parms ? parms + '&' : '') + 'is_ajax=1&format=html&listingtype_id=' + listingtype_id;
		document.getElementById('page_location_pops_loding_image').style.display ='';
    var parent_list_location_map_anchor = scriptJquery('#list_location_map_anchor').parent();    
		en4.core.request.send(scriptJquery.ajax({
      dataType:'html',
			method : 'post',
			url : url,
			data : param,
			success : function(responseHTML) {
				document.getElementById('page_location_pops_loding_image').style.display ='none';
				document.getElementById('list_map_container_topbar').style.display ='block';
				parent_list_location_map_anchor.html(responseHTML);
				setMarker();
			  en4.core.runonce.trigger();
				scriptJquery('#list_map_container').css( 'visibility', 'visible' ); 
				if (scriptJquery('#seaocore_browse_list').length) {
					var elementStartY = document.getElementById('listlocation_map').offsetLeft ;
					var offsetWidth = document.getElementById('list_map_container').offsetWidth;
					var actualRightPostion = window.innerWidth - (elementStartY + offsetWidth);
				}
			}
		}), {
         "force":true
    });
	}

	function locationPage() {
		var  list_location = document.getElementById('location');
			  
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
      submiForm();
    });
  }

	function advancedSearchLists() {
	
		if (flag == 0) {
		  if (scriptJquery('#fieldset-grp2').length)
				scriptJquery('#fieldset-grp2').css( 'display', 'none' );
				
			if (scriptJquery('#fieldset-grp1').length)
				scriptJquery('#fieldset-grp1').css( 'display', 'none' );
				
			flag = 1;
			scriptJquery('#advanced_search').val(0);
			if (scriptJquery('#sitereview_street').length)
				scriptJquery('#sitereview_street').val('');
			if (scriptJquery('#sitereview_country').length)
				scriptJquery('#sitereview_country').val('');
			if (scriptJquery('#sitereview_state').length)
				scriptJquery('#sitereview_state').val('');
			if (scriptJquery('#sitereview_city').length)
				scriptJquery('#sitereview_city').val('');
			if (scriptJquery('#profile_type').length)
				scriptJquery('#profile_type').val('');
				changeFields(document.getElementById('profile_type'));
			if (scriptJquery('#orderby').length)
				scriptJquery('#orderby').val('');
			if (scriptJquery('#category_id').length)
				scriptJquery('#category_id').val(0);

		} 
		else {
		  if (scriptJquery('#fieldset-grp2').length)
				scriptJquery('#fieldset-grp2').css( 'display', 'block' );
			if (scriptJquery('#fieldset-grp1').length)
				scriptJquery('#fieldset-grp1').css( 'display', 'block' );
			flag = 0;
			scriptJquery('#advanced_search').val(1);
		}
  }
</script>

<script type="text/javascript">
  
  var profile_type = 0;
  var previous_mapped_level = 0;  
  var sitereview_categories_slug = <?php echo json_encode($this->categories_slug); ?>;
  function showFields(cat_value, cat_level) {
    if(cat_level == 1 || (previous_mapped_level >= cat_level && previous_mapped_level != 1) || (profile_type == null || profile_type == '' || profile_type == 0)) {
      profile_type = getProfileType(cat_value); 
      if(profile_type == 0) { profile_type = ''; } else { previous_mapped_level = cat_level; }
      changeFields(document.getElementById('profile_type'));      
      scriptJquery('#profile_type').val(profile_type);
    }
  }

	var getProfileType = function(category_id) {
		var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'sitereview')->getMapping($this->listingtype_id, 'profile_type')); ?>;
		for(i = 0; i < mapping.length; i++) {
			if(mapping[i].category_id == category_id)
				return mapping[i].profile_type;
		}
		return 0;
	}

 function addOptions(element_value, element_type, element_updated, domready) {

    var element = document.getElementById(element_updated);
    if(domready == 0){
      switch(element_type){    
        case 'cat_dependency':
          scriptJquery('#subcategory_id'+'-wrapper').css( 'display', 'none' );
          clear(document.getElementById('subcategory_id'));
          scriptJquery('#subcategory_id').val(0);
          scriptJquery('#categoryname').val(sitereview_categories_slug[element_value]);
  
        case 'subcat_dependency':
          scriptJquery('#subsubcategory_id'+'-wrapper').css( 'display', 'none' );
          clear(document.getElementById('subsubcategory_id'));
          scriptJquery('#subsubcategory_id').val(0);
          scriptJquery('#subsubcategoryname').val('');
          if(element_type=='subcat_dependency')
            scriptJquery('#subcategoryname').val(sitereview_categories_slug[element_value]);
          else
            scriptJquery('#subcategoryname').val('');
      }
    }
    
    if(element_value <= 0) return;  
   
    var url = '<?php echo $this->url(array('module' => 'sitereview', 'controller' => 'review', 'action' => 'categories'), "default", true); ?>';
    en4.core.request.send(scriptJquery.ajax({    
    dataType:'json',  	
      url : url,
      dataType: 'json',
      data : {
        format : 'json',
        element_value : element_value,
        element_type : element_type
      },

      success : function(responseJSON) {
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
          sitereview_categories_slug[categories[i]['category_id']]=categories[i]['category_slug'];
        }

        if(categories.length  > 0 )
          scriptJquery( '#' + element_updated+'-wrapper').css( 'display', 'block' );
        else
          scriptJquery( '#' + element_updated+'-wrapper').css( 'display', 'none' );
        
        if(domready == 1) {
          var value=0;
          if(element_updated=='category_id'){
            value = search_category_id;
          }else if(element_updated=='subcategory_id'){
            value = search_subcategory_id;
          }else{
            value =search_subsubcategory_id;
          }
          scriptJquery( '#' + element_updated).val(value);
        }

        if (scriptJquery('#subcategory_id-wrapper').length && document.getElementById('category_id-wrapper')) {
          scriptJquery('#subcategory_id-wrapper').insertAfter(document.getElementById('category_id-wrapper'));
        }

        if (scriptJquery('#subsubcategory_id-wrapper').length && document.getElementById('subcategory_id-wrapper')) {
          scriptJquery('#subsubcategory_id-wrapper').insertAfter(document.getElementById('subcategory_id-wrapper'));
        }
      }

    }),{'force':true});
  }

  function clear(element)
  { 
    for (var i = (element.options.length-1); i >= 0; i--)	{
      element.options[ i ] = null;
    }
  }
  
  var search_category_id,search_subcategory_id,search_subsubcategory_id;
  window.addEventListener('DOMContentLoaded', function() {
    
    search_category_id='<?php echo $this->category_id ?>';
   
    if(search_category_id !=0) {
      
      addOptions(search_category_id,'cat_dependency', 'subcategory_id',1);
      
      search_subcategory_id='<?php echo $this->subcategory_id ?>';      
      
      if(search_subcategory_id !=0) {
        search_subsubcategory_id='<?php echo $this->subsubcategory_id ?>';
        addOptions(search_subcategory_id,'subcat_dependency', 'subsubcategory_id',1);
      }
    }   
  });
  
  function show_subcat(cat_id) 
  {		
    if(document.getElementById('subcat_' + cat_id)) {
      if(document.getElementById('subcat_' + cat_id).style.display == 'block') {		
        document.getElementById('subcat_' + cat_id).style.display = 'none';
        document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/bullet-right.png';
      } 
      else if(document.getElementById('subcat_' + cat_id).style.display == '') {			
        document.getElementById('subcat_' + cat_id).style.display = 'none';
        document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/bullet-right.png';
      }
      else {			
        document.getElementById('subcat_' + cat_id).style.display = 'block';
        document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/bullet-bottom.png';
      }		
    }
  }
</script>
<div id="sitereview_location_map_none" style="display: none;"></div>