<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _Subcategory.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
echo "
	<li id='subcategory_id-label' style='display:none;' > 


		 <span >" . $this->translate('Subcategory') . "</span>


			<select name='subcategory_id' id='subcategory_id' onchange='subcate(this.value,0);showFields(this.value, 2);' >
	
			</select>

	</li>";
?>
<?php
echo "
	<li id='subsubcategory_id-label' style='display:none;'>


		 <span >" . $this->translate('3%s Level Category', "<sup>rd</sup>") . "</span>


			<select name='subsubcategory_id' id='subsubcategory_id' onchange='changesubsubcategory(this.value);showFields(this.value, 3);'>

			</select>

	</li>";
?>
<script type="text/javascript">
    function subcate(subcate, subsubcate) {
        document.getElementById('subcategory').value = subcate;
        changesubcategory(subcate, subsubcate);
    }
</script>
<script type="text/javascript">
    function changesubsubcategory(subsubcate) {
        if (scriptJquery('#subsubcategory').length)
            document.getElementById('subsubcategory').value = subsubcate;
    }
</script>
<script type="text/javascript">

    if (scriptJquery('#subcategory_id').length)
        scriptJquery('#subcategory_id').css( 'display', 'none' );
    if (scriptJquery('#subcategory_id-label').length)
        scriptJquery('#subcategory_id-label').css( 'display', 'none' );
    if (scriptJquery('#subsubcategory_id').length)
        scriptJquery('#subsubcategory_id').css( 'display', 'none' );
    if (scriptJquery('#subsubcategory_id-label').length)
        scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
    
</script>