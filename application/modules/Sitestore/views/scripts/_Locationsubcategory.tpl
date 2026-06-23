<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formSubcategory.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
echo "
<div id='subcategory_id-label' class='form-wrapper'>
	<div class='form-label'> 
		<label>" . $this->translate('Subcategory') . "</label>
	</div>
	<div class='form-element'>
		<select name='subcategory_id' id='subcategory_id' onchange='subcate(this.value,0);'>
		</select>
	</div>	
</div>";
?>
<?php
echo "
<div id='subsubcategory_id-label' class='form-wrapper'>
	<div class='form-label'>
		<label>" . $this->translate('3%s Level Category', "<sup>rd</sup>") . "</label>
	</div>
	<div class='form-element'>	
		<select name='subsubcategory_id' id='subsubcategory_id' onchange='changesubsubcategory(this.value);'>
		</select>
	</div>	
</div>";
?>
<script type="text/javascript">
  function subcate(subcate, subsubcate) {
		var sel = document.getElementById("subcategory_id");

		//get the selected option
		var selectedText = sel.options[sel.selectedIndex].text;
  	scriptJquery('#subcategory')[0].value = subcate;
    changesubcategory(subcate, subsubcate,selectedText);
  }

  function changesubsubcategory(subsubcate) {
		var sel = document.getElementById("subsubcategory_id");
    var form_sub;
		//get the selected option
		var selectedText = sel.options[sel.selectedIndex].text;
	  if(scriptJquery('#filter_form').length)                                                  {
	    form_sub=document.getElementById('filter_form');
	  } else if(scriptJquery('#filter_form_category')[0]){
			form_sub=scriptJquery('#filter_form_category')[0];
		}
		form_sub.elements['subsubcategoryname'].value = selectedText;
		form_sub.elements['subsubcategory'].value = subsubcate;
   }

  if(scriptJquery('#subcategory_id')[0])
    scriptJquery('#subcategory_id')[0].style.display = 'none';
  if(scriptJquery('#subcategory_id-label')[0])
    scriptJquery('#subcategory_id-label')[0].style.display = 'none';
  if(scriptJquery('#subsubcategory_id')[0])
    scriptJquery('#subsubcategory_id')[0].style.display = 'none';
  if(scriptJquery('#subsubcategory_id-label')[0])
    scriptJquery('#subsubcategory_id-label')[0].style.display = 'none';
</script>
