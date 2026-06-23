<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
$isStoreActivate = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.navi.auth', null);
$coreSettings = Engine_Api::_()->getApi('settings', 'core');

if (!empty($this->isModsSupport)):
    foreach ($this->isModsSupport as $modName) {
        echo $this->translate('<div class="tip"><span>Note: You do not have the latest version of the "%s". Please upgrade it to the latest version to enable its integration with Stores / Marketplace Plugin.</span></div>', @ucfirst($modName));
    }
endif;
?>
<?php
//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>

<script type="text/javascript">
    if (document.getElementById('sitestore_map_city')) {
        window.addEventListener('DOMContentLoaded', function () {
            new google.maps.places.Autocomplete(document.getElementById('sitestore_map_city'));
        });
    }
</script>

<h2 class="fleft"><?php echo $this->translate('Stores / Marketplace - Ecommerce Plugin'); ?></h2>


<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs clr'>
        <?php
        // Render the menu
        //->setUlClass()
        echo $this->navigation()->menu()->setContainer($this->navigation)->render()
        ?>
    </div>
<?php endif; ?>

<?php
if (!empty($isStoreActivate)):
    include APPLICATION_PATH . '/application/modules/Seaocore/views/scripts/_upgrade_messages.tpl';
endif;
?>
<?php
$moduleName = 'sitevideointegration';
if (!isset($_COOKIE[$moduleName . '_dismiss'])):
    ?>
    <?php if (!Engine_Api::_()->hasModuleBootstrap('sitevideointegration')): ?>
        <div id="dismiss_modules">
            <div class="seaocore-notice">
                <div class="seaocore-notice-icon">
                    <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/notice.png" alt="Notice" />
                </div>
                <div style="float:right;">
                    <button onclick="dismissintegration('<?php echo $moduleName; ?>');"><?php echo $this->translate('Dismiss'); ?></button>
                </div>
                <div class="seaocore-notice-text ">
                    <?php echo 'To set up a robust Videos System with <a href="https://www.socialengineaddons.com/socialengine-stores-marketplace-ecommerce-plugin">"Stores / Marketplace - Ecommerce Plugin"</a>, you can purchase our awesome <a  target="_blank" href="https://www.socialengineaddons.com/socialengine-videos-product-kit">"Advanced Videos - Product Kit"</a>.'; ?>
                </div>	
            </div>
        </div>
    <?php else: ?>
        <?php if (Engine_Api::_()->hasModuleBootstrap('sitevideo') && !Engine_Api::_()->getDbtable('modules', 'sitevideo')->getIntegratedModules(array('enabled' => 1, 'item_type' => 'sitestore_store', 'item_module' => 'sitestore'))): ?>
            <div id="dismiss_modules">
                <div class="seaocore-notice">
                    <div class="seaocore-notice-icon">
                        <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/notice.png" alt="Notice" />
                    </div>
                    <div style="float:right;">
                        <button onclick="dismissintegration('<?php echo $moduleName; ?>');"><?php echo $this->translate('Dismiss'); ?></button>
                    </div>
                    <div class="seaocore-notice-text ">
                        <?php echo 'You have installed <a href="https://www.socialengineaddons.com/videoextensions/socialengine-advanced-videos-pages-businesses-groups-listings-events-stores-extension" target="_blank">Advanced Videos - Pages, Businesses, Groups, Multiple Listing Types, Events, Stores, etc Extension</a> installed on your website. If you want to display videos using the Advanced Videos Plugin on your website so that all videos can be place all together then please <a  target="_blank" href="admin/sitevideointegration/modules">click here</a> to integrate it.'; ?>
                    </div>	
                </div>
            </div>
        <?php endif; ?>
    <?php endif; ?>
<?php endif; ?>

<?php
$moduleName = 'documentintegration';
if (!isset($_COOKIE[$moduleName . '_dismiss'])):
    ?>
    <?php if (!Engine_Api::_()->hasModuleBootstrap('documentintegration')): ?>
        <div id="dismiss_modules">
            <div class="seaocore-notice">
                <div class="seaocore-notice-icon">
                    <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/notice.png" alt="Notice" />
                </div>
                <div style="float:right;">
                    <button onclick="dismissintegration('<?php echo $moduleName; ?>');"><?php echo $this->translate('Dismiss'); ?></button>
                </div>
                <div class="seaocore-notice-text ">
                    <?php echo 'To set up a robust Documents System with <a href="https://www.socialengineaddons.com/socialengine-stores-marketplace-ecommerce-plugin">"Stores / Marketplace - Ecommerce Plugin"</a>, you can purchase our awesome <a  target="_blank" href="https://www.socialengineaddons.com/socialengine-documents-product-kit">"Documents Sharing - Product Kit"</a>.'; ?>
                </div>	
            </div>
        </div>
    <?php else: ?>
        <?php if (Engine_Api::_()->hasModuleBootstrap('document') && !Engine_Api::_()->getDbtable('modules', 'document')->getIntegratedModules(array('enabled' => 1, 'item_type' => 'sitestore_store', 'item_module' => 'sitestore'))): ?>
            <div id="dismiss_modules">
                <div class="seaocore-notice">
                    <div class="seaocore-notice-icon">
                        <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/notice.png" alt="Notice" />
                    </div>
                    <div style="float:right;">
                        <button onclick="dismissintegration('<?php echo $moduleName; ?>');"><?php echo $this->translate('Dismiss'); ?></button>
                    </div>
                    <div class="seaocore-notice-text ">
                        <?php echo 'You have installed <a href="https://www.socialengineaddons.com/documentextensions/socialengine-documents-sharing-pages-businesses-groups-listings-events-stores-extension" target="_blank">Documents Sharing - Pages, Businesses, Groups, Multiple Listing Types, Events, Stores, etc Extension</a> installed on your website. If you want to display documents using the Documents Plugin on your website so that all documents can be place all together then please <a  target="_blank" href="admin/documentsintegration/modules">click here</a> to integrate it.'; ?>
                    </div>	
                </div>
            </div>
        <?php endif; ?>
    <?php endif; ?>
<?php endif; ?>

<script type="text/javascript">
    function dismissintegration(modName) {
        var d = new Date();
        // Expire after 1 Year.
        d.setTime(d.getTime() + (365 * 24 * 60 * 60 * 1000));
        var expires = "expires=" + d.toGMTString();
        document.cookie = modName + "_dismiss" + "=" + 1 + "; " + expires;
        scriptJquery('#dismissintegration_modules').css( 'display', 'none' );                                             
    }

</script>
<?php if (engine_count($this->navigationStoreGlobal)): ?>
    <div class='tabs'>
        <?php
        echo $this->navigation()->menu()->setContainer($this->navigationStoreGlobal)->render()
        ?>
    </div>
<?php endif; ?>

<script type="text/javascript">
    function dismiss1(modName) {
        document.cookie = modName + "_dismiss_store" + "=" + 1;
        scriptJquery('#dismiss_modules_store').css( 'display', 'none' );                                             
    }
</script>

<?php if (!empty($isStoreActivate) && !$coreSettings->getSetting('seaocore.google.map.key')): ?>
    <?php
    $URL_MAP = $this->url(array('module' => 'seaocore', 'controller' => 'settings', 'action' => 'map'), 'admin_default', true);
    echo $this->translate('<div class="tip"><span>Note: You have not entered Google Places API Key for your website. Please <a href="%s" target="_blank"> Click here </a></span></div>', $URL_MAP);
    ?>
<?php endif; ?>

<?php if (!$this->hasLanguageDirectoryPermissions): ?>
    <div class="seaocore_tip">
        <span>
    <?php echo 'Please access your website\'s web directory via FTP and set recursive 777 permission (chmod -R 777) to the "application/languages/" directory for changing the text of phrases: "store" and "stores".'; ?>
        </span>
    </div>
<?php endif; ?>

<div class='clear sitestore_settings_form'>
    <div class='settings'>
<?php echo $this->form->render($this); ?>
    </div>
</div>
<script type="text/javascript">
    var display_msg = 0;
    window.addEventListener('DOMContentLoaded', function () {
        showlocationKM('<?php echo $coreSettings->getSetting('sitestore.proximitysearch', 1); ?>');
        showclaim('<?php echo $coreSettings->getSetting('sitestore.claimlink', 1); ?>');
        showcategoryblock('<?php echo $coreSettings->getSetting('sitestore.category.edit', 0); ?>');
        showlocationOption('<?php echo $coreSettings->getSetting('sitestore.locationfield', 1); ?>');
        showpackageOption('<?php echo $coreSettings->getSetting('sitestore.package.enable', 1); ?>');
        showDefaultNetwork('<?php echo $coreSettings->getSetting('sitestore.network', 0) ?>');
        showMapOptions('<?php echo $coreSettings->getSetting('sitestore.location', 1) ?>');
        showCheckoutFixedText('<?php echo $coreSettings->getSetting('sitestore.fixed.text', 0) ?>');
        showPaymentForOrders();
//    showPaymentForOrdersGateway();
        display_msg = 1;
    });
    function showCheckoutFixedText(showText) {
        if (scriptJquery("#sitestore_checkout_fixed_text_value-wrapper").length) {
            if (showText == 1)
                scriptJquery("#sitestore_checkout_fixed_text_value-wrapper").css( 'display', 'block' );
            else
                scriptJquery("#sitestore_checkout_fixed_text_value-wrapper").css( 'display', 'none' );
        }
    }

    // START FUNCTIONS TO MANAGE PAYMENT FLOW FOR ORDERS AND PAYMNET GATEWAYS
    function showPaymentForOrders() {
        if (scriptJquery("#sitestore_payment_for_orders-wrapper").length) {
            if (scriptJquery("#is_sitestore_admin_driven-0").prop('checked')) {
                console.log(scriptJquery("#sitestore_payment_method-wrapper"));
                if (scriptJquery("#sitestore_payment_method-wrapper").length) {
                    scriptJquery("#sitestore_payment_method-wrapper").show();
                    showPaymentMethod();
                } else {
                    scriptJquery("#sitestore_payment_for_orders-wrapper").css( 'display', 'block' );
                    showPaymentForOrdersGateway();
                }
            }
            else {
                if (scriptJquery("#sitestore_payment_method-wrapper").length) {
                    scriptJquery("#sitestore_payment_method-wrapper").hide();
                    scriptJquery('#sitestore_allowed_payment_gateway-wrapper').hide();
                    scriptJquery('#sitestore_allowed_payment_escrow_gateway-wrapper').hide();
                    scriptJquery('#sitestore_allowed_payment_split_gateway-wrapper').hide();
                  //  scriptJquery('#sitestore_payout_method-wrapper').hide();
                } else {
                    if (scriptJquery("#sitestore_allowed_payment_gateway-wrapper").length) {
                        if (scriptJquery("#sitestore_payment_for_orders-0").prop('checked') && scriptJquery("#is_sitestore_admin_driven-0").prop('checked'))
                            scriptJquery("#sitestore_allowed_payment_gateway-wrapper").css( 'display', 'block' );
                        else
                            scriptJquery("#sitestore_allowed_payment_gateway-wrapper").css( 'display', 'none' );
                    }
                }
                scriptJquery("#sitestore_payment_for_orders-wrapper").css( 'display', 'none' );
                if (scriptJquery("#sitestore_admin_gateway-wrapper").length) {
                    if ((scriptJquery("#sitestore_payment_for_orders-1").prop('checked') && scriptJquery("#is_sitestore_admin_driven-0").prop('checked')) || scriptJquery("#is_sitestore_admin_driven-1").prop('checked'))
                        scriptJquery("#sitestore_admin_gateway-wrapper").css( 'display', 'block' );
                    else
                        scriptJquery("#sitestore_admin_gateway-wrapper").css( 'display', 'none' );
                }
                showAdminChequeInformation();
                billPaymentSettings();
            }


        }
    }

    function showPaymentForOrdersGateway() {
        if (scriptJquery("#sitestore_allowed_payment_gateway-wrapper").length) {
            if (scriptJquery("#sitestore_payment_for_orders-0").prop('checked') && scriptJquery("#is_sitestore_admin_driven-0").prop('checked'))
                scriptJquery("#sitestore_allowed_payment_gateway-wrapper").css( 'display', 'block' );
            else
                scriptJquery("#sitestore_allowed_payment_gateway-wrapper").css( 'display', 'none' );
        }

        if (scriptJquery("#sitestore_admin_gateway-wrapper").length) {
            if ((scriptJquery("#sitestore_payment_for_orders-1").prop('checked') && scriptJquery("#is_sitestore_admin_driven-0").prop('checked')) || scriptJquery("#is_sitestore_admin_driven-1").prop('checked'))
                scriptJquery("#sitestore_admin_gateway-wrapper").css( 'display', 'block' );
            else
                scriptJquery("#sitestore_admin_gateway-wrapper").css( 'display', 'none' );
        }
        showAdminChequeInformation();
        billPaymentSettings();
    }

    function billPaymentSettings() {

        if (scriptJquery("#sitestore_payment_for_orders-0").prop('checked') && scriptJquery("#sitestoreproduct_paymentmethod-wrapper").length) {
            scriptJquery("#sitestoreproduct_paymentmethod-label").html("Payment for 'Commissions Bill'");
            scriptJquery("#sitestoreproduct_paymentmethod-element").children().get(0).innerHTML = "Select the payment gateway to be available to sellers for admin ‘Commissions Bill’ payment, if ‘Direct Payment to Sellers’ is selected.";
            if (<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitegateway.stripeconnect', 0); ?> && scriptJquery("#sitestoreproduct_paymentmethod-stripe").length) {
                scriptJquery("#sitestoreproduct_paymentmethod-stripe").parent().find('label').html("Stripe [Here, normal Stripe account will be used by sellers to pay admin 'Commissions Bill' which are collected through other than Stripe Connect payment gateway.]");
            }
        }
        else if (scriptJquery("#sitestoreproduct_paymentmethod-wrapper").length) {
            scriptJquery("#sitestoreproduct_paymentmethod-label").html("Payment for Sellers 'Payment Requests'");
            scriptJquery("#sitestoreproduct_paymentmethod-element").children().get(0).innerHTML = "Select the payment gateway to be available to site admin for making payments against the 'Payment Requests' made by sellers, if ‘Payment to Website / Site Admin’ is selected.";
            if (<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitegateway.stripeconnect', 0); ?> && scriptJquery("#sitestoreproduct_paymentmethod-stripe").length) {
                scriptJquery("#sitestoreproduct_paymentmethod-stripe").parent().find('label').html("Stripe [Here, normal Stripe account will be used by admin to pay seller's payments which are collected through other than Stripe Connect payment gateway.]");
            }
        }
    }

    function showAdminChequeInformation() {
        if (scriptJquery("#is_sitestore_admin_driven-1").prop('checked') || (scriptJquery("#is_sitestore_admin_driven-0").prop('checked') && scriptJquery("#sitestore_payment_for_orders-1").prop('checked'))) {
            scriptJquery("#send_cheque_to-wrapper").css( 'display', 'block' );
            scriptJquery('#sitestore_cod_receipt-wrapper').css( 'display', 'block' );                                             
            scriptJquery('#sitestore_cheque_receipt-wrapper').css( 'display', 'block' );                                             
        }
        else {
            scriptJquery("#send_cheque_to-wrapper").css( 'display', 'none' );
            scriptJquery('#sitestore_cod_receipt-wrapper').css( 'display', 'none' );                                             
            scriptJquery('#sitestore_cheque_receipt-wrapper').css( 'display', 'none' );                                             
        }
    }
    // END FUNCTIONS TO MANAGE PAYMENT FLOW FOR ORDERS AND PAYMNET GATEWAYS

    //  HERE WE CREATE A FUNCTION FOR SHOWING THE LOCATION IN KM OR MILES
    function showpackageOption(option) {
        if (scriptJquery('#sitestore_package_enable-wrapper').length)                                                  {
            if (option == 1) {
                if (scriptJquery('#sitestore_payment_benefit-wrapper').length)                                                 
                    scriptJquery('#sitestore_payment_benefit-wrapper').css( 'display', 'block' );                                             
                if (scriptJquery('#sitestore_package_view-wrapper').length)                                                 
                    scriptJquery('#sitestore_package_view-wrapper').css( 'display', 'block' );                                             
                if (scriptJquery('#sitestore_package_information-wrapper').length)                                                 
                    scriptJquery('#sitestore_package_information-wrapper').css( 'display', 'block' );                                             
            }
            else {
                if (scriptJquery('#sitestore_payment_benefit-wrapper').length)                                                 
                    scriptJquery('#sitestore_payment_benefit-wrapper').css( 'display', 'none' );                                             
                if (scriptJquery('#sitestore_package_view-wrapper').length)                                                 
                    scriptJquery('#sitestore_package_view-wrapper').css( 'display', 'none' );                                             
                if (scriptJquery('#sitestore_package_information-wrapper').length)                                                 
                    scriptJquery('#sitestore_package_information-wrapper').css( 'display', 'none' );                                             
            }
        }
    }

    function showlocationOption(option) {


        if (option == 1) {
            if (scriptJquery('#sitestore_location-wrapper').length)                                                 
                scriptJquery('#sitestore_location-wrapper').css( 'display', 'block' );                                             
            if (scriptJquery('#sitestore_proximitysearch-wrapper').length)                                                 
                scriptJquery('#sitestore_proximitysearch-wrapper').css( 'display', 'block' );                                             
            if (scriptJquery('#sitestore_proximitysearch-1').length)                                                 
                if (scriptJquery('#sitestore_proximitysearch-1').prop('checked'))
                    showlocationKM(1);
                else
                    showlocationKM(0);
            if (scriptJquery('#sitestore_location-1').length)                                                 
                if (scriptJquery('#sitestore_location-1').prop('checked'))
                    showMapOptions(1);
                else
                    showMapOptions(0);
            if (scriptJquery('#sitestore_multiple_location-wrapper').length)                                                 
                scriptJquery('#sitestore_multiple_location-wrapper').css( 'display', 'block' );                                             
        }
        else {
            if (scriptJquery('#sitestore_location-wrapper').length)                                                 
                scriptJquery('#sitestore_location-wrapper').css( 'display', 'none' );                                             
            if (scriptJquery('#sitestore_proximitysearch-wrapper').length)                                                 
                scriptJquery('#sitestore_proximitysearch-wrapper').css( 'display', 'none' );                                             
            if (scriptJquery('#sitestore_proximity_search_kilometer-wrapper').length)                                                 
                scriptJquery('#sitestore_proximity_search_kilometer-wrapper').css( 'display', 'none' );                                             
            if (scriptJquery('#sitestore_multiple_location-wrapper').length)                                                 
                scriptJquery('#sitestore_multiple_location-wrapper').css( 'display', 'none' );                                             
            showMapOptions(0);
        }

    }
    //  HERE WE CREATE A FUNCTION FOR SHOWING THE LOCATION IN KM OR MILES
    function showlocationKM(option) {
        if (scriptJquery('#sitestore_proximity_search_kilometer-wrapper').length)                                                  {
            if (option == 1) {
                if (scriptJquery('#sitestore_proximity_search_kilometer-wrapper').length)                                                 
                    scriptJquery('#sitestore_proximity_search_kilometer-wrapper').css( 'display', 'block' );                                             
            }
            else {
                if (scriptJquery('#sitestore_proximity_search_kilometer-wrapper').length)                                                 
                    scriptJquery('#sitestore_proximity_search_kilometer-wrapper').css( 'display', 'none' );                                             
            }
        }
    }

    //  HERE WE CREATE A FUNCTION FOR SHOWING BOUNCING
    function showMapOptions(option) {
        if (scriptJquery('#sitestore_location-wrapper').length)                                                  {
            if (option == 1) {
                if (scriptJquery('#sitestore_map_sponsored-wrapper').length)                                                 
                    scriptJquery('#sitestore_map_sponsored-wrapper').css( 'display', 'block' );                                             
                if (scriptJquery('#sitestore_map_zoom-wrapper').length)                                                 
                    scriptJquery('#sitestore_map_zoom-wrapper').css( 'display', 'block' );                                             
                if (scriptJquery('#sitestore_map_city-wrapper').length)                                                 
                    scriptJquery('#sitestore_map_city-wrapper').css( 'display', 'block' );                                             
            }
            else {
                if (scriptJquery('#sitestore_map_sponsored-wrapper').length)                                                 
                    scriptJquery('#sitestore_map_sponsored-wrapper').css( 'display', 'none' );                                             
                if (scriptJquery('#sitestore_map_zoom-wrapper').length)                                                 
                    scriptJquery('#sitestore_map_zoom-wrapper').css( 'display', 'none' );                                             
                if (scriptJquery('#sitestore_map_city-wrapper').length)                                                 
                    scriptJquery('#sitestore_map_city-wrapper').css( 'display', 'none' );                                             
            }
        }
    }

    function showclaim(option)
    {
        if (scriptJquery('#sitestore_claim_show_menu-wrapper').length)                                                  {
            if (option == 1) {
                scriptJquery('#sitestore_claim_show_menu-wrapper').css( 'display', 'block' );                                             
            }
            else {
                scriptJquery('#sitestore_claim_show_menu-wrapper').css( 'display', 'none' );                                             
            }
        }
        if (scriptJquery('#sitestore_claim_email-wrapper').length)                                                  {
            if (option == 1) {
                scriptJquery('#sitestore_claim_email-wrapper').css( 'display', 'block' );                                             
            }
            else {
                scriptJquery('#sitestore_claim_email-wrapper').css( 'display', 'none' );                                             
            }
        }
    }

    function showcategoryblock(option)
    {
        if (option == 1 && display_msg == 1) {
            alert("<?php echo $this->string()->escapeJavascript($this->translate('After giving this permission members can edit categories but it can cause content loss like reviews rating data, profile type details etc.')) ?>");
        }
    }
    function showDefaultNetwork(option) {
        if (scriptJquery('#sitestore_default_show-wrapper').length)                                                  {
            if (option == 0) {
                scriptJquery('#sitestore_default_show-wrapper').css( 'display', 'block' );                                             
                showDefaultNetworkType(scriptJquery('#sitestore_default_show-1').prop('checked'));
            } else {
                showDefaultNetworkType(1);
                scriptJquery('#sitestore_default_show-wrapper').css( 'display', 'none' );                                             
            }
        }
    }

    function showDefaultNetworkType(option) {
        if (scriptJquery('#sitestore_networks_type-wrapper').length)                                                  {
            if (option == 1) {
                scriptJquery('#sitestore_networks_type-wrapper').css( 'display', 'block' );                                             
            } else {
                scriptJquery('#sitestore_networks_type-wrapper').css( 'display', 'none' );                                             
            }
        }
    }

    function showDescription(option) {
        if (scriptJquery('#sitestore_requried_description-wrapper').length)                                                  {
            if (option == 1) {
                scriptJquery('#sitestore_requried_description-wrapper').css( 'display', 'block' );                                             
            } else {
                scriptJquery('#sitestore_requried_description-wrapper').css( 'display', 'none' );                                             
            }
        }
    }
    function selectPaymentMethod(value) {
        if (value == 'escrow') {
            scriptJquery('#sitestore_allowed_payment_split_gateway-wrapper').hide();
            scriptJquery('#sitestore_allowed_payment_gateway-wrapper').hide();
            scriptJquery('#sitestore_allowed_payment_escrow_gateway-wrapper').show();
            scriptJquery('#sitestore_payment_for_orders-wrapper').hide();
            scriptJquery('#sitestoreproduct_paymentmethod-wrapper').hide();
            scriptJquery('#sitestore_admin_gateway-wrapper').hide();
            scriptJquery('#send_cheque_to-wrapper').hide();
            scriptJquery('#sitestore_cod_receipt-wrapper').hide();
            scriptJquery('#sitestore_cheque_receipt-wrapper').hide();
         //   scriptJquery('#sitestore_payout_method-wrapper').show();
        } else if (value == 'split') {
            scriptJquery('#sitestore_allowed_payment_escrow_gateway-wrapper').hide();
            scriptJquery('#sitestore_allowed_payment_gateway-wrapper').hide();
            scriptJquery('#sitestore_allowed_payment_split_gateway-wrapper').show();
            scriptJquery('#sitestore_payment_for_orders-wrapper').hide();
            scriptJquery('#sitestoreproduct_paymentmethod-wrapper').hide();
            scriptJquery('#sitestore_admin_gateway-wrapper').hide();
            scriptJquery('#send_cheque_to-wrapper').hide();
            scriptJquery('#sitestore_cod_receipt-wrapper').hide();
            scriptJquery('#sitestore_cheque_receipt-wrapper').hide();
          //  scriptJquery('#sitestore_payout_method-wrapper').hide();

        } else {
            scriptJquery('#sitestore_allowed_payment_escrow_gateway-wrapper').hide();
            scriptJquery('#sitestore_allowed_payment_split_gateway-wrapper').hide();
            scriptJquery('#sitestore_payment_for_orders-wrapper').show();
            scriptJquery('#sitestoreproduct_paymentmethod-wrapper').show();
           // scriptJquery('#sitestore_payout_method-wrapper').hide();
            showPaymentForOrdersGateway();
            

        }
    }
    function showPaymentMethod() {
        if (scriptJquery('#sitestore_payment_method-split').length)                                                  {
            if (scriptJquery('#sitestore_payment_method-split').prop('checked')) {
                selectPaymentMethod(scriptJquery('#sitestore_payment_method-split').val());
            } else if (scriptJquery('#sitestore_payment_method-escrow').prop('checked')) {
                selectPaymentMethod(scriptJquery('#sitestore_payment_method-escrow').val());
            }
            else {
                selectPaymentMethod(scriptJquery('#sitestore_payment_method-normal').val());
            }
        }
    }
    showPaymentMethod();
</script>
