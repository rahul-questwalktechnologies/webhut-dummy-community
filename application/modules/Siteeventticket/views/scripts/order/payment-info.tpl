<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventticket
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: payment-info.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php if (!$this->only_list_content): ?>
    <?php include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/_DashboardNavigation.tpl'; ?>
    <div class="siteevent_dashboard_content">
        <?php echo $this->partial('application/modules/Siteevent/views/scripts/dashboard/header.tpl', array('siteevent' => $this->siteevent)); ?>
        <div class="siteevent_event_form">
            <!--<div class="global_form">--> 
        <?php endif; ?> 
        <?php if (empty($this->authenticationSuccess)) : ?> 
            <div id="payment_info_detail" class="p5 siteeventticket_dashboard_payment">
                <?php //if( empty($this->passwordError) ) : ?>
                <div class="mbot10">
                    <?php echo $this->translate("Enter Account Password:") ?>
                </div>
                <div class="mbot10">
                    <input type="password" id="payment_info_password" size="25" />
                    <div class="clr seaocore_txt_light f_small mtop5">
                        <?php echo $this->translate("Please enter the password for your account on this site to proceed.") ?>
                    </div>
                    <div id="payment_info_empty_password" class="mtop5 seaocore_txt_red" style="display: none">
                        <?php echo $this->translate("Please enter the password.") ?>
                    </div>
                    <div id="payment_info_password_error" class="mtop5 seaocore_txt_red" style="display: none">
                        <?php echo $this->translate("The passwords you entered did not match.") ?>
                    </div>
                </div>
                <div class='buttons'>
                    <button type='button' id="button" onclick="paymentInfoPassword();"><?php echo $this->translate("Submit") ?></button>
                    <div id="payment_info_spinner" style="display: inline-block;"></div>
                </div>
                <?php //endif; ?>
            </div>

            <script type="text/javascript">
                function paymentInfoPassword()
                {
                    scriptJquery("#payment_info_empty_password").css('display','none');
                    scriptJquery("#payment_info_password_error").css('display','none');

                    if (scriptJquery("#payment_info_password").val() == '')
                    {
                        scriptJquery("#payment_info_empty_password").css('display','block');
                        return;
                    }

                    en4.core.request.send(scriptJquery.ajax({
                        'url': en4.core.baseUrl + 'siteeventticket/order/payment-info',
                        'method': 'POST',
                        'dataType':'html',
                        'data':
                                {
                                'password': scriptJquery('#payment_info_password').val(),
                                'event_id': '<?php echo $this->event_id ?>'
                                },
                        beforeSend: function () {
                            scriptJquery("#payment_info_spinner").html('<img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Siteeventticket/externals/images/loading.gif" />');
                        },
                        success: function (responseHTML) {
                            scriptJquery("#payment_info_spinner").html('');
                            if (responseHTML == 'payment_info_password_error')
                                scriptJquery("#payment_info_password_error").css('display','block');
                            else
                                scriptJquery("#payment_info_detail").html(responseHTML);
                        }
                    }));
                }
            </script>
        <?php else: ?>

            <?php if (1): ?>
                <?php if (empty($this->enablePaymentGateway)) : ?>
                    <div> 
                        <?php if ($this->paymentMethod == 'paypal'): ?>  
                            <?php echo $this->form->render($this) ?>

                            <?php if (Engine_Api::_()->hasModuleBootstrap('sitegateway')): ?>
                                <?php if ($this->showStripeConnect): ?>
                                    <?php echo $this->partial('_stripeConnectButton.tpl', 'sitegateway', array('stripeConnected' => $this->stripeConnected, 'show_stripe_form_massges' => false, 'resource_type' => 'siteevent_event', 'resource_id' => $this->event_id)); ?>
                                <?php endif; ?>              
                            <?php endif; ?>    

                        <?php elseif (Engine_Api::_()->hasModuleBootstrap('sitegateway') && Engine_Api::_()->sitegateway()->isValidGateway($this->paymentMethod)): ?>

                            <?php if ($this->paymentMethod == 'stripe' && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitegateway.stripeconnect', 0)): ?>
                                <?php echo $this->partial('_stripeConnectButton.tpl', 'sitegateway', array('stripeConnected' => $this->stripeConnected, 'show_stripe_form_massges' => false, 'resource_type' => 'siteevent_event', 'resource_id' => $this->event_id)); ?>
                            <?php else: ?>
                                <?php $formName = "form" . ucfirst($this->paymentMethod); ?>
                                <?php echo $this->$formName->render($this) ?>
                            <?php endif; ?>
                        <?php endif; ?>
                    </div>
                <?php else: ?>
                    <?php if (engine_count($this->enablePaymentGateway) > 1) : ?>
                        <h3><?php echo $this->translate('Payment Methods') ?></h3>
                        <p class="mtop5"><?php echo $this->translate("Below, you can choose the payment methods that you want to be available to buyers during their checkout process to purchase tickets of this event."); ?></p>
                    <?php else: ?>
                        <h3><?php echo $this->translate('Payment Method') ?></h3>
                    <?php endif; ?>
                    <br/>
                    <div id="event_payment_gateway" class="mbot10 siteevent_seller_payment_options">
                        <div id="event_payment_gateway_success_message"></div>
                        <?php foreach ($this->enablePaymentGateway as $paymentGateway) : ?>

                            <?php if ($paymentGateway == 'paypal') : ?>
                                <?php $isPaypalEnable = true; ?>
                                <input type="checkbox" id="siteevent_gateway_paypal" onchange="selectEventPaymentGateway(this.id, this.checked);" <?php
                                if (!empty($this->paypalEnable)) : echo "checked";
                                endif;
                                ?>>
                                <label for="siteevent_gateway_paypal"><?php echo $this->translate("PayPal") ?></label><br/>
                                <div id="siteevent_gateway_paypal_form" class="siteeventticket_dashboard_payment_method b_medium" <?php
                                if (empty($this->paypalEnable)) : echo 'style="display:none"';
                                endif;
                                ?>> 
                                    <?php echo $this->form->render($this) ?><br/>
                                </div>
                            <?php endif; ?>

                            <?php if (Engine_Api::_()->hasModuleBootstrap('sitegateway') && Engine_Api::_()->sitegateway()->isValidGateway($paymentGateway)): ?>
                                <?php
                                $gatewayName = strtolower($paymentGateway);
                                $gatewayNameUC = ucfirst($paymentGateway);
                                $gatewayVariableName = "is" . $gatewayNameUC . "Enable";
                                $formName = "form$gatewayNameUC";
                                $gatewyEnabled = $gatewayName . 'Enabled';
                                ?>
                                <?php $gatewayVariableName = true; ?>
                                <input type="checkbox" id="siteevent_gateway_<?php echo $gatewayName; ?>" onchange="selectEventPaymentGateway(this.id, this.checked);" <?php
                                if (!empty($this->$gatewyEnabled)) : echo "checked";
                                endif;
                                $checkedStripeConnect = false;
                                if ($paymentGateway == 'stripe' && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitegateway.stripeconnect', 0) && !empty($this->showStripeConnectChecked)) {
                                    echo "checked";
                                    $checkedStripeConnect = true;
                                }
                                ?>>
                                <label for="siteevent_gateway_<?php echo $gatewayName; ?>"><?php echo $this->translate($gatewayNameUC) ?></label><br/>
                                <div id="siteevent_gateway_<?php echo $gatewayName; ?>_form" class="siteeventticket_dashboard_payment_method b_medium" <?php
                                if (empty($this->stripeEnabled) && empty($this->$gatewyEnabled)) : echo 'style="display:none"';
                                endif;
                                ?> > 
                                         <?php if ($paymentGateway == 'stripe' && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitegateway.stripeconnect', 0)): ?>
                                             <?php echo $this->partial('_stripeConnectButton.tpl', 'sitegateway', array('stripeConnected' => $this->stripeConnected, 'show_stripe_form_massges' => true, 'resource_type' => 'siteevent_event', 'resource_id' => $this->event_id)); ?>
                                         <?php elseif ($paymentGateway == 'mangopay'): ?>
                                             <?php echo $this->mangopayForm->render($this); ?>
                                             <?php echo $this->mangopayBankDetailForm->render($this); ?>
                                         <?php else: ?>
                                        <?php echo $this->$formName->render($this) ?><br/>
                                    <?php endif; ?>   
                                </div>
                            <?php endif; ?>                

                            <?php if ($paymentGateway == 'cheque') : ?>
                                <?php $isByChequeEnable = true; ?>
                                <input type="checkbox" id="siteevent_gateway_by_cheque" onchange="selectEventPaymentGateway(this.id, this.checked);" <?php
                                if (!empty($this->bychequeEnable)) : echo 'checked';
                                endif;
                                ?>>
                                <label for="siteevent_gateway_by_cheque"><?php echo $this->translate("By Cheque") ?></label><br/>
                                <div id="siteevent_gateway_by_cheque_form" class="siteeventticket_dashboard_payment_method b_medium mbot5" <?php
                                if (empty($this->bychequeEnable)) : echo 'style="display:none"';
                                endif;
                                ?>>
                                    <div id="show_bycheque_error"></div>
                                    <p>
                                        <?php echo $this->translate('Enter your bank account details which buyers will fill in the cheques for making payments for their orders. This information will be shown when buyers choose "By Cheque" method in the "Payment Information" section during their checkout process.') ?>
                                    </p>
                                    <textarea id="event_bycheque_detail" rows="5" class="clr dblock mtop10" escape="false" style="min-width:600px;max-width:450px;"><?php
                                        if (!empty($this->bychequeDetail)) : echo trim($this->bychequeDetail);
                                        else:
                                            $this->translate("Account Name") . ":" .
                                                    $this->translate("Account No.") . ":" .
                                                    $this->translate("Bank") . ":" .
                                                    $this->translate("Bank Branch Address") . ":";
                                        endif;
                                        ?></textarea>
                                    <p class="description" style="margin-top:10px; margin-bottom:10px;"><?php echo $this->translate("Do you want to make receipt upload field mandatory when users go for payment via cheque?") ?></p>

                                    <select name="cheque_receipt" id="cheque_receipt" >
                                        <?php for($i= 2; $i>0; $i--){ 
                                            $chequeselected = (!empty($this->chequeReceipt) && $i-1 == $this->chequeReceipt) ? 'selected' : '';?>
                                        <option value="<?php echo $i-1?>" <?php echo $chequeselected;?>><?php echo ($i-1)?'Yes':'No'?></option>
                                        <?php }?>
                                    </select>
                                </div>
                            <?php endif; ?>

                            <?php if ($paymentGateway == 'cod') : ?>
                                <?php $isCodEnable = true; ?>
                                <input type="checkbox" id="siteevent_gateway_cod" onchange="checkEnableGateway(); selectEventPaymentGateway(this.id, this.checked);" <?php
                                if ($this->codEnable) : echo 'checked';
                                endif;
                                ?>>
                                <label for="siteevent_gateway_cod"><?php echo $this->translate("Pay at the Event") ?></label><br/>

                                <div id="siteevent_gateway_cod_form" class="siteeventticket_dashboard_payment_method b_medium mbot5" <?php
                                if (empty($this->codEnable)) : echo 'style="display:none"';
                                endif;
                                ?>>
                                    <p class="description" style="margin-top:10px; margin-bottom:10px;"> <?php echo $this->translate("Do you want to make receipt upload field mandatory when users go for payment via pay at the event?")?> </p>

                                    <select name="bycod_receipt" id="bycod_receipt" >
                                        <?php for($i= 2; $i>0; $i--){ 
                                            $codselected = (!empty($this->codReceipt) && $i-1 == $this->codReceipt) ? 'selected' : '';?>
                                        <option value="<?php echo $i-1?>" <?php echo $codselected;?>><?php echo ($i-1)?'Yes':'No'?></option>
                                        <?php }?>
                                    </select>
                                </div>

                            <?php endif; ?>

                            <?php if ($paymentGateway == 'bank') : ?>
                                <?php $isByBankEnable = true; ?>
                                <input type="checkbox" id="siteevent_gateway_by_bank" onchange="selectEventPaymentGateway(this.id, this.checked);" <?php
                                if (!empty($this->bybankEnable)) : echo 'checked';
                                endif;
                                ?>>
                                <label for="siteevent_gateway_by_bank"><?php echo $this->translate("Bank") ?></label><br/>
                                <div id="siteevent_gateway_by_bank_form" class="siteeventticket_dashboard_payment_method b_medium mbot5" <?php
                                if (empty($this->bybankEnable)) : echo 'style="display:none"';
                                endif;
                                ?>>
                                    <div id="show_bybank_error"></div>
                                    <p>
                                        <?php echo $this->translate('Enter your bank account details which buyers will fill in the bank for making payments for their orders. This information will be shown when buyers choose "Bank" method in the "Payment Information" section during their checkout process.') ?>
                                    </p>
                                    <?php if (!empty($this->bybankDetail)) :?>
                                        <?php //echo trim($this->bybankDetail); die; ?>
                                        <textarea id="event_bybank_detail" cols="45" rows="6" class="clr dblock mtop10" escape="false" style="min-width:600px;max-width:450px;"><?php echo trim($this->bybankDetail); ?>
                                        </textarea>
                                        <p class="description" style="margin-top:10px; margin-bottom:10px;"><?php echo $this->translate("Do you want to make receipt upload field mandatory when users go for payment via bank?")?></p>

                                        <select name="bank_receipt" id="bank_receipt" >
                                            <?php for($i= 2; $i>0; $i--){ 
                                                $selected = ($i-1 == $this->bybankReceipt) ? 'selected' : '';?>
                                            <option value="<?php echo $i-1?>" <?php echo $selected;?>><?php echo ($i-1)?'Yes':'No'?></option>
                                        <?php }?>
                                        </select>
                                    <?php else: ?>
                                        <textarea id="event_bybank_detail" cols="45" rows="6" class="clr dblock mtop10" escape="false" style="min-width:600px;max-width:450px;">Account Name:
Account Number:
Bank Name:
Branch Address of Bank:
IFSC Code:</textarea> 

                                        <p class="description" style="margin-top:10px; margin-bottom:10px;"><?php echo $this->translate("Do you want to make receipt upload field mandatory when users go for payment via bank?")?></p>

                                        <select name="bank_receipt" id="bank_receipt" >
                                            <?php for($i= 2; $i>0; $i--){?>
                                            <option value="<?php echo $i-1?>"><?php echo ($i-1)?'Yes':'No'?></option>
                                        <?php }?>
                                        </select>
                                    <?php endif;?> 
                                </div>
                            <?php endif; ?>

                        <?php endforeach; ?>
                    </div>

                    <div class='buttons' id="event_gateway_submit" style="display: none;">
                        <button type='button' name="save_gateway" onclick="saveEventGateway();"><?php echo $this->translate("Save") ?></button>
                        <span id="event_gateway_submit_spinner"></span>
                    </div>
                <?php endif; ?>

                <script type="text/javascript">
        <?php if (!empty($this->enablePaymentGateway)) : ?>
                        function selectEventPaymentGateway(elementId, elementValue)
                        {
                            if (elementValue)
                                scriptJquery('#'+elementId + "_form").css('display','block');
                            else
                                scriptJquery('#'+elementId + "_form").css('display','none');

                            checkEnableGateway();
                        }

                        function checkEnableGateway()
                        {
                            var showSubmitButton = false;
            <?php if (!empty($isPaypalEnable)) : ?>
                                if (scriptJquery("#siteevent_gateway_paypal").length && scriptJquery("#siteevent_gateway_paypal").is(':checked'))
                                    showSubmitButton = true;
            <?php endif; ?>

            <?php foreach ($this->enablePaymentGateway as $paymentGateway): ?>
                <?php if (Engine_Api::_()->hasModuleBootstrap('sitegateway') && Engine_Api::_()->sitegateway()->isValidGateway($paymentGateway)): ?>
                    <?php
                    $gatewayName = strtolower($paymentGateway);
                    $gatewayNameUC = ucfirst($paymentGateway);
                    $gatewayVariableName = "is" . $gatewayNameUC . "Enable";
                    ?>
                    <?php if (!empty($gatewayVariableName)) : ?>
                                        if (scriptJquery("#siteevent_gateway_<?php echo $gatewayName; ?>") && scriptJquery("#siteevent_gateway_<?php echo $gatewayName; ?>").is(':checked'))
                                            showSubmitButton = true;
                    <?php endif; ?>
                <?php endif; ?>
            <?php endforeach; ?>

            <?php if (!empty($isByChequeEnable)) : ?>
                                if (scriptJquery("#siteevent_gateway_by_cheque").length && scriptJquery("#siteevent_gateway_by_cheque").is(':checked'))
                                    showSubmitButton = true;
            <?php endif; ?>
            <?php if (!empty($isCodEnable)) : ?>
                                if (scriptJquery("#siteevent_gateway_cod").length && scriptJquery("#siteevent_gateway_cod").is(':checked'))
                                    showSubmitButton = true;
            <?php endif; ?>
            <?php if (!empty($isByBankEnable)) : ?>
                                if (scriptJquery("#siteevent_gateway_by_bank").length && scriptJquery("#siteevent_gateway_by_bank").is(':checked'))
                                    showSubmitButton = true;
            <?php endif; ?>

                            if (showSubmitButton)
                                scriptJquery("#event_gateway_submit").css('display','block');
                            else
                                scriptJquery("#event_gateway_submit").css('display','none');
                        }

                        function saveEventGateway()
                        {
                            var TempStr = '';
                            var display_error = true;
                            var paypalGatewayDetail = '';
                            var bychequeGatewayDetail = {};
                            var codGatewayDetail = 1;
                            var isPaypalChecked = false;
                            var isByChequeChecked = false;
                            var isCodChecked = false;
                            var isByBankChecked = false;

                            var additionalGateways = new Array();
                            var additionalGatewaysCheckedArray = {};
                            var additionalGatewayDetailArray = {};
                            var bybankGatewayDetail = {};
            <?php foreach ($this->enablePaymentGateway as $paymentGateway) : ?>
                <?php if (Engine_Api::_()->hasModuleBootstrap('sitegateway') && Engine_Api::_()->sitegateway()->isValidGateway($paymentGateway)): ?>
                    <?php
                    $gatewayName = strtolower($paymentGateway);
                    $gatewayNameUC = ucfirst($paymentGateway);
                    $gatewayVariableName = "is" . $gatewayNameUC . "Enable";
                    ?>
                                    var gatewayName = '<?php echo $gatewayName ?>';
                                    var gatewayNameUC = '<?php echo $gatewayNameUC ?>';

                                    window['<?php echo $gatewayName ?>' + 'TempStr'] = '';
                                    window['<?php echo $gatewayName ?>' + 'GatewayDetail'] = '';
                                    window['is' + '<?php echo $gatewayNameUC ?>' + 'Checked'] = false;

                    <?php if (!empty($gatewayVariableName)) : ?>
                                        if (scriptJquery("#siteevent_gateway_<?php echo $gatewayName; ?>") && scriptJquery("#siteevent_gateway_<?php echo $gatewayName; ?>").is(':checked')) {
                                            if (scriptJquery("#siteeventticket_payment_info_<?php echo $gatewayName; ?>")) {

                                                window['<?php echo $gatewayName ?>' + 'GatewayDetail'] = scriptJquery("#siteeventticket_payment_info_<?php echo $gatewayName; ?>").serializeArray();
                                                formId = "siteeventticket_payment_info_<?php echo $gatewayName; ?>";
                                                if (formId == 'siteeventticket_payment_info_mangopay') {
                                                    additionalGatewayDetailArray['<?php echo $gatewayName ?>' + 'GatewayDetail'] = {
                                                        personalDetail: scriptJquery("#siteeventticket_payment_info_<?php echo $gatewayName; ?>").serializeArray(),
                                                        accountDetail: scriptJquery("#siteeventticket_payment_info_<?php echo $gatewayName; ?>_bank_detail").serializeArray(),
                                                    };
                                                }
                                                else {
                                                    additionalGatewayDetailArray['<?php echo $gatewayName ?>' + 'GatewayDetail'] = scriptJquery("#siteeventticket_payment_info_<?php echo $gatewayName; ?>").serializeArray();
                                                }
                                            }

                                            window['is' + '<?php echo $gatewayNameUC; ?>' + 'Checked'] = scriptJquery("#siteevent_gateway_<?php echo $gatewayName; ?>").is(':checked');

                                            additionalGatewaysCheckedArray['is' + '<?php echo $gatewayNameUC; ?>' + 'Checked'] = scriptJquery("#siteevent_gateway_<?php echo $gatewayName; ?>").is(':checked');
                                        }
                    <?php endif; ?>

                                    if ((scriptJquery("#siteevent_gateway_<?php echo $gatewayName; ?>") && !scriptJquery("#siteevent_gateway_<?php echo $gatewayName; ?>").is(':checked'))) {
                                        additionalGateways.push("1");
                                    }
                                    else {
                                        additionalGateways.push("0");
                                    }

                <?php endif; ?>
            <?php endforeach; ?>

            <?php if (!empty($isPaypalEnable)) : ?>
                                if (scriptJquery("#siteevent_gateway_paypal").length && scriptJquery("#siteevent_gateway_paypal").is(':checked')) {
                                    paypalGatewayDetail = scriptJquery("#siteeventticket_payment_info").serializeArray();
                                    isPaypalChecked = scriptJquery("#siteevent_gateway_paypal").is(':checked');
                                }
            <?php endif; ?>

            <?php if (!empty($isByChequeEnable)) : ?>
                                if (scriptJquery("#siteevent_gateway_by_cheque").length && scriptJquery("#siteevent_gateway_by_cheque").is(':checked')) {
                                    bychequeGatewayDetail['account_details'] = scriptJquery("#event_bycheque_detail").val();
                                    bychequeGatewayDetail['receipt'] = scriptJquery("#cheque_receipt").val();
                                    bychequeGatewayDetail = JSON.stringify(bychequeGatewayDetail);
                                    isByChequeChecked = scriptJquery("#siteevent_gateway_by_cheque").is(':checked');
                                }
            <?php endif; ?>

            <?php if (!empty($isCodEnable)) : ?>
                                if (scriptJquery("#siteevent_gateway_cod").length && scriptJquery("#siteevent_gateway_cod").is(':checked')) {
                                    codGatewayDetail = scriptJquery('#bycod_receipt').val();
                                    isCodChecked = scriptJquery("#siteevent_gateway_cod").is(':checked');
                                }
            <?php endif; ?>
            <?php if (!empty($isByBankEnable)) : ?>
                                if (scriptJquery("#siteevent_gateway_by_bank").length && scriptJquery("#siteevent_gateway_by_bank").is(':checked'))
                                    bybankGatewayDetail['account_details'] = scriptJquery("#event_bybank_detail").val();
                                    bybankGatewayDetail['receipt'] = scriptJquery('#bank_receipt').val();
                                    bybankGatewayDetail = JSON.stringify(bybankGatewayDetail);
                                    isByBankChecked = scriptJquery("#siteevent_gateway_by_bank").is(':checked');
            <?php endif; ?>

                            if ((scriptJquery.inArray(0,additionalGateways)) && (scriptJquery("#siteevent_gateway_paypal") && !scriptJquery("#siteevent_gateway_paypal").is(':checked')) && (scriptJquery("#siteevent_gateway_by_cheque") && !scriptJquery("#siteevent_gateway_by_cheque").is(':checked')) && (scriptJquery("#siteevent_gateway_cod") && !scriptJquery("#siteevent_gateway_cod").is(':checked')))
                                return;

                            en4.core.request.send(scriptJquery.ajax({
                                'dataType': 'json',
                                'url': en4.core.baseUrl + 'siteeventticket/order/set-event-gateway-info',
                                'method': 'POST',
                                'data': {
                                    'format': 'json',
                                    'isPaypalChecked': isPaypalChecked,
                                    'isByChequeChecked': isByChequeChecked,
                                    'isCodChecked': isCodChecked,
                                    'isByBankChecked': isByBankChecked,
                                    'paypalGatewayDetail': paypalGatewayDetail,
                                    'additionalGatewaysCheckedArray': additionalGatewaysCheckedArray,
                                    'additionalGatewayDetailArray': additionalGatewayDetailArray,
                                    'bychequeGatewayDetail': bychequeGatewayDetail,
                                    'codGatewayDetail': codGatewayDetail,
                                    'bybankGatewayDetail': bybankGatewayDetail,
                                    'event_id': <?php echo $this->event_id ?>
                                },
                                beforeSend: function () {
                                    scriptJquery('#event_gateway_submit_spinner').html('<img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Siteeventticket/externals/images/loading.gif" />');
            <?php if (!empty($isPaypalEnable)) : ?>
                                        scriptJquery('#show_paypal_form_massges').html('');
            <?php endif; ?>
                if (scriptJquery('#show_mangopay_bank_detail_form_massges').length) {
                                scriptJquery('#show_mangopay_bank_detail_form_massges').html('');
                            }
                

            <?php foreach ($this->enablePaymentGateway as $paymentGateway) : ?>
                <?php if (Engine_Api::_()->hasModuleBootstrap('sitegateway') && Engine_Api::_()->sitegateway()->isValidGateway($paymentGateway)): ?>
                    <?php
                    $gatewayName = strtolower($paymentGateway);
                    $gatewayVariableName = "is" . $gatewayNameUC . "Enable";
                    ?>
                    <?php if (!empty($gatewayVariableName)) : ?>
                                                if (scriptJquery('#show_<?php echo $gatewayName; ?>_form_massges').length) {
                                                    scriptJquery('#show_<?php echo $gatewayName; ?>_form_massges').html('');
                                                }
                    <?php endif; ?>
                <?php endif; ?>
            <?php endforeach; ?>

            <?php if (!empty($isByChequeEnable)) : ?>
                                        scriptJquery("#show_bycheque_error").html('');
            <?php endif; ?>
                                    scriptJquery("#event_payment_gateway_success_message").html('');
                                },
                                success: function (responseJSON) {
                                    scriptJquery('#event_gateway_submit_spinner').html('');

                                    if (responseJSON.success_message) {
                                        scriptJquery("#event_payment_gateway_success_message").html('<ul class="form-notices"><li>' + responseJSON.success_message + '</li></ul>');
                                    }

                                    // SHOW PAYPAL ERROR MESSAGE, IF ANY
                                    if (responseJSON.email_error) {
                                        TempStr = '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.email_error + '</li></ul></li>';

                                        if (responseJSON.paypal_info_error) {
                                            display_error = false;
                                            if (responseJSON.paypal_info_error)
                                                TempStr += '<li><ul class="error"><li>' + responseJSON.paypal_info_error + '</li></ul></li>';
                                        }

                                        TempStr += '</ul>';
                                    }

                                    if (display_error == true)
                                    {
                                        if (responseJSON.paypal_info_error) {
                                            TempStr += '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.paypal_info_error + '</li></ul></li></ul>';
                                        }
                                    }

                                    if (responseJSON.error_message) {
                                        TempStr += '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.error_message + '</li></ul></li></ul>';
                                    }

                                    if (TempStr)
                                        scriptJquery('#show_paypal_form_massges').html(TempStr);
            <?php foreach ($this->enablePaymentGateway as $paymentGateway) : ?>
                <?php if (Engine_Api::_()->hasModuleBootstrap('sitegateway') && Engine_Api::_()->sitegateway()->isValidGateway($paymentGateway)): ?>
                    <?php $gatewayName = strtolower($paymentGateway); ?>

                                            if (responseJSON.<?php echo $gatewayName ?>_info_error) {
                                                window['<?php echo $gatewayName ?>' + 'TempStr'] += '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.<?php echo $gatewayName ?>_info_error + '</li></ul></li></ul>';
                                            }

                                            if (responseJSON.error_message_<?php echo $gatewayName ?>) {
                                                window['<?php echo $gatewayName ?>' + 'TempStr'] += '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.error_message_<?php echo $gatewayName ?> + '</li></ul></li></ul>';
                                            }

                                            if (window['<?php echo $gatewayName ?>' + 'TempStr'] && scriptJquery('#show_<?php echo $gatewayName; ?>_form_massges')) {
                                                scriptJquery('#show_<?php echo $gatewayName; ?>_form_massges').html(window['<?php echo $gatewayName ?>' + 'TempStr']);
                                            }
                <?php endif; ?>
            <?php endforeach; ?>

                                    // SHOW BYCHEQUE ERROR MESSAGE, IF ANY
                                    if (responseJSON.cheque_info_error)
                                        scriptJquery("#show_bycheque_error").html('<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.cheque_info_error + '</li></ul></li></ul>');

                                    // SHOW BYBANK ERROR MESSAGE, IF ANY
                                    if (responseJSON.bank_info_error)
                                        scriptJquery("#show_bybank_error").html('<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.bank_info_error + '</li></ul></li></ul>');
                                }

                            })
                                    );
                        }
        <?php endif; ?>

                    en4.core.runonce.add(function () {
        <?php if (!empty($this->enablePaymentGateway)) : ?>
                            checkEnableGateway();
        <?php else: ?>
            <?php $paymentGateway = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteeventticket.paymentmethod', 'paypal'); ?>
            <?php if ($paymentGateway != 'paypal' && Engine_Api::_()->hasModuleBootstrap('sitegateway') && Engine_Api::_()->sitegateway()->isValidGateway($paymentGateway)): ?>
                <?php $gatewayName = strtolower($paymentGateway); ?>

                                if (scriptJquery('#siteeventticket_payment_info_<?php echo $gatewayName ?>').length) {
                                    scriptJquery('#siteeventticket_payment_info_<?php echo $gatewayName ?>').on('submit', function (e) {
                                        e.stopPropagation();
                                        var TempStr = '';
                                        var enabled = 0;
                                        var display_error = true;
                                        if (scriptJquery('#enabled-1').is(':checked')) {
                                            enabled = 1;
                                        }
                                        scriptJquery('#show_<?php echo $gatewayName ?>_form_massges').html('');
                                        scriptJquery('#spiner-image').html('<center><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Siteeventticket/externals/images/loading.gif" /></center>');
                                        en4.core.request.send(scriptJquery.ajax({
                                            'dataType': 'json',
                                            'url': en4.core.baseUrl + 'siteeventticket/order/set-payment-info-additional-gateway',
                                            'method': 'POST',
                                            'data': {
                                                'format': 'json',
                                                'gatewayName': '<?php echo $gatewayName ?>',
                                                'gatewayCredentials': scriptJquery("#siteeventticket_payment_info_<?php echo $gatewayName; ?>").serializeArray(),
                                                'enabled': enabled,
                                                'event_id': <?php echo $this->event_id ?>
                                            },
                                            success: function (responseJSON) {

                                                scriptJquery('#spiner-image').html('');

                                                if (responseJSON.success_message) {
                                                    TempStr += '<ul class="form-notices"><li>' + responseJSON.success_message + '</li></ul>';
                                                }

                                                if (responseJSON.<?php echo $gatewayName ?>_info_error) {
                                                    display_error = false;
                                                    TempStr += '<li><ul class="error"><li>' + responseJSON.<?php echo $gatewayName ?>_info_error + '</li></ul></li></ul>';
                                                }
                                                else
                                                {
                                                    TempStr += '</ul>'
                                                }


                                                if (display_error == true)
                                                {
                                                    if (responseJSON.<?php echo $gatewayName ?>_info_error) {
                                                        TempStr += '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.<?php echo $gatewayName ?>_info_error + '</li></ul></li></ul>';
                                                    }
                                                }

                                                if (responseJSON.error_message) {
                                                    TempStr += '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.error_message + '</li></ul></li></ul>';
                                                }

                                                scriptJquery('#show_<?php echo $gatewayName ?>_form_massges').html(TempStr);
                                            }

                                        })
                                                );
                                    });
                                }
            <?php endif; ?>

                            if (scriptJquery('#siteeventticket_payment_info').length) {
                                scriptJquery('#siteeventticket_payment_info').on('submit', function (e) {
                                    e.stopPropagation();
                                    var TempStr = '';
                                    var enabled = 0;
                                    var display_error = true;
                                    if (scriptJquery('#enabled-1').is(':checked')) {
                                        enabled = 1;
                                    }
                                    scriptJquery('#show_paypal_form_massges').html('');
                                    scriptJquery('#spiner-image').html('<center><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Siteeventticket/externals/images/loading.gif" /></center>');
                                    en4.core.request.send(scriptJquery.ajax({
                                        'dataType': 'json',
                                        'url': en4.core.baseUrl + 'siteeventticket/order/set-payment-info',
                                        'method': 'POST',
                                        'data': {
                                            'format': 'json',
                                            'username': scriptJquery('#username').val(),
                                            'password': scriptJquery('#password').val(),
                                            'signature': scriptJquery('#signature').val(),
                                            'email': scriptJquery('#email').val(),
                                            'enabled': enabled,
                                            'event_id': <?php echo $this->event_id ?>
                                        },
                                        success: function (responseJSON) {
                                            scriptJquery('#spiner-image').html('');
                                            if (responseJSON.success_message) {
                                                TempStr += '<ul class="form-notices"><li>' + responseJSON.success_message + '</li></ul>';
                                            }

                                            if (responseJSON.email_error) {
                                                TempStr += '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.email_error + '</li></ul></li>';

                                                if (responseJSON.paypal_info_error) {
                                                    display_error = false;
                                                    TempStr += '<li><ul class="error"><li>' + responseJSON.paypal_info_error + '</li></ul></li></ul>';
                                                }
                                                else
                                                {
                                                    TempStr += '</ul>'
                                                }
                                            }

                                            if (display_error == true)
                                            {
                                                if (responseJSON.paypal_info_error) {
                                                    TempStr += '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.paypal_info_error + '</li></ul></li></ul>';
                                                }
                                            }

                                            if (responseJSON.error_message) {
                                                TempStr += '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.error_message + '</li></ul></li></ul>';
                                            }

                                            scriptJquery('#show_paypal_form_massges').html(TempStr);
                                        }

                                    })
                                            );
                                });
                            }
        <?php endif; ?>
                    });

                </script>
            <?php endif; ?>
        <?php endif; ?>
        <?php if (!$this->only_list_content): ?>
            <!--</div>-->
        </div>	
    </div>	
<?php endif; ?>
</div>

<script type="text/javascript">
    en4.core.runonce.add(function () {
        if (<?php echo ($checkedStripeConnect) ? 1 : 0; ?>) {
            selectEventPaymentGateway('siteevent_gateway_stripe', true);
        }
        if (<?php echo ($this->mangopayEnabled) ? 1 : 0; ?>) {
            selectEventPaymentGateway('siteevent_gateway_mangopay', true);
        }
    });
    function changeMangoPayAccountType(accountType, onload) {
                scriptJquery('.optionalBankDetails').parent().parent().hide();
                if (!onload) {
                    Object.each(scriptJquery('.optionalBankDetails'), function (obj, index) {
                        obj.value = "";
                    });
                }
                switch (accountType) {

                    case 'IBAN' :
                        scriptJquery('#iban-wrapper').show();
                        scriptJquery('#bic-wrapper').show();
                        break;
                    case 'GB' :
                        scriptJquery('#sort_code-wrapper').show();
                        scriptJquery('#account_number-wrapper').show();
                        break;
                    case 'US' :
                        scriptJquery('#deposit_account_type-wrapper').show();
                        scriptJquery('#aba-wrapper').show();
                        scriptJquery('#us_account_number-wrapper').show();
                        break;
                    case 'CA' :
                        scriptJquery('#branch_code-wrapper').show();
                        scriptJquery('#bank_name-wrapper').show();
                        scriptJquery('#institution_number-wrapper').show();
                        scriptJquery('#ca_account_number-wrapper').show();
                        break;
                    case 'OTHER' :
                        scriptJquery('#other_bic-wrapper').show();
                        scriptJquery('#other_account_number-wrapper').show();
                        break;
                }
            }
            function initateForm() {
                if (scriptJquery('#account_type').length) {
                    changeMangoPayAccountType(scriptJquery('#account_type').val(), true);
                }
                else {
                    setTimeout(initateForm, 500);
                }
            }
            window.addEventListener('DOMContentLoaded', function(){
                initateForm();
            });
</script>    