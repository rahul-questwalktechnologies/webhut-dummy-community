<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: payment-info.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php if (empty($this->is_ajax)) : ?>
    <?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl'; ?>
    <div class="layout_middle">
        <?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/edit_tabs.tpl'; ?>
        <div class="sitestore_edit_content">
            <div class="sitestore_edit_header">
                <?php echo $this->htmlLink(Engine_Api::_()->sitestore()->getHref($this->sitestore->store_id, $this->sitestore->owner_id, $this->sitestore->getSlug()),$this->translate('VIEW_STORE')) ?>
                <h3><?php echo $this->translate('Dashboard: ').$this->sitestore->title; ?></h3>
            </div>
          <div id="show_tab_content">
<?php endif; ?> 
<?php if (empty($this->authenticationSuccess)) : ?> 
    <div id="payment_info_detail" class="p5 sitestoreproduct_dashboard_payment">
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
            document.getElementById("payment_info_empty_password").style.display = 'none';
            document.getElementById("payment_info_password_error").style.display = 'none';

            if (document.getElementById("payment_info_password").value == '')
            {
                document.getElementById("payment_info_empty_password").style.display = 'block';
                return;
            }

            en4.core.request.send(scriptJquery.ajax({
                url: en4.core.baseUrl + 'sitestoreproduct/product/payment-info',
                method: 'POST',
                beforeSend: function () {
                    document.getElementById("payment_info_spinner").innerHTML = '<img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/loading.gif" />';
                },
                data:
                        {
                            password: document.getElementById('payment_info_password').value,
                            store_id: '<?php echo $this->store_id ?>'
                        },
                success: function (responseHTML) {
                    document.getElementById("payment_info_spinner").innerHTML = '';
                    if (responseHTML.trim() == 'payment_info_password_error')
                        document.getElementById("payment_info_password_error").style.display = 'block';
                    else
                        scriptJquery(scriptJquery('.layout_middle')[1]).html(responseHTML);
                }
            }));
        }
    </script>
<?php else: ?>
    <?php $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitestoreproduct/externals/styles/style_sitestoreproduct_dashboard.css'); ?>

    <?php if (!empty($this->isDownPaymentEnable) && !empty($this->directPayment)) : ?>
        <?php include APPLICATION_PATH . '/application/modules/Sitestoreproduct/views/scripts/_storePaymentGateway.tpl'; ?>
    <?php else: ?>
        <?php if (empty($this->enablePaymentGateway)) : ?>
            <div> 
                <?php if ($this->paymentMethod == 'paypal'): ?>  
                    <?php echo $this->form->render($this) ?>

                    <?php if (Engine_Api::_()->hasModuleBootstrap('sitegateway')): ?>
                        <?php if ($this->showStripeConnect): ?>
                            <?php echo $this->partial('_stripeConnectButton.tpl', 'sitegateway', array('stripeConnected' => $this->stripeConnected, 'show_stripe_form_massges' => false, 'resource_type' => 'sitestore_store', 'resource_id' => $this->store_id)); ?>
                        <?php endif; ?>              
                    <?php endif; ?>   

                <?php elseif (Engine_Api::_()->hasModuleBootstrap('sitegateway') && Engine_Api::_()->sitegateway()->isValidGateway($this->paymentMethod)): ?>

                    <?php if ($this->paymentMethod == 'stripe' && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitegateway.stripeconnect', 0)): ?>
                        <?php echo $this->partial('_stripeConnectButton.tpl', 'sitegateway', array('stripeConnected' => $this->stripeConnected, 'show_stripe_form_massges' => false, 'resource_type' => 'sitestore_store', 'resource_id' => $this->store_id)); ?>
                    <?php else: ?>
                        <?php $formName = "form" . ucfirst($this->paymentMethod); ?>
                        <?php echo $this->$formName->render($this) ?>
                    <?php endif; ?>
                <?php endif; ?>
            </div>
        <?php else: ?>
            <?php if (engine_count($this->enablePaymentGateway) > 1) : ?>
                <h3><?php echo $this->translate('Payment Methods') ?></h3>
                <p><?php echo $this->translate("Below, you can choose the payment methods that you want to be available to buyers during their checkout process to purchase products from this store."); ?></p>
            <?php else: ?>
                <h3><?php echo $this->translate('Payment Method') ?></h3>
            <?php endif; ?>
            <br/>
            <div id="store_payment_gateway" class="mbot10 sitestore_seller_payment_options">
                <div id="store_payment_gateway_success_message"></div>
                <?php foreach ($this->enablePaymentGateway as $paymentGateway) : ?>

                    <?php if (empty($paymentGateway)) : ?>
                        <?php $isPaypalEnable = true; ?>
                        <input type="checkbox" id="sitestore_gateway_paypal" onchange="selectStorePaymentGateway(this.id, this.checked);" <?php
                        if (!empty($this->paypalEnable)) : echo "checked";
                        endif;
                        ?>>
                        <label for="sitestore_gateway_paypal"><?php echo $this->translate("PayPal") ?></label><br/>
                        <div id="sitestore_gateway_paypal_form" class="sitestoreproduct_dashboard_payment_method b_medium" <?php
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
                        <input type="checkbox" id="sitestore_gateway_<?php echo $gatewayName; ?>" onchange="selectStorePaymentGateway(this.id, this.checked);" <?php
                        if (!empty($this->$gatewyEnabled)) : echo "checked";
                        endif;
                        $checkedStripeConnect = false;
                        if ($paymentGateway == 'stripe' && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitegateway.stripeconnect', 0) && !empty($this->showStripeConnectChecked)) {
                            echo "checked";
                            $checkedStripeConnect = true;
                        }
                        ?>>
                        <label for="sitestore_gateway_<?php echo $gatewayName; ?>"><?php echo $this->translate($gatewayNameUC) ?></label><br/>
                        <div id="sitestore_gateway_<?php echo $gatewayName; ?>_form" class="sitestoreproduct_dashboard_payment_method b_medium" <?php
                                if (empty($this->stripeEnabled) && empty($this->$gatewyEnabled)) : echo 'style="display:none"';
                                endif;
                                 ?> > 
                                 <?php if ($paymentGateway == 'stripe' && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitegateway.stripeconnect', 0)): ?>
                                     <?php echo $this->partial('_stripeConnectButton.tpl', 'sitegateway', array('stripeConnected' => $this->stripeConnected, 'show_stripe_form_massges' => true, 'resource_type' => 'sitestore_store', 'resource_id' => $this->store_id)); ?>
                                 <?php elseif ($paymentGateway == 'mangopay'): ?>
                                     <?php echo $this->mangopayForm->render($this); ?>
                                     <?php echo $this->mangopayBankDetailForm->render($this); ?>
                                 <?php else: ?>
                                <?php echo $this->$formName->render($this) ?><br/>
                                <?php endif; ?>   
                        </div>
                    <?php endif; ?>          

                    <?php if ($paymentGateway == 1 || $paymentGateway == 'cheque') : ?>
                               <?php $isByChequeEnable = true; ?>
                        <input type="checkbox" id="sitestore_gateway_by_cheque" onchange="selectStorePaymentGateway(this.id, this.checked);" <?php
                    if (!empty($this->bychequeEnable)) : echo 'checked';
                    endif;
                               ?>>
                        <label for="sitestore_gateway_by_cheque"><?php echo $this->translate("By Cheque") ?></label><br/>
                        <div id="sitestore_gateway_by_cheque_form" class="sitestoreproduct_dashboard_payment_method b_medium" <?php
                                if (empty($this->bychequeEnable)) : echo 'style="display:none"';
                                endif;
                                ?>>
                            <div id="show_bycheque_error"></div>
                            <p>
                                <?php echo $this->translate('Enter your bank account details which buyers will fill in the cheques for making payments for their orders. This information will be shown when buyers choose "By Cheque" method in the "Payment Information" section during their checkout process.') ?>
                            </p>
                            <textarea id="store_bycheque_detail" rows="5" class="clr dblock mtop10" style="min-width:600px;max-width:450px;"><?php
                                if (!empty($this->bychequeDetail)) : echo trim($this->bychequeDetail);
                                else: echo "Account Name: 
Account No.: 
Bank: 
Bank Branch Address:";
                                endif;
                                ?></textarea>

                            <p class="description" style="margin-top:10px; margin-bottom:10px;">Do you want to make receipt upload field mandatory when users go for payment via cheque?</p>

                            <select name="cheque_receipt" id="cheque_receipt">
                                <?php for($i= 2; $i>0; $i--){ 
                                    $chequeselected = ($i-1 == $this->chequeReceipt) ? 'selected' : '';?>
                                    <option value="<?php echo $i-1?>" <?php echo $chequeselected;?>><?php echo ($i-1)?'Yes':'No'?></option>
                                <?php }?>
                            </select>
                        </div>
                    <?php endif; ?>

                    <?php if ($paymentGateway == 2 || $paymentGateway == 'cash') : ?>
                        <?php $isCodEnable = true; ?>
                        <input type="checkbox" id="sitestore_gateway_cod" onchange="checkEnableGateway();selectStorePaymentGateway(this.id, this.checked);" <?php
                        if ($this->codEnable) : echo 'checked';
                        endif;
                        ?>>
                        <label for="sitestore_gateway_cod"><?php echo $this->translate("Cash on Delivery") ?></label><br/>

                        <div id="sitestore_gateway_cod_form" class="sitestoreproduct_dashboard_payment_method b_medium mbot5" <?php if (empty($this->codEnable)) : echo 'style="display:none"'; endif; ?>>
                            <p class="description" style="margin-top:10px; margin-bottom:10px;">Do you want to make receipt upload field mandatory when users go for payment via cash on delivery?</p>

                            <select name="bycod_receipt" id="bycod_receipt" >
                            <?php for($i= 2; $i>0; $i--){ 
                                $codselected = ($i-1 == $this->codReceipt) ? 'selected' : '';?>
                                <option value="<?php echo $i-1?>" <?php echo $codselected;?>><?php echo ($i-1)?'Yes':'No'?></option>
                            <?php }?>
                            </select>
                        </div>
                    <?php endif; ?>

                    <?php if ($paymentGateway == 3 || $paymentGateway == MONEYORDER_CONST_VAR) : ?>
                        <?php $isMoneyorderEnable = true; ?>
                        <input type="checkbox" id="sitestore_gateway_moneyorder" onchange="checkEnableGateway();" <?php
                        if ($this->isMoneyorderEnable) : echo 'checked';
                        endif;
                        ?>>
                        <label for="sitestore_gateway_moneyorder"><?php echo $this->translate("Money Order") ?></label><br/>
                    <?php endif; ?>

                    <?php if ($paymentGateway == 15 || $paymentGateway == 'bank') : ?>
                               <?php $isByBankEnable = true; ?>
                        <input type="checkbox" id="sitestore_gateway_by_bank" onchange="selectStorePaymentGateway(this.id, this.checked);" <?php
                    if (!empty($this->bybankEnable)) : echo 'checked';
                    endif;
                               ?>>
                        <label for="sitestore_gateway_by_bank"><?php echo $this->translate("Bank") ?></label><br/>
                        <div id="sitestore_gateway_by_bank_form" class="sitestoreproduct_dashboard_payment_method b_medium" <?php
                                if (empty($this->bybankEnable)) : echo 'style="display:none"';
                                endif;
                                ?>>
                            <div id="show_by_bank_error"></div>
                            <p>
                                <?php echo $this->translate('Enter your bank account details which buyers will fill in the bank for making payments for their orders. This information will be shown when buyers choose "Bank" method in the "Payment Information" section during their checkout process.') ?>
                            </p>
                            <?php if (!empty($this->bybankDetail)) :?>
                                <textarea id="store_bybank_detail" cols="45" rows="6" class="clr dblock mtop10" escape="false" style="min-width:600px;max-width:450px;"><?php echo trim($this->bybankDetail); ?>
                                </textarea>
                                <p class="description" style="margin-top:10px; margin-bottom:10px;">Do you want to make receipt upload field mandatory when users go for payment via bank?</p>

                                <select name="bank_receipt" id="bank_receipt" >
                                    <?php for($i= 2; $i>0; $i--){ 
                                        $selected = ($i-1 == $this->bybankReceipt) ? 'selected' : '';?>
                                        <option value="<?php echo $i-1?>" <?php echo $selected;?>><?php echo ($i-1)?'Yes':'No'?></option>
                                    <?php }?>
                                </select>
                            <?php else: ?>
                                <textarea id="store_bybank_detail" cols="45" rows="6" class="clr dblock mtop10" escape="false" style="min-width:600px;max-width:450px;">Account Name:
Account Number:
Bank Name:
Branch Address of Bank:
IFSC Code:</textarea> 

                                <p class="description" style="margin-top:10px; margin-bottom:10px;">Do you want to make receipt upload field mandatory when users go for payment via bank?</p>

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

            <div class='buttons' id="store_gateway_submit" style="display: none;">
                <button type='button' name="save_gateway" onclick="saveStoreGateway();"><?php echo $this->translate("Save") ?></button>
                <span id="store_gateway_submit_spinner"></span>
            </div>
        <?php endif; ?>
        <?php if (empty($this->is_ajax)) : ?>
          </div>
      </div>
  </div>
<?php endif; ?> 

        <script type="text/javascript">
        <?php if (!empty($this->enablePaymentGateway)) : ?>
                function selectStorePaymentGateway(elementId, elementValue)
                {
                    if (elementValue)
                        scriptJquery('#' + elementId + "_form").css( 'display', 'block' );
                    else
                        scriptJquery('#' + elementId + "_form").css( 'display', 'none' );

                    checkEnableGateway();
                }

                function checkEnableGateway()
                {
                    var showSubmitButton = false;
            <?php if (!empty($isPaypalEnable)) : ?>
                        if (scriptJquery("#sitestore_gateway_paypal").length && scriptJquery("#sitestore_gateway_paypal").prop('checked'))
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
                                if (scriptJquery("#sitestore_gateway_<?php echo $gatewayName; ?>") && scriptJquery("#sitestore_gateway_<?php echo $gatewayName; ?>").prop('checked'))
                                    showSubmitButton = true;
                    <?php endif; ?>
                <?php endif; ?>
            <?php endforeach; ?>

            <?php if (!empty($isByChequeEnable)) : ?>
                        if (scriptJquery("#sitestore_gateway_by_cheque").length && scriptJquery("#sitestore_gateway_by_cheque").prop('checked'))
                            showSubmitButton = true;
            <?php endif; ?>
            <?php if (!empty($isCodEnable)) : ?>
                        if (scriptJquery("#sitestore_gateway_cod").length && scriptJquery("#sitestore_gateway_cod").prop('checked'))
                            showSubmitButton = true;
            <?php endif; ?>
            <?php if (!empty($isMoneyorderEnable)) : ?>
                        if (scriptJquery("#sitestore_gateway_moneyorder").length &&   scriptJquery("#sitestore_gateway_moneyorder").prop('checked'))
                            showSubmitButton = true;
            <?php endif; ?>

            <?php if (!empty($isByBankEnable)) : ?>
                        if (scriptJquery("#sitestore_gateway_by_bank").length && scriptJquery("#sitestore_gateway_by_bank").prop('checked'))
                            showSubmitButton = true;
            <?php endif; ?>

                    if (showSubmitButton)
                        scriptJquery("#store_gateway_submit").css( 'display', 'block' );
                    else
                        scriptJquery("#store_gateway_submit").css( 'display', 'none' );
                }

                function saveStoreGateway()
                {
                    var TempStr = '';
                    var display_error = true;
                    var paypalGatewayDetail = '';
                    var bychequeGatewayDetail = {};
                    var codGatewayDetail = 1;
                    var isPaypalChecked = false;
                    var isByChequeChecked = false;
                    var isCodChecked = false;
                    var isMoneyorderChecked = false;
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
                                if (scriptJquery("#sitestore_gateway_<?php echo $gatewayName; ?>").length && scriptJquery("#sitestore_gateway_<?php echo $gatewayName; ?>").prop('checked')) {
                                    if (scriptJquery("#sitestoreproduct_payment_info_<?php echo $gatewayName; ?>").length) {

                                        window['<?php echo $gatewayName ?>' + 'GatewayDetail'] = scriptJquery("#sitestoreproduct_payment_info_<?php echo $gatewayName; ?>").serialize();
                                        formId = "sitestoreproduct_payment_info_<?php echo $gatewayName; ?>";
                                        if (formId != 'sitestoreproduct_payment_info_mangopay') {
                                            additionalGatewayDetailArray['<?php echo $gatewayName ?>' + 'GatewayDetail'] = scriptJquery("#sitestoreproduct_payment_info_<?php echo $gatewayName; ?>").serialize();
                                        } else if (formId == 'sitestoreproduct_payment_info_mangopay') {
                                            additionalGatewayDetailArray['<?php echo $gatewayName ?>' + 'GatewayDetail'] = {
                                                personalDetail: scriptJquery("#sitestoreproduct_payment_info_<?php echo $gatewayName; ?>").serialize(),
                                                accountDetail: scriptJquery("#sitestoreproduct_payment_info_<?php echo $gatewayName; ?>_bank_detail").serialize(),
                                            }
                                        }

                                    }

                                    window['is' + '<?php echo $gatewayNameUC; ?>' + 'Checked'] = scriptJquery("#sitestore_gateway_<?php echo $gatewayName; ?>").prop('checked');
                                    additionalGatewaysCheckedArray['is' + '<?php echo $gatewayNameUC; ?>' + 'Checked'] = scriptJquery("#sitestore_gateway_<?php echo $gatewayName; ?>").prop('checked');
                                }
                    <?php endif; ?>

                            if ((scriptJquery("#sitestore_gateway_<?php echo $gatewayName; ?>").length && !scriptJquery("#sitestore_gateway_<?php echo $gatewayName; ?>").prop('checked'))) {
                                additionalGateways.push("1");
                            }
                            else {
                                additionalGateways.push("0");
                            }

                <?php endif; ?>
            <?php endforeach; ?>

            <?php if (!empty($isPaypalEnable)) : ?>
                        if (scriptJquery("#sitestore_gateway_paypal").length && scriptJquery("#sitestore_gateway_paypal").prop('checked')) {
                            paypalGatewayDetail = jQuery("#sitestoreproduct_payment_info").serialize();
                            isPaypalChecked = scriptJquery("#sitestore_gateway_paypal").prop('checked');
                        }
            <?php endif; ?>

            <?php if (!empty($isByChequeEnable)) : ?>
                        if (scriptJquery("#sitestore_gateway_by_cheque").length && scriptJquery("#sitestore_gateway_by_cheque").prop('checked')) {
                            bychequeGatewayDetail['account_details'] = scriptJquery("#store_bycheque_detail").val();
                            bychequeGatewayDetail['receipt'] = scriptJquery("#cheque_receipt").val();
                            bychequeGatewayDetail = JSON.stringify(bychequeGatewayDetail);
                            isByChequeChecked = scriptJquery("#sitestore_gateway_by_cheque").prop('checked');
                        }
            <?php endif; ?>

            <?php if (!empty($isCodEnable)) : ?>
                        if (scriptJquery("#sitestore_gateway_cod").length &&                                                  scriptJquery("#sitestore_gateway_cod").prop('checked')) {
                            codGatewayDetail = scriptJquery('#bycod_receipt').val();
                            isCodChecked = scriptJquery("#sitestore_gateway_cod").prop('checked');
                        }
            <?php endif; ?>

            <?php if (!empty($isMoneyorderEnable)) : ?>
                        if (scriptJquery("#sitestore_gateway_moneyorder").length &&                                                  scriptJquery("#sitestore_gateway_moneyorder").prop('checked')) {
                            isMoneyorderChecked = scriptJquery("#sitestore_gateway_moneyorder").prop('checked');
                        }
            <?php endif; ?>

            <?php if (!empty($isByBankEnable)) : ?>
                        if (scriptJquery("#sitestore_gateway_by_bank").length &&                                                  scriptJquery("#sitestore_gateway_by_bank").prop('checked')) {
                            bybankGatewayDetail['account_details'] = scriptJquery("#store_bybank_detail").val();
                            bybankGatewayDetail['receipt'] = scriptJquery('#bank_receipt').val();
                            bybankGatewayDetail = JSON.stringify(bybankGatewayDetail);
                            isByBankChecked = scriptJquery("#sitestore_gateway_by_bank").prop('checked');
                        }
            <?php endif; ?>

                    if ((additionalGateways.includes(0)) && (scriptJquery("#sitestore_gateway_paypal") && !scriptJquery("#sitestore_gateway_paypal").prop('checked')) && (scriptJquery("#sitestore_gateway_by_cheque") && !scriptJquery("#sitestore_gateway_by_cheque").prop('checked')) && (scriptJquery("#sitestore_gateway_cod") && !scriptJquery("#sitestore_gateway_cod").prop('checked')) && (scriptJquery("#sitestore_gateway_moneyorder") && !scriptJquery("#sitestore_gateway_moneyorder").prop('checked')))
                        return;


                    en4.core.request.send(scriptJquery.ajax({
                        url: en4.core.baseUrl + 'sitestoreproduct/product/set-store-gateway-info',
                        method: 'POST',
                        dataType: 'json',
                        data: {
                            format: 'json',
                            isPaypalChecked: isPaypalChecked,
                            isByChequeChecked: isByChequeChecked,
                            isCodChecked: isCodChecked,
                            isMoneyorderChecked: isMoneyorderChecked,
                            isByBankChecked: isByBankChecked,
                            paypalGatewayDetail: paypalGatewayDetail,
                            additionalGatewaysCheckedArray: additionalGatewaysCheckedArray,
                            additionalGatewayDetailArray: additionalGatewayDetailArray,
                            bychequeGatewayDetail: bychequeGatewayDetail,
                            codGatewayDetail: codGatewayDetail,
                            bybankGatewayDetail: bybankGatewayDetail,
                            store_id: <?php echo $this->store_id ?>
                        },
                        beforeSend: function () {
                            scriptJquery('#store_gateway_submit_spinner').html( '<img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/loading.gif" />');
            <?php if (!empty($isPaypalEnable)) : ?>
                                scriptJquery('#show_paypal_form_massges').html('');
            <?php endif; ?>
                            if (document.getElementById('show_mangopay_bank_detail_form_massges')) {
                                scriptJquery('#show_mangopay_bank_detail_form_massges').html('');
                            }
                            
            <?php foreach ($this->enablePaymentGateway as $paymentGateway) : ?>
                <?php if (Engine_Api::_()->hasModuleBootstrap('sitegateway') && Engine_Api::_()->sitegateway()->isValidGateway($paymentGateway)): ?>
                    <?php
                    $gatewayName = strtolower($paymentGateway);
                    $gatewayVariableName = "is" . $gatewayNameUC . "Enable";
                    ?>
                    <?php if (!empty($gatewayVariableName)) : ?>
                                        if (document.getElementById('show_<?php echo $gatewayName; ?>_form_massges')) {
                                            scriptJquery('#show_<?php echo $gatewayName; ?>_form_massges').html('');
                                        }
                    <?php endif; ?>
                <?php endif; ?>
            <?php endforeach; ?>

            <?php if (!empty($isByChequeEnable)) : ?>
                                scriptJquery("#show_bycheque_error").html('');
            <?php endif; ?>
                            scriptJquery("#store_payment_gateway_success_message").html('');
                        },
                        success: function (responseJSON) {
                            scriptJquery('#store_gateway_submit_spinner').html('');

                            if (responseJSON.success_message) {
                                scriptJquery("#store_payment_gateway_success_message").html('<ul class="form-notices"><li>' + responseJSON.success_message + '</li></ul>');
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
                                    gatewayName = '<?php echo $gatewayName; ?>';
                                    divId = 'show_<?php echo $gatewayName; ?>_form_massges';
                                    if (gatewayName == 'mangopay') {
                                        if (responseJSON.mangopay_bankDetail_error) {
                                            divId = 'show_mangopay_bank_detail_form_massges';
                                        }
                                    }
                                    if (responseJSON.<?php echo $gatewayName ?>_info_error) {
                                        window['<?php echo $gatewayName ?>' + 'TempStr'] += '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.<?php echo $gatewayName ?>_info_error + '</li></ul></li></ul>';
                                    }

                                    if (responseJSON.error_message_<?php echo $gatewayName ?>) {
                                        window['<?php echo $gatewayName ?>' + 'TempStr'] += '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.error_message_<?php echo $gatewayName ?> + '</li></ul></li></ul>';
                                    }

                                    if (window['<?php echo $gatewayName ?>' + 'TempStr'] && document.getElementById('show_<?php echo $gatewayName; ?>_form_massges')) {
                                        document.getElementById(divId).innerHTML = window['<?php echo $gatewayName ?>' + 'TempStr'];
                                    }

                <?php endif; ?>
            <?php endforeach; ?>

                            // SHOW BYCHEQUE ERROR MESSAGE, IF ANY
                            if (responseJSON.cheque_info_error)
                                document.getElementById("show_bycheque_error").innerHTML = '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.cheque_info_error + '</li></ul></li></ul>';

                            // SHOW BYBANK ERROR MESSAGE, IF ANY
                            if (responseJSON.bank_info_error)
                                document.getElementById("show_bybank_error").innerHTML = '<ul class="form-errors"><li><ul class="error"><li>' + responseJSON.bank_info_error + '</li></ul></li></ul>';
                        }

                    })
                            );
                }
        <?php endif; ?>

            en4.core.runonce.add(function () {
        <?php if (!empty($this->enablePaymentGateway)) : ?>
                    checkEnableGateway();
        <?php else: ?>

            <?php $paymentGateway = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.paymentmethod', 'paypal'); ?>
            <?php if ($paymentGateway != 'paypal' && Engine_Api::_()->hasModuleBootstrap('sitegateway') && Engine_Api::_()->sitegateway()->isValidGateway($paymentGateway)): ?>
                <?php $gatewayName = strtolower($paymentGateway); ?>

                        if (document.getElementById('sitestoreproduct_payment_info_<?php echo $gatewayName ?>')) {
                            document.getElementById('sitestoreproduct_payment_info_<?php echo $gatewayName ?>').addEventListener('submit', function (e) {
                                e.stopPropagation();
                                e.preventDefault();
                                var TempStr = '';
                                var enabled = 0;
                                var display_error = true;
                                if (document.getElementById('enabled-1').checked) {
                                    enabled = 1;
                                }
                                document.getElementById('show_<?php echo $gatewayName ?>_form_massges').innerHTML = '';
                                document.getElementById('spiner-image').innerHTML = '<center><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/loading.gif" /></center>';
                                en4.core.request.send(scriptJquery.ajax({
                                    url: en4.core.baseUrl + 'sitestoreproduct/product/set-payment-info-additional-gateway',
                                    method: 'POST',
                                    dataType: 'json',
                                    data: {
                                        format: 'json',
                                        gatewayName: '<?php echo $gatewayName ?>',
                                        gatewayCredentials: scriptJquery("#sitestoreproduct_payment_info_<?php echo $gatewayName; ?>").serialize(),
                                        enabled: enabled,
                                        store_id: <?php echo $this->store_id ?>
                                    },
                                    success: function (responseJSON) {

                                        document.getElementById('spiner-image').innerHTML = '';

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

                                        document.getElementById('show_<?php echo $gatewayName ?>_form_massges').innerHTML = TempStr;
                                    }

                                })
                                        );
                            });
                        }
            <?php endif; ?>

                    document.getElementById('sitestoreproduct_payment_info').addEventListener('submit', function (e) {
                        e.stopPropagation();
                        e.preventDefault();
                        var TempStr = '';
                        var enabled = 0;
                        var display_error = true;
                        if (document.getElementById('enabled-1').checked) {
                            enabled = 1;
                        }
                        document.getElementById('show_paypal_form_massges').innerHTML = '';
                        document.getElementById('spiner-image').innerHTML = '<center><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/spinner.gif" /></center>';
                        en4.core.request.send(scriptJquery.ajax({
                            url: en4.core.baseUrl + 'sitestoreproduct/product/set-payment-info',
                            method: 'POST',
                            dataType: 'json',
                            data: {
                                format: 'json',
                                username: document.getElementById('username').value,
                                password: document.getElementById('password').value,
                                signature: document.getElementById('signature').value,
                                email: document.getElementById('email').value,
                                enabled: enabled,
                                store_id: <?php echo $this->store_id ?>
                            },
                            success: function (responseJSON) {
                                document.getElementById('spiner-image').innerHTML = '';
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

                                document.getElementById('show_paypal_form_massges').innerHTML = TempStr;
                            }

                        })
                                );
                    });
        <?php endif; ?>
            });
            function changeMangoPayAccountType(accountType, onload) {
                scriptJquery('.optionalBankDetails').parent().parent().hide();
                if (!onload) {
                    scriptJquery('.optionalBankDetails').each(function (index, obj) {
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
                if (scriptJquery('#account_type').length)                                                  {
                    changeMangoPayAccountType(scriptJquery('#account_type').val(), true);
                }
                else {
                    setTimeout(initateForm, 500);
                }
            }
            window.addEventListener('DOMContentLoaded', function () {
                initateForm();
            });
        </script>
    <?php endif; ?>
<?php endif; ?>

<script type="text/javascript">
    en4.core.runonce.add(function () {
        if (<?php echo ($checkedStripeConnect) ? 1 : 0; ?>) {
            selectStorePaymentGateway('sitestore_gateway_stripe', true);
        }
        if (<?php echo ($this->mangopayEnabled) ? 1 : 0; ?>) {
            selectStorePaymentGateway('sitestore_gateway_mangopay', true);
        }
    });
</script>   
