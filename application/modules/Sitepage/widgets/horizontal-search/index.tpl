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
<?php if ($this->form): ?>
  <?php echo $this->form->setAttrib('class', 'global_form_box sitepage_advanced_search_form horizontal_search_' . $this->identity)->render($this) ?>
  <div class="" id="page_location_pops_loding_image" style="display: none;">
    <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' />
    <?php //echo $this->translate("Loading ...")  ?>
  </div>
<?php endif ?>

<script type="text/javascript">
  var flag = '<?php echo $this->advanced_search; ?>';
  var mapGetDirection;
  var myLatlng;
  window.addEventListener('DOMContentLoaded', function() {
	
    //	  if(document.getElementById('sitepage_location').value == '') {
    //			submiForm();
    //		}
		
    if (scriptJquery('.browse-separator-wrapper').length) {
      scriptJquery('.browse-separator-wrapper').css("display",'none');
    }
	
    if(document.getElementById('sitepage_location'))
      new google.maps.places.Autocomplete(document.getElementById('sitepage_location'));
    advancedSearchSitepages(flag);
    scriptJquery('.<?php echo 'horizontal_search_' . $this->identity ?>').on('submit',function(event){
	  if(document.getElementById('sitepage_location') && !scriptJquery('#sitepage_location').attr('placeholder')  && document.getElementById('sitepage_location').value == "<?php echo $this->string()->escapeJavascript($this->translate('Enter a location'))?>"){
        document.getElementById('sitepage_location').value ='';
      }
      var formElements = scriptJquery(event.target).find('li');
      formElements.each( function(i, el) {
        var field_style = el.style.display;
        if(field_style == 'none') {
          scriptJquery(el).remove();
        }
      });
    });
		
  });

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
	if (document.getElementById('category'))
	  document.getElementById('category').value = 0;
	if (document.getElementById('categoryname'))
	  document.getElementById('categoryname').value = '';


    } else {
      if (document.getElementById('fieldset-grp2'))
        document.getElementById('fieldset-grp2').style.display = 'block';
				
      if (document.getElementById('fieldset-grp1'))
        document.getElementById('fieldset-grp1').style.display = 'block';
				
      flag = 0;
      document.getElementById('advanced_search').value = 1;
    }
  }

  var form;

  var location_subcategoryies = function(category_id, sub, subcatname, subsubcat) {

    if(document.getElementById('filter_form')) {
      form=document.getElementById('filter_form');
    } else if(document.getElementById('filter_form_category')){
      form=document.getElementById('filter_form_category');
    }

    if(document.getElementById('category_id') && form.elements['category_id']){
      form.elements['category_id'].value = '<?php echo $this->category_id; ?>';
    }

    if(document.getElementById('subcategory_id') && form.elements['subcategory_id']){
      form.elements['subcategory_id'].value = '<?php echo $this->subcategory_id; ?>';
    }

    if(document.getElementById('subsubcategory_id') && form.elements['subsubcategory_id']){
      form.elements['subsubcategory_id'].value = '<?php echo $this->subsubcategory_id; ?>';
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

    var url = '<?php echo $this->url(array('action' => 'subcategory'), 'sitepage_general', true); ?>';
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
          form.elements['categoryname'].value = subcatss[i]['categoryname_temp'];
          form.elements['category'].value = category_id;
          form.elements['subcategory_id'].value = sub;
        }

        if(subcatss.length == 0) {
          form.elements['categoryname'].value = 0;
        }

        if(category_id == 0) {
          clear('subcategory_id');
          clear('subsubcategory_id');
	        if (form.elements['categoryname'])
            form.elements['categoryname'].value = 0;
          if (form.elements['category'])
            form.elements['category'].value = category_id;
          if (form.elements['subcategory_id'])
            form.elements['subcategory_id'].value = sub;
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
	
    var url = '<?php echo $this->url(array('action' => 'subsubcategory'), 'sitepage_general', true); ?>';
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
	  if (form.elements['subsubcategory_id'])
            form.elements['subsubcategory_id'].value = 0;
          if (form.elements['subsubcategory'])
            form.elements['subsubcategory'].value = 0;
          if (document.getElementById('subsubcategory_id')) {
            document.getElementById('subsubcategory_id').value = 0;
          }
        }
      }
    });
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

	var getProfileType = function(category_id) {
		var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('profilemaps', 'sitepage')->getMapping()); ?>;
		for(i = 0; i < mapping.length; i++) {
			if(mapping[i].category_id == category_id)
				return mapping[i].profile_type;
		}
		return 0;
	}        
</script>

<?php
//endif;?>
