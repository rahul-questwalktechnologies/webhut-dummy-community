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
$this->headScript()->appendFile("http://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<script type="text/javascript">
  if(document.getElementById('sitestore_location')) {
    en4.core.runonce.add(function(){
      new google.maps.places.Autocomplete(document.getElementById('sitestore_location'));
    });
  }
</script>

<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()
->prependStylesheet($baseUrl . 'application/modules/Seaocore/externals/styles/styles.css');
?>
<script type="text/javascript">
  var storeAction=function(store){
    scriptJquery('#store')[0].value = store;
    scriptJquery('#filter_form').submit();
  };
  var searchSitestores = function() {

    var formElements = scriptJquery('#filter_form').find('li');
    formElements.each( function() {
      const el = this;
      var field_style = el.style.display;
      if(field_style == 'none') {
        el.destroy();
      }
    });

    if(scriptJquery("#tag").length)
      scriptJquery("#tag").val('');
    if( en4.seaocore.browser.msieversion() ) {
      document.getElementById('filter_form').submit();
    } else {  
      scriptJquery('#filter_form').submit();
    }
  };
//  en4.core.runonce.add(function(){
//    scriptJquery('#filter_form input[type=text]').each(function(f) {
//      if (f.value == '' && f.id.match(/\min$/)) {
//        new OverText(f, {'textOverride':'min','element':'span'});
//        //f.attr('class', 'integer_field_unselected');
//      }
//      if (f.value == '' && f.id.match(/\max$/)) {
//        new OverText(f, {'textOverride':'max','element':'span'});
//        //f.attr('class', 'integer_field_unselected');
//      }
//    });
//  });
window.addEventListener('onChangeFields', function() {
  var firstSep = scriptJquery('li.browse-separator-wrapper');
  var lastSep;
  var nextEl = firstSep;
  var allHidden = true;
  do {
    nextEl = nextEl.next();
    if( nextEl.attr('class') == 'browse-separator-wrapper' ) {
      lastSep = nextEl;
      nextEl = false;
    } else {
      allHidden = allHidden && nextEl.css('display',  'none' );
    }
  } while( nextEl );
  if( lastSep ) {
    lastSep.css('display', (allHidden ? 'none' : ''));
  }
});
</script>
<?php
//if(empty($this->sitestore_post)){return;}
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array(
        //'topLevelId' => (int) @$this->topLevelId,
        //'topLevelValue' => (int) @$this->topLevelValue
))
?>

<div class="seaocore_searchform_criteria <?php if($this->viewType == 'horizontal'): ?>seaocore_searchform_criteria_horizontal<?php endif; ?>">
	<?php if ($this->sitestore_post == 'enabled') {
		echo $this->form->render($this);
	} else {
		return;
	} ?>
</div>

<?php $row = Engine_Api::_()->getDbTable('searchformsetting', 'seaocore')->getFieldsOptions('sitestore', 'category_id');
if(!empty($row->display)):
  ?>
  <script type="text/javascript">
    var form;

    var subcategoryies = function(category_id, sub, subcatname, subsubcat)
    { 
     if(scriptJquery('#filter_form').length) {
       form=document.getElementById('filter_form');
     } else if(scriptJquery('#filter_form_category').length){
       form=scriptJquery('#filter_form_category');
     }

     if(scriptJquery('#category_id').length && form.elements['category_id']){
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
  scriptJquery('#subcategory_id')[0].style.display = 'none';
  scriptJquery('#subcategory_id-label')[0].style.display = 'none';
  scriptJquery('#subsubcategory_id')[0].style.display = 'none';
  scriptJquery('#subsubcategory_id-label')[0].style.display = 'none';
}
}
}));    
  };
  function clear(ddName)
  { 
    for (var i = (document.getElementById(ddName).options.length-1); i >= 0; i--) 
    { 
      document.getElementById(ddName).options[ i ]=null; 	      
    } 
  }
  function addOption(selectbox,text,value )
  {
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
  
  var changesubcategory = function(subcatid, subsubcat, subcatname)
  {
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

 function addSubOption(selectbox,text,value )
 {
  var optn = document.createElement("OPTION");
  optn.text = text;
  optn.value = value;
  if(optn.text != '' && optn.value != '') {
    scriptJquery('#subsubcategory_id')[0].style.display = 'inline-block';
    if(scriptJquery('#subsubcategory_id-wrapper')[0])
      scriptJquery('#subsubcategory_id-wrapper')[0].style.display = 'inline-block';
    if(scriptJquery('#subsubcategory_id-label')[0])
      scriptJquery('#subsubcategory_id-label')[0].style.display = 'inline-block';
    selectbox.options.add(optn);
  } else {
    scriptJquery('#subsubcategory_id')[0].style.display = 'none';
    if(scriptJquery('#subsubcategory_id-wrapper')[0])
      scriptJquery('#subsubcategory_id-wrapper')[0].style.display = 'none';
    if(scriptJquery('#subsubcategory_id-label')[0])
      scriptJquery('#subsubcategory_id-label')[0].style.display = 'none';
    selectbox.options.add(optn);
  }
}

var cat = '<?php echo $this->category_id ?>';		

if(cat != '' && cat != 0) {
  var sub = '<?php echo $this->subcategory_id; ?>';
  var subcatname = '<?php echo $this->subcategory_name; ?>';
  var subsubcat = '<?php echo $this->subsubcategory_id; ?>';

  subcategoryies(cat, sub, subcatname,subsubcat);
}

function show_subcat(cat_id) 
{		
  if(document.getElementById('subcat_' + cat_id)) {
    if(document.getElementById('subcat_' + cat_id).style.display == 'block') {		
      document.getElementById('subcat_' + cat_id).style.display = 'none';
      document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/icons/plus16.gif';
    } 
    else if(document.getElementById('subcat_' + cat_id).style.display == '') {			
      document.getElementById('subcat_' + cat_id).style.display = 'none';
      document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/icons/plus16.gif';
    }
    else {			
      document.getElementById('subcat_' + cat_id).style.display = 'block';
      document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/icons/minus16.gif';
    }		
  }
}

</script>

<?php endif;?>

<script>

 en4.core.runonce.add(function()
 {
  var item_count = 0;

      var contentAutocomplete = scriptJquery('#search').selectize({
        maxItems: 1,
        valueField: 'id',
        labelField: 'label',
        searchField: 'label',
        render: {
          option: function(item, escape) {
            if (item.id == 'stopevent') {
              return `<div id=${item.id} class="autocompleter-choicess" store_url=${item.store_url} onclick="javascript:Seemore()">See More Results for ${item.label}</div>`;
            }
            if (item.id == 'no_result') {
              console.log("sdf");
              return `<div id=${item.id} class="autocompleter-choicess" store_url=${item.store_url}>No Results for: ${item.label}</div>`;
            }
            if (typeof item.label != 'undefined') {
              let content = `<div id=${item.id} store_url=${item.store_url} onclick="javascript:getStoreResults('${item.store_url}')" class="autocompleter-choices">`;
              if (typeof item.photo != 'undefined') {
                content += `<span class="autocompleter-choice">${item.photo}</span>`;  
              }
              content += `<span class="autocompleter-choice">${item.label}</span></div>`;
              return content;
            }
          }
        },
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: '<?php echo $this->url(array('action' => 'get-search-stores'), "sitestore_general", true) ?>',
            data: { 
              search: query,               
            },
            success: function (token) {
              callback(token);
            },
            error: function () {
              callback([]);
            }
          });
        }
      });
      scriptJquery(contentAutocomplete).on('change', function(e) { 
        let selected_element = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue())[0];
        let title = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue()).text();
        document.getElementById('search').value = title;
        if (selected_element) {
          let ele = document.getElementById(selected_element.getAttribute('data-value'));
          if(selected_element && ele) {
            var url = ele.getAttribute('store_url');
            if (url != '') {
              if (url == 'seeMoreLink') {
                Seemore();
              }
              else {
                window.location.href=url;
              }
            }
          }
        }
      });
  });

  function Seemore() {
    scriptJquery('#stopevent').off('click');
    var url = '<?php echo $this->url(array('action' => 'index'), 'sitestore_general', true); ?>';
    window.location.href= url + "?search=" + encodeURIComponent(scriptJquery('#title').val());
  }

  function getStoreResults(url) {
    if(url != 'null' ) {
      if (url == 'seeMoreLink') {
        Seemore();
      }
      else {
        window.location.href=url;
      }
    }
  }
  
  en4.core.runonce.add(function() {
    if (scriptJquery('#sitestore_location').length) {
      var params = {
        'detactLocation': <?php echo $this->locationDetection; ?>,
        'fieldName': 'sitestore_location',
        'noSendReq': 1,
        'locationmilesFieldName': 'locationmiles',
        'locationmiles': <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationdefaultmiles', 1000); ?>,
        'reloadPage': 1,
      };
      en4.seaocore.locationBased.startReq(params);
    }
  });

  locationAutoSuggest('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.countrycities'); ?>', 'sitestore_location', 'sitestore_city');
</script>
