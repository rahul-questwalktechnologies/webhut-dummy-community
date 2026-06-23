<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepageoffer
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<?php 
include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/common_style_css.tpl';
?>

<?php
//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<script type="text/javascript">

  en4.core.runonce.add(function() {
    new google.maps.places.Autocomplete(document.getElementById('sitepage_location'));
  });
</script>
<?php
?>

<script type="text/javascript">
  var pageAction =function(page){
    scriptJquery('#page').val(page);
    scriptJquery('#filter_form').submit();
  }
  var searchSitepageoffers = function() {
    if( Browser.Engine.trident ) {
      document.getElementById('filter_form').submit();
    } else {  
      scriptJquery('#filter_form').submit();
    }
  }
  en4.core.runonce.add(function(){
    scriptJquery('#filter_form input[type=text]').each(function(i, f) {
      if (f.value == '' && f.id.match(/\min$/)) {
        new OverText(f, {'textOverride':'min','element':'span'});
        //f.set('class', 'integer_field_unselected');
      }
      if (f.value == '' && f.id.match(/\max$/)) {
        new OverText(f, {'textOverride':'max','element':'span'});
        //f.set('class', 'integer_field_unselected');
      }
    });
  });
  window.addEvent('onChangeFields', function() {
    var firstSep = scriptJquery('li.browse-separator-wrapper')[0];
    var lastSep;
    var nextEl = firstSep;
    var allHidden = true;
    do {
      nextEl = nextEl.getNext();
      if( nextEl.get('class') == 'browse-separator-wrapper' ) {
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
<div class="seaocore_search_criteria">
<?php if ($this->sitepage_post == 'enabled') {
	echo $this->form->render($this);
} else {
	return;
} ?>
</div>
<?php if (engine_in_array("4", $this->showTabArray)):?>
	<script type="text/javascript">
		var form;

		var subcategoryies = function(category_id, sub, subcatname, subsubcat)
		{    
			if(scriptJquery('#filter_form').length) {
				form=document.getElementById('filter_form');
			} else if(scriptJquery('#filter_form_category').length){
				form=document.getElementById('filter_form_category');
			}
				
			if(scriptJquery('#category_id').length && form.elements['category_id']){
				form.elements['category_id'].value = '<?php echo $this->category_id?>';
			}
			if(scriptJquery('#category').length && form.elements['category']){
				form.elements['category'].value = '<?php echo $this->category?>';
			}
			if(scriptJquery('#subcategory_id').length && form.elements['subcategory_id']){
				form.elements['subcategory_id'].value = '<?php echo $this->subcategory_id?>';
			}
			if(scriptJquery('#subcategory').length && form.elements['subcategory']){
				form.elements['subcategory'].value = '<?php echo $this->subcategory?>';
			}
			if(scriptJquery('#subsubcategory_id').length && form.elements['subsubcategory_id']){
				form.elements['subsubcategory_id'].value = '<?php echo $this->subsubcategory_id?>';
			}
			if(category_id != '' && form.elements['category_id']){
				form.elements['category_id'].value = category_id;
			}
			if(category_id != 0) {
				if(sub == '')
				subsubcat = 0;
				changesubcategory(sub, subsubcat);
			}
			
			var url = '<?php echo $this->url(array('action' => 'subcategory'), 'sitepage_general', true);?>';
			en4.core.request.send(scriptJquery.ajax({      	
				url : url,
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
						scriptJquery('#subcategory_id').val(sub);
						form.elements['subcategory'].value = scriptJquery('#subcategory_id').val();
						form.elements['categoryname'].value = subcatss[i]['categoryname_temp'];
						form.elements['category'].value = category_id;
						form.elements['subcategory_id'].value = scriptJquery('#subcategory_id').val();
						if(form.elements['subsubcategory'])
						form.elements['subsubcategory'].value = subsubcat;
						if(form.elements['subsubcategory_id'])
						form.elements['subsubcategory_id'].value = subsubcat;
					}

					if(subcatss.length == 0) {
						form.elements['categoryname'].val(0);
					}
					
					if(category_id == 0) {
						clear('subcategory_id');
						clear('subsubcategory_id');
						scriptJquery('#subcategory_id').css('display','none');
						scriptJquery('#subcategory_id-label').css('display','none');
						scriptJquery('#subsubcategory_id').css('display','none');
						scriptJquery('#subsubcategory_id-label').css('display','none');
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
				scriptJquery('#subcategory_id').css('display','block');
				scriptJquery('#subcategory_id-label').css('display','block');
				selectbox.options.add(optn);
			} 
			else {
				scriptJquery('#subcategory_id').css('display','none');
				scriptJquery('#subcategory_id-label').css('display','none');
				selectbox.options.add(optn);
			}
		}
		
			var changesubcategory = function(subcatid, subsubcat)
			{
				var url = '<?php echo $this->url(array('action' => 'subsubcategory'), 'sitepage_general', true);?>';
				var request = scriptJquery.ajax({
					url : url,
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
							scriptJquery('#subsubcategory_id').val(subsubcat);
							if(form.elements[' subsubcategory_id'])
							form.elements[' subsubcategory_id'].value = scriptJquery('#subsubcategory_id').val();
							if(form.elements[' subsubcategory'])
							form.elements['subsubcategory'].value = scriptJquery('#subsubcategory_id').val();
							if(scriptJquery('#subsubcategory_id').length) {
								scriptJquery('#subsubcategory_id').value = subsubcat;
							}
						}

						if(subcatid == 0) {
							clear('subsubcategory_id');
							if(scriptJquery('#subsubcategory_id-label').length)
							scriptJquery('#subsubcategory_id-label').css('display','none');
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
					scriptJquery('#subsubcategory_id').css('display','block');
					if(scriptJquery('#subsubcategory_id-wrapper').length)
						scriptJquery('#subsubcategory_id-wrapper').css('display','block');
					if(scriptJquery('#subsubcategory_id-label').length)
						scriptJquery('#subsubcategory_id-label').css('display','block');
					selectbox.options.add(optn);
				} else {
					scriptJquery('#subsubcategory_id').css('display','none');
					if(scriptJquery('#subsubcategory_id-wrapper').length)
						scriptJquery('#subsubcategory_id-wrapper').css('display','none');
					if(scriptJquery('#subsubcategory_id-label').length)
						scriptJquery('#subsubcategory_id-label').css('display','none');
					selectbox.options.add(optn);
				}
			}

		var cat = '<?php echo $this->category_id ?>';

		if(cat != '') {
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
					document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/icons/plus16.gif';
				} 
				else if(document.getElementById('subcat_' + cat_id).style.display == '') {			
					document.getElementById('subcat_' + cat_id).style.display = 'none';
					document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/icons/plus16.gif';
				}
				else {			
					document.getElementById('subcat_' + cat_id).style.display = 'block';
					document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/icons/minus16.gif';
				}		
			}
		}
		
	</script>
<?php endif;?>

<script type="text/javascript">
  en4.core.runonce.add(function()
  {

    scriptJquery('#title').selectize({
      maxItems: 1,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: false,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('module' => 'sitepage', 'controller' => 'items', 'action' => 'getitem'), 'admin_default', true) ?>',
          data: { 
            text: query,               
          },
          success: function (transformed) {
            callback(transformed);
          },
          error: function () {
            callback([]);
          }
        });
      },
      render: {
        option: function(token, escape) {
          var choice = scriptJquery.crtEle('div', {'class': 'autocompleter-choices1', 'id':token.label}).html(token.photo);

          scriptJquery.crtEle('div', {'class': 'autocompleter-choice1'}).html(token.label).injectSeaoCustom(choice);

          choice.data('autocompleteChoice', token);

          return choice;
        }
      },
      onItemAdd: function(value, $item) {
        document.getElementById('resource_id').value = this.options[value].id;           
      }
    });

  });
</script>
