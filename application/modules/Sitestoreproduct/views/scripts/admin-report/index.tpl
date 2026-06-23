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

<style type="text/css">
	select{
		float:left;
		margin-right:10px;
	}
</style>
<?php
$this->headScript()
->appendFile($this->layout()->staticBaseUrl.'application/modules/Core/externals/scripts/composer.js');
?>
<?php
// $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'externals/calendar/calendar.compat.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'externals/calendar/styles.css');
?>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
	var maxRecipients = 10;

	function removeFromToValue(id, elmentValue,element) {
    // code to change the values in the hidden field to have updated values
    // when recipients are removed.
    var toValues = scriptJquery(elmentValue).val();
    var toValueArray = toValues.split(",");
    var toValueIndex = "";

    var checkMulti = id.search(/,/);

    // check if we are removing multiple recipients
    if (checkMulti!=-1) {
    	var recipientsArray = id.split(",");
    	for (var i = 0; i < recipientsArray.length; i++){
    		removeToValue(recipientsArray[i], toValueArray, elmentValue);
    	}
    } else {
    	removeToValue(id, toValueArray, elmentValue);
    }

    // hide the wrapper for element if it is empty
    if (scriptJquery(elmentValue).val()==""){
    	scriptJquery(elmentValue+'-wrapper').css('height', '0');
    	scriptJquery(elmentValue+'-wrapper').css('display', 'none');
    }
    scriptJquery(element).prop('disabled',false);
  }

  function removeToValue(id, toValueArray, elmentValue) {
  	for (var i = 0; i < toValueArray.length; i++){
  		if (toValueArray[i]==id) toValueIndex =i;
  	}
  	toValueArray.splice(toValueIndex, 1);
  	scriptJquery(elmentValue).val(toValueArray.join());
  }
  
  var packageRequest;
  var storeidsAutocomplete;
  var productidsAutocomplete;
  en4.core.runonce.add(function() {

  	let storeidsAutocompleteData = { 
  		'store_ids': scriptJquery('#store_ids').val()
  	};

  	scriptJquery('#store_name').selectize({
  		maxItems: maxRecipients,
  		valueField: 'label',
  		labelField: 'label',
  		searchField: 'label',
  		create: false,
  		load: function(query, callback) {
  			if (!query.length) return callback();
  			scriptJquery.ajax({
  				url: '<?php echo $this->url(array('module' => 'sitestoreproduct', 'controller' => 'report', 'action' => 'suggeststores'), 'admin_default', true) ?>',
  				data: {
  					search : query,
  					...storeidsAutocompleteData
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
  			option: function(item, escape) {
  				return `
  				<ul class="selective-dropdown-list">
  				<li>
  				${item.photo}
  				<span class="selective-dropdown-list-title">'+ ${item.label}</span>
  				</li> 
  				</ul>
  				`;
  			}
  		},
  		onItemAdd: function(value, $item) {
  			if (scriptJquery('#store_ids-wrapper').length) {
  				scriptJquery('#store_ids-wrapper').css( 'display', 'block' );
  			}
  			<?php if( !empty($this->reportType) ) : ?>
  				storeidsAutocompleteData = {
  					'store_ids': scriptJquery('#store_ids').val(), 
  					'select_store' : scriptJquery('#select_store').val(), 
  					'product_ids': scriptJquery('#product_ids').val()
  				}
  			<?php endif; ?>          
  		}
  	});
		
		let productidsAutocompleteData = {
			'store_ids': scriptJquery('#store_ids').val(), 
			'select_store' : scriptJquery('#select_store').val(), 
			'product_ids': scriptJquery('#product_ids').val()
		};

		scriptJquery('#product_name').selectize({
			maxItems: maxRecipients,
			valueField: 'label',
			labelField: 'label',
			searchField: 'label',
			create: false,
			load: function(query, callback) {
				if (!query.length) return callback();
				scriptJquery.ajax({
					url: '<?php echo $this->url(array('module' => 'sitestoreproduct', 'controller' => 'report', 'action' => 'suggestproducts'), 'admin_default', true) ?>',
					data: {
						search : query,
						...productidsAutocompleteData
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
				option: function(item, escape) {
					return `
					<ul class="selective-dropdown-list">
					<li>
					${item.photo}
					<span class="selective-dropdown-list-title">'+ ${item.label}</span>
					</li> 
					</ul>
					`;
				}
			},
			onItemAdd: function(value, $item) {
				if (scriptJquery('#product_ids-wrapper').length) {
					scriptJquery('#product_ids-wrapper').css( 'display', 'block' );
				}

				productidsAutocompleteData = {
					'store_ids': scriptJquery('#store_ids').val(), 
					'select_store' : scriptJquery('#select_store').val(), 
					'product_ids': scriptJquery('#product_ids').val()
				}       
			}
		});
	})

</script>

<script type="text/javascript">

	window.addEventListener('DOMContentLoaded', function() { 
		scriptJquery('#start_cal-minute').css( 'display', 'none' );
		if(scriptJquery('#start_cal-ampm').length)                                                 
			scriptJquery('#start_cal-ampm').css( 'display', 'none' );
		scriptJquery('#start_cal-hour').css( 'display', 'none' );
		scriptJquery('#end_cal-minute').css( 'display', 'none' );
		if(scriptJquery('#end_cal-ampm').length)                                                 
			scriptJquery('#end_cal-ampm').css( 'display', 'none' );
		scriptJquery('#end_cal-hour').css( 'display', 'none' );

		var empty = '<?php echo $this->empty; ?>';
		var no_ads = '<?php echo $this->no_ads ?>';

		form = scriptJquery('#adminreport_form');
		form.attr("method","get");

		var e3 = scriptJquery('#store_name-wrapper');
		e3.css('display', 'none');

		var e4 = scriptJquery('#store_ids-wrapper');
		e4.css('display', 'none');

		<?php if( !empty($this->reportType) ) : ?>   
//      var e5 = scriptJquery('#select_product-wrapper');
//      e5.css('display', 'none');

var e6 = scriptJquery('#product_name-wrapper');
e6.css('display', 'none');

var e7 = scriptJquery('#product_ids-wrapper');
e7.css('display', 'none');
<?php endif; ?>

onstoreChange(scriptJquery('#select_store'));
onChangeTime(scriptJquery('#time_summary'));
onchangeFormat(scriptJquery('#format_report'));
<?php if( !empty($this->reportType) ) : ?>    
	onproductChange(scriptJquery('#select_product'));
<?php endif; ?>

    // display message tip
    if(empty == 1) {
    	if(no_ads == 1) 
    		scriptJquery('#tip2').css( 'display', 'block' );
    	else 
    		scriptJquery('#tip').css( 'display', 'block' );
    }
  });

	function onstoreChange(formElement) {
		var e1 = formElement.val();
		if(e1 == 'all') 
		{
			scriptJquery('#store_name-wrapper').css('display', 'none');

			if(scriptJquery('#store_ids').val())
			{
				scriptJquery('#store_ids').val(null);
				scriptJquery('#store_ids-element').find('.tag').remove();

				storeidsAutocomplete.setOptions({
					'postData' : {'store_ids': scriptJquery('#store_ids').val()}
				});

				<?php if( empty($this->reportType) ) : ?>
					productidsAutocomplete.setOptions({
						'postData' : {'store_ids': scriptJquery('#store_ids').val(), 'select_store' : scriptJquery('#select_store').val()}
					});
				<?php else: ?>
					productidsAutocomplete.setOptions({
						'postData' : {'store_ids': scriptJquery('#store_ids').val(), 'select_store' : scriptJquery('#select_store').val(), 'product_ids': scriptJquery('#product_ids').val()}
					});
				<?php endif; ?>
			}
		}
		else if(e1 == 'specific_store') 
			scriptJquery('#store_name-wrapper').css('display', 'block');

		<?php if( !empty($this->reportType) ) : ?>
			if(scriptJquery('#product_ids').val())
			{
				scriptJquery('#product_ids').val() = null;
				scriptJquery('#product_ids-element').find('.tag').remove();

				productidsAutocomplete.setOptions({
					'postData' : {'store_ids': scriptJquery('#store_ids').val(), 'select_store' : scriptJquery('#select_store').val(), 'product_ids': scriptJquery('#product_ids').val()}
				});
			}
		<?php endif; ?>
	}

	function onproductChange(formElement) {
		var e1 = formElement.val();
		if(e1 == 'all') {
			scriptJquery('#product_name-wrapper').css('display', 'none');
			if(scriptJquery('#product_ids').val())
			{
				scriptJquery('#product_ids').val(null);
				scriptJquery('#product_ids-element').find('.tag').remove();

				productidsAutocomplete.setOptions({
					'postData' : {'store_ids': scriptJquery('#store_ids').val(), 'select_store' : scriptJquery('#select_store').val(), 'product_ids': scriptJquery('#product_ids').val()}
				});
			}
		}
		else if(e1 == 'specific_product') {
			scriptJquery('#product_name-wrapper').css('display', 'block');
		}
	}

	function onChangeTime(formElement) {

		if(formElement.val() == 'Monthly') {
			scriptJquery('#start_group').css('display', 'block');
			scriptJquery('#end_group').css('display', 'block');
			scriptJquery('#time_group2').css('display', 'none');
		}
		else if(formElement.val() == 'Daily') {
			scriptJquery('#start_group').css('display', 'none');
			scriptJquery('#end_group').css('display', 'none');
			scriptJquery('#time_group2').css('display', 'block');
		}

	}

	function onchangeFormat(formElement) {
		form = scriptJquery('#adminreport_form');
		if(formElement.val() == 1) {
			scriptJquery('#tip').css( 'display', 'none' );
		}
	}

</script>

<h2 class="fleft">
	<?php echo $this->translate('Stores / Marketplace - Ecommerce Plugin');?>
</h2>


<?php if (engine_count($this->navigation)): ?>
	<div class='seaocore_admin_tabs'>
		<?php
    // Render the menu
		echo $this->navigation()->menu()->setContainer($this->navigation)->render()
		?>
	</div>
<?php endif; ?>

<div class='tabs'>
	<ul class="navigation">
		<li class="<?php echo empty($this->reportType) ? 'active' : '' ?>">
			<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitestoreproduct', 'controller' => 'report', 'type' => 0), $this->translate('Order Wise Sales Report')) ?>
		</li>
		<li class="<?php echo !empty($this->reportType) ? 'active' : '' ?>">
			<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitestoreproduct', 'controller' => 'report', 'type' => 1), $this->translate('Product Wise Sales Report')) ?>
		</li>
	</ul>
</div>

<div class="tip" id = 'tip' style='display:none;'>
	<span>
		<?php echo $this->translate("There are no activities found in the selected date range.") ?>
	</span>
</div>
<div class="tip" id ='tip2' style='display:none;'>
	<span>
		<?php echo $this->translate("No orders have been placed on your site yet.") ?>
	</span>
</div>
<br />
<?php if( !empty($this->reportType) ):
	$this->reportform->setTitle("Product Wise Sales Report");
	$this->reportform->setDescription("Here, you may view performance report of products sold from the stores on your site. You can also view the performance of sales of any desired product from all or any desired stores. Report can be viewed over multiple durations and time intervals. Reports can also be viewed for any desired order status. You can also export and save the report.");
endif; ?>
<div class="seaocore_settings_form">
	<div class="settings">
		<?php echo $this->reportform->render($this) ?>
	</div>
</div>	
