<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php $apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<?php if(!empty($this->sitestoreUrlEnabled) && !empty($this->show_url)):?>
<script type="text/javascript">

	window.addEventListener('DOMContentLoaded', function() { 
		var e4 = scriptJquery('#store_url_msg-wrapper');
		scriptJquery('#store_url_msg-wrapper').css('display', 'none');
		
		var storeurlcontainer = scriptJquery('#store_url-element')[0];
		var language = '<?php echo $this->string()->escapeJavascript($this->translate('Check Availability')) ?>';
		var newdiv = document.createElement('div');
		newdiv.id = 'url_varify';
		newdiv.innerHTML = "<a href='javascript:void(0);'  name='check_availability' id='check_availability' onclick='StoreUrlBlur();return false;' class='check_availability_button'>"+language+"</a> <br />";

		storeurlcontainer.insertBefore(newdiv, storeurlcontainer.childNodes[2]);
		checkDraft();

		if(document.getElementById('location') && (('<?php echo !Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0);?>') || ('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0);?>' && '<?php echo !Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecificcontent', 0); ?>'))) {
			var autocompleteSECreateLocation = new google.maps.places.Autocomplete(document.getElementById('location'));
			<?php include APPLICATION_PATH . '/application/modules/Seaocore/views/scripts/location.tpl'; ?>
		}
	});

	function checkDraft(){
		const draftEl = scriptJquery('#draft');
		if(draftEl.length){
			if(draftEl.val() ==0) {
				document.getElementById("search-wrapper").style.display="none";
				document.getElementById("search").checked= false;
			} else{
				document.getElementById("search-wrapper").style.display="block";
				document.getElementById("search").checked= true;
			}
		}
	}


	function StoreUrlBlur() {
		if (scriptJquery('#store_url_alert')[0] == null) {
			var storeurlcontainer = scriptJquery('#store_url-element')[0];
			var newdiv = document.createElement('span');
			newdiv.id = 'store_url_alert';
			newdiv.innerHTML = '<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/loading.gif" />';
			storeurlcontainer.insertBefore(newdiv, storeurlcontainer.childNodes[3]);
		}
		else {
			scriptJquery('#store_url_alert').html('<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/loading.gif" />');
		}
		var url = '<?php echo $this->url(array('action' => 'storeurlvalidation' ), 'sitestore_general', true);?>';
		en4.core.request.send(scriptJquery.ajax({
			url : url,
			method : 'get',
			data : {
				store_url : scriptJquery('#store_url').val(),
				check_url : 0,
				store_id : 0,
				format : 'json'
			},
			success : function(responseJSON) {
					responseJSON = JSON.parse(responseJSON);
					//scriptJquery('#store_url_msg-wrapper').css('display', 'block');
					if (responseJSON.success == 0) {
						scriptJquery('#store_url_alert').html(responseJSON.error_msg);
						if (scriptJquery('#store_url_alert').length) {
							scriptJquery('#store_url_alert').html(responseJSON.error_msg);
						}
					}
					else {
						scriptJquery('#store_url_alert').html(responseJSON.success_msg);
						if (scriptJquery('#store_url_alert').length) {
							scriptJquery('#store_url_alert').html(responseJSON.success_msg);
						}
					}
				}
			}));
	}

	//<![CDATA[
	window.addEventListener('load', function()
	{
		var url = '<?php echo $this->translate('STORE-NAME');?>';
		if(scriptJquery('#store_url_address')[0]) {
			scriptJquery('#store_url_address')[0].innerHTML = scriptJquery('#store_url_address')[0].innerHTML.replace(url, '<span id="store_url_address_text"><?php echo $this->translate('	STORE-NAME');?></span>');
		}

		scriptJquery('#short_store_url_address')[0].innerHTML = scriptJquery('#short_store_url_address')[0].innerHTML.replace(url, '<span id="short_store_url_address_text"><?php echo $this->translate('STORE-NAME');?></span>');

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
			scriptJquery('#short_store_url_address_text')[0].innerHTML = text;
		});
			// trigger on store-load
			if (scriptJquery('#store_url').val().length)
				scriptJquery('#store_url').trigger('keyup');
		});
	//]]>
</script>
<?php elseif(empty($this->sitestoreUrlEnabled)):?>
	<script type="text/javascript">

		window.addEventListener('DOMContentLoaded', function() { 
			var e4 = scriptJquery('#store_url_msg-wrapper')[0];
			scriptJquery('#store_url_msg-wrapper').css('display', 'none');

			var storeurlcontainer = scriptJquery('#store_url-element')[0];
			var language = '<?php echo $this->string()->escapeJavascript($this->translate('Check Availability')) ?>';
			var newdiv = document.createElement('div');
			newdiv.id = 'url_varify';
			newdiv.innerHTML = "<a href='javascript:void(0);'  name='check_availability' id='check_availability' onclick='StoreUrlBlur();return false;' class='check_availability_button'>"+language+"</a> <br />";

			storeurlcontainer.insertBefore(newdiv, storeurlcontainer.childNodes[2]);
			checkDraft();

			if(document.getElementById('location') && (('<?php echo !Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0);?>') || ('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecific', 0);?>' && '<?php echo !Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationspecificcontent', 0); ?>'))) {
				var autocompleteSECreateLocation = new google.maps.places.Autocomplete(document.getElementById('location'));
				<?php include APPLICATION_PATH . '/application/modules/Seaocore/views/scripts/location.tpl'; ?>
			}
		});

		function checkDraft(){
			const draftEl = scriptJquery('#draft');
			if(draftEl.length){
				if(draftEl.val() == 0) {
					document.getElementById("search-wrapper").style.display="none";
					document.getElementById("search").checked= false;
				} else{
					document.getElementById("search-wrapper").style.display="block";
					document.getElementById("search").checked= true;
				}
			}
		}


		function StoreUrlBlur() {
			if (scriptJquery('#store_url_alert')[0] == null) {
				var storeurlcontainer = scriptJquery('#store_url-element')[0];
				var newdiv = document.createElement('span');
				newdiv.id = 'store_url_alert';
				newdiv.innerHTML = '<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/loading.gif" />';
				storeurlcontainer.insertBefore(newdiv, storeurlcontainer.childNodes[3]);
			}
			else {
				scriptJquery('#store_url_alert')[0].innerHTML = '<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/loading.gif" />';
			}
			var url = '<?php echo $this->url(array('action' => 'storeurlvalidation' ), 'sitestore_general', true);?>';
			en4.core.request.send(scriptJquery.ajax({
				url : url,
				method : 'get',
				data : {
					store_url : scriptJquery('#store_url').val(),
					check_url : 0,
					store_id : 0,
					format : 'html'
				},

				success : function(responseJSON) {
					//scriptJquery('#store_url_msg-wrapper').css('display', 'block');
					if (responseJSON.success == 0) {
						scriptJquery('#store_url_alert').html(responseJSON.error_msg);
						if (scriptJquery('#store_url_alert').length) {
							scriptJquery('#store_url_alert').html(responseJSON.error_msg);
						}
					}
					else {
						scriptJquery('#store_url_alert').html(responseJSON.success_msg);
						if (scriptJquery('#store_url_alert').length) {
							scriptJquery('#store_url_alert').html(responseJSON.success_msg);
						}
					}
				}
			}));
		}

	//<![CDATA[
	window.addEventListener('load', function()
	{ 
		var url = '<?php echo $this->translate('STORE-NAME');?>';
		if(scriptJquery('#store_url_address')[0]) {
			scriptJquery('#store_url_address')[0].innerHTML = scriptJquery('#store_url_address')[0].innerHTML.replace(url, '<span id="store_url_address_text"><?php echo $this->translate('STORE-NAME');?></span>');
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
		});
			// trigger on store-load
			if (scriptJquery('#store_url').val().length)
				scriptJquery('#store_url').trigger('keyup');
		});
	//]]>
</script>
<?php endif;?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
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
          // url: '<?php echo $this->url(array('module' => 'seaocore', 'controller' => 'index', 'action' => 'tag-suggest', 'resourceType' => 'sitestore_store'), 'default', true) ?>',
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
      },
      render: {
        option: function(item, escape) {
          return '<ul class="selective-dropdown-list">'
          + '<li>'+item.label+'</li> '
          + '</ul>';
        }
      }
    });
  });
</script> 
<?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl'; ?>
<div class='layout_middle sitestore_create_wrapper clr'>
	<?php if ($this->current_count >= $this->quota  && !empty($this->quota)): ?>
		<div class="tip">
			<span><?php echo $this->translate('You have already created the maximum number of stores allowed.'); ?></span> 
		</div>
		<br/>
	<?php else: ?>
		<?php if($this->sitestore_render == 'sitestore_form') { ?>
			<?php if(!empty($this->package)):?>
				<h3><?php echo $this->translate("Open a New Store") ?></h3>
				<p><?php echo $this->translate("Open a store using these quick, easy steps and get going.");?></p>	
				<?php if( !empty($this->packageCount) && $this->packageCount == 1 ): ?>
					<h4 class="sitestore_create_step"><?php echo $this->translate('1. Configure your store based on the package you have chosen.'); ?></h4>
				<?php else: ?>
					<h4 class="sitestore_create_step"><?php echo $this->translate('2. Configure your store based on the package you have chosen.'); ?></h4>
				<?php endif; ?>    
				<div class='sitestorestore_layout_right'>      
					<div class="sitestore_package_store p5">          
						<ul class="sitestore_package_list">
							<li class="p5">
								<div class="sitestore_package_list_title">
									<h3><?php echo $this->translate('Package Details'); ?>: <?php echo $this->translate(ucfirst($this->package->title)); ?></h3>
								</div>           
								<div class="sitestore_package_stat"> 
									<span>
										<b><?php echo $this->translate("Price"). ": "; ?> </b>
										<?php if($this->package->price > 0):echo Engine_Api::_()->sitestore()->getPriceWithCurrency($this->package->price); else: echo $this->translate('FREE'); endif; ?>
									</span>
									<span>
										<b><?php echo $this->translate("Billing Cycle"). ": "; ?> </b>
										<?php echo $this->package->getBillingCycle() ?>
									</span>
									<span style="width: auto;">
										<b><?php echo ($this->package->price > 0 && $this->package->recurrence > 0 && $this->package->recurrence_type != 'forever' ) ? $this->translate("Billing Duration"). ": ": $this->translate("Duration"). ": "; ?> </b>
										<?php echo $this->package->getPackageQuantity() ; ?>
									</span>
									<br />
									<span>
										<b><?php echo $this->translate("Featured"). ": "; ?> </b>
										<?php
										if ($this->package->featured == 1)
											echo $this->translate("Yes");
										else
											echo $this->translate("No");
										?>
									</span>
									<span>
										<b><?php echo $this->translate("Sponsored"). ": "; ?> </b>
										<?php
										if ($this->package->sponsored == 1)
											echo $this->translate("Yes");
										else
											echo $this->translate("No");
										?>
									</span>
									<?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('communityad')): ?>
									<span>
										<b><?php echo $this->translate("Ads Display"). ": "; ?> </b>
										<?php
										if ($this->package->ads == 1 && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.communityads', 1))
											echo $this->translate("Yes");
										else
											echo $this->translate("No");
										?>
									</span>
								<?php endif;?>            

								<span>
									<b><?php echo $this->translate("Tell a friend"). ": "; ?> </b>
									<?php
									if ($this->package->tellafriend == 1)
										echo $this->translate("Yes");
									else
										echo $this->translate("No");
									?>
								</span>
								<?php if(Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitestoretwitter')) :?>
								<span>
									<b><?php echo $this->translate("Display Twitter Updates"). ": "; ?> </b>
									<?php
									if ($this->package->twitter == 1)
										echo $this->translate("Yes");
									else
										echo $this->translate("No");
									?>
								</span>
							<?php endif;?>
							<?php  $module= unserialize($this->package->modules);
							if(!empty($module)):
								$subModuleStr=$this->package->getSubModulesString();
								if(!empty($this->package->modules) && !empty ($subModuleStr)):?>
									<span class="sitestore_package_stat_apps">
										<b><?php echo $this->translate("Apps available"). ": "; ?> </b>
										<?php echo $subModuleStr; ?>
									</span>
								<?php endif; ?>
							<?php endif; ?>
							<?php
                // ******* START WORK FOR SITESTORE PLUGIN ******
							if( !empty ($this->package->store_settings) ):
								$sitestoreproductInfo = @unserialize($this->package->store_settings);
								$productCreationLimit = $sitestoreproductInfo['max_product'];
								$commissionType = $sitestoreproductInfo['comission_handling'];
								$commissionFee = $sitestoreproductInfo['comission_fee'];
								$commissionRate = $sitestoreproductInfo['comission_rate'];
								$productTypes = $sitestoreproductInfo['product_type'];
							else:
								$productTypes = array('simple', 'configurable', 'virtual', 'grouped', 'bundled', 'downloadable');
								$productCreationLimit = 25;        
								$commissionFee = $commissionRate = $commissionType = 1;
							endif;
							if( !empty($productTypes) ) :
								$getProductTypeName = array();
								foreach($productTypes as $productType) {
									switch($productType) {
										case 'simple':
										$getProductTypeName[] = $this->translate('Simple Products');break;
										case 'grouped':
										$getProductTypeName[] = $this->translate('Grouped Products'); break;
										case 'configurable':
										$getProductTypeName[] = $this->translate('Configurable Products'); break;
										case 'virtual':
										$getProductTypeName[] = $this->translate('Virtual Products'); break;
										case 'bundled':
										$getProductTypeName[] = $this->translate('Bundled Products'); break;
										case 'downloadable':
										$getProductTypeName[] = $this->translate('Downloadable Products'); break;
									}
								}
							endif;
							?>
							<?php if(isset($getProductTypeName)) : ?>
								<span class="sitestore_package_stat_apps">
									<b><?php echo $this->translate("Product Types"). ": "; ?></b>
									<?php echo implode(", ", $getProductTypeName); ?>
								</span>
							<?php endif;?> 

							<?php if(isset($productCreationLimit)) : ?>
								<span class="sitestore_package_stat_apps">
									<b><?php echo $this->translate("Product Creation Limit"). ": "; ?> </b>
									<?php echo !empty($productCreationLimit)? $productCreationLimit: $this->translate("Unlimited"); ?>
								</span>
							<?php endif;?> 

							<?php if(isset($commissionType)): ?>
								<span class="sitestore_package_stat_apps">
									<b><?php echo $this->translate("Commission"). ": "; ?> </b>
									<?php
									if (empty($commissionType)):
										echo Engine_Api::_()->sitestore()->getPriceWithCurrency((int)$commissionFee) . ' [ '. $this->translate("Payment made to %s on sub-total of each order.", Engine_Api::_()->getApi('settings', 'core')->getSetting('core.general.site.title', '')) .' ]';
									else:
										echo $commissionRate . '% [ '. $this->translate("Payment made to %s on sub-total of each order.", Engine_Api::_()->getApi('settings', 'core')->getSetting('core.general.site.title', '')) .' ]';
										?>      
									<?php endif;?> 
								</span>
							<?php endif;?>
							<?php
              // ******* END WORK FOR SITESTORE PLUGIN ******
							?>
						</div>
						<div class="sitestore_list_details">
							<?php echo $this->translate($this->package->description); ?>
						</div>
						<?php if( !empty($this->packageCount) && $this->packageCount != 1 ): ?>
							<div class="sitestore_create_link mtop10 clr">
								<a href="<?php echo $this->url(array('action'=>'index'), 'sitestore_packages', true) ?>">&laquo; <?php echo $this->translate("Choose a different package"); ?></a>
							</div>
						<?php endif; ?>
					</li>
				</ul>
			</div>
		</div>
		<div class="sitestorestore_layout_left">
		<?php endif; ?>
		<?php echo $this->form->render($this); ?>
		<?php if(!empty($this->package)):?>
		</div>
	<?php endif; ?>
<?php } else { echo $this->translate($this->sitestore_formrender); } ?>
<?php endif; ?> 
</div>

<?php if(Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.profile.fields', 1)): ?>
<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array( 
))
?>
<script type="text/javascript">

	var getProfileType = function(category_id) {
		var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('profilemaps', 'sitestore')->getMapping()); ?>;
		for(i = 0; i < mapping.length; i++) {
			if(mapping[i].category_id == category_id)
				return mapping[i].profile_type;
		}
		return 0;
	}

	var defaultProfileId = '<?php echo '0_0_1' ?>'+'-wrapper';
	if($type(scriptJquery(defaultProfileId)) && typeof scriptJquery(defaultProfileId) != 'undefined') { 
		scriptJquery(defaultProfileId).css('display', 'none');
	}

	<?php if(empty($this->isCommentsAllow)) : ?>
		scriptJquery('#auth_comment-wrapper').css( 'display', 'none' );                                             
	<?php endif; ?>
</script>
<?php endif; ?>
