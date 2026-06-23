<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitead
 * @copyright  Copyright 2009-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: admodule-create.tpl 2011-02-16 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">

	window.addEventListener('DOMContentLoaded', function() {
		if( document.getElementById('is_adedit').value == 0 ){
			if( document.getElementById('is_error').value == 0 ) {
				document.getElementById('adtable_name-wrapper').style.display = 'none';
				document.getElementById('addbtable_title-wrapper').style.display = 'none';
				document.getElementById('adtable_title-wrapper').style.display = 'none';
				document.getElementById('adtable_body-wrapper').style.display = 'none';
				document.getElementById('adtable_owner-wrapper').style.display = 'none';
				document.getElementById('dummy_title-wrapper').style.display = 'none';
				document.getElementById('is_error').value = 1;
			}
		}
	});

	var adModuleInfo = function( module_name )
	{
		if( document.getElementById('is_adedit').value == 0 ){
			document.getElementById('adtable_name-wrapper').style.display = 'block';
			var label_name = document.getElementById('adtable_name-label').innerHTML;
			document.getElementById('adtable_name-label').innerHTML = '<center><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitead/externals/images/loader.gif" /></center>';
			document.getElementById('adtable_name-element').style.display = 'none';
			document.getElementById('addbtable_title-wrapper').style.display = 'none';
			document.getElementById('adtable_title-wrapper').style.display = 'none';
			document.getElementById('adtable_owner-wrapper').style.display = 'none';
			document.getElementById('adtable_body-wrapper').style.display = 'none';
			document.getElementById('dummy_title-wrapper').style.display = 'none';

			en4.core.request.send(scriptJquery.ajax({
				url : en4.core.baseUrl + 'admin/sitead/widgets/admodulesinfo?module_name=' + module_name,
				dataType : 'json',
				data : {
					format : 'json'
				},
				success : function(responseJSON) {
					// Condition: Return the 'table name' acording to the module name, If selected module info is not available in 'sitead_module' table then it would be return 0.
					if( responseJSON.table_name != 0 ) {
						document.getElementById('adtable_name-element').style.display = 'block';
						document.getElementById('addbtable_title-wrapper').style.display = 'block';
						document.getElementById('adtable_title-wrapper').style.display = 'block';
						document.getElementById('adtable_owner-wrapper').style.display = 'block';
						document.getElementById('dummy_title-wrapper').style.display = 'block';
						document.getElementById('adtable_body-wrapper').style.display = 'block';
						document.getElementById('adtable_name-label').innerHTML = 'Ad Table Name';//label_name;
						document.getElementById('adtable_name').value = responseJSON.table_name;
						document.getElementById('addbtable_title').value = responseJSON.title_field;
						document.getElementById('adtable_title').value = responseJSON.title_field;
						document.getElementById('adtable_body').value = responseJSON.body_field;
						document.getElementById('adtable_owner').value = responseJSON.owner_field;
						scriptJquery('#adtable_title-element').find('.description').html("");
						scriptJquery('#adtable_body-element').find('.description').html("");
						scriptJquery('#adtable_owner-element').find('.description').html("");
					}else {
						document.getElementById('adtable_name-element').style.display = 'block';
						document.getElementById('addbtable_title-wrapper').style.display = 'block';
						document.getElementById('adtable_title-wrapper').style.display = 'block';
						document.getElementById('adtable_body-wrapper').style.display = 'block';
						document.getElementById('adtable_owner-wrapper').style.display = 'block';
						document.getElementById('dummy_title-wrapper').style.display = 'block';
						document.getElementById('addbtable_title').value = '';
						document.getElementById('adtable_title').value = '';
						document.getElementById('adtable_body').value = '';
						document.getElementById('adtable_owner').value = '';
						document.getElementById('adtable_name-label').innerHTML = label_name;
						document.getElementById('adtable_name').value = '';
					}
				}
			}));
		}
	};
</script>

	<h2><?php echo $this->translate("Advertisements, Community Ads & Marketing Campaigns Plugin") ?></h2>

	<?php if( engine_count($this->navigation) ): ?>
	<div class='sitead_admin_tabs'>
		<?php
			// Render the menu
			echo $this->navigation()->menu()->setContainer($this->navigation)->render()
		?>
	</div>
	<?php endif; ?>

	<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitead', 'controller' => 'widgets', 'action' => 'admodule-manage'), $this->translate("Back to Manage Modules for Ads"), array('class'=>'cmad_icon_back buttonlink')) ?>
	<br style="clear:both;" /><br />
	
	
	<div class='settings'>
	  <?php
			if( ($this->module_form_count > 1) || (!empty($this->modules_id)) ) {
				echo $this->form->render($this);
			}else {
				echo '<div class="tip"><span>'. $this->translate('Advertising is currently enabled for all content modules on your site.'). '</span></div>';
			}
		?>
	</div>

	<style type="text/css">
	.settings form
	{
		float:none;
	}
	.settings .form-description 
	{
		max-width: 850px;
	}
	.settings .form-element .description 
	{
		max-width: 600px;
	}
	.settings .form-element 
	{
		width:650px;
	}
	input[type="checkbox"]
	{
		float:left;
	}
	label.optional
	{
		float:left;
		max-width:600px;
	}
	#dummy_title-wrapper .form-label
	{
		width:600px;
	}
	</style>