<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventticket
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: payment.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function(){
        showPaymentForOrders();
        thresholdNotification();
        showPaymentMethod();
    });

    // START FUNCTIONS TO MANAGE PAYMENT FLOW FOR ORDERS AND PAYMNET GATEWAYS
    function showPaymentForOrders() {
        if (scriptJquery("#siteeventticket_payment_to_siteadmin-wrapper").length) {
            scriptJquery("#siteeventticket_payment_to_siteadmin-wrapper").css('display','block');
            showPaymentForOrdersGateway();
        }
    }

    function showPaymentForOrdersGateway() {
        if (scriptJquery("#siteeventticket_allowed_payment_gateway-wrapper").length) {
            if (scriptJquery("#siteeventticket_payment_to_siteadmin-0").is(':checked')) {
                scriptJquery("#siteeventticket_allowed_payment_gateway-wrapper").css('display','block');
                scriptJquery("#siteeventticket_thresholdnotification-wrapper").css('display','block');
            }
            else {
                scriptJquery("#siteeventticket_allowed_payment_gateway-wrapper").css('display','none');
                scriptJquery("#siteeventticket_thresholdnotification-wrapper").css('display','none');
            }
        }

        if (scriptJquery("#siteeventticket_admin_gateway-wrapper").length) {
            if (scriptJquery("#siteeventticket_payment_to_siteadmin-1").is(':checked'))
                scriptJquery("#siteeventticket_admin_gateway-wrapper").css('display','block');
            else
                scriptJquery("#siteeventticket_admin_gateway-wrapper").css('display','none');
        }

        billPaymentSettings();

        showAdminChequeInformation();

        thresholdNotification();
    }

    function billPaymentSettings() {

        if (scriptJquery("#siteeventticket_payment_to_siteadmin-0").is(':checked') && scriptJquery("#siteeventticket_paymentmethod-wrapper").length) {
            scriptJquery("#siteeventticket_paymentmethod-label").html("Payment for 'Commissions Bill'");
            scriptJquery("#siteeventticket_paymentmethod-element").find('.description').html("Select the payment gateway to be available to sellers for admin ‘Commissions Bill’ payment, if ‘Direct Payment to Sellers’ is selected.");
            if (<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitegateway.stripeconnect', 0); ?> && scriptJquery("#siteeventticket_paymentmethod-stripe").length) {
                scriptJquery("#siteeventticket_paymentmethod-stripe").parent().find('label').html("Stripe [Here, normal Stripe account will be used by sellers to pay admin 'Commissions Bill' which are collected through other than Stripe Connect payment gateway.]");
            }
        }
        else if (scriptJquery("#siteeventticket_paymentmethod-wrapper").length) {
            scriptJquery("#siteeventticket_paymentmethod-label").html("Payment for Sellers 'Payment Requests'");
            scriptJquery("#siteeventticket_paymentmethod-element").find('.description').html("Select the payment gateway to be available to site admin for making payments against the 'Payment Requests' made by sellers, if ‘Payment to Website / Site Admin’ is selected.");
            if (<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitegateway.stripeconnect', 0); ?> && scriptJquery("#siteeventticket_paymentmethod-stripe").length) {
                scriptJquery("#siteeventticket_paymentmethod-stripe").parent().find('label').html("Stripe [Here, normal Stripe account will be used by admin to pay seller's payments which are collected through other than Stripe Connect payment gateway.]");
            }
        }
    }

    function thresholdNotification() {

        //THRESHOLD AMOUNT NOTIFICATION WORK
        if (scriptJquery("#siteeventticket_payment_to_siteadmin-0").is(':checked') && scriptJquery("#siteeventticket_thresholdnotification-1").is(':checked')) {
            scriptJquery("#siteeventticket_thresholdnotificationamount-wrapper").css('display','block');
            scriptJquery("#siteeventticket_thresholdnotify-wrapper").css('display','block');
        }
        else {
            scriptJquery("#siteeventticket_thresholdnotificationamount-wrapper").css('display','none');
            scriptJquery("#siteeventticket_thresholdnotify-wrapper").css('display','none');
        }

    }

    function showAdminChequeInformation() {
        if (scriptJquery("#siteeventticket_payment_to_siteadmin-1").is(':checked')) {
            scriptJquery("#siteeventticket_send_cheque_to-wrapper").css('display','block');
            scriptJquery("#siteeventticket_cheque_receipt-wrapper").css('display','block');
            scriptJquery("#siteeventticket_cod_receipt-wrapper").css('display','block');
        } else {
            scriptJquery("#siteeventticket_send_cheque_to-wrapper").css('display','none');
            scriptJquery("#siteeventticket_cheque_receipt-wrapper").css('display','none');
            scriptJquery("#siteeventticket_cod_receipt-wrapper").css('display','none');
        }
    }
    function selectPaymentMethod(value) {
        if (value == 'split') {
            scriptJquery('#siteeventticket_allowed_payment_gateway-wrapper').hide();
            scriptJquery('#siteeventticket_allowed_payment_split_gateway-wrapper').show();
            scriptJquery('#siteeventticket_payment_to_siteadmin-wrapper').hide();
            scriptJquery('#siteeventticket_paymentmethod-wrapper').hide();
            scriptJquery('#siteeventticket_admin_gateway-wrapper').hide();
            scriptJquery('#siteeventticket_send_cheque_to-wrapper').hide();
            scriptJquery("#siteeventticket_cheque_receipt-wrapper").hide();
            scriptJquery('#siteeventticket_thresholdnotification-wrapper').hide();
            scriptJquery('#siteeventticket_thresholdnotificationamount-wrapper').hide();
            scriptJquery('#siteeventticket_thresholdnotify-wrapper').hide();
            if (scriptJquery('#siteeventticket_thresholdnotification').length) {
                scriptJquery('#siteeventticket_thresholdnotification').hide();
            }

        } else {
            scriptJquery('#siteeventticket_allowed_payment_split_gateway-wrapper').hide();
            scriptJquery('#siteeventticket_payment_to_siteadmin-wrapper').show();
            scriptJquery('#siteeventticket_paymentmethod-wrapper').show();
            showPaymentForOrdersGateway();


        }
    }
    function showPaymentMethod() {
        if (scriptJquery('#siteeventticket_payment_method-split').length) {
            if (scriptJquery('#siteeventticket_payment_method-split').is(':checked')) {
                selectPaymentMethod(scriptJquery('#siteeventticket_payment_method-split').val());
            } else {
                selectPaymentMethod(scriptJquery('#siteeventticket_payment_method-normal').val());
            }
        }
    }

</script>
<h2>
    <?php echo 'Advanced Events Plugin'; ?>
</h2>
<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>

<?php if (engine_count($this->navigationGeneral)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigationGeneral)->render() ?>
    </div>
<?php endif; ?>

<div class='seaocore_settings_form'>
    <div class='settings'>
        <?php
        echo $this->form->render($this);
        ?>
    </div>
</div>
