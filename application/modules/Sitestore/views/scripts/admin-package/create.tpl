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
<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function () {
//    document.getElementById('product_type-wrapper').style.display = 'none';
//    document.getElementById('max_product-wrapper').style.display = 'none';
//    document.getElementById('comission_handling-wrapper').style.display = 'none';
//    document.getElementById('comission_rate-wrapper').style.display = 'none';
//    document.getElementById('comission_fee-wrapper').style.display = 'none';
//    document.getElementById('allow_selling_products-wrapper').style.display = 'none';
//    document.getElementById('online_payment_threshold-wrapper').style.display = 'none';
//    document.getElementById('transfer_threshold-wrapper').style.display = 'none';
//    document.getElementById('sitestoreproduct_main_files-wrapper').style.display = 'none';
//    document.getElementById('sitestoreproduct_sample_files-wrapper').style.display = 'none';          
//    document.getElementById('filesize_main-wrapper').style.display = 'none';
//    document.getElementById('filesize_sample-wrapper').style.display = 'none';
        showComissionType();
    });

    function showComissionType() {
        if (document.getElementById('comission_handling')) {
            if (document.getElementById('comission_handling').value == 1) {
                document.getElementById('comission_fee-wrapper').style.display = 'none';
                document.getElementById('comission_rate-wrapper').style.display = 'block';
            } else {
                document.getElementById('comission_fee-wrapper').style.display = 'block';
                document.getElementById('comission_rate-wrapper').style.display = 'none';
            }
        }
    }

    function isDownloadable() {
        if (document.getElementById('product_type-downloadable').checked) {
            document.getElementById('sitestoreproduct_main_files-wrapper').style.display = 'block';
            document.getElementById('sitestoreproduct_sample_files-wrapper').style.display = 'block';
            document.getElementById('filesize_main-wrapper').style.display = 'block';
            document.getElementById('filesize_sample-wrapper').style.display = 'block';
        } else {
            document.getElementById('sitestoreproduct_main_files-wrapper').style.display = 'none';
            document.getElementById('sitestoreproduct_sample_files-wrapper').style.display = 'none';
            document.getElementById('filesize_main-wrapper').style.display = 'none';
            document.getElementById('filesize_sample-wrapper').style.display = 'none';
        }
    }

    function showStoreSettings(value) {
        if (document.getElementById('enable-0').checked) {
            document.getElementById('product_type-wrapper').style.display = 'none';
            document.getElementById('max_product-wrapper').style.display = 'none';
            document.getElementById('comission_handling-wrapper').style.display = 'none';
            document.getElementById('comission_rate-wrapper').style.display = 'none';
            document.getElementById('comission_fee-wrapper').style.display = 'none';
            if (document.getElementById('allow_selling_products-wrapper'))
                document.getElementById('allow_selling_products-wrapper').style.display = 'none';
            document.getElementById('online_payment_threshold-wrapper').style.display = 'none';
            document.getElementById('transfer_threshold-wrapper').style.display = 'none';
            document.getElementById('sitestoreproduct_main_files-wrapper').style.display = 'none';
            document.getElementById('sitestoreproduct_sample_files-wrapper').style.display = 'none';
            document.getElementById('filesize_main-wrapper').style.display = 'none';
            document.getElementById('filesize_sample-wrapper').style.display = 'none';
        } else {
            document.getElementById('product_type-wrapper').style.display = 'block';
            document.getElementById('max_product-wrapper').style.display = 'block';
            document.getElementById('comission_handling-wrapper').style.display = 'block';
            if (document.getElementById('allow_selling_products-wrapper'))
                document.getElementById('allow_selling_products-wrapper').style.display = 'block';
            document.getElementById('online_payment_threshold-wrapper').style.display = 'block';
            document.getElementById('transfer_threshold-wrapper').style.display = 'block';
            showComissionType();
            isDownloadable();
        }
    }
</script>
<?php if (!empty($this->siteStoreproductEnable)): ?>
    <script type="text/javascript">
        window.addEventListener('DOMContentLoaded', function () {
            showComissionType();
            if (document.getElementById('modules-sitestoreproduct')) {
                document.getElementById('modules-sitestoreproduct').addEventListener('click', function () {
                    if (document.getElementById('modules-sitestoreproduct').checked == true) {
                        document.getElementById('max_product-wrapper').style.display = 'block';
                        document.getElementById('comission_handling-wrapper').style.display = 'block';
                        if (document.getElementById('allow_selling_products-wrapper'))
                            document.getElementById('allow_selling_products-wrapper').style.display = 'block';
                        document.getElementById('online_payment_threshold-wrapper').style.display = 'block';
                        document.getElementById('transfer_threshold-wrapper').style.display = 'block';
                        showComissionType();
                    } else {
                        document.getElementById('max_product-wrapper').style.display = 'none';
                        document.getElementById('comission_handling-wrapper').style.display = 'none';
                        document.getElementById('comission_rate-wrapper').style.display = 'none';
                        document.getElementById('comission_fee-wrapper').style.display = 'none';
                        if (document.getElementById('allow_selling_products-wrapper'))
                            document.getElementById('allow_selling_products-wrapper').style.display = 'none';
                        document.getElementById('online_payment_threshold-wrapper').style.display = 'none';
                        document.getElementById('transfer_threshold-wrapper').style.display = 'none';
                    }
                });
            }
        });

        //  function

        function showComissionType() {
            if (document.getElementById('comission_handling')) {
                if (document.getElementById('comission_handling').value == 1) {
                    document.getElementById('comission_fee-wrapper').style.display = 'none';
                    document.getElementById('comission_rate-wrapper').style.display = 'block';
                } else {
                    document.getElementById('comission_fee-wrapper').style.display = 'block';
                    document.getElementById('comission_rate-wrapper').style.display = 'none';
                }
            }
        }


    </script>
<?php endif; ?>
<h2 class="fleft"><?php echo $this->translate('Stores / Marketplace - Ecommerce Plugin'); ?></h2>

<?php if (engine_count($this->navigation)) { ?>
    <div class='seaocore_admin_tabs clr'>
        <?php
        // Render the menu
        //->setUlClass()
        echo $this->navigation()->menu()->setContainer($this->navigation)->render()
        ?>
    </div>
<?php } ?>

<div class="sitestore_pakage_form">
    <div class="settings">
        <?php echo $this->form->render($this) ?>
    </div>
</div>

<script type="text/javascript">
    function setRenewBefore() {

        if (scriptJquery('#duration-select')[0].value == "forever" || scriptJquery('#duration-select')[0].value == "lifetime" || (scriptJquery('#recurrence-select')[0].value !== "forever" && scriptJquery('#recurrence-select')[0].value !== "lifetime")) {
            scriptJquery('#renew-wrapper').css('display', 'none');
            scriptJquery('#renew_before-wrapper').css('display', 'none');
        } else {
            scriptJquery('#renew-wrapper').css('display', 'block');
            if (scriptJquery('#renew')[0].checked)
                scriptJquery('#renew_before-wrapper').css('display', 'block');
            else
                scriptJquery('#renew_before-wrapper').css('display', 'none');
        }
    }
    scriptJquery('#duration-select').on('change', function () {
        setRenewBefore();
    });
    scriptJquery('#recurrence-select').on('change', function () {
        setRenewBefore();
    });
    window.addEventListener('DOMContentLoaded', function () {
        setRenewBefore();
    });

    function showSellingOptions() {
        if (document.getElementById('allow_selling_products-wrapper') && scriptJquery('#allow_selling_products-1')[0].checked) {
            showComissionType();
            scriptJquery('#sale_to_access_levels-wrapper')[0].style.display = 'block';
            scriptJquery('#comission_handling-wrapper')[0].style.display = 'block';
            scriptJquery('#online_payment_threshold-wrapper')[0].style.display = 'block';
            scriptJquery('#transfer_threshold-wrapper')[0].style.display = 'block';
            scriptJquery('#allow_non_selling_product_price-wrapper')[0].style.display = 'none';
        } else {
            scriptJquery('#sale_to_access_levels-wrapper')[0].style.display = 'none';
            scriptJquery('#comission_handling-wrapper')[0].style.display = 'none';
            scriptJquery('#comission_fee-wrapper')[0].style.display = 'none';
            scriptJquery('#comission_rate-wrapper')[0].style.display = 'none';
            scriptJquery('#online_payment_threshold-wrapper')[0].style.display = 'none';
            scriptJquery('#transfer_threshold-wrapper')[0].style.display = 'none';
            scriptJquery('#allow_non_selling_product_price-wrapper')[0].style.display = 'block';
        }
    }
</script>
<script type="text/javascript">
    var supportedBillingIndex;
    var gateways;
    var row = scriptJquery('#recurrence-element');
    var mySecondElement = scriptJquery.crtEle('div#recurrence-select-element');
    mySecondElement.appendTo(row);

    var displayBillingGateways = function () {

        var recurrence = scriptJquery('#recurrence-select').val();

        var has = [], hasNot = [];
        var supportString = '';
        mySecondElement.html(supportString);
        recurrence = recurrence.capitalize();

        var arr = ['Month','Year','Week','Day'];
        var arrGateway = ['Bank', 'Cash', 'Cheque'];

        for(let [id, title] of Object.entries(gateways)) {
            if ((arr.includes(recurrence)) && (arrGateway.includes(title))) {
              hasNot.push(title);
            } else if (!supportedBillingIndex.has(title)) {
                hasNot.push(title);
            } else if (!supportedBillingIndex.get(title).includes(recurrence))
            {
                hasNot.push(title);
            } else {
                has.push(title);
            }
        };
        supportString = '<br />';
        otherMPGateways = [];
        if (hasNot.includes('MangoPay')) {
            otherMPGateways.push('MangoPay');
        }
        if (recurrence != 'Forever') {
            if (has.length > 0) {
                supportString += '<span class="billing-gateway-supported"><b>Supported Gateways</b> for this billing cycle: ' + has.join(", ") + '</span>';
            }
            if (has.length > 0 && hasNot.length > 0) {
                supportString += '<br /><br />';
            }
            if (hasNot.length > 0) {
                supportString += '<span class="billing-gateway-unsupported"><b>Unsupported Gateways</b> for this billing cycle: ' + hasNot.join(", ") + '</span>';
            }
        } else {
            hasNot.erase('MangoPay');
            supportString += '<span class="billing-gateway-supported"> <b>Supported Gateways</b> for this billing cycle: ' + hasNot.join(", ") + '</span>';
            supportString += '<br /><br /><span class="billing-gateway-unsupported"> <b>Unsupported Gateways</b> for this billing cycle: ' + otherMPGateways.join(", ") + '</span>';
        }
        supportString += '<br /><br /><span > <b>Note: </b> You can enable / disable gateways accordingly for your selected billing cycle.</span>';
        mySecondElement.html(supportString);
    }
    window.addEventListener('load', function () {
        supportedBillingIndex = new Hash(<?php echo Zend_Json::encode($this->supportedBillingIndex) ?>);
        gateways = new Hash(<?php echo Zend_Json::encode($this->gateways) ?>);
        scriptJquery('#recurrence-select').on('change', displayBillingGateways);
        displayBillingGateways();
    });

    String.prototype.capitalize = function () {
        return this.charAt(0).toUpperCase() + this.slice(1);
    }
</script>
