<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _category.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<div class="form-wrapper" id="category_id-wrapper" style='display:none;'>
	<div class="form-label" id="category_id-label">
		<label class="optional" for="category_id"><?php echo $this->translate('Category');?></label>
	</div>
	<div class="form-element" id="category_id-element">
		<select id="category_id" name="category_id" onchange='addOptions(this.value, "cat_dependency", "subcategory_id", 0); setHiddenValues("category_id")'></select>
	</div>
</div>

<div class="form-wrapper" id="subcategory_id-wrapper" style='display:none;'>
	<div class="form-label" id="subcategory_id-label">
		<label class="optional" for="subcategory_id"><?php echo $this->translate('Sub-Category');?></label>
	</div>
	<div class="form-element" id="subcategory_id-element">
		<select id="subcategory_id" name="subcategory_id" onchange='addOptions(this.value, "subcat_dependency", "subsubcategory_id", 0); setHiddenValues("subcategory_id");'></select>
	</div>
</div>

<div class="form-wrapper" id="subsubcategory_id-wrapper" style='display:none;'>
	<div class="form-label" id="subsubcategory_id-label">
		<label class="optional" for="subsubcategory_id"><?php echo $this->translate('3%s Level Category', "<sup>rd</sup>") ?></label>
	</div>
	<div class="form-element" id="subsubcategory_id-element">
		<select id="subsubcategory_id" name="subsubcategory_id" onchange='setHiddenValues("subsubcategory_id")' ></select>
	</div>
</div>

<script type="text/javascript">
  
  function setHiddenValues(element_id) {
    scriptJquery('#hidden_'+element_id).val(scriptJquery( '#' + element_id).val());
  }
  
	function addOptions(element_value, element_type, element_updated, domready) {

		var element = scriptJquery( '#' + element_updated);
    if(domready == 0){
			switch(element_type){
			case 'listingtype_id':
				scriptJquery('#category_id'+'-wrapper').css( 'display', 'none' );
				clear(scriptJquery('#category_id'));
					scriptJquery('#category_id').val(0);
          scriptJquery('#hidden_category_id').val(0);
			case 'cat_dependency':
				scriptJquery('#subcategory_id'+'-wrapper').css( 'display', 'none' );
				clear(scriptJquery('#subcategory_id'));
					scriptJquery('#subcategory_id').val(0);
          scriptJquery('#hidden_subcategory_id').val(0);
			case 'subcat_dependency':
				scriptJquery('#subsubcategory_id'+'-wrapper').css( 'display', 'none' );
				clear(scriptJquery('#subsubcategory_id'));
					scriptJquery('#subsubcategory_id').val(0);
          scriptJquery('#hidden_subsubcategory_id').val(0);
     }
    }
    
    if(element_value <= 0) return;  
  
  	var url = '<?php echo $this->url(array('module' => 'sitereview', 'controller' => 'general', 'action' => 'categories'), "admin_default", true);?>';
    en4.core.request.send(scriptJquery.ajax({      
    dataType:'json',	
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
					element.append(option);
				for (i = 0; i < categories.length; i++) {
					var option = document.createElement("OPTION");
					option.text = categories[i]['category_name'];
					option.value = categories[i]['category_id'];
					element.append(option);
				}

				if(categories.length  > 0 )
					scriptJquery( '#' + element_updated+'-wrapper').css( 'display', 'block' );
				else
					scriptJquery( '#' + element_updated+'-wrapper').css( 'display', 'none' );
        if(categories.length<=0)
          scriptJquery('#hidden_'+element_updated).val(0);
        if(domready == 1 && scriptJquery('#hidden_'+element_updated).val()){
          scriptJquery( '#' + element_updated).val(scriptJquery('#hidden_'+element_updated).val());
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
  
  window.addEventListener('DOMContentLoaded', function() {
		scriptJquery('#hidden_category_id-wrapper').css( 'display', 'none' );
    scriptJquery('#hidden_subcategory_id-wrapper').css( 'display', 'none' );
    scriptJquery('#hidden_subsubcategory_id-wrapper').css( 'display', 'none' );
//    if(scriptJquery('#global_page_core-admin-content-widget').length)
//      scriptJquery('#global_page_core-admin-content-widget').css('max-height',(parent.window.getSize().y)+'px');

    if(scriptJquery("#listingtype_id").attr('type')=='hidden') {
      scriptJquery("#listingtype_id").val(1);
    }
    
    addOptions(scriptJquery("#listingtype_id").val(),'listingtype_id', 'category_id',1);
    
    if(scriptJquery("#hidden_category_id").length) {
     addOptions(scriptJquery("#hidden_category_id").val(),'cat_dependency', 'subcategory_id',1);
    
     if(scriptJquery("#hidden_subcategory_id").val()) {
      addOptions(scriptJquery("#hidden_subcategory_id").val(),'subcat_dependency', 'subsubcategory_id',1);
     }
    }   
	});
</script>
