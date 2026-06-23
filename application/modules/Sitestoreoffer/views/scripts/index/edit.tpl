<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreoffer
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()
        ->appendStylesheet($this->layout()->staticBaseUrl
                . 'application/modules/Sitestoreoffer/externals/styles/style_sitestoreoffer.css');
$this->headScript()
    ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Core/externals/scripts/composer.js');
?>
<?php if(empty($this->offer_store)):?>
	<?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl'; ?>
	<div class="sitestore_viewstores_head">
		 <?php echo $this->htmlLink($this->sitestore->getHref(), $this->itemPhoto($this->sitestore, 'thumb.icon', '', array('align' => 'left'))) ?>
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

// START CALENDAR WORK FOR COUPON START- END DATE
  en4.core.runonce.add(function()
  {
    var showCurrentTime = false;
    var currentTime = "<?php echo date('m/d/Y', time()); ?>";
    
    <?php if(strtotime($this->sitestoreoffer->start_time) > time() ) : ?>
      showCurrentTime = true;
    <?php endif; ?>
//    setTimeout(function(){initializeCalendarDate(seao_dateFormat, cal_start_time, cal_end_time, 'start_time', 'end_time', showCurrentTime, currentTime);
//    cal_start_time_onHideStart();}, 200);
      initializeCalendarDate(seao_dateFormat, cal_start_date, cal_end_date, 'start_date', 'end_date', showCurrentTime, currentTime);
    cal_start_date_onHideStart();
  });
  
  var cal_start_time_onHideStart = function(){
    cal_starttimeDate_onHideStart(seao_dateFormat, cal_start_time, cal_end_time, 'start_time', 'end_time');
  };
// END CALENDAR WORK FOR COUPON START- END DATE

  //<!--
   var maxRecipients = 10000;
   var temp_product_ids = '<?php echo $this->tempMappedIdsStr; ?>';
    window.addEventListener('DOMContentLoaded', function() {
//    var productType = scriptJquery('#product_type').value;    
//    if(productType == 'bundled' || productType == 'grouped'){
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
                    'store_ids': <?php echo $this->sitestore->store_id ?>, 
                    'product_ids': scriptJquery('#product_ids').val()}      
            }
        });
  });

window.addEventListener('DOMContentLoaded', function() {
//		var enable_public_private = '<?php //echo $this->enable_public_private;?>';
    var url_enable = '<?php echo $this->enable_url;?>';
//    if(enable_public_private != 1)
//        scriptJquery('#public-wrapper').css( 'display', 'block' );
//    else
//        scriptJquery('#public-wrapper').css( 'display', 'none' );
      
    if(url_enable != 0)
        scriptJquery('#url-wrapper').css( 'display', 'block' );
    else
        scriptJquery('#url-wrapper').css( 'display', 'none' );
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

  });

  // -->
</script>


<script type="text/javascript">

  var myCalStart = false;
  var myCalEnd = false;

  var endsettingss = '<?php echo $this->sitestoreoffer->end_settings;?>';
  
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

  en4.core.runonce.add(updateTextFields(endsettingss));
  
      function removeFromToValue(id, elmentValue, element) {
    // code to change the values in the hidden field to have updated values
    // when recipients are removed.
    var toValues = temp_product_ids;
    var toValueArray = toValues.split(",");
    var toValueIndex = "";
    


      for (var i = 0; i < toValueArray.length; i++){
        if (toValueArray[i] == id) 
          toValueIndex = i;
      }
      toValueArray.splice(toValueIndex, 1);
      temp_product_ids = toValueArray.join();

//    var checkMulti = id.search(/,/);
    // check if we are removing multiple recipients
//    if (checkMulti!=-1) {
//      var recipientsArray = id.split(",");
//      for (var i = 0; i < recipientsArray.length; i++){
//        // removeToValue(recipientsArray[i], toValueArray, elmentValue);
//        for (var i = 0; i < toValueArray.length; i++){
//          if (toValueArray[i]==recipientsArray[i]) 
//            toValueIndex =i;
//        }
//        toValueArray.splice(toValueIndex, 1);
//        scriptJquery(elmentValue).value = toValueArray.join();
//      }
//    } else {
//      //      removeToValue(id, toValueArray, elmentValue);
//      for (var i = 0; i < toValueArray.length; i++){
//        if (toValueArray[i]==id) toValueIndex =i;
//      }
//      toValueArray.splice(toValueIndex, 1);
//      scriptJquery(elmentValue).value = toValueArray.join();
//    }

    // hide the wrapper for element if it is empty
    if (scriptJquery(elmentValue).val()==""){
      scriptJquery(elmentValue+'-wrapper').css('height', '0');
      scriptJquery(elmentValue+'-wrapper').css('display', 'none');
    }
    scriptJquery(element).disabled = false;
  }

</script>
<?php
// SHOW DEFAULT ADDED PRODUCTS IN THE EDIT FORM.
if (!empty($this->productArray) && !empty($this->tempMappedIdsStr)):
  $productSpan = '<input type="hidden" id="product_ids" value="' . $this->tempMappedIdsStr . '" name="product_ids">';
  foreach ($this->productArray as $product) {
    $product['title'] = str_replace("'", "\'", $product['title']);
    $product['title'] = str_replace('"', '\"', $product['title']);
    $productSpan .= '<span id="tospan_' . $product['title'] . '_' . $product['id'] . '" class="tag">' . $product['title'] . '<a onclick="this.parentNode.remove();removeFromToValue(&quot;' . $product['id'] . '&quot;, &quot;product_ids&quot; , &quot;product_name&quot;);" href="javascript:void(0);">x</a></span>';
  }
  ?>
  <script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function() {
      document.getElementById("product_ids-element").innerHTML = '<?php echo $productSpan; ?>';
      document.getElementById("product_ids-wrapper").style.display = 'block';
    });
  </script>
<?php endif; ?>

