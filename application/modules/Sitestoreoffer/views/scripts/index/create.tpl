<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreoffer
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php 
if(empty($this->coutErrorMessage)):
	include APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/Adintegration.tpl';
	?>

	<?php 
	$this->headScript()
	->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitestoreoffer/externals/scripts/ajaxupload.js');
	$this->headLink()
	->appendStylesheet($this->layout()->staticBaseUrl
		. 'application/modules/Sitestoreoffer/externals/styles/style_sitestoreoffer.css');
	$this->headScript()
	->appendFile($this->layout()->staticBaseUrl . 'application/modules/Core/externals/scripts/composer.js');
	?>

	<?php
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
	$headScript = new Zend_View_Helper_HeadScript();
	$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
	?>

	<?php $this->offer_store = 0;?>
	<?php if(empty($this->offer_store)):?>
		<?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl'; ?>
		<div class="sitestore_viewstores_head">
			<?php echo $this->htmlLink($this->sitestore->getHref(), $this->itemPhoto($this->sitestore, 'thumb.icon', '', array('align' => 'left'))) ?>
			<?php if(!empty($this->can_edit) && empty($this->offer_store)):?>
			<div class="fright">
				<a href='<?php echo $this->url(array('store_id' => $this->sitestore->store_id), 'sitestore_edit', true) ?>' class='buttonlink icon_sitestores_dashboard'><?php echo $this->translate('Dashboard');?></a>
			</div>
		<?php endif;?>
		<h2>	
			<?php echo $this->sitestore->__toString() ?>	
			<?php echo $this->translate('&raquo; '); ?>
			<?php echo $this->htmlLink($this->sitestore->getHref(array('tab'=>$this->tab_selected_id)), $this->translate('Coupons')) ?>
		</h2>
	</div>
<?php endif;?>
<div class="clr">
	<?php echo $this->form->render($this) ?>
</div>

<?php
$this->headScript()
->appendFile($this->layout()->staticBaseUrl . 'externals/calendar/calendar.compat.js');
$this->headLink()
->appendStylesheet($this->layout()->staticBaseUrl . 'externals/calendar/styles.css');
?>

<script type="text/javascript">
	var seao_dateFormat = '<?php echo Engine_Api::_()->seaocore()->getLocaleDateFormat(); ?>';

	function setEndMinDate( element, date ) {
		scriptJquery('#end_time-date').datepicker( 'option', 'minDate', date );
	}

// START CALENDAR WORK FOR COUPON START- END DATE
en4.core.runonce.add(function()
{
	initializeCalendarDate(seao_dateFormat, cal_start_time, cal_end_time, 'start_time', 'end_time');
	cal_start_time_onHideStart();
});

var cal_start_time_onHideStart = function(){
	cal_starttimeDate_onHideStart(seao_dateFormat, cal_start_time, cal_end_time, 'start_time', 'end_time');
};
// END CALENDAR WORK FOR COUPON START- END DATE

var maxRecipients = 10000;
en4.core.runonce.add(function() {

//    var productType = scriptJquery('#product_type').value;
//  if((productType == 'bundled' ) || productType == 'grouped'){
	let productidsAutocompleteData = {
		'store_ids': <?php echo $this->sitestore->store_id ?>, 'product_ids': scriptJquery('#product_ids').val()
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
				<span class="selective-dropdown-list-title">${item.label}</span>
				</li> 
				</ul>
				`;
			}
		},
		onItemAdd: function(value, $item) {
			if (scriptJquery('#product_ids-wrapper').length) {
				scriptJquery('#product_ids-wrapper').css( 'display', 'block' );
				const currIds = scriptJquery('#product_ids').val();

				(currIds) ? scriptJquery('#product_ids').val(this.options[value].id + "," + currIds) : scriptJquery('#product_ids').val(this.options[value].id)
			}

			productidsAutocompleteData = {
				'store_ids': <?php echo $this->sitestore->store_id ?>, 
				'product_ids': scriptJquery('#product_ids').val()
			}      
		},
		onItemRemove: function(value) {
			let currIds = '';
			for(let item of this.items) {
				if(currIds) currIds += ',';
				currIds = this.options[item].id;
			}
			scriptJquery('#product_ids').val(currIds);
		}
	});

});
  //<!--
  window.addEventListener('DOMContentLoaded', function() {
  	var url_enable = '<?php echo $this->enable_url;?>'; 
  	if(url_enable != 0)
  		scriptJquery('#url-wrapper').css( 'display', 'block' );
  	else
  		scriptJquery('#url-wrapper').css( 'display', 'none' );
  	var pageurlcontainer = document.getElementById('coupon_code-element');
  	var language = '<?php echo $this->translate($this->string()->escapeJavascript("Check Availability")) ?>';
  	var newdiv = document.createElement('div');
  	newdiv.id = 'coupon_code_varify';
  	newdiv.innerHTML = "<a href='javascript:void(0);'  name='check_availability' id='check_availability' onclick='PageUrlBlur();return false;' class='check_availability_button'>" + language + "</a> <br />";
  	pageurlcontainer.insertBefore(newdiv, pageurlcontainer.childNodes[3]);
  });

  if(scriptJquery('#discount_type').length) {
  	scriptJquery('#discount_type').on('change', function(){
  		if(scriptJquery('#discount_type').val() == 1)
  		{
  			document.getElementById('price-wrapper').style.display = 'block';
  			document.getElementById('rate-wrapper').style.display = 'none';
  		}
  		else{
  			document.getElementById('price-wrapper').style.display = 'none';
  			document.getElementById('rate-wrapper').style.display = 'block';
  		}
  	});
  	window.addEventListener('DOMContentLoaded', function() {
  		if(scriptJquery('#discount_type').val() == 1)
  		{
  			document.getElementById('price-wrapper').style.display = 'block';
  			document.getElementById('rate-wrapper').style.display = 'none';
  		}
  		else{
  			document.getElementById('price-wrapper').style.display = 'none';
  			document.getElementById('rate-wrapper').style.display = 'block';
  		}
  	});
  }

  function PageUrlBlur(post) {

      //var returnvalue = true;
      if (scriptJquery('#coupon_code_alert').length == 0) {
      	var pageurlcontainer = document.getElementById('coupon_code-element');
      	var newdiv = document.createElement('span');
      	newdiv.id = 'coupon_code_alert';
      	if('undefined' === typeof post){
      		newdiv.innerHTML = '<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/loading.gif" />';
      		pageurlcontainer.insertBefore(newdiv, pageurlcontainer.childNodes[4]);
      	}
      	else{
      		newdiv.innerHTML = '';
      		pageurlcontainer.insertBefore(newdiv, pageurlcontainer.childNodes[4]);
      	}
      }
      else {
      	if('undefined' === typeof post)
      		scriptJquery('#coupon_code_alert').html('<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/loading.gif" />');
      	else
      		scriptJquery('#coupon_code_alert').html('');
      }
      var url = '<?php echo $this->url(array('action' => 'coupon-url-validation' ), 'sitestoreoffer_general', true);?>';
      en4.core.request.send(scriptJquery.ajax({
      	url : url,
      	method : 'get',
      	dataType : 'json',
      	data : {
      		coupon_code : scriptJquery('#coupon_code').val(),
      		format : 'json'
      	},

      	success : function(responseJSON) {
      		if (responseJSON.success == 0) {
      			if('undefined' === typeof post){
      				if (scriptJquery('#coupon_code_alert').length)
      					scriptJquery('#coupon_code_alert').html(responseJSON.error_msg);
      			}
      			else{
      				scriptJquery('#coupon_code_alert').html(responseJSON.error_msg);
      				if (scriptJquery('#coupon_code_alert').length) {
      					scriptJquery('#coupon_code_alert').html(responseJSON.error_msg);
      				}
      				showdetail(false);
      			}
      		}
      		else{
      			if('undefined' === typeof post){
      				if (scriptJquery('#coupon_code_alert').length)
      					scriptJquery('#coupon_code_alert').html(responseJSON.success_msg);
      			}
      			else{
      				if (scriptJquery('#coupon_code_alert').length)
      					scriptJquery('#coupon_code_alert').html('');
      				showdetail(true);
      			}

      		}
      	}
      }));
  }

  function post () {
  	document.getElementById('submit_form').submit();
  }

  function imageupload () {

  	scriptJquery('#imageName').val('');
  	scriptJquery('#imageenable').val(0);
  	scriptJquery('#photo').html('');
  	scriptJquery('#photo_id_filepath').val('');

  	if(scriptJquery('#validation_image').length){
  		document.getElementById("image-element").removeChild(scriptJquery('#validation_image'));
  	}
  	form = document.getElementById('submit_form');

  	var  url_action= '<?php echo $this->url(array('module' => 'sitestoreoffer', 'controller' => 'index', 'action' => 'upload'), 'default', true) ?>';

  	ajaxUpload(form,
  		url_action,'photo',
  		'<center><img src=\"<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreoffer/externals/images/loader.gif\" border=\'0\' />','');

  	document.getElementById("loading_image").style.display="block";
  	document.getElementById("loading_image").innerHTML='<img src=\"<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreoffer/externals/images/loader.gif\" border=\'0\' /> ' + '<?php echo $this->string()->escapeJavascript($this->translate("Uploading image...")) ?>';

  	document.getElementById('photo').style.visibility="Hidden";
  }

  function showdetail(return_value) {
  	console.log(return_value);
  	var validationFlage = 0;
  	if (scriptJquery('#title').val() == '')
  	{
  		if(!scriptJquery('#validation_offer_description').length){
  			var div_title_name = document.getElementById("title-element");
  			if(scriptJquery('#validation_offer_title').length)
  				scriptJquery('#validation_offer_title').html('');
  			var myElement = scriptJquery.crtEle("p");
  			myElement.html('<?php echo $this->string()->escapeJavascript($this->translate("* Please enter a title.")) ?>');
  			myElement.addClass("error");
  			myElement.attr("id", "validation_offer_title");
  			div_title_name.appendChild(myElement.get(0));
  			validationFlage=1;
  		}
  	}
  	else{
  		if(scriptJquery('#validation_offer_title').length)
  			scriptJquery('#validation_offer_title').html('');
  	}

//		var str = scriptJquery('#coupon_code').value;
//    if(!scriptJquery('#coupon_code').value){
//    var div_title_name = document.getElementById("coupon_code-element");
//					var myElement = scriptJquery.crtEle("p");
//					myElement.innerHTML = '<?php //echo $this->string()->escapeJavascript($this->translate("* Please enter a valid coupon code.")) ?>';
//					myElement.addClass("error");
//					myElement.id = "validation_offer_code";
//					div_title_name.appendChild(myElement);
//					validationFlage=1;
//    }else{
//     var coupon_error = setTimeout('PageUrlBlur(1)', 100);
//     alert('manisha' + coupon_error);
//     if(coupon_error == 0)
//       return false;
//    }

if (scriptJquery('#description').val() == '')
{
	if(!scriptJquery('#validation_offer_description').length){
		var div_description_name = document.getElementById("description-element");
		if(scriptJquery('#validation_offer_description').length)
			scriptJquery('#validation_offer_description').html('');
		var myElement = scriptJquery.crtEle("p");
		myElement.html('<?php echo $this->string()->escapeJavascript($this->translate("* Please enter description.")) ?>');
		myElement.addClass("error");
		myElement.attr("id", "validation_offer_description");
		div_description_name.appendChild(myElement.get(0));
		validationFlage=1;
	}
}
else{
	if(scriptJquery('#validation_offer_description').length)
		scriptJquery('#validation_offer_description').html('');
}

if(scriptJquery('#discount_type').val() == 1)
	var discount_amount = scriptJquery('#price').val();
else
	var discount_amount = scriptJquery('#rate').val();

if(discount_amount == '' || discount_amount == 0)
{
	if(scriptJquery('#discount_type').val() == 1)
		var discount_error_name = document.getElementById("price-element");
	else
		var discount_error_name = document.getElementById("rate-element");
	if(scriptJquery('#validation_discount_amount').length)
		scriptJquery('#validation_discount_amount').html('');
	var myElement = scriptJquery.crtEle("p");
	myElement.html('<?php echo $this->string()->escapeJavascript($this->translate("* Please enter a value for discount other than 0.")) ?>');
	myElement.addClass("error");
	myElement.attr("id", "validation_discount_amount");
	discount_error_name.appendChild(myElement.get(0));
	validationFlage=1;
}

else {
	if(scriptJquery('#discount_type').val() == 1)
	{
		if(!(/^(?:\d+|\d*\.\d+)$/.test(discount_amount))){
			var discount_error_name = document.getElementById("price-element");
			if(scriptJquery('#validation_discount_amount').length)
				scriptJquery('#validation_discount_amount').html('');
			var myElement = scriptJquery.crtEle("p");
			myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("* Please enter a valid Number.")) ?>';
			myElement.addClass("error");
			myElement.id = "validation_discount_amount";
			discount_error_name.appendChild(myElement.get(0));
			validationFlage=1;
		}
	}
	else{
		if(isNaN(discount_amount) || discount_amount < 0 || discount_amount > 100){
			var discount_error_name = document.getElementById("rate-element");
			if(scriptJquery('#validation_discount_amount').length)
				scriptJquery('#validation_discount_amount').html('');
			var myElement = scriptJquery.crtEle("p");
			myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("* Please enter discount amount in 1 - 100 range.")) ?>';
			myElement.addClass("error");
			myElement.id = "validation_discount_amount";
			discount_error_name.appendChild(myElement.get(0));
			validationFlage=1;
		}
		else{
			if(scriptJquery('#validation_discount_amount').length)
				scriptJquery('#validation_discount_amount').html('');
		}
	}
}

var min_purchase = scriptJquery('#minimum_purchase').val();
if(min_purchase != 0 && min_purchase != ''){
	if(!(/^(?:\d+|\d*\.\d+)$/.test(min_purchase))){
		var discount_error_name = document.getElementById("minimum_purchase-element");
		if(scriptJquery('#validation_min_purchase').length)
			scriptJquery('#validation_min_purchase').html('');
		var myElement = document.createElement("p");
		myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("* Please enter a valid positive number.")) ?>';
		myElement.classList.add("error");
		myElement.id = "validation_min_purchase";
		discount_error_name.appendChild(myElement);
		validationFlage=1;
	}
	else{
		if(scriptJquery('#validation_min_purchase').length)
			scriptJquery('#validation_min_purchase').html('');
	}
}

var min_product = scriptJquery('#min_product_quantity').val();
if(min_product != 0 || min_product != ''){
	if(!(/^\+?[0-9]\d*$/.test(min_product))){
		var discount_error_name = document.getElementById("min_product_quantity-element");
		if(scriptJquery('#validation_product_qty').length)
			scriptJquery('#validation_product_qty').html('');
		var myElement = document.createElement("p");
		myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("* Please enter a valid positive number.")) ?>';
		myElement.classList.add("error");
		myElement.id = "validation_product_qty";
		discount_error_name.appendChild(myElement);
		validationFlage=1;
	}
	else{
		if(scriptJquery('#validation_product_qty').length)
			scriptJquery('#validation_product_qty').html('');
	}
}
var claim_user_count = scriptJquery('#claim_user_count').val();
if(claim_user_count != 0 || claim_user_count != ''){
	if(!(/^\+?[0-9]\d*$/.test(claim_user_count))){
		var discount_error_name = document.getElementById("claim_user_count-element");
		if(scriptJquery('#validation_user_claim').length)
			scriptJquery('#validation_user_claim').html('');
		var myElement = document.createElement("p");
		myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("* Please enter a valid positive number.")) ?>';
		myElement.classList.add("error");
		myElement.id = "validation_user_claim";
		discount_error_name.appendChild(myElement);
		validationFlage=1;
	}
	else{
		if(scriptJquery('#validation_user_claim').length)
			scriptJquery('#validation_user_claim').html('');
	}
}

var claim_count = scriptJquery('#claim_count').val();
if(claim_count != 0 || claim_count != ''){
	if(!(/^\+?[0-9]\d*$/.test(claim_count))){
		var discount_error_name = document.getElementById("claim_count-element");
		if(scriptJquery('#validation_claim_count').length)
			scriptJquery('#validation_claim_count').html( '' );
		var myElement = document.createElement("p");
		myElement.innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("* Please enter a valid positive number.")) ?>';
		myElement.classList.add("error");
		myElement.id = "validation_claim_count";
		discount_error_name.appendChild(myElement);
		validationFlage=1;
	}
	else{
		if(scriptJquery('#validation_claim_count').length)
			scriptJquery('#validation_claim_count').html( '' );
	}
}

if(return_value){
	if(validationFlage == 1){
		return false;
	}
}
else 
	return false;

var title = scriptJquery('#title').val();
var description = scriptJquery('#description').val();
var claims = scriptJquery('#claim_count').val();
if(scriptJquery('#discount_type').val() == 1)
	var discount_amount = scriptJquery('#price').val();
else
	var discount_amount = scriptJquery('#rate').val();

var min_purchase = scriptJquery('#minimum_purchase').val();
var url = en4.core.baseUrl + 'sitestoreoffer/index/preview/discount_amount/' + discount_amount + '/minimum_purchase/' + min_purchase;
Smoothbox.open(url);
}

en4.core.runonce.add(function(){

    // check end date and make it the same date if it's too
    cal_end_time.calendars[0].start = new Date( scriptJquery('#end_time-date').val() );
    // redraw calendar
    cal_end_time.navigate(cal_end_time.calendars[0], 'm', 1);
    cal_end_time.navigate(cal_end_time.calendars[0], 'm', -1);
    
    cal_start_time.calendars[0].start = new Date( scriptJquery('#start_time-date').val() );
    // redraw calendar
    cal_start_time.navigate(cal_start_time.calendars[0], 'm', 1);
    cal_start_time.navigate(cal_start_time.calendars[0], 'm', -1);
    
    initializeCalendarDate(seao_dateFormat, cal_start_date, cal_end_date, 'start_time', 'end_time');
    cal_start_date_onHideStart();
});

var cal_start_date_onHideStart = function(){
	cal_starttimeDate_onHideStart(seao_dateFormat, cal_start_date, cal_end_date, 'start_time', 'end_time');
};

window.addEventListener('DOMContentLoaded', function() {

	if(document.getElementById('end_settings-1').checked) {
		document.getElementById("end_time-wrapper").style.display = "block";
	}

});
</script>


<script type="text/javascript">

	var endsettingss = 0;

	function updateTextFields(value) {
		if (value == 0)
		{
			if(scriptJquery("#end_time-wrapper").length)
				scriptJquery("#end_time-wrapper").css( 'display', 'none' );
		} else if (value == 1)
		{ if(scriptJquery("#end_time-wrapper").length)
		scriptJquery("#end_time-wrapper").css( 'display', "block" );                                                                
	}
}

function showproducts()
{

}
en4.core.runonce.add(updateTextFields(endsettingss));

</script>
<?php else: ?>
	<?php if(empty($this->offer_store)):?>
		<?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl'; ?>
		<div class="sitestore_viewstores_head">
			<?php echo $this->htmlLink($this->sitestore->getHref(), $this->itemPhoto($this->sitestore, 'thumb.icon', '', array('align' => 'left'))) ?>
			<?php if(!empty($this->can_edit) && empty($this->offer_store)):?>
			<div class="fright">
				<a href='<?php echo $this->url(array('store_id' => $this->sitestore->store_id), 'sitestore_edit', true) ?>' class='buttonlink icon_sitestores_dashboard'><?php echo $this->translate('Dashboard');?></a>
			</div>
		<?php endif;?>
		<h2>	
			<?php echo $this->sitestore->__toString() ?>	
			<?php echo $this->translate('&raquo; '); ?>
			<?php echo $this->htmlLink($this->sitestore->getHref(array('tab'=>$this->tab_selected_id)), $this->translate('Coupons')) ?>
		</h2>
	</div>
<?php endif;?>
<div class="tip">
	<span>
		<?php echo $this->translate("Your maximum limit to create coupon has been reached. Please contact to site admin."); ?>
	</span>
</div>
<?php endif; ?>
