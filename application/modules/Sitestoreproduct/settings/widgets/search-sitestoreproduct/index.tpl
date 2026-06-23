<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/core.js');
?>

<?php
	$baseUrl = $this->layout()->staticBaseUrl;
	$this->headLink()
        ->prependStylesheet($baseUrl . 'application/modules/Seaocore/externals/styles/styles.css');
?>

<script type="text/javascript">
  var pageAction =function(page){
    scriptJquery('#page').val(page);
    scriptJquery('#filter_form').submit();
  }

  var searchSitestoreproducts = function() {
		var formElements = scriptJquery('#filter_form').find('li');
		formElements.each( function(el) {
			var field_style = scriptJquery(this).css.('display');
			if(field_style == 'none') {
				el.remove();
			}
		});

    if( en4.seaocore.browser.msieversion() ) {
      document.getElementById('filter_form').submit();
    } else {
      scriptJquery('#filter_form').submit();
   }
  }
  en4.core.runonce.add(function(){
    scriptJquery('#filter_form input[type=text]').each(function(f) {
      if (f.value == '' && f.id.match(/\min$/)) {
        new OverText(f, {'textOverride':'min','element':'span'});
        //f.attr('class', 'integer_field_unselected');
      }
      if (f.value == '' && f.id.match(/\max$/)) {
        new OverText(f, {'textOverride':'max','element':'span'});
        //f.attr('class', 'integer_field_unselected');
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
      if( nextEl.attr('class                                         ') == 'browse-separator-wrapper' ) {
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

  var viewType = '<?php echo $this->viewType; ?>';
  var whatWhereWithinmile = <?php echo $this->whatWhereWithinmile; ?>;

<?php if (isset($_GET['search']) || isset($_GET['location'])): ?>
    var advancedSearch = 0;
<?php else: ?>
    var advancedSearch = <?php echo $this->advancedSearch; ?>;
<?php endif; ?>

  if (viewType == 'horizontal' && whatWhereWithinmile == 1) {

    function advancedSearchLists(showFields, domeReady) {
        
       
        var fieldElements = new Array('sitestoreproduct_street', 'sitestoreproduct_city', 'sitestoreproduct_state', 'sitestoreproduct_country', 'orderby', 'show', 'category_id', 'discount', 'has_photo', 'in_stock', 'has_review', 'minmax_slider', 'done');
      
        var fieldsStatus = 'none';
      
      if (showFields == 1) {
        fieldsStatus = 'block';
      }
      
        if (scriptJquery('#integer-wrapper').length) {
                if (domeReady == 1) {
                    scriptJquery('#integer-wrapper').css('display', fieldsStatus);
                }
                else {
                    scriptJquery('#integer-wrapper').toggle();
                }
            }
        for (i = 0; i < fieldElements.length; i++) {
                if (scriptJquery(fieldElements[i] + '-label')) {
                    if (domeReady == 1) {
                        scriptJquery(fieldElements[i] + '-label').parent().css('display', fieldsStatus);
                    }
                    else {                        
                        
                        scriptJquery(fieldElements[i] + '-label').parent().toggle();
                        showFields = scriptJquery(fieldElements[i] + '-label').parent().style.display == 'block';
                    }
                }
                
                if((fieldElements[i] == 'subcategory_id') &&  (scriptJquery('#subcategory_id-wrapper')) && domeReady != 1 && scriptJquery('#category_id').val() != 0) {
                    scriptJquery(fieldElements[i] + '-wrapper').toggle();
                }

                if((fieldElements[i] == 'subsubcategory_id') &&  (scriptJquery('#subsubcategory_id-wrapper')) && domeReady != 1 && scriptJquery('#subcategory_id').val() != 0) {
                    scriptJquery(fieldElements[i] + '-wrapper').toggle();
                }
                
            }
            
            if (showFields == 1) {
                scriptJquery("#filter_form").find(".field_toggle").each(function(multiEl){
                    if(multiEl.parents('li')) {
                         multiEl.parents('li').removeClass('dnone');
                    }
                 });
            }else{
                scriptJquery("#filter_form").find(".field_toggle").each(function(multiEl){
                    if(multiEl.parents('li')) {
                        multiEl.parents('li').removeClass('dnone').addClass('dnone');
                    }
                 });
            } 
            
            var showSlider = '<?php echo $this->priceFieldType; ?>';
            if (showSlider == 'slider') {
                <?php
                $currency_symbol = Engine_Api::_()->sitestoreproduct()->getCurrencySymbol();
                $minPrice = ($this->minPrice) ? $this->minPrice : 0;
                $maxPrice = ($this->maxPrice) ? $this->maxPrice : 999;
                $searchMinPrice = Zend_Controller_Front::getInstance()->getRequest()->getParam('minPrice');
                $searchMaxPrice = Zend_Controller_Front::getInstance()->getRequest()->getParam('maxPrice');
                ?>
                var mySlideA = new Slider(scriptJquery('#slider_minmax_gutter_m'), scriptJquery('#slider_minmax_minKnobA'), scriptJquery('#slider_bkg_img'), {
                    start: <?php echo $minPrice ?>,
                    end: <?php echo $maxPrice ?>,
                    offset: 8,
                    snap: false,
                    onChange: function(pos) {

                        scriptJquery('#minPrice').val(pos.minpos);
                        scriptJquery('#maxPrice').val(pos.maxpos);
                        scriptJquery('#slider_minmax_min').html('<?php echo $currency_symbol; ?> ' + pos.minpos);
                        scriptJquery('#slider_minmax_max').html('<?php echo $currency_symbol; ?> ' + pos.maxpos);
                    }
                },
                scriptJquery('#slider_minmax_maxKnobA')).setMin(<?php echo ($searchMinPrice) ? $searchMinPrice : $minPrice ?>).setMax(<?php echo ($searchMaxPrice) ? $searchMaxPrice : $maxPrice ?>);
            }

    }
      if (viewType == 'horizontal' && whatWhereWithinmile == 1) {
      en4.core.runonce.add(function() {
        advancedSearchLists(advancedSearch, 1);
      });
    } else {
      advancedSearchLists(advancedSearch, 1);
    }
  }
</script>

<?php
	//if(empty($this->sitestoreproduct_post)){return;}
  /* Include the common user-end field switching javascript */
  echo $this->partial('_jsSwitch.tpl', 'fields', array(
    //'topLevelId' => (int) @$this->topLevelId,
    //'topLevelValue' => (int) @$this->topLevelValue
  ))
?>

<?php if($this->viewType == 'horizontal'): ?>
  <div class="seaocore_searchform_criteria seaocore_searchform_criteria_horizontal <?php
  if ($this->whatWhereWithinmile) {
    echo "seaocore_searchform_criteria_advanced";
  }
  ?>">
    <?php  if($this->sitestoreproduct_post == 'enabled') { echo $this->form->render($this); }else { return; } ?>
  </div>
<?php else: ?>
  <div class="seaocore_searchform_criteria">
    <?php  if($this->sitestoreproduct_post == 'enabled') { echo $this->form->render($this); }else { return; } ?>
  </div>
<?php endif; ?>

<script type="text/javascript">
  en4.core.runonce.add(function(){
    var globalContentElement = en4.seaocore.getDomElements('content');
		scriptJquery("#" + globalContentElement).find('.browsesitestoreproducts_criteria').on('keypress', function(e){   
			if( e.key != 'Enter' ) return;
				searchSitestoreproducts();
		});
  });
 
</script>

<script type="text/javascript">
  
  var profile_type = 0;
  var previous_mapped_level = 0;  
  var sitestoreproduct_categories_slug = <?php echo json_encode($this->categories_slug); ?>;
  function showFields(cat_value, cat_level, parent_category_value) {
       
    if(typeof parent_category_value != 'undefined') {
        var is_parent_mapped = getProfileType(parent_category_value);
        if(is_parent_mapped) return;
    }  
       
    if(cat_level == 1 || (previous_mapped_level >= cat_level && previous_mapped_level != 1) || (profile_type == null || profile_type == '' || profile_type == 0)) {
      profile_type = getProfileType(cat_value); 
      if(profile_type == 0) { profile_type = ''; } else { previous_mapped_level = cat_level; }
      scriptJquery('#profile_type').val(profile_type);
      changeFields(scriptJquery('#profile_type'));      
    }
  }

	var getProfileType = function(category_id) {
		var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'sitestoreproduct')->getMapping('profile_type')); ?>;
		for(i = 0; i < mapping.length; i++) {
			if(mapping[i].category_id == category_id)
				return mapping[i].profile_type;
		}
		return 0;
	}

 function addOptions(element_value, element_type, element_updated, DOMContentLoaded) {

    var element = document.getElementById(element_updated);
    if(DOMContentLoaded == 0){
      switch(element_type){    
        case 'cat_dependency':
          document.getElementById('subcategory_id'+'-wrapper').style.display = 'none';
          clear(document.getElementById('subcategory_id'));
          document.getElementById('subcategory_id').value = 0;
          document.getElementById('categoryname').value = sitestoreproduct_categories_slug[element_value];
  
        case 'subcat_dependency':
          document.getElementById('subsubcategory_id'+'-wrapper').style.display = 'none';
          clear(document.getElementById('subsubcategory_id'));
          document.getElementById('subsubcategory_id').value = 0;
          document.getElementById('subsubcategoryname').value = '';
          if(element_type=='subcat_dependency')
            document.getElementById('subcategoryname').value = sitestoreproduct_categories_slug[element_value];
          else
            document.getElementById('subcategoryname').value='';
      }
    }
    
    if(element_value <= 0) return;  
    <?php if( empty($this->subcategoryFiltering) ) : ?>
      return;
   <?php endif; ?>
    var url = '<?php echo $this->url(array('module' => 'sitestoreproduct', 'controller' => 'review', 'action' => 'categories'), "default", true); ?>';
    en4.core.request.send(scriptJquery.ajax({      	
      url : url,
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
          sitestoreproduct_categories_slug[categories[i]['category_id']]=categories[i]['category_slug'];
        }

        if(categories.length  > 0 )
          document.getElementById(element_updated+'-wrapper').style.display = 'inline-block';
        else
          document.getElementById(element_updated+'-wrapper').style.display = 'none';
        
        if(DOMContentLoaded == 1){
          var value=0;
          if(element_updated=='category_id'){
            value = search_category_id;
          }else if(element_updated=='subcategory_id'){
            value = search_subcategory_id;
          }else{
            value =search_subsubcategory_id;
          }
          document.getElementById(element_updated).value = value;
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
  
  <?php if(!empty($this->categoryInSearchForm) && !empty($this->categoryInSearchForm->display)): ?>
    var search_category_id,search_subcategory_id,search_subsubcategory_id;
    en4.core.runonce.add(function(){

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
  <?php endif; ?>
  
  function show_subcat(cat_id) 
  {		
    if(document.getElementById('subcat_' + cat_id)) {
      if(document.getElementById('subcat_' + cat_id).style.display == 'block') {		
        document.getElementById('subcat_' + cat_id).style.display = 'none';
        document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/bullet-right.png';
      } 
      else if(document.getElementById('subcat_' + cat_id).style.display == '') {			
        document.getElementById('subcat_' + cat_id).style.display = 'none';
        document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/bullet-right.png';
      }
      else {			
        document.getElementById('subcat_' + cat_id).style.display = 'block';
        document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/bullet-bottom.png';
      }		
    }
  }
  function showRadiusTip() {
    
      var url = '<?php echo $this->url(array('action' => 'show-radius-tip'), "sitestoreproduct_general", true); ?>';
      Smoothbox.open(url);
    }
    
    en4.core.runonce.add(function() {
			if (scriptJquery('#location').length) {

					var params = {
							'detactLocation': <?php echo $this->locationDetection; ?>,
							'fieldName': 'location',
							'noSendReq': 1,
							'locationmilesFieldName': 'locationmiles',
							'locationmiles': <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationdefaultmiles', 1000); ?>,
							'reloadPage': 1,
					};
					en4.seaocore.locationBased.startReq(params);
			}
      
			locationAutoSuggest('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.countrycities'); ?>', 'location', 'sitestoreproduct_city');
    });    
  
</script>
