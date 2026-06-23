<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
	en4.core.runonce.add(function() {
		if(scriptJquery('#toggle_products_status-wrapper').length){
			scriptJquery('#toggle_products_status-wrapper')[0].style.display = 'none';
		}
	});  
</script>
<?php 
$cateDependencyArray = Engine_Api::_()->getDbTable('categories', 'sitestore')->getCatDependancyArray();
if(!empty($this->sitestoreurlenabled) && !empty($this->show_url) && !empty($this->edit_url)):
	?>
<script type="text/javascript">
	window.addEventListener('DOMContentLoaded', function() { 

		ShowUrlColumn("<?php echo $this->store_id; ?>");


	});

	en4.core.language.addData({
		"Check Availability":"<?php echo $this->string()->escapeJavascript($this->translate("Check Availability"));?>"
	});

	//<![CDATA[
	window.addEventListener('load', function()
	{
		var url = '<?php echo $this->translate('STORE-NAME');?>';
		if(scriptJquery('#store_url_address').length) {
			scriptJquery('#store_url_address')[0].innerHTML = scriptJquery('#store_url_address').innerHTML.replace(url, '<span id="store_url_address_text"><?php echo $this->translate('	STORE-NAME');?></span>');
		}
		if( scriptJquery('#short_store_url_address').length ) {
			scriptJquery('#short_store_url_address')[0].innerHTML = scriptJquery('#short_store_url_address')[0].innerHTML.replace(url, '<span id="short_store_url_address_text"><?php echo $this->translate('STORE-NAME');?></span>');
		}
		scriptJquery('#store_url').on('keyup', function()
		{
			var text = url;
			if( this.value != '' )
			{
				text = this.value;
			}
			if(scriptJquery('#store_url_address_text').length) {
				scriptJquery('#store_url_address_text')[0].innerHTML = text;
			}
			if( scriptJquery('#short_store_url_address').length ) 
				scriptJquery('#short_store_url_address_text')[0].innerHTML = text;
		});
			// trigger on store-load
			if (scriptJquery('#store_url').val().length)
				scriptJquery('#store_url').trigger('keyup');
		});
	//]]>
</script>
<?php endif;?>

<?php if (empty($this->is_ajax)) : ?>
	
	<?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl'; ?>

	<div class="layout_middle">
		<?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/edit_tabs.tpl'; ?>
		
		<?php
		$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
		$headScript = new Zend_View_Helper_HeadScript();
		$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
		?>
		<?php
		/* Include the common user-end field switching javascript */
		echo $this->partial('_jsSwitch.tpl', 'fields', array(
				//'topLevelId' => (int) @$this->topLevelId,
				//'topLevelValue' => (int) @$this->topLevelValue
		))
		?>

		<div class="sitestore_edit_content">
			<div class="sitestore_edit_header">
				<?php echo $this->htmlLink(Engine_Api::_()->sitestore()->getHref($this->sitestore->store_id, $this->sitestore->owner_id, $this->sitestore->getSlug()),$this->translate('VIEW_STORE')) ?>
				<h3><?php echo $this->translate('Dashboard: ').$this->sitestore->title; ?></h3>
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
	<?php if (!Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.category.edit', 0) && !empty($this->sitestore->category_id)) :?>
	show_subcat = 0;
<?php endif;	?>

en4.core.runonce.add(function()
{
	checkDraft();
	scriptJquery('#tags').selectize({
		maxItems: 10,
		valueField: 'label',
		labelField: 'label',
		searchField: 'label',
		create: true,
		load: function(query, callback) {
			if (!query.length) return callback();
			scriptJquery.ajax({
				url: '<?php echo $this->url(array('controller' => 'tag', 'action' => 'suggest'), 'default', true) ?>',
				data: { 
					search: query,               
				},
				success: function (transformed) {
					callback(transformed);
				},
				error: function () {
					callback([]);
				}
			});
		}
	});
	var subcategory = function(category_id, subcatid, subcatname,subsubcatid)
	{
		changesubcategory(subcatid, subsubcatid);

		if(cateDependencyArray.indexOf(category_id) == -1) {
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
			document.getElementById('subcategory_backgroundimage').innerHTML = '<div class="form-label"></div><div  class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/loading.gif" /></center></div>';


		if(document.getElementById('buttons-wrapper')) {
			document.getElementById('buttons-wrapper').style.display = 'none';
		}

		var url = '<?php echo $this->url(array('action' => 'subcategory'), 'sitestore_general', true);?>';
		en4.core.request.send(scriptJquery.ajax({      	
			url : url,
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

	var changesubcategory = function(subcatid, subsubcatid)
	{
		if(document.getElementById('buttons-wrapper')) {
			document.getElementById('buttons-wrapper').style.display = 'none';
		}

		if((cateDependencyArray.indexOf(subcatid) == -1) || (subcatid == 0)) {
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
			document.getElementById('subsubcategory_backgroundimage').innerHTML = '<div class="form-label"></div><div  class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/loading.gif" /></center></div>';


		if(document.getElementById('buttons-wrapper')) {
			document.getElementById('buttons-wrapper').style.display = 'none';
		}
		var url = '<?php echo $this->url(array('action' => 'subsubcategory'), 'sitestore_general', true);?>';
		var request = scriptJquery.ajax({
			url : url,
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
			//var e4 = scriptJquery('#store_url_msg-wrapper');
			if(document.getElementById('store_url_msg-wrapper'))
				document.getElementById('store_url_msg-wrapper').css('display', 'none');
		});

	function checkDraft(){
		if(document.getElementById('draft')){
			if(document.getElementById('draft').value==0) {
				scriptJquery("#search-wrapper").css( 'display', 'none' );
				scriptJquery("#search").prop('checked', false);
			} else{
				scriptJquery("#search-wrapper").css( 'display', 'block' );
				scriptJquery("#search").prop('checked', true);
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

	function showProductStatusRadio(){
		if(document.getElementById('toggle_products_status-wrapper').style.display == 'none'){
			document.getElementById('toggle_products_status-wrapper').style.display = 'block';
		}else{
			if(document.getElementById('toggle_products_status-wrapper').style.display == 'block'){
				document.getElementById('toggle_products_status-wrapper').style.display = 'none';
			}
		}
	}
	<?php if(empty($this->isCommentsAllow)) : ?>
		document.getElementById('auth_comment-wrapper').style.display = "none";
	<?php endif; ?>
});
</script>
