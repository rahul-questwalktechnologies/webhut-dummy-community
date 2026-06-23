<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php $apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey")
?>

<?php 
$cateDependencyArray = Engine_Api::_()->getDbTable('categories', 'sitepage')->getCatDependancyArray();
$subCateDependencyArray  = Engine_Api::_()->getDbTable('categories', 'sitepage')->getSubCatDependancyArray();
  if(!empty($this->sitepageurlenabled) && !empty($this->show_url) && !empty($this->edit_url)):
?>
	<script type="text/javascript">

		window.addEventListener('DOMContentLoaded', function() { 
			ShowUrlColumn("<?php echo $this->page_id; ?>");
		});

    en4.core.language.addData({
      "Check Availability":"<?php echo $this->string()->escapeJavascript($this->translate("Check Availability"));?>"
   });

	//<![CDATA[
		window.addEventListener('load', function()
		{
		  var url = '<?php echo $this->translate('PAGE-NAME');?>';
		  if(document.getElementById('page_url_address')) {
				document.getElementById('page_url_address').innerHTML = document.getElementById('page_url_address').innerHTML.replace(url, '<span id="page_url_address_text"><?php echo $this->translate('	PAGE-NAME');?></span>');
			}
      
      document.getElementById('short_page_url_address').innerHTML = document.getElementById('short_page_url_address').innerHTML.replace(url, '<span id="short_page_url_address_text"><?php echo $this->translate('PAGE-NAME');?></span>');

			document.getElementById('page_url').addEventListener('keyup', function()
			{
				var text = url;
				if( this.value != '' )
				{
					text = this.value;
				}
				if(document.getElementById('page_url_address_text')) {
					document.getElementById('page_url_address_text').innerHTML = text;
				}
        document.getElementById('short_page_url_address_text').innerHTML = text;
			});
			// trigger on page-load
			if (document.getElementById('page_url').value)
					document.getElementById('page_url').dispatchEvent('keyup');
		});
	//]]>
	</script>
<?php endif;?>

<?php if (empty($this->is_ajax)) : ?>
<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/payment_navigation_views.tpl'; ?>

	<div class="layout_middle">
		<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/edit_tabs.tpl'; ?>

		<?php
		  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
		  $headScript = new Zend_View_Helper_HeadScript();
		  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
		?>

		<?php
			/* Include the common user-end field switching javascript */
			echo $this->partial('_jsSwitch.tpl', 'seaocore', array(
				//'topLevelId' => (int) @$this->topLevelId,
				//'topLevelValue' => (int) @$this->topLevelValue
			))
		?>

		<div class="sitepage_edit_content">
			<div class="sitepage_edit_header">
			  <?php echo $this->htmlLink(Engine_Api::_()->sitepage()->getHref($this->sitepage->page_id, $this->sitepage->owner_id, $this->sitepage->getSlug()),$this->translate('VIEW_PAGE')) ?>
			  <?php if($this->sitepage->draft == 0) echo $this->htmlLink(array('route' => 'sitepage_publish', 'page_id' => $this->sitepage->page_id), $this->translate('Mark As Live'), array('class'=>'smoothbox')) ?>
				<h3><?php echo $this->translate('Dashboard: ').$this->sitepage->title; ?></h3>
			</div>
			<div id="show_tab_content">
		<?php endif; ?>

<?php  echo $this->form->render(); ?>
<?php if (empty($this->is_ajax)) : ?>	
	    </div>
	  </div>	
  </div>
<?php endif; ?>


<script type="text/javascript">

	var subcatid = '<?php echo $this->subcategory_id; ?>';
  
  var cateDependencyArray = '<?php echo json_encode($cateDependencyArray); ?>';  

  var submitformajax = 0;
	var show_subcat = 1;
	var cateDependencyArray = new Array(); 
	var subCateDependencyArray = new Array(); 
	<?php foreach($cateDependencyArray as $cat) : ?>
	cateDependencyArray.push(<?php echo $cat ?>);
	<?php endforeach; ?>
	<?php foreach($subCateDependencyArray as $cat) : ?>
	subCateDependencyArray.push(<?php echo $cat ?>);
	<?php endforeach; ?>
	<?php if (!Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.category.edit', 0) && !empty($this->sitepage->category_id)) :?>
		 show_subcat = 0;
	<?php endif;	?>
	
	  en4.core.runonce.add(function()
	  {
       checkDraft();

	    if(document.getElementById('tags')) {
	      var contentAutocomplete = scriptJquery('#tags').selectize({
	        maxItems: 10,
	        valueField: 'label',
	        labelField: 'label',
	        searchField: 'label',
	        render: {
	          option: function(item, escape) {
	            if (typeof item.label != 'undefined') {
	              return `<div id=${item.id} class="autocompleter-choices1">
	                <span class="autocompleter-choice1">${item.label}</span>
	              </div>`;
	            }
	          }
	        },
	        load: function(query, callback) {
	          if (!query.length) return callback();
	          scriptJquery.ajax({
	            url: '<?php echo $this->url(array('controller' => 'tag', 'action' => 'suggest'), 'default', true) ?>',
	            data: { text: query },
	            success: function (token) {
	              callback(token);
	            },
	            error: function () {
	              callback([]);
	            }
	          });
	        }
	      });
	    }
	  });
 
	  var subcategory = function(category_id, subcatid, subcatname,subsubcatid)
		{
      
			if(subcatid > 0) {
				changesubcategory(subcatid, subsubcatid);
      }      
			if(!engine_in_array(cateDependencyArray, category_id)) {
				if(document.getElementById('subcategory_id-wrapper'))
					document.getElementById('subcategory_id-wrapper').style.display = 'none';
				if(document.getElementById('subcategory_id-label'))
					document.getElementById('subcategory_id-label').style.display = 'none';  
				if(document.getElementById('buttons-wrapper')) {
					document.getElementById('buttons-wrapper').style.display = 'block';
				}   
				return;
			}
      if(document.getElementById('subsubcategory_backgroundimage'))
      document.getElementById('subcategory_backgroundimage').style.display = 'block';
      if(document.getElementById('subcategory_id'))
      document.getElementById('subcategory_id').style.display = 'none';
      if(document.getElementById('subsubcategory_id'))
      document.getElementById('subsubcategory_id').style.display = 'none';
      if(document.getElementById('subcategory_id-label'))
        document.getElementById('subcategory_id-label').style.display = 'none';
        if(document.getElementById('subcategory_backgroundimage'))
        document.getElementById('subcategory_backgroundimage').innerHTML = '<div class="form-label"></div><div  class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/loading.gif" /></center></div>';
  
      
			if(document.getElementById('buttons-wrapper')) {
		  	document.getElementById('buttons-wrapper').style.display = 'none';
			}
      			if(document.getElementById('subsubcategory_id-wrapper'))
				document.getElementById('subsubcategory_id-wrapper').style.display = 'none';
			if(document.getElementById('subsubcategory_id-label'))
				document.getElementById('subsubcategory_id-label').style.display = 'none';
			var url = '<?php echo $this->url(array('action' => 'subcategory'), 'sitepage_general', true);?>';
			en4.core.request.send(scriptJquery.ajax({      	
		    url : url,
		    dataType : 'json',
		    data : {
		      format : 'json',
		      category_id_temp : category_id
				},
		    success : function(responseJSON) { 
		    	if(document.getElementById('buttons-wrapper')) {
				  	document.getElementById('buttons-wrapper').style.display = 'block';
					}
          if(document.getElementById('subcategory_backgroundimage'))
          document.getElementById('subcategory_backgroundimage').style.display = 'none';
          
		    	clear('subcategory_id');
		    	var  subcatss = responseJSON.subcats;
		      addOption(document.getElementById('subcategory_id')," ", '0');
          for (i=0; i< subcatss.length; i++) {
            addOption(document.getElementById('subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
            if(show_subcat == 0) {
              if(document.getElementById('subcategory_id'))
              document.getElementById('subcategory_id').disabled = 'disabled';
              if(document.getElementById('subsubcategory_id'))
              document.getElementById('subsubcategory_id').disabled = 'disabled';
            }
            if(document.getElementById('subcategory_id')) {
              document.getElementById('subcategory_id').value = subcatid;
            }
          }
						
          if(category_id == 0) {
            clear('subcategory_id');
            if(document.getElementById('subcategory_id'))
            document.getElementById('subcategory_id').style.display = 'none';
            if(document.getElementById('subcategory_id-label'))
            document.getElementById('subcategory_id-label').style.display = 'none';
          }
		    }
			  }), {
          "force":true
        });
		};
function engine_in_array(ArrayofCategories, value) {
	for(var i=0;i<ArrayofCategories.length;i++) {
		if(ArrayofCategories[i] == value) {
			return true;
		}
	}
	return false;
}
    var changesubcategory = function(subcatid, subsubcatid)
		{
			if(document.getElementById('buttons-wrapper')) {
		  	document.getElementById('buttons-wrapper').style.display = 'none';
			}
      
			if(!engine_in_array(subCateDependencyArray, subcatid)) {
				if(document.getElementById('subsubcategory_id-wrapper'))
					document.getElementById('subsubcategory_id-wrapper').style.display = 'none';
				if(document.getElementById('subsubcategory_id-label'))
					document.getElementById('subsubcategory_id-label').style.display = 'none';   
				if(document.getElementById('buttons-wrapper')) {
					document.getElementById('buttons-wrapper').style.display = 'block';
				}   
				return;
			}
      if(document.getElementById('subsubcategory_backgroundimage'))
      document.getElementById('subsubcategory_backgroundimage').style.display = 'block';
      if(document.getElementById('subsubcategory_id'))   
      document.getElementById('subsubcategory_id').style.display = 'none';
      if(document.getElementById('subsubcategory_id-label'))
        document.getElementById('subsubcategory_id-label').style.display = 'none';
        if(document.getElementById('subsubcategory_backgroundimage'))
        document.getElementById('subsubcategory_backgroundimage').innerHTML = '<div class="form-label"></div><div  class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/loading.gif" /></center></div>';
  
      
			if(document.getElementById('buttons-wrapper')) {
		  	document.getElementById('buttons-wrapper').style.display = 'none';
			}
			var url = '<?php echo $this->url(array('action' => 'subsubcategory'), 'sitepage_general', true);?>';
   		var request = scriptJquery.ajax({
		    url : url,
		    dataType : 'json',
		    data : {
		      format : 'json',
		      subcategory_id_temp : subcatid
				},
		    success : function(responseJSON) {
		    	if(document.getElementById('buttons-wrapper')) {
				  	document.getElementById('buttons-wrapper').style.display = 'block';
					}
          if(document.getElementById('subsubcategory_backgroundimage'))
          document.getElementById('subsubcategory_backgroundimage').style.display = 'none';

		    	clear('subsubcategory_id');
		    	var  subsubcatss = responseJSON.subsubcats;   
          if(document.getElementById('subsubcategory_id')){
						addSubOption(document.getElementById('subsubcategory_id')," ", '0');
						for (i=0; i< subsubcatss.length; i++) {
							addSubOption(document.getElementById('subsubcategory_id'), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
							if(document.getElementById('subsubcategory_id')) {
								document.getElementById('subsubcategory_id').value = subsubcatid;
							}
						}
          }
		    }
			});
      en4.core.request.send(request);
		};

		function clear(ddName)
		{ 
			if(document.getElementById(ddName)) {
			   for (var i = (document.getElementById(ddName).options.length-1); i >= 0; i--) 
			   { 
			      document.getElementById(ddName).options[ i ]=null; 			      
			   } 
			}
		}
    function addOption(selectbox,text,value )
    {
			if(document.getElementById('subcategory_id')) {
				var optn = document.createElement("OPTION");
				optn.text = text;
				optn.value = value;
		
				if(optn.text != '' && optn.value != '') {
					if(document.getElementById('subcategory_id'))
					document.getElementById('subcategory_id').style.display = 'block';
					if(document.getElementById('subcategory_id-wrapper'))
						document.getElementById('subcategory_id-wrapper').style.display = 'block';
					if(document.getElementById('subcategory_id-label'))
						document.getElementById('subcategory_id-label').style.display = 'block';
					selectbox.options.add(optn);
				} else {
					if(document.getElementById('subcategory_id'))
					document.getElementById('subcategory_id').style.display = 'none';
					if(document.getElementById('subcategory_id-wrapper'))
						document.getElementById('subcategory_id-wrapper').style.display = 'none';
					if(document.getElementById('subcategory_id-label'))
						document.getElementById('subcategory_id-label').style.display = 'none';
					selectbox.options.add(optn);
				}
	    }
    }
	
		var cat = '<?php echo $this->category_id ?>';
		if(cat != '') {		
			 subcatid = '<?php echo $this->subcategory_id; ?>';
       subsubcatid = '<?php echo $this->subsubcategory_id; ?>';
			 var subcatname = '<?php echo $this->subcategory_name; ?>';			 
			 subcategory(cat, subcatid, subcatname,subsubcatid);
		}

		window.addEventListener('DOMContentLoaded', function() {      
			//var e4 = document.getElementById('page_url_msg-wrapper');
			if(document.getElementById('page_url_msg-wrapper'))
			document.getElementById('page_url_msg-wrapper').style.display = 'none';
		});

  function checkDraft(){
    if(document.getElementById('draft')){
      if(document.getElementById('draft').value==0) {
        document.getElementById("search-wrapper").style.display="none";
        document.getElementById("search").checked= false;
      } else{
        document.getElementById("search-wrapper").style.display="block";
        document.getElementById("search").checked= true;
      }
    }
  }


    function addSubOption(selectbox,text,value )
    {
      if(document.getElementById('subsubcategory_id')) {
				var optn = document.createElement("OPTION");
				optn.text = text;
				optn.value = value;
				if(optn.text != '' && optn.value != '') {
					if(document.getElementById('subsubcategory_id'))
					document.getElementById('subsubcategory_id').style.display = 'block';
					if(document.getElementById('subsubcategory_id-wrapper'))
						document.getElementById('subsubcategory_id-wrapper').style.display = 'block';
					if(document.getElementById('subsubcategory_id-label'))
						document.getElementById('subsubcategory_id-label').style.display = 'block';
					selectbox.options.add(optn);
				} else {
					if(document.getElementById('subsubcategory_id'))
					document.getElementById('subsubcategory_id').style.display = 'none';
					if(document.getElementById('subsubcategory_id-wrapper'))
						document.getElementById('subsubcategory_id-wrapper').style.display = 'none';
					if(document.getElementById('subsubcategory_id-label'))
						document.getElementById('subsubcategory_id-label').style.display = 'none';
					selectbox.options.add(optn);
				}
      }
    }
    
		window.addEventListener('DOMContentLoaded', function() { 
				if(document.getElementById('location') && (('<?php echo !Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0);?>') || ('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0);?>' && '<?php echo !Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecificcontent', 0); ?>'))) {
					var autocompleteSECreateLocation = new google.maps.places.Autocomplete(document.getElementById('location'));
					<?php include APPLICATION_PATH . '/application/modules/Seaocore/views/scripts/location.tpl'; ?>
				}
		});    
</script>