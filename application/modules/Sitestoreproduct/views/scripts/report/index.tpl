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
   <?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>
<?php
  $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitestoreproduct/externals/scripts/core.js');
 
  include APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl';
  include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/edit_tabs.tpl'; 
?>
	<div class="layout_middle">
     <?php 
    ?>

    <div class="sitestore_edit_content">
      <div class="sitestore_edit_header">
				<a href='<?php echo $this->url(array('store_url' => $this->sitestoreUrl), 'sitestore_entry_view', true) ?>' class="sitestoreproduct_buttonlink"><?php echo $this->translate('View Store'); ?></a>
				<h3><?php echo $this->translate('Dashboard: ').$this->sitestore->title; ?></h3>
			</div>
      <div id="show_tab_content">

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
    if (scriptJquery(elmentValue).val() == ""){
      scriptJquery(elmentValue+'-wrapper').css('height', '0');
      scriptJquery(elmentValue+'-wrapper').css('display', 'none');
    }
    scriptJquery(element).prop('disabled', false);
  }
 
  function removeToValue(id, toValueArray, elmentValue) {
    for (var i = 0; i < toValueArray.length; i++){
      if (toValueArray[i]==id) toValueIndex =i;
    }
    toValueArray.splice(toValueIndex, 1);
    scriptJquery(elmentValue).value(toValueArray.join());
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
          url: '<?php echo $this->url(array('module' => 'sitestoreproduct', 'controller' => 'report', 'action' => 'suggeststores'), 'default', true) ?>',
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

en4.core.runonce.add(function()
  {
    
    monthList = [];
          
    if( scriptJquery('#start_cal-minute') ) scriptJquery('#start_cal-minute').css( 'display', 'none' );
    if( scriptJquery('#start_cal-ampm') ) scriptJquery('#start_cal-ampm').css( 'display', 'none' );
    if( scriptJquery('#start_cal-hour') ) scriptJquery('#start_cal-hour').css( 'display', 'none' );
    if( scriptJquery('#end_cal-minute') ) scriptJquery('#end_cal-minute').css( 'display', 'none' );
    if( scriptJquery('#end_cal-ampm') ) scriptJquery('#end_cal-ampm').css( 'display', 'none' );
    if( scriptJquery('#end_cal-hour') ) scriptJquery('#end_cal-hour').css( 'display', 'none' );
    if( scriptJquery('#store_name-wrapper') ) scriptJquery('#store_name-wrapper').css( 'display', 'none' );

    var empty = '<?php echo $this->empty; ?>';
    var no_ads = '<?php echo $this->no_ads ?>';
   
    form = scriptJquery('#store_report_form');
    form.attr("method","get");
    var e3 = scriptJquery('#product_name-wrapper');
    e3.css('display', 'none');
    
    var e4 = scriptJquery('#store_name-wrapper');
    e4.css('display', 'none');
    
    var e5 = scriptJquery('#select_product-wrapper');
    e5.css('display', 'none');
    
    var e6 = scriptJquery('#store_ids-wrapper');
    e6.css('display', 'none');
    
    var e7 = scriptJquery('#product_ids-wrapper');
    e7.css('display', 'none');
//    
//    var e8 = scriptJquery('#listing_based_on-wrapper');
//    e8.css('display', 'none');

    onstoreChange(scriptJquery('#select_store'));
    onproductChange(scriptJquery('#select_product'));
    onChangeTime(scriptJquery('#time_summary'));
    onchangeFormat(scriptJquery('#format_report'));

    // display message tip
    if(empty == 1) {
      if(no_ads == 1) {
	scriptJquery('#tip2').css( 'display', 'block' );
      } else {
	scriptJquery('#tip').css( 'display', 'block' );
      }
    }
          
  });

  function onstoreChange(formElement) {
    var e1 = formElement.val();
    if(e1 == 'all' || e1 == 'current_store') 
    {
      scriptJquery('#store_name-wrapper').css('display', 'none');
      
      if(scriptJquery('#store_ids').val())
      {
        scriptJquery('#store_ids').val(null);
        scriptJquery('#store_ids-element').find('.tag').remove();
        
        storeidsAutocomplete.setOptions({
          'postData' : {'store_ids': scriptJquery('#store_ids').val()}
        });
        
        productidsAutocomplete.setOptions({
          'postData' : {'store_ids': scriptJquery('#store_ids').val(), 'select_store' : scriptJquery('#select_store').val(), 'product_ids': scriptJquery('#product_ids').val()}
        });
      }
      
      if(scriptJquery('#product_ids').val())
      {
        scriptJquery('#product_ids').val(null);
        scriptJquery('#product_ids-element').find('.tag').remove();
        
        productidsAutocomplete.setOptions({
          'postData' : {'store_ids': scriptJquery('#store_ids').val(), 'select_store' : scriptJquery('#select_store').val(), 'product_ids': scriptJquery('#product_ids').val()}
        });
      }
      
    }
    else {
      scriptJquery('#store_name-wrapper').css('display', 'block');
      
      if(scriptJquery('#product_ids').val())
      {
        scriptJquery('#product_ids').val(null);
        scriptJquery('#product_ids-element').find('.tag').remove();
        
        productidsAutocomplete.setOptions({
          'postData' : {'store_ids': scriptJquery('#store_ids').val(), 'select_store' : scriptJquery('#select_store').val(), 'product_ids': scriptJquery('#product_ids').val()}
      });
      }
    }
    
//    if( e1 != 'current_store' )
//      scriptJquery('#listing_based_on-wrapper').css('display', 'block');
//    else
//      scriptJquery('#listing_based_on-wrapper').css('display', 'none');
  }
  
  function onreportDependChange(formElement) {
    var e1 = formElement.val();
    if(e1 == 'order') {
      scriptJquery('#select_product-wrapper').css('display', 'none');
      scriptJquery('#product_name-wrapper').css('display', 'none');
      
    }
    else if(e1 == 'product') {
      scriptJquery('#select_product-wrapper').css('display', 'block');
    }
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

    form = scriptJquery('#store_report_form');
		if(formElement.val() == 1) {
      scriptJquery('#tip').css( 'display', 'none' );
    }
  }
    
</script>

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
      <div>
        <?php echo $this->reportform->render($this) ?>
      </div>    
      <div id="report_loading_image"></div>
    </div> 
  </div> 
</div>
