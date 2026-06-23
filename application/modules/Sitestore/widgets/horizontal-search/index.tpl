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
<?php if ($this->form): ?>
  <?php echo $this->form->setAttrib('class', 'global_form_box sitestore_advanced_search_form horizontal_search_' . $this->identity)->render($this) ?>
  <div class="" id="store_location_pops_loding_image" style="display: none;">
    <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' />
    <?php //echo $this->translate("Loading ...")  ?>
  </div>
<?php endif ?>

<script type="text/javascript">
  var flag = '<?php echo $this->advanced_search; ?>';
  var mapGetDirection;
  var myLatlng;
  window.addEventListener('DOMContentLoaded', function() {
	
    //	  if(document.getElementById('sitestore_location').value == '') {
    //			submiForm();
    //		}
		
    if (scriptJquery('.browse-separator-wrapper')[0]) {
      scriptJquery('.browse-separator-wrapper')[0].css("display",'none');
    }
	
    if(document.getElementById('sitestore_location'))
      new google.maps.places.Autocomplete(document.getElementById('sitestore_location'));
    advancedSearchSitestores(flag);
    scriptJquery('.<?php echo 'horizontal_search_' . $this->identity ?>').on('submit',function(event){
		 if(scriptJquery('#sitestore_location').length &&                                                  !scriptJquery('#sitestore_location').get('placeholder')  && scriptJquery('#sitestore_location').val() == "<?php echo $this->string()->escapeJavascript($this->translate('Enter a location'))?>"){
          scriptJquery('#sitestore_location').val('');
      }
      var formElements = scriptJquery(event.target).find('li');
      formElements.each( function() {
        const el = this;
        var field_style = el.style.display;
        if(field_style == 'none') {
          el.remove();
        }
      });
    });
		
  });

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
  

  function advancedSearchSitestores() {
	
    if (flag == 0) {
      if (scriptJquery('#fieldset-grp2')[0])
        scriptJquery('#fieldset-grp2')[0].style.display = 'none';
				
      if (scriptJquery('#fieldset-grp1')[0])
        scriptJquery('#fieldset-grp1')[0].style.display = 'none';
				
      flag = 1;
      scriptJquery('#advanced_search')[0].value = 0;
      if (scriptJquery('#sitestore_street')[0])
        scriptJquery('#sitestore_street')[0].value = '';
      if (scriptJquery('#sitestore_country')[0])
        scriptJquery('#sitestore_country')[0].value = '';
      if (scriptJquery('#sitestore_state')[0])
        scriptJquery('#sitestore_state')[0].value = '';
      if (scriptJquery('#sitestore_city')[0])
        scriptJquery('#sitestore_city')[0].value = '';
      if (scriptJquery('#profile_type')[0])
        scriptJquery('#profile_type')[0].value = '';
      changeFields(scriptJquery('#profile_type')[0]);
      if (scriptJquery('#orderby')[0])
        scriptJquery('#orderby')[0].value = '';
      if (scriptJquery('#category_id')[0])
        scriptJquery('#category_id')[0].value = 0;

    } else {
      if (scriptJquery('#fieldset-grp2')[0])
        scriptJquery('#fieldset-grp2')[0].style.display = 'block';
				
      if (scriptJquery('#fieldset-grp1')[0])
        scriptJquery('#fieldset-grp1')[0].style.display = 'block';
				
      flag = 0;
      scriptJquery('#advanced_search')[0].value = 1;
    }
  }

  var form;

  var location_subcategoryies = function(category_id, sub, subcatname, subsubcat) {

    if(scriptJquery('#filter_form')[0]) {
      form=document.getElementById('filter_form');
    } else if(scriptJquery('#filter_form_category')[0]){
      form=scriptJquery('#filter_form_category')[0];
    }

    if(scriptJquery('#category_id')[0] && form.elements['category_id']){
      form.elements['category_id'].value = '<?php echo $this->category_id; ?>';
    }

    if(scriptJquery('#subcategory_id')[0] && form.elements['subcategory_id']){
      form.elements['subcategory_id'].value = '<?php echo $this->subcategory_id; ?>';
    }

    if(scriptJquery('#subsubcategory_id')[0] && form.elements['subsubcategory_id']){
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

    var url = '<?php echo $this->url(array('action' => 'subcategory'), 'sitestore_general', true); ?>';
    en4.core.request.send(scriptJquery.ajax({      	
      url : url,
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
          scriptJquery('#subcategory_id')[0].style.display = 'none';
          scriptJquery('#subcategory_id-label')[0].style.display = 'none';
          scriptJquery('#subsubcategory_id')[0].style.display = 'none';
          scriptJquery('#subsubcategory_id-label')[0].style.display = 'none';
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
      scriptJquery('#subcategory_id')[0].style.display = 'inline-block';
      scriptJquery('#subcategory_id-label')[0].style.display = 'inline-block';
      selectbox.options.add(optn);
    }
    else {
      scriptJquery('#subcategory_id')[0].style.display = 'none';
      scriptJquery('#subcategory_id-label')[0].style.display = 'none';
      selectbox.options.add(optn);
    }
  }
  
  var changesubcategory = function(subcatid, subsubcat, subcatname) {
	
    var url = '<?php echo $this->url(array('action' => 'subsubcategory'), 'sitestore_general', true); ?>';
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
          if(scriptJquery('#subsubcategory_id')[0]) {
            scriptJquery('#subsubcategory_id')[0].value = subsubcat;
          }
        }
        form.elements['subcategory'].value = subcatid;
        form.elements['subcategoryname'].value = subcatname;

        if(subcatid == 0) {
          clear('subsubcategory_id');
          if(scriptJquery('#subsubcategory_id-label')[0])
            scriptJquery('#subsubcategory_id-label')[0].style.display = 'none';
        }
      }
    });
  };

  function addSubOption(selectbox,text,value ) {
    var optn = document.createElement("OPTION");
    optn.text = text;
    optn.value = value;
		
    if(optn.text != '' && optn.value != '') {
      scriptJquery('#subsubcategory_id')[0].style.display = 'block';
      if(scriptJquery('#subsubcategory_id-wrapper')[0])
        scriptJquery('#subsubcategory_id-wrapper')[0].style.display = 'inline-block';
      if(scriptJquery('#subsubcategory_id-label')[0])
        scriptJquery('#subsubcategory_id-label')[0].style.display = 'inline-block';
      selectbox.options.add(optn);
    } 
    else {
      scriptJquery('#subsubcategory_id')[0].style.display = 'none';
      if(scriptJquery('#subsubcategory_id-wrapper')[0])
        scriptJquery('#subsubcategory_id-wrapper')[0].style.display = 'none';
      if(scriptJquery('#subsubcategory_id-label')[0])
        scriptJquery('#subsubcategory_id-label')[0].style.display = 'none';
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

<?php
//endif;?>
