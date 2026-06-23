<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formSubcategory.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php
echo "
	<div id='subcategory_backgroundimage' class='form-wrapper'></div>
	<div id='subcategory_id-wrapper' class='form-wrapper' style='display:none;'>
		<div id='subcategory_id-label' class='form-label'>
		 	<label for='subcategory_id' class='optional'>" . $this->translate('Subcategory') . "</label>
		</div>
		<div id='subcategory_id-element' class='form-element'>
			<select name='subcategory_id' id='subcategory_id' onchange='changesubcategory(this.value);'>
			</select>
		</div>
	</div>";
?>
<?php
echo "
	<div id='subsubcategory_backgroundimage' class='form-wrapper'> </div>
	<div id='subsubcategory_id-wrapper' class='form-wrapper' style='display:none;'>
		<div id='subsubcategory_id-label' class='form-label'>
			<label for='subsubcategory_id' class='optional'>" . $this->translate('3%s Level Category', "<sup>rd</sup>") . "</label>
		</div>
		<div id='subsubcategory_id-element' class='form-element'>
			<select name='subsubcategory_id' id='subsubcategory_id'>
			</select>
		</div>
	</div>";
?>
<script type="text/javascript">

  var sub = '';
  var subcatname = '';
  scriptJquery('#subcategory_backgroundimage').css( 'display', 'none' );
  scriptJquery('#subsubcategory_backgroundimage').css( 'display', 'none' );
  
	scriptJquery('#category_id').prop('disabled', 'disabled');
	var subcategories = function(category_id, sub, subcatname)
	{
		scriptJquery('#subcategory_id-wrapper').css( 'display', 'none' );
		scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'none' );
		scriptJquery('#subcategory_id-wrapper').css( 'display', 'block' );
		if(scriptJquery('#buttons-wrapper').length) {
			scriptJquery('#buttons-wrapper').css( 'display', 'none' );
		}
		var url = '<?php echo $this->url(array('action' => 'sub-category'), "sitestoreproduct_general", true);?>';
		
		scriptJquery('#subcategory_backgroundimage').css( 'display', 'block' );
		scriptJquery('#subcategory_id').css( 'display', 'none' );
		scriptJquery('#subsubcategory_id').css( 'display', 'none' );
		if(scriptJquery('#subcategory_id-label').length)
			scriptJquery('#subcategory_id-label').css( 'display', 'none' );
	  if(scriptJquery('#subsubcategory_id-label').length)
			scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
			scriptJquery('#subcategory_backgroundimage').html('<div class="form-label"></div><div class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Seaocore/externals/images/core/loading.gif" alt="" /></div>');	        

		en4.core.request.send(scriptJquery.ajax({      	
			url : url,
			data : {
				format : 'json', 
				category_id_temp : category_id
			},
			success : function(responseJSON) {          
				if(scriptJquery('#buttons-wrapper').length) {
					scriptJquery('#buttons-wrapper').css( 'display', 'block' );
				}
				scriptJquery('#subcategory_backgroundimage').css( 'display', 'none' );
				clear('subcategory_id');
				var  subcatss = responseJSON.subcats;		

				addOption(scriptJquery('#subcategory_id')[0]," ", '0');
				for (i=0; i< subcatss.length; i++) {
					addOption(scriptJquery('#subcategory_id')[0], subcatss[i]['category_name'], subcatss[i]['category_id']);
					scriptJquery('#subcategory_id').val(sub);
				}
			
				if(category_id == 0) {
					clear('subcategory_id');
					scriptJquery('#subcategory_id').css( 'display', 'none' );
					if(scriptJquery('#subcategory_id-label').length)
						scriptJquery('#subcategory_id-label').css( 'display', 'none' );
					if(scriptJquery('#subsubcategory_id-label').length)
						scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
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

	function addOption(selectbox,text,value)
	{
		var optn = document.createElement("OPTION");
		optn.text = text;
		optn.value = value;

		if(optn.text != '' && optn.value != '') {
			scriptJquery('#subcategory_id').css( 'display', 'block' );
			if(scriptJquery('#subcategory_id-wrapper').length)
				scriptJquery('#subcategory_id-wrapper').css( 'display', 'block' );
			if(scriptJquery('#subcategory_id-label').length)
				scriptJquery('#subcategory_id-label').css( 'display', 'block' );
			selectbox.options.add(optn);
		} else {
			scriptJquery('#subcategory_id').css( 'display', 'none' );
			if(scriptJquery('#subcategory_id-wrapper').length)
				scriptJquery('#subcategory_id-wrapper').css( 'display', 'none' );
			if(scriptJquery('#subcategory_id-label').length)
				scriptJquery('#subcategory_id-label').css( 'display', 'none' );
			selectbox.options.add(optn);
		}
	}

	function addSubOption(selectbox,text,value)
	{
		var optn = document.createElement("OPTION");
		optn.text = text;
		optn.value = value;
		if(optn.text != '' && optn.value != '') {
			scriptJquery('#subsubcategory_id').css( 'display', 'block' );
				if(scriptJquery('#subsubcategory_id-wrapper').length)
				scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'block' );
				if(scriptJquery('#subsubcategory_id-label').length)
				scriptJquery('#subsubcategory_id-label').css( 'display', 'block' );
			selectbox.options.add(optn);
		} else {
			scriptJquery('#subsubcategory_id').css( 'display', 'none' );
				if(scriptJquery('#subsubcategory_id-wrapper').length)
				scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'none' );
				if(scriptJquery('#subsubcategory_id-label').length)
				scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
			selectbox.options.add(optn);
		}
	}

  var imageUrl = '<?php echo $this->params['url'];?>';
	var cat = '<?php echo $this->params['category_id'] ?>';
	if(cat != '' && imageUrl == '') {
		sub = '<?php echo $this->params['subcategory_id']; ?>';
		subcatname = '<?php echo $this->params['subcategory_name']; ?>';
		subcategories(cat, sub, subcatname);
	}

	function changesubcategory(subcatid) {

		scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'none' );
    scriptJquery('#subsubcategory_backgroundimage').css( 'display', 'block' );
	  scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'none' );
		if(scriptJquery('#buttons-wrapper').length) {
			scriptJquery('#buttons-wrapper').css( 'display', 'none' );
		}
		var url = '<?php echo $this->url(array('action' => 'subsub-category'), "sitestoreproduct_general", true);?>';
		
		scriptJquery('#subsubcategory_id').css( 'display', 'none' );
		if(scriptJquery('#subsubcategory_id-label').length)
			scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
			scriptJquery('#subsubcategory_backgroundimage').html('<div class="form-label"></div><div  class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Seaocore/externals/images/core/loading.gif" /></center></div>');
			en4.core.request.send(scriptJquery.ajax({
			url : url,
			data : {
				format : 'json',
				subcategory_id_temp : subcatid
			},
			success : function(responseJSON) {
				if(scriptJquery('#buttons-wrapper').length) {
					scriptJquery('#buttons-wrapper').css( 'display', 'block' );
				}
				scriptJquery('#subsubcategory_backgroundimage').css( 'display', 'none' );
				clear('subsubcategory_id');
				var  subsubcatss = responseJSON.subsubcats;

				addSubOption(scriptJquery('#subsubcategory_id')[0]," ", '0');
				for (i=0; i< subsubcatss.length; i++) {
					addSubOption(scriptJquery('#subsubcategory_id')[0], subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
				}
			}
		}));
	}
  
  window.addEventListener('DOMContentLoaded', function() {
    if(imageUrl != '') 
      showCategoryOption(0);
    else
      showCategoryOption(1);
  });
  
  function showCategoryOption(option) {
    if(scriptJquery('#url_type-wrapper').length) {
      if(option == 1) {
        subcategories(cat, sub, subcatname);
        if(scriptJquery('#url-wrapper').length)
          scriptJquery('#url-wrapper').css( 'display', 'none' );
        
        if(scriptJquery('#category_id-wrapper').length)
          scriptJquery('#category_id-wrapper').css( 'display', 'block' );                
      }
      else{
        if(scriptJquery('#url-wrapper').length)
          scriptJquery('#url-wrapper').css( 'display', 'block' );
        
        if(scriptJquery('#category_id-wrapper').length)
          scriptJquery('#category_id-wrapper').css( 'display', 'none' );       
        
        if(scriptJquery('#subcategory_id-wrapper').length)
          scriptJquery('#subcategory_id-wrapper').css( 'display', 'none' ); 
        
        if(scriptJquery('#subsubcategory_id-wrapper').length)
          scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'none' );        
      }
    }
  }  
</script>
