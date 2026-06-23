<?php 
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php include_once APPLICATION_PATH . '/application/modules/Sitestoreproduct/views/scripts/navigation_views.tpl'; 
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'externals/calendar/calendar.compat.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'externals/calendar/styles.css');
$this->headScript()
    ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Core/externals/scripts/composer.js');
?>

<?php
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>

<div class='sitestoreproduct_create_product'>
  <?php if (!empty($this->quota) && $this->current_count >= $this->quota): ?>
    <div class="tip"> 
      <span>
        <?php echo $this->translate("Not allowed to create products because maximum number of products already created. You have <b>%s</b> products created in this store and package allowed you <b>%s</b> product's creation.", $this->current_count, $this->quota); ?>         
      </span>
    </div>
    <?php return; ?>
    <br/>
  <?php elseif(!empty($this->allowSellingProducts) && empty($this->isAnyCountryEnable) && !empty($this->sitestoreproduct_render) && ($this->sitestoreproduct_render != "downloadable") && ($this->sitestoreproduct_render != "virtual")): ?>
    <div class="tip"> 
      <span>
				<?php echo $this->translate("There are no location configured by site administrator for the shipment."); ?>
      </span>
    </div>
    <?php return; ?>
  <?php elseif(!empty($this->allowSellingProducts) && empty($this->shipping_method_exist) && !empty($this->sitestoreproduct_render) && ($this->sitestoreproduct_render != "downloadable") && ($this->sitestoreproduct_render != "virtual")): ?>
    <div class="tip"> 
      <span>
				<?php echo $this->translate("No shipping methods have been configured for this store yet. Please %1sclick here%2s to configure shipping methods for your store so that you can start selling.", '<a href="'.$this->url(array('action' => 'store','store_id' => $this->sitestore->store_id, 'type' => 'index', 'menuId' => '51', 'method' => 'shipping-methods'), 'sitestore_store_dashboard', true).'">', '</a>'); ?>
      </span>
    </div>
    <?php return; ?>
  <?php elseif($this->category_count > 0): ?>
    <?php if (!empty($this->sitestoreproduct_render)) : ?>
      <?php if(!empty($this->lessSimpleProductType)) : ?>
        <div class="tip"> 
          <span>
            <?php echo $this->translate("You can not create this type of product currently, because at least two products are required to create this product type."); ?>
          </span>
        </div>
        <?php return; ?>
      <?php endif; ?>
      <?php if( $this->countProductTypes == 1 ) : 
        $this->form->setTitle($this->translate("Create New Product"));
      else:
        $this->form->setTitle($this->translate("2. Create New Product"));
      endif;
      $this->form->setDescription("<p>Create your product by configuring the various properties below.</p>");
      $this->form->addDecorator('Description', array('placement' => Zend_Form_Decorator_Abstract::PREPEND, 'escape' => false));
      echo $this->form->setAttrib('class', 'global_form sr_sitestoreproduct_create_list_form')->render($this);
      ?>
      <?php if ($this->languageCount > 1 && $this->multiLanguage): ?>
    
      <div id="multiLanguageTitleLinkShow" class="form-wrapper">
        <div class="form-label">&nbsp;</div>
        <div class="form-element">
          <a href="javascript: void(0);" onclick="return multiLanguageTitleOption(2);" style="text-decoration: none;"><b><?php echo $this->translate("Create Title in the multiple languages supported by this website."); ?></b></a>
        </div>
      </div>

      <div id="multiLanguageTitleLinkHide" class="form-wrapper">
        <div class="form-label">&nbsp;</div>
        <div class="form-element">
          <a href="javascript: void(0);" onclick="return multiLanguageTitleOption(1);" style="text-decoration: none;"><b><?php echo $this->translate("Create Title in the primary language of this website."); ?></b></a>
        </div>
      
      </div>
          <div id="multiLanguageBodyLinkShow" class="form-wrapper">
        <div class="form-label">&nbsp;</div>
        <div class="form-element">
          <a href="javascript: void(0);" onclick="return multiLanguageBodyOption(2);" style="text-decoration: none;"><b><?php echo $this->translate("Create Short Description in the multiple languages supported by this website."); ?></b></a>
        </div>
      </div>

      <div id="multiLanguageBodyLinkHide" class="form-wrapper">
        <div class="form-label">&nbsp;</div>
        <div class="form-element">
          <a href="javascript: void(0);" onclick="return multiLanguageBodyOption(1);" style="text-decoration: none;"><b><?php echo $this->translate("Create Short Description in the primary language of this website."); ?></b></a>
        </div>
        
      </div>
          <div id="multiLanguageOverviewLinkShow" class="form-wrapper">
        <div class="form-label">&nbsp;</div>
        <div class="form-element">
          <a href="javascript: void(0);" onclick="return multiLanguageOverviewOption(2);" style="text-decoration: none;"><b><?php echo $this->translate("Create Overview in the multiple languages supported by this website."); ?></b></a>
        </div>
      </div>

      <div id="multiLanguageOverviewLinkHide" class="form-wrapper">
        <div class="form-label">&nbsp;</div>
        <div class="form-element">
          <a href="javascript: void(0);" onclick="return multiLanguageOverviewOption(1);" style="text-decoration: none;"><b><?php echo $this->translate("Create Overview in the primary language of this website."); ?></b></a>
        </div>
      </div>
    <?php endif; ?>
      
    <?php endif; ?>
  <?php endif; ?>


<?php $this->tinyMCESEAO()->addJS();?>


<!--CONDITIONS FOR TWO STEP FORM AND VARIOUS DEPENDENCIES ON PRODUCT-->
<?php if (!empty($this->withNoSingleProduct)): ?>
    <div class="tip"> 
      <span>
				 <?php echo $this->translate("You do not have created products in this store that's why you will not be permitted for creating %s products.", $this->productTypeName); ?>
      </span>
    </div>
<?php return; endif; ?>

<?php if (!empty ($this->viewType)): ?>
<?php if(empty($this->productType)) : ?>
<div class="tip"> 
      <span>
				 <?php echo $this->translate("There are no product type available for creating products."); ?>
      </span>
    </div>
<?php return; endif; ?>

		<?php if(!empty($this->page_id)) : ?>
			<form id='product_type_form' class="global_form" method="post" action="<?php echo $this->url(array('action' => 'create', 'store_id' => $this->sitestore->store_id, 'page_id' => $this->page_id), 'sitestoreproduct_general', true); ?>" >
		<?php else: ?>
			<form id='product_type_form' class="global_form" method="post" action="<?php echo $this->url(array('action' => 'create', 'store_id' => $this->sitestore->store_id, 'tab' => $this->tab_selected_id), 'sitestoreproduct_general', true); ?>" >
		<?php endif; ?>
    <div>
      <div>
        <h3>1. <?php echo $this->translate("Choose a Product Type"); ?></h3>
        <p class="form-description"><?php echo $this->translate("Select a product type that best matches your product's profile. This selection will allow you to access the appropriate set of features required to sell your product on %s. (Note: You can not change the type of your product later.)", $this->site_title); ?></p>
        <div class="form-elements">
          <div id="product_type-wrapper" class="form-wrapper">
            <div id="product_type-label" class="form-label">
              <label class="required" for="product_type"><?php echo  $this->translate("Product Type") ?></label>
            </div>
            <div id="product_type-element" class="form-element">
              <select id="product_type" name="product_type" class="mright5">
              <?php foreach ($this->productType as $type) : ?>
                <option value="<?php echo $type ?>" >
                <?php
                    switch ($type) {
                      case 'simple':
                        echo $this->translate('Simple Product');
                        break;

                       case 'grouped':
                        echo $this->translate('Grouped Product');
                        break;

                       case 'configurable':
                        echo $this->translate('Configurable Product');
                        break;

                      case 'virtual':
                        echo $this->translate('Virtual Product');
                        break;

                       case 'bundled':
                        echo $this->translate('Bundled Product');
                        break;

                       case 'downloadable':
                        echo $this->translate('Downloadable Product');
                        break;

                      default:
                        echo $this->translate('Simple Product');
                        break;
                    }?>
                </option>  
                <?php endforeach; ?>
              </select>
              <a href="javascript:void(0)" onclick="window.open ('<?php echo $this->url(array('action' => 'product-type-details'), 'sitestoreproduct_general', true); ?>', null, 'width=450, height=400 resizable=0')" ><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Seaocore/externals/images/help.gif" /></a>
            </div>
          </div>
          <div id="buttons-wrapper" class="form-wrapper">
            <div id="buttons-label" class="form-label">              
            </div>
            <div id="buttons-element" class="form-element">
              <button type="submit" name="select" ><?php echo $this->translate("Create Product") ?></button>
            </div>
           </div>
        </div>
      </div>
    </div>
  </form>
<?php return; ?>
<?php endif; ?>
<!--END OF PRODUCT TYPE CONDITIONS-->
</div>
<script type="text/javascript">
var seao_dateFormat = '<?php echo Engine_Api::_()->seaocore()->getLocaleDateFormat(); ?>';
  en4.core.runonce.add(function()
  {
    scriptJquery('#tags').selectize({
      maxItems: 10,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: true,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('module' => 'seaocore', 'controller' => 'index', 'action' => 'tag-suggest', 'resourceType' => 'sitestoreproduct_product'), 'default', true) ?>',
          data: { 
            text: query,               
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

    
    var locationEl = document.getElementById('location');
    if (locationEl && (('<?php echo !Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0);?>') || ('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0);?>' && '<?php echo !Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecificcontent', 0); ?>'))) {
            var autocompleteSECreateLocation = new google.maps.places.Autocomplete(locationEl);
            google.maps.event.addListener(autocompleteSECreateLocation, 'place_changed', function() {
                var place = autocompleteSECreateLocation.getPlace();
                if (!place.geometry) {                     return;
                }
                var address = '', country = '', state = '', zip_code = '', city = '';
                if (place.address_components) {
                var len_add = place.address_components.length;

                    for (var i = 0; i < len_add; i++) {
                        var types_location = place.address_components[i]['types'][0];                         if (types_location === 'country') {
                        country = place.address_components[i]['long_name'];
                            } else if (types_location === 'administrative_area_level_1') {
                        state = place.address_components[i]['long_name'];
                            } else if (types_location === 'administrative_area_level_2') {
                        city = place.address_components[i]['long_name'];
                            } else if (types_location === 'zip_code') {
                        zip_code = place.address_components[i]['long_name'];
                            } else if (types_location === 'street_address') {
                                if (address === '')                                 address = place.address_components[i]['long_name'];                             else
                                address = address + ',' + place.address_components[i]['long_name'];
                        } else if (types_location === 'locality') {
                        if (address === '')
                                address = place.address_components[i]['long_name'];                             else
                                address = address + ',' + place.address_components[i]['long_name'];
                        } else if (types_location === 'route') {
                        if (address === '')
                                address = place.address_components[i]['long_name'];                             else
                                address = address + ',' + place.address_components[i]['long_name'];
                        } else if (types_location === 'sublocality') {
                                if (address === '')                                 address = place.address_components[i]['long_name'];                             else
                                address = address + ',' + place.address_components[i]['long_name'];
                        }
                    }
                }
                var locationParams = '{"location" :"' + locationEl.value + '","latitude" :"' + place.geometry.location.lat() + '","longitude":"' + place.geometry.location.lng() + '","formatted_address":"' + place.formatted_address + '","address":"' + address + '","country":"' + country + '","state":"' + state + '","zip_code":"' + zip_code + '","city":"' + city + '"}';
                document.getElementById('locationParams').value = locationParams;             });
        }

  });
  
  
    
	window.addEventListener('DOMContentLoaded', function() { 
    <?php if( !empty($this->allowProductCode) ) : ?>
    		var e4 = scriptJquery('#product_code_msg-wrapper');
		scriptJquery('#product_code_msg-wrapper').css('display', 'none');
		
				var pageurlcontainer = scriptJquery('#product_code-element')[0];
				var language = '<?php echo $this->string()->escapeJavascript($this->translate('Check Availability')) ?>';
				var newdiv = document.createElement('div');
				newdiv.id = 'product_code_varify';
				newdiv.innerHTML = "<a href='javascript:void(0);'  name='check_availability' id='check_availability' onclick='PageUrlBlur();return false;' class='check_availability_button'>"+language+"</a> <br />";

				pageurlcontainer.insertBefore(newdiv, pageurlcontainer.childNodes[2]);
        <?php endif; ?>
//				checkDraft();
        
		checkDraft();
    
      <?php $accordian = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.accordian', 0); ?>
      <?php if (!empty($accordian) && empty($this->form_post)) : ?>
               new Fx.Accordion(scriptJquery('#sitestoreproducts_create'), '#sitestoreproducts_create h4', '#sitestoreproducts_create .content')
      <?php endif; ?>
	});

<?php if( !empty($this->allowProductCode) ) : ?>
function PageUrlBlur() {
			if (scriptJquery('#product_code_alert')[0] == null) {
				var pageurlcontainer = scriptJquery('#product_code-element')[0];
				var newdiv = document.createElement('span');
				newdiv.id = 'product_code_alert';
				newdiv.innerHTML = '<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/loading.gif" />';
				pageurlcontainer.insertBefore(newdiv, pageurlcontainer.childNodes[3]);
			}
			else {
				scriptJquery('#product_code_alert').html('<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/loading.gif" />');
			}
			var url = '<?php echo $this->url(array('action' => 'product-code-validation' ), 'sitestoreproduct_general', true);?>';
			en4.core.request.send(scriptJquery.ajax({
				url : url,
				method : 'get',
				data : {
					product_code : scriptJquery('#product_code').val(),
					format : 'json'
				},

				success : function(responseJSON) {
          if(typeof responseJSON == 'string') {
            responseJSON = JSON.parse(responseJSON);
          }
					if (responseJSON.success == 0) {
						scriptJquery('#product_code_alert').html(responseJSON.error_msg);
						if (scriptJquery('#product_code_alert').length) {
							scriptJquery('#product_code_alert').html(responseJSON.error_msg);
						}
					}
					else {
						scriptJquery('#product_code_alert').html(responseJSON.success_msg);
						if (scriptJquery('#product_code_alert').length) {
							scriptJquery('#product_code_alert').html(responseJSON.success_msg);
						}
					}
				}
		}));
	}
  <?php endif; ?>
  
	function checkDraft(){
		if(scriptJquery('#draft').length){
			if(scriptJquery('#draft').val()==1) {
				scriptJquery("#search-wrapper").css( 'display', 'none' );
        
        if(scriptJquery("#allow_purchase").length)                                                 
          scriptJquery("#allow_purchase-wrapper").css( 'display', 'none' );
        
//				scriptJquery("#search").checked= false;
			} else{
				scriptJquery("#search-wrapper").css( 'display', 'block' );
        
        if(scriptJquery("#allow_purchase").length)
          scriptJquery("#allow_purchase-wrapper").css( 'display', 'block' );
//				scriptJquery("#search").checked= true;
			}
		}
	}
  
  function expand(el){
    var globalWrapperElement = en4.seaocore.getDomElements('contentWrapper');
    // new Fx.Scroll(window).start(0, scriptJquery(globalWrapperElement).seaoGetCoordinates().top);
    for(var i = 1; i<= 7; i++){
    var previous_id = 'img_' + parseInt(i);
    if(scriptJquery(previous_id))
        scriptJquery(previous_id).html( '<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/icons/leftarrow.png" />' );
    }
    if(scriptJquery('#img_' + el.id).length)
      scriptJquery('#img_' + el.id).html('<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/icons/arrow.png" />');
  }

// START CALENDAR WORK FOR PRODUCT START-END DATE AND DISCOUNT START-END DATE
  en4.core.runonce.add(function()
  {
    if('<?php  echo $this->expiry_setting; ?>' !=1){
      document.getElementById("end_date_enable-wrapper").style.display = "none";
    }
    initializeCalendarDate(seao_dateFormat, cal_start_date, cal_end_date, 'start_date', 'end_date');
    initializeCalendarDate(seao_dateFormat, cal_discount_start_date, cal_discount_end_date, 'discount_start_date', 'discount_end_date');
    cal_start_date_onHideStart();
    cal_discount_start_date_onHideStart();
  });
  
  var cal_start_date_onHideStart = function(){
    cal_starttimeDate_onHideStart(seao_dateFormat, cal_start_date, cal_end_date, 'start_date', 'end_date');
  };
  
  var cal_discount_start_date_onHideStart = function(){
    cal_starttimeDate_onHideStart(seao_dateFormat, cal_discount_start_date, cal_discount_end_date, 'discount_start_date', 'discount_end_date');
  };
// END CALENDAR WORK FOR PRODUCT START-END DATE AND DISCOUNT START-END DATE
  
  if( document.getElementById('product_ids-wrapper') ) {
    document.getElementById('product_ids-wrapper').style.display = 'none';
  }
</script>
<?php // endif; ?>
<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array())
?>

<?php if ($this->category_count <= 0): ?>
    <div class="tip"> 
      <span>
				<?php echo $this->translate("Oops! Sorry it looks like something went wrong and you can not post a new product right now. Please try again after sometime."); ?>
      </span>
    </div>
<?php endif; ?>

<script type="text/javascript">
  if(scriptJquery('#subcategory_id').length)                                                 
    scriptJquery('#subcategory_id').css( 'display', 'none' );
</script>

<script type="text/javascript">

  var getProfileType = function(category_id) {
    var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'sitestoreproduct')->getMapping('profile_type')); ?>;
    for(i = 0; i < mapping.length; i++) {
      if(mapping[i].category_id == category_id)
        return mapping[i].profile_type;
    }
    return 0;
  }

  var defaultProfileId = '<?php echo '0_0_' . $this->defaultProfileId ?>'+'-wrapper';
  if($type(scriptJquery(defaultProfileId)) && typeof scriptJquery(defaultProfileId) != 'undefined') {
    scriptJquery(defaultProfileId).css('display', 'none');
  }

	if(scriptJquery('#overview-wrapper').length)                                                  {
		<?php echo $this->tinyMCESEAO()->render(array('element_id' => '"overview"',
      'language' => $this->language,
      'directionality' => $this->directionality,
      'upload_url' => $this->upload_url)); ?>
	}
  <?php
  foreach ($this->languageData as $language_code):
    if ($this->defaultLanguage == $language_code) {
      continue;
    }
    if ($language_code == 'en') {
      $language_code = '';
    } else {
      $language_code = "_$language_code";
    }
    ?>
      
      if(scriptJquery('#overview' + '<?php echo $language_code; ?>' + '-wrapper')) {
        
    <?php
    echo $this->tinyMCESEAO()->render(array('element_id' => '"overview' . $language_code . '"',
        'language' => $this->language,
        'directionality' => $this->directionality,
        'upload_url' => $this->upload_url));
    ?>
          
        }
<?php endforeach; ?>
   window.addEventListener('DOMContentLoaded',function() {
   
   var productType = scriptJquery('#product_type').val();
  if(productType == 'bundled'){
    showWeightType();
  }
   
   if(productType != 'grouped'){
     showDiscount();
     if(scriptJquery('#credit_handling_type').length)                                                 
      showDiscountCreditType();
   <?php if( !empty($this->showProductInventory) ) : ?>
    showOutOfStock();
    showStock();
   <?php endif; ?>
   <?php if( !empty($this->directPayment) && !empty($this->isDownPaymentEnable) ) : ?>
     showDownpayment();
   <?php endif; ?>
  }
   showEndDate();
   
   <?php if(!empty($this->form_post)): ?>
   for(var i = 1; i<= 7; i++){
    var previous_id = 'img_' + parseInt(i);
    if(scriptJquery(previous_id))
        scriptJquery(previous_id).html('');
    i = i.toString();
    if(scriptJquery(i))
       scriptJquery(i).attr("onclick","");
    }
   <?php endif;?>
   });
   

    function showDownpayment() {
      var downpayment_radios = document.getElementsByName("downpayment");
      var downpayment_radioValue;
      if (downpayment_radios[0].checked) {
        downpayment_radioValue = downpayment_radios[0].value; 
      }else {
        downpayment_radioValue = downpayment_radios[1].value; 
      }
      if( downpayment_radioValue == 1 ) {
        document.getElementById('downpaymentvalue-wrapper').style.display = 'block';
      } else {
        document.getElementById('downpaymentvalue-wrapper').style.display = 'none';
      }
    }
   
   function showDiscount(){
        var radios = document.getElementsByName("discount");
         var radioValue;
        if (radios[0].checked) {
            radioValue = radios[0].value; 
          }else {
            radioValue = radios[1].value; 
          }
          if(radioValue == 0) {
            document.getElementById('handling_type-wrapper').style.display = 'none';
            document.getElementById('discount_rate-wrapper').style.display = 'none';
            document.getElementById('discount_price-wrapper').style.display = 'none';
            document.getElementById('discount_start_date-wrapper').style.display = 'none';
            document.getElementById('discount_end_date-wrapper').style.display = 'none';
            document.getElementById('discount_permanant-wrapper').style.display = 'none';
            document.getElementById('user_type-wrapper').style.display = 'none';
          } else{
            document.getElementById('handling_type-wrapper').style.display = 'block';
            document.getElementById('discount_start_date-wrapper').style.display = 'block';
            document.getElementById('discount_end_date-wrapper').style.display = 'block';
            document.getElementById('discount_permanant-wrapper').style.display = 'block';
            document.getElementById('user_type-wrapper').style.display = 'block';
            showDiscountType();
            showDiscountEndDate();
          }
   }
   
   function showDiscountCreditType(){
        if(scriptJquery('#credit_handling_type').length){
          if(scriptJquery('#credit_handling_type').val() == 1) {
            document.getElementById('credit_limit-wrapper').style.display ='block';
            document.getElementById('discount-wrapper').style.display = 'none';
            document.getElementById('discount_price-wrapper').style.display = 'none';
            document.getElementById('handling_type-wrapper').style.display = 'none';
            document.getElementById('discount_start_date-wrapper').style.display = 'none';
            document.getElementById('discount_end_date-wrapper').style.display = 'none';
            document.getElementById('discount_permanant-wrapper').style.display = 'none';
            document.getElementById('discount_rate-wrapper').style.display='none';
            document.getElementById('user_type-wrapper').style.display = 'none';
          } else{
            document.getElementById('credit_limit-wrapper').style.display ='none';
            document.getElementById('discount-wrapper').style.display = 'block';
          }
        }
    }
  function showOutOfStock(){
     var radios = document.getElementsByName("out_of_stock");
         var radioValue;
        if (radios[0].checked) {
            radioValue = radios[0].value; 
          }else {
            radioValue = radios[1].value; 
          }
          if(radioValue == 0) {
            document.getElementById('out_of_stock_action-wrapper').style.display="none";
          } else{
           document.getElementById('out_of_stock_action-wrapper').style.display="block";
            
          }
  }

  function showWeightType(){
    var radios = document.getElementsByName("weight_type");
         var radioValue;
        if (radios[0].checked) {
            radioValue = radios[0].value; 
          }else {
            radioValue = radios[1].value; 
          }
          if(radioValue == 1) {
            document.getElementById('weight-wrapper').style.display="none";
          } else{
           document.getElementById('weight-wrapper').style.display="block";            
          }
  }
  
  function showStock(){
    var radios = document.getElementsByName("stock_unlimited");
         var radioValue;
        if (radios[0].checked) {
            radioValue = radios[0].value; 
          }else {
            radioValue = radios[1].value; 
          }
          if(radioValue == 1) {
            document.getElementById('in_stock-wrapper').style.display="none";
            document.getElementById('out_of_stock-wrapper').style.display="none";
            document.getElementById('out_of_stock_action-wrapper').style.display="none";
          } else{
           document.getElementById('in_stock-wrapper').style.display="block";
           document.getElementById('out_of_stock-wrapper').style.display="block";
           showOutOfStock();
          }
  }
  
   function showDiscountEndDate(){
      var radios = document.getElementsByName("discount_permanant");
         var radioValue;
        if (radios[0].checked) {
            radioValue = radios[0].value; 
          }else {
            radioValue = radios[1].value; 
          }
          if(radioValue == 1) {
            document.getElementById('discount_end_date-wrapper').style.display="none";
          } else{
           document.getElementById('discount_end_date-wrapper').style.display="block";
           
          }    
  }
  
   function showEndDate(){
      var radios = document.getElementsByName("end_date_enable");
         var radioValue;
        if (radios[0].checked) {
            radioValue = radios[0].value; 
          }else {
            radioValue = radios[1].value; 
          }
          if(radioValue == 0) {
            document.getElementById('end_date-wrapper').style.display="none";
          } else{
           document.getElementById('end_date-wrapper').style.display="block";
           
          }    
  }

        function showDiscountType(){
        if(scriptJquery('#handling_type').length){
          if(scriptJquery('#handling_type').val() == 1) {
            document.getElementById('discount_price-wrapper').style.display = 'none';
            document.getElementById('discount_rate-wrapper').style.display = 'block';		
          } else{
            document.getElementById('discount_price-wrapper').style.display = 'block';
            document.getElementById('discount_rate-wrapper').style.display = 'none';
          }
        }
      }
      
  var maxRecipients = 10000;
  var packageRequest;
  var storeidsAutocomplete;
  var productidsAutocomplete;

  var is_simple;
  var is_configurable;
  var is_virtual;
  var is_downloadable;
  
  en4.core.runonce.add(function() {

    var productType = scriptJquery('#product_type').val();
  if((productType == 'bundled' ) || productType == 'grouped'){
        let productidsAutocompleteData = {
          'store_ids': '<?php echo $this->store_id ?>', 
          'product_ids': document.getElementById('product_ids').value, 
          'create': 1, 
          'is_simple': is_simple, 
          'is_configurable': is_configurable, 
          'is_virtual': is_virtual, 
          'is_downloadable': is_downloadable          
        };

        scriptJquery('#product_name').selectize({
          maxItems: 1,
          valueField: 'label',
          labelField: 'label',
          searchField: 'label',
          create: false,
          load: function(query, callback) {
            if (!query.length) return callback();
            scriptJquery.ajax({
              url: '<?php echo $this->url(array('module' => 'sitestoreproduct', 'controller' => 'report', 'action' => 'suggestproducts', 'store_id' => $this->sitestore->store_id), 'default', true); ?>',
              data: { 
                search: query,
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
            if (document.getElementById('product_ids-wrapper')) {
              document.getElementById('product_ids-wrapper').style.display = 'block';
            }



            productidsAutocompleteData = {'store_ids': '<?php echo $this->store_id ?>', 'product_ids': document.getElementById('product_ids').value, 'create': 1, 'is_simple': is_simple, 'is_configurable': is_configurable, 'is_virtual': is_virtual, 'is_downloadable': is_downloadable}       
          }
        });
    }
    if(productType == 'bundled')
        bundleProductTypes();
    });
    
  function bundleProductTypes()
  {
    if( scriptJquery("#bundle_product_type-simple").length )
      is_simple = scriptJquery("#bundle_product_type-simple").prop('checked');
    if( scriptJquery("#bundle_product_type-configurable").length )
      is_configurable = scriptJquery("#bundle_product_type-configurable").prop('checked');
    if( scriptJquery("#bundle_product_type-virtual").length )
      is_virtual = scriptJquery("#bundle_product_type-virtual").prop('checked');
    if( scriptJquery("#bundle_product_type-downloadable").length )
      is_downloadable = scriptJquery("#bundle_product_type-downloadable").prop('checked');
    
    if( !is_simple && !is_configurable && !is_virtual && !is_downloadable )
      scriptJquery("#product_name").prop('disabled', true);
    else
      scriptJquery("#product_name").prop('disabled', false);
    
    productidsAutocompleteData = {'store_ids': '<?php echo $this->sitestore->store_id ?>', 'product_ids': scriptJquery('#product_ids').val(), 'create': 1, 'is_simple': is_simple, 'is_configurable': is_configurable, 'is_virtual': is_virtual, 'is_downloadable': is_downloadable}
  }
  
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
    if (scriptJquery("#" + elmentValue).val()==""){
      scriptJquery("#" + elmentValue+'-wrapper').css('height', '0');
      scriptJquery("#" + elmentValue+'-wrapper').css('display', 'none');
    }
    scriptJquery(element).disabled = false;
    productidsAutocompleteData =  {'store_ids': '<?php echo $this->sitestore->store_id ?>', 'product_ids': scriptJquery('#product_ids').val(), 'create': 1, 'is_simple': is_simple, 'is_configurable': is_configurable, 'is_virtual': is_virtual, 'is_downloadable': is_downloadable}
  }
 
  function removeToValue(id, toValueArray, elmentValue) {
    for (var i = 0; i < toValueArray.length; i++){
      if (toValueArray[i]==id) toValueIndex =i;
    }
    toValueArray.splice(toValueIndex, 1);
    scriptJquery(elmentValue).val(toValueArray.join());
  }
</script>


<?php
// SHOW DEFAULT ADDED PRODUCTS IN THE EDIT FORM.
if (!empty($this->productArray) && !empty($this->tempMappedIdsStr)):
  $productSpan = '<input type="hidden" id="product_ids" value="' . $this->tempMappedIdsStr . '" name="product_ids">';
  foreach ($this->productArray as $product) {
    $product['title'] = str_replace("'", "\'", $product['title']);
    $product['title'] = str_replace('"', '\"', $product['title']);
    $productSpan .= '<span id="tospan_' . $product['title'] . '_' . $product['id'] . '" class="tag">' . $product['title'] . '<a onclick="this.parentNode.remove();removeFromToValue(&quot;2&quot;, &quot;product_ids&quot; , &quot;product_name&quot;, &quot;product_ids&quot;);" href="javascript:void(0);">x</a></span>';
  }
  ?>
  <script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function() {
      document.getElementById("product_ids-element").innerHTML = '<?php echo $productSpan; ?>';
      document.getElementById("product_ids-wrapper").style.display = 'block';
    });
  </script>
<?php endif; ?>

<?php if(Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct_brands', 1)): ?>
  <script type="text/javascript">
    scriptJquery('#tags').on('keypress', function (event) {
      if (event.key == ',') {
        alert('<?php echo $this->string()->escapeJavascript($this->translate("Only one brand can be associate with one product. You are not allowed to use comma.")) ?>');
        return false;
      }
    }); 

    scriptJquery('#tags').on('paste', function (event) { 
      console.log(event);

      (function(){
        if(scriptJquery('#tags').val().indexOf(',') != -1) {
          var tagValues = scriptJquery('#tags').val().split(',');
          scriptJquery('#tags').val(tagValues[0]);      
          alert('<?php echo $this->string()->escapeJavascript($this->translate("Only one brand can be associate with one product. You are not allowed to use comma.")) ?>');
        }
      }).delay(100);

    });  

  </script>  
<?php endif;?>
  <script type="text/javascript">
    
    en4.core.runonce.add(function() {
      var multiLanguage = '<?php echo $this->multiLanguage; ?>';
      var languageCount = '<?php echo $this->languageCount; ?>';
      var titleParent = scriptJquery('#<?php echo $this->add_show_hide_title_link; ?>').parent().parent();
      var bodyParent = scriptJquery('#<?php echo $this->add_show_hide_body_link; ?>').parent().parent();
      var overviewParent = scriptJquery('#<?php echo $this->add_show_hide_overview_link; ?>').parent().parent();
      if (multiLanguage == 1 && languageCount > 1) {
        scriptJquery('#multiLanguageTitleLinkShow').after(titleParent);
        scriptJquery('#multiLanguageTitleLinkHide').after(titleParent,);
        scriptJquery('#multiLanguageBodyLinkShow').after(bodyParent);
        scriptJquery('#multiLanguageBodyLinkHide').after(bodyParent);
        scriptJquery('#multiLanguageOverviewLinkShow').after(overviewParent);
        scriptJquery('#multiLanguageOverviewLinkHide').after(overviewParent);
        multiLanguageTitleOption(1);
        multiLanguageBodyOption(1);
        multiLanguageOverviewOption(1);
      }
      
    }); 
    
    var multiLanguageTitleOption = function(show) {
      
<?php
foreach ($this->languageData as $language_code):
  if ($this->defaultLanguage == $language_code) {
    continue;
  }
  if ($language_code == 'en') {
    $language_code = '';
  } else {
    $language_code = "_$language_code";
  
  ?>
      if (show == 1) {
          scriptJquery('#title' + '<?php echo $language_code; ?>' + '-wrapper').css('display', 'none');
          scriptJquery('#multiLanguageTitleLinkShow').css('display', 'block');
          scriptJquery('#multiLanguageTitleLinkHide').css('display', 'none');
        }
        else {
          scriptJquery('#title' + '<?php echo $language_code; ?>' + '-wrapper').css('display', 'block');
          scriptJquery('#multiLanguageTitleLinkShow').css('display', 'none');
          scriptJquery('#multiLanguageTitleLinkHide').css('display', 'block');
        }
<?php } endforeach; ?>
  }
  
      var multiLanguageBodyOption = function(show) {
      
<?php
foreach ($this->languageData as $language_code):
  if ($this->defaultLanguage == $language_code) {
    continue;
  }
  if ($language_code == 'en') {
    $language_code = '';
  } else {
    $language_code = "_$language_code";
  
  ?>
      if (show == 1) {
          scriptJquery('#body' + '<?php echo $language_code; ?>' + '-wrapper').css('display', 'none');
          scriptJquery('#multiLanguageBodyLinkShow').css('display', 'block');
          scriptJquery('#multiLanguageBodyLinkHide').css('display', 'none');
        }
        else {
          scriptJquery('#body' + '<?php echo $language_code; ?>' + '-wrapper').css('display', 'block');
          scriptJquery('#multiLanguageBodyLinkShow').css('display', 'none');
          scriptJquery('#multiLanguageBodyLinkHide').css('display', 'block');
        }
<?php } endforeach; ?>
  }
  
  
  
      var multiLanguageOverviewOption = function(show) {
      
<?php
foreach ($this->languageData as $language_code):
  if ($this->defaultLanguage == $language_code) {
    continue;
  }
  if ($language_code == 'en') {
    $language_code = '';
  } else {
    $language_code = "_$language_code";
  
  ?>
      if (show == 1) {
          scriptJquery('#overview' + '<?php echo $language_code; ?>' + '-wrapper').css('display', 'none');
          scriptJquery('#multiLanguageOverviewLinkShow').css('display', 'block');
          scriptJquery('#multiLanguageOverviewLinkHide').css('display', 'none');
        }
        else {
          scriptJquery('#overview' + '<?php echo $language_code; ?>' + '-wrapper').css('display', 'block');
          scriptJquery('#multiLanguageOverviewLinkShow').css('display', 'none');
          scriptJquery('#multiLanguageOverviewLinkHide').css('display', 'block');
        }
<?php } endforeach; ?>
  }
    <?php if(empty($this->isCommentsAllow)) : ?>
scriptJquery('#auth_comment-wrapper').css( 'display', 'none' );                                             
<?php endif; ?>
  //FUNCTION FOR SHOWING THE SELLING PRICE
    function showSellingPrice(){
    if(scriptJquery('#product_selling_price-wrapper').length){

     var url = '<?php echo $this->url(array('action' => 'get-product-selling-price'), 'sitestoreproduct_product_general', true); ?>';
     var product_price = scriptJquery('#price').val();
     var special_vat = scriptJquery('#special_vat').val();
     var handling_type = scriptJquery('#handling_type').val();
     var discount_value = 0;
     var isDiscount = false;

     if(scriptJquery('#discount-wrapper').length &&                                                  scriptJquery('#discount-1').checked){
       isDiscount = true;
       if(scriptJquery('#handling_type').val() == 0){
         discount_value = scriptJquery('#discount_price').val();
       }else{
         discount_value = scriptJquery('#discount_rate').val();
       }
     }else{
      discount_value = 0;
     }

     en4.core.request.send(scriptJquery.ajax({
      url : url,
      data : {
        format : 'json',
        store_id : <?php echo $this->sitestore->store_id; ?>,
        price : product_price,
        special_vat : special_vat,
        discount_value : discount_value,
        discount_type : handling_type,
        is_discount : isDiscount
      },
      beforeSend: function(){
          scriptJquery('#sellingPriceLoading').css( 'display', 'block' );
      },
      success : function(responseJSON) {
        scriptJquery('#sellingPriceLoading').css( 'display', 'none' );
        if(scriptJquery('#product_selling_price').length)                                                 {
          scriptJquery('#product_selling_price').val(responseJSON.value);
        }
      }
      }));
    }
  }
  
  window.addEventListener('load', function() { 
    var locationEl = document.getElementById('location');
    var locationId = '<?php echo $this->locationId; ?>';
    var latitudeValue = '<?php echo $this->locationDetails->latitude; ?>';
    var longitudeValue = '<?php echo $this->locationDetails->longitude; ?>';
    var formattedAddressValue = '<?php echo $this->locationDetails->formatted_address; ?>';
    var addressValue = '<?php echo $this->locationDetails->address; ?>';
    var countryValue = '<?php echo $this->locationDetails->country; ?>';
    var stateValue = '<?php echo $this->locationDetails->state; ?>';
    var zipcodeValue = '<?php echo $this->locationDetails->zipcode; ?>';
    var cityValue = '<?php echo $this->locationDetails->city; ?>';
    if (locationEl && locationEl.value && locationId) {
        var locationParams = '{"location" :"' + locationEl.value + '","latitude" :"' + latitudeValue + '","longitude":"' + longitudeValue + '","formatted_address":"' + formattedAddressValue + '","address":"' + addressValue + '","country":"' + countryValue + '","state":"' + stateValue + '","zip_code":"' + zipcodeValue + '","city":"' + cityValue + '"}';
        document.getElementById('locationParams').value = locationParams;
    }
  });
  </script>
