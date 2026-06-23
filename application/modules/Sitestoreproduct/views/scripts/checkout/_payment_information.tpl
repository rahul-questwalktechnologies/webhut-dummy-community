<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _payment_information.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
<?php $isNotAllowedOnlinePayment = !empty($this->isNotAllowedOnlinePayment)? $this->isNotAllowedOnlinePayment: null;
$temp_online_gateway = false;
$otherPaymentGateways = array();
?>

<?php $base_url = $this->layout()->staticBaseUrl; ?>
<div class="m10">
  <?php if( !empty($this->totalOrderPriceFree) ) : ?>
    <div class="sitestoreproduct_payment_method">
      <input type="radio" id="free_order" name="payment_method" value="5" checked="checked" style="display: none;" />
      <label for="free_order">
        <span><?php echo $this->translate("Free Order") ?></span>
      </label>
      <input type="hidden" id="payment_gateway_name_5" value="<?php echo $this->translate('Free Order') ?>" />
    </div>
  <?php else: ?>
  <?php foreach ($this->payment_gateway as $payment_method) :
    if( engine_count($this->payment_gateway) == 1 && empty($this->by_cheque_enable) && empty($this->cod_enable) ):
      $selected = "checked = checked style='display:none'";
    else:
      $selected = "";
    endif;
    

    // if( ((isset($payment_method['plugin']) && $payment_method['plugin'] === 'Payment_Plugin_Gateway_2Checkout') || ($payment_method == '2checkout'))):
    //         $temp_online_gateway = true;
      
    //   if(empty($isNotAllowedOnlinePayment)){
    //   $payment_method['title'] = $this->translate("2Checkout");
    //   $twoCheckoutEnable = true;
    // echo '<div class="sitestoreproduct_payment_method"><input type="radio" id="2checkout" name="payment_method" value="1" '.$selected.' onchange="paymentMethod(this.value)"><label for="2checkout" class="mbot5"><img src="'.$base_url.'application/modules/Sitestoreproduct/externals/images/2-checkout.png" title="'.$payment_method['title'].'" /></label>';
    //   echo '<input type="hidden" id="payment_gateway_name_1" value="'.$payment_method['title'].'" >
    //   <span id="payment_method_message_1" class="mbot5 pleft10">&nbsp;&nbsp;' . $this->translate("You will be redirected to %s to make payment for your order.", $payment_method['title']) . '</span></div>';      
    //   }
    //   endif;
  
    if( ((isset($payment_method['plugin']) && $payment_method['plugin'] === 'Payment_Plugin_Gateway_PayPal') || ($payment_method == 'paypal'))):
            $temp_online_gateway = true;
      
      if(empty($isNotAllowedOnlinePayment)){
        $paypalEnable = true;
      echo '<div class="sitestoreproduct_payment_method"><input id="paypal" type="radio" name="payment_method" value="1" '.$selected.' onchange="paymentMethod(this.value)"><label for="paypal" class="mbot5"><img src="'.$base_url.'application/modules/Sitestoreproduct/externals/images/paypal.png" title="PayPal" /></label>';
      echo '<input type="hidden" id="payment_gateway_name_1" value="PayPal" >
       <span id="payment_method_message_1" class="mbot5 pleft10">&nbsp;&nbsp;' . $this->translate("You will be redirected to PayPal to make payment for your order.") . '</span></div>';
      }
      endif;

    if (((isset($payment_method['plugin']) && $payment_method['plugin'] === 'Payment_Plugin_Gateway_Bank') || ($payment_method == 'bank')) && $this->viewer_id ):
        $payment_method['config'] = html_entity_decode($payment_method['config']);
        $config = json_decode($payment_method['config'], true);
              
        echo '<div class="sitestoreproduct_payment_method"><input type="radio" id="bank" name="payment_method" value="15" ' . $selected . ' onchange="paymentMethod(this.value);" /><label for="bank" class="mbot5"><img src="'.$base_url.'application/modules/Sitestoreproduct/externals/images/bank.png" title="' . $this->translate('Bank') . '"/></label>';
        echo '<input type="hidden" id="payment_gateway_name_15" value="' . $this->translate('Bank') . '" ></div>';
        $temp_payment_gateway_flag = true;
      endif;
      
    if(Engine_Api::_()->hasModuleBootstrap('sitegateway')) {
        if ((isset($payment_method['plugin']) && strstr($payment_method['plugin'], 'Sitegateway_Plugin_Gateway_')) || Engine_Api::_()->sitegateway()->isValidGateway($payment_method)) {
            if(is_array($payment_method)) {
                $pluginName = $payment_method['plugin'];
            }
            else {
                $pluginName = 'Sitegateway_Plugin_Gateway_'.$payment_method;
            }
            
            Engine_Api::_()->sitegateway()->getGatewayColumn(array('pluginLike' => 'Sitegateway_Plugin_Gateway_', 'columnName' => 'gateway_id', 'gateway_id' => $gateway_id));

            $temp_online_gateway = true;
            $paymentGateway = Engine_Api::_()->sitegateway()->getGatewayColumn(array('fetchRow' => true, 'plugin' => $pluginName));
            $otherPaymentGateways[] = $paymentGatewayId = $paymentGateway->gateway_id;
            $paymentGatewayTitle = strtolower($paymentGateway->title);
            $paymentGatewayTitleUC = ucfirst($paymentGateway->title);
          
            if (empty($isNotAllowedOnlinePayment)) {
                $otherGatewayEnabled = true;
                $gatewayTtl = $paymentGatewayTitleUC;
                if(strtolower($paymentGatewayTitleUC)=='Payumoney'){
                    $gatewayTtl = "PayUmoney";
                }
                echo '<div class="sitestoreproduct_payment_method"><input id="'.$paymentGatewayTitle.'" type="radio" name="payment_method" value="'.$paymentGatewayId.'" ' . $selected . ' onchange="paymentMethod(this.value)"><label for="'.$paymentGatewayTitle.'" class="mbot5"><img src="' . $base_url . 'application/modules/Sitegateway/externals/images/'.$paymentGatewayTitle.'.png" title="'.$gatewayTtl.'" /></label>';
                echo '<input type="hidden" id="payment_gateway_name_'.$paymentGatewayId.'" value="'.$paymentGatewayTitleUC.'" ><span id="payment_method_message_'.$paymentGatewayId.'" class="mbot5 pleft10">&nbsp;&nbsp;' . $this->translate("You will be able to securely make payment for your order using %s.", $gatewayTtl) . '</span></div>';
                
              }
        }                
    }      
    
    if( $payment_method == 'cheque' && $this->viewer_id ) :
      $byChequeEnable = true;
    endif;
    
    if( ($payment_method == 'cod' && (!empty($this->sitestoreproduct_virtual_product) || !empty($this->sitestoreproduct_other_product_type))) && $this->viewer_id ) :
      $codEnable = true;
    endif;

    if( $payment_method == MONEYORDER_CONST_VAR && (!empty($this->sitestoreproduct_virtual_product) || !empty($this->sitestoreproduct_other_product_type)) ) :
      $moneyorderEnable = true;
    endif;

  endforeach;

  
  if( (!empty($this->cod_enable) || !empty($codEnable)) && $this->viewer_id ) :
    if( empty($twoCheckoutEnable) && empty($paypalEnable) && empty($otherGatewayEnabled) && (empty($this->by_cheque_enable) && empty($byChequeEnable)) && (empty($this->moneyorder_enable) && empty($moneyorderEnable)) ) :
      $showSelected = "checked = checked style='display:none'";
    else:
      $showSelected = "";
    endif;
    echo '<div class="sitestoreproduct_payment_method"><input type="radio" id="cod" name="payment_method" value="4" '.$showSelected.' onchange="paymentMethod(this.value);" /><label for="cod"><img src="'.$base_url.'application/modules/Sitestoreproduct/externals/images/cod.png" title="'.$this->translate('Cash on Delivery').'" /></label>';
    echo '<input type="hidden" id="payment_gateway_name_4" value="'.$this->translate('Cash on Delivery').'" ></div>';
    $temp_payment_gateway_flag = true;
    endif;


  if( !empty($this->moneyorder_enable) || !empty($moneyorderEnable) ) :
    if( empty($twoCheckoutEnable) && empty($paypalEnable) && empty($otherGatewayEnabled) && (empty($this->by_cheque_enable) && empty($byChequeEnable)) && (empty($this->cod_enable) && empty($codEnable)) ) :
      $showSelected = "checked = checked style='display:none'";
    else:
      $showSelected = "";
    endif;
    echo '<div class="sitestoreproduct_payment_method"><input type="radio" id="moneyorder" name="payment_method" value="6" '.$showSelected.' onchange="paymentMethod(this.value);" /><label for="moneyorder" class="mbot5"><img src="'.$base_url.'application/modules/Sitestoreproduct/externals/images/moneyorder.png" title="'.$this->translate('Money Order').'" /></label>';
    echo '<input type="hidden" id="payment_gateway_name_6" value="'.$this->translate('Money Order').'" >
      <div id="payment_method_message_6" class="pleft10">
        <span class="mbot5">&nbsp;&nbsp;' . $this->translate("Enter the tracking no. from the money order slip.") . '
        </span> <br> <br>
        <div class="mbot10">
          <div class="sitestoreproduct_payment_l fleft">'.$this->translate('Transaction #').'</div>
          <input type="text" id="tracking_no" onkeyup="chequeInfo(this.id)">
          <span id="tracking_no_missing" class="seaocore_txt_red f_small"></span>
        </div>
      </div>
    </div>';
    $temp_payment_gateway_flag = true;
    endif;

  if( (!empty($this->by_cheque_enable) || !empty($byChequeEnable)) && $this->viewer_id):
    if( empty($twoCheckoutEnable) && empty($paypalEnable) && empty($otherGatewayEnabled) && (empty($this->cod_enable) && empty($codEnable)) && (empty($this->moneyorder_enable) && empty($moneyorderEnable)) ) :
      $showSelected = "checked = checked style='display:none'";
    else:
      $showSelected = "";
    endif;
    echo '<div class="sitestoreproduct_payment_method"><input type="radio" id="bycheque" name="payment_method" value="3" '.$showSelected.' onchange="paymentMethod(this.value)" /><label for="bycheque"><img src="'.$base_url.'application/modules/Sitestoreproduct/externals/images/check.png" title="'.$this->translate('By Cheque').'" /></label>';
    echo '<input type="hidden" id="payment_gateway_name_3" value="'.$this->translate('By Cheque').'" ></div>';
    $temp_payment_gateway_flag = true;
  endif;
  endif;?>

  <div id="cod_receipt">
    <div id="file-wrapper" class="form-wrapper" style="margin-top: 20px;">
      <div id="file-label" class="form-label">
        <label for="file" class="<?php echo $this->cod_receipt ? 'required' : '' ?>" style="font-weight: bold;">Upload the receipt of Transaction.</label>
      </div>
      <div id="file-element" class="form-element" style="margin-top: 10px;">
        <input type="file" name="file" id="file" priority="99998" required="<?php echo $this->cod_receipt ? '1' : '0' ?>" style="width: 185px;">
        <span id="file_missing" class="seaocore_txt_red f_small"></span>
      </div>
    </div>
  </div>

  <div id="bank_details">
    <?php if (!empty($config['account_details']) || (!empty($this->store_id) && empty($this->isPaymentToSiteEnable) && !empty($this->storeBankDetail) ) ) : ?>
      <div class="sitestoreproduct_payment_l fleft"><b><?php echo $this->translate("Send Bank to: ") ?></b></div>
      <?php if (!empty($config['account_details'])) : ?>
        <div class="fleft"><pre><?php echo $config['account_details'] ?></pre></div><br/><br/>
        <?php $required = (int)$config['receipt'];?>
      <?php elseif (!empty($this->store_id) && empty($this->isPaymentToSiteEnable) && !empty($this->storeBankDetail)): ?>
          <div class="fleft"><pre><?php echo $this->storeBankDetail ?></pre></div><br/><br/>
          <?php $required = (int)$this->storeBankReceipt;?>
      <?php endif; ?>
    <?php endif; ?>
    <div id="bank_file-wrapper" class="form-wrapper" style="margin-top: 20px;">
      <div id="bank_file-label" class="form-label">
        <label for="bank_file" class="<?php echo ($required)? 'required' : '';?>" style="font-weight: bold;">Upload the receipt of Transaction.</label>
      </div>
      <div id="bank_file-element" class="form-element" style="margin-top: 10px;">
        <input type="file" name="bank_file" id="bank_file" priority="99998" required='<?php echo ($required) ? "1" : "0" ?>' style="width: 185px;">
        <span id="bank_file_missing" class="seaocore_txt_red f_small"></span>
      </div>
    </div>
  </div>
  
  <div id="cheque" class="pleft10">
    <?php if( !empty($this->admin_cheque_detail) || ( !empty($this->store_id) && empty($this->isPaymentToSiteEnable) && !empty($this->storeChequeDetail) ) ) : ?>
      <?php $cheque_required = (int)$this->storeChequeReceipt;?>
      <div class="sitestoreproduct_payment_l fleft"><b><?php echo $this->translate("Send Cheque to: ") ?></b></div>
      <?php if( !empty($this->admin_cheque_detail) ) : ?>
        <div class="fleft"><pre><?php echo $this->admin_cheque_detail ?></pre></div><br/><br/>
      <?php elseif( !empty($this->store_id) && empty($this->isPaymentToSiteEnable) && !empty($this->storeChequeDetail) ): ?>
        <div class="fleft"><pre><?php echo $this->storeChequeDetail ?></pre></div><br/><br/>
      <?php endif; ?>
    <?php endif; ?>

    <div class="mbot10 mleft10">
      <?php echo $this->translate("Please enter the information for your payment.") ?>
    </div>
    <div class="mbot10">
    	<div class="sitestoreproduct_payment_l fleft"><?php echo $this->translate("Cheque No. / Ref. No.") ?></div>
      <input type="text" id="cheque_no" onkeyup="chequeInfo(this.id)">
      <span id="cheque_no_missing" class="seaocore_txt_red f_small"></span>
    </div>
  	<div class="mbot10">
    	<div class="sitestoreproduct_payment_l fleft"><?php echo $this->translate("Account Holder Name") ?></div>
      <input type="text" id="signature" onkeyup="chequeInfo(this.id)">
    	<span id="signature_missing" class="seaocore_txt_red f_small"></span>
    </div>
    <div class="mbot10">
    	<div class="sitestoreproduct_payment_l fleft"><?php echo $this->translate("Account Number") ?></div>
      <input type="text" id="account_no" onkeyup="chequeInfo(this.id)">
    	<span id="account_no_missing" class="seaocore_txt_red f_small"></span>
    </div>
    <div class="mbot10">
    	<div class="sitestoreproduct_payment_l fleft"><?php echo $this->translate("Bank Routing Number") ?></div>
      <input type="text" id="routing_no" onkeyup="chequeInfo(this.id)">
    	<span id="routing_no_missing" class="seaocore_txt_red f_small"></span>
    </div>
    <div id="cheque_file-wrapper" class="form-wrapper" style="margin-top: 20px;">
      <div id="cheque_file-label" class="form-label" style="float:left !important;margin-right:15px;">
        <label for="cheque_file" class="<?php echo $cheque_required ? 'required' : '' ?>">Upload the receipt of Transaction.</label>
      </div>
      <div id="cheque_file-element" class="form-element" style="margin-top: 10px;">
        <input type="file" name="cheque_file" id="cheque_file" priority="99998" required='<?php echo $cheque_required ? "1" : "0" ?>' style="width: 185px;">
        <span id="cheque_file_missing" class="seaocore_txt_red f_small"></span>
      </div>
    </div>
  </div>
  <?php if(engine_count($this->payment_gateway) == 1 && !empty ($temp_online_gateway) && $isNotAllowedOnlinePayment && empty($temp_payment_gateway_flag)):
          echo '<div class ="sitestoreproduct_alert_msg b_medium mbot10"><span><b>'.$this->translate('NO PAYMENT METHODS AVAILABLE.').'</b></span></div>'; $hideContinue = true;  
        endif;
  
        if(!empty ($temp_online_gateway) && !empty($isNotAllowedOnlinePayment)):
          $temp_cart_url = $this->url(array('action' => 'cart'), 'sitestoreproduct_product_general', true);
            echo '<div class ="seaocore_txt_red">'.$this->translate('Your purchasable amount exceeds the Threshold Amount, Please <a href="%s">click here</a> to enable online transaction option, by managing your ordered amount.', $temp_cart_url).'</div>';  
        endif; ?>
  <div> <span id="payment_method_missing" class="seaocore_txt_red f_small"></span> </div>
</div>

<div class='buttons'>
  <div class="m10 fleft">
    <a href="javascript:void(0)" onclick="checkoutProcess(3)">
      <?php echo $this->translate("&laquo; Back") ?>
    </a>
  </div>
  <?php if(empty ($hideContinue)):?>
  <button type='button' name="continue" onclick="paymentInformation()" class="m10 fright">
    <?php echo $this->translate("Continue") ?>
  </button>
  <?php endif;?>
 	<div id="loading_image_4" class="fright mtop10 ptop10" style="display: inline-block;"></div>
</div>

<script>
var otherPaymentGateways = JSON.parse('<?php echo (!empty($otherPaymentGateways) ? json_encode($otherPaymentGateways) : '[]'); ?>'); 
if( scriptJquery('#payment_method_message_1') )
  scriptJquery('#payment_method_message_1').hide();
if( scriptJquery('#payment_method_message_2') )
  scriptJquery('#payment_method_message_2').hide();
if( scriptJquery('#payment_method_message_6') )
  scriptJquery('#payment_method_message_6').hide();
var index;
for(index = 0; index < otherPaymentGateways.length; index++) {
  if (scriptJquery('#payment_method_message_'+otherPaymentGateways[index]))
    scriptJquery('#payment_method_message_'+otherPaymentGateways[index]).hide();
} 
  
if( scriptJquery('#cheque') )
  scriptJquery('#cheque').hide();

if (scriptJquery('#cod_receipt').length)                                                 
    scriptJquery('#cod_receipt').hide();

  if (scriptJquery('#bank_details').length)                                                 
    scriptJquery('#bank_details').hide();

if( scriptJquery('input[name=payment_method]:checked').attr('value                                     ') )
  paymentMethod(scriptJquery('input[name=payment_method]:checked').attr('value                                     '));
  
//If user fill the required field of cheque method then this function will remove the error message
function chequeInfo(id)
{
  scriptJquery(id+'_missing').html('');
}

function paymentMethod(payment_method_value)
{
  scriptJquery('#payment_method_missing').html('');

  if( payment_method_value == 1 )
    scriptJquery('#payment_method_message_1').slideUp().slideToggle();
  else if( document.getElementById('payment_method_message_1') )
    scriptJquery('#payment_method_message_1').slideDown().slideToggle();
  
  if( payment_method_value == 2 )
    scriptJquery('#payment_method_message_2').slideUp().slideToggle();
  else if( document.getElementById('payment_method_message_2') )
    scriptJquery('#payment_method_message_2').slideDown().slideToggle();

  if( payment_method_value == 6 )
    scriptJquery('#payment_method_message_6').slideUp().slideToggle();
  else if( document.getElementById('payment_method_message_6') )
    scriptJquery('#payment_method_message_6').slideDown().slideToggle();

  var index;
  for(index = 0; index < otherPaymentGateways.length; index++) {
      if (payment_method_value == otherPaymentGateways[index])
        scriptJquery('#payment_method_message_'+otherPaymentGateways[index]).slideUp().slideToggle();
      else if (document.getElementById('payment_method_message_'+otherPaymentGateways[index]))
        scriptJquery('#payment_method_message_'+otherPaymentGateways[index]).slideDown().slideToggle();  
  }
  
  if( payment_method_value == 3 ) {
    scriptJquery('#cheque').slideUp().slideToggle();
    scriptJquery('#cod_receipt').slideDown().slideToggle();
    scriptJquery('#bank_details').slideDown().slideToggle();
  } else if (payment_method_value == 4) {
    scriptJquery('#cod_receipt').slideUp().slideToggle();
    scriptJquery('#cheque').slideDown().slideToggle();
    scriptJquery('#bank_details').slideDown().slideToggle();
  } else if (payment_method_value == 15) {
    scriptJquery('#bank_details').slideUp().slideToggle();
    scriptJquery('#cheque').slideDown().slideToggle();
    scriptJquery('#cod_receipt').slideDown().slideToggle();
  } else {
    scriptJquery('#cheque').slideDown().slideToggle();
    scriptJquery('#cod_receipt').slideDown().slideToggle();
    scriptJquery('#bank_details').slideDown().slideToggle();
  }
}

function paymentInformation()
{
  var payment_method = scriptJquery('input[name=payment_method]:checked').val();
  var org_payment_method = payment_method;
  //If viewer not select any payment method then show error message.
  if( payment_method.length == 0 )
  {
    scriptJquery('#payment_method_missing').html('<?php echo $this->translate("Please choose a payment method.") ?>');
    return;
  }
  var checkout_process_payment_gateway = '<?php echo $this->translate("Gateway: ") ?>' + scriptJquery('#payment_gateway_name_'+payment_method).val() + '<br />';
  var file = '';
  if( payment_method == 3 )
  {
    var cheque_info_missing = 0;
    var cheque_file_upload = 0;
    if(scriptJquery('#cheque_no').val() == "")
    {
      scriptJquery('#cheque_no_missing').html( '<?php echo $this->translate("Enter Cheque No. / Ref. No.") ?>' );
      cheque_info_missing = 1;
    }
    if(scriptJquery('#signature').val() == "")
    {
      scriptJquery('#signature_missing').html('<?php echo $this->translate("Enter Account Holder Name") ?>');
      cheque_info_missing = 1;
    }
    if(scriptJquery('#account_no').val() == "")
    {
      scriptJquery('#account_no_missing').html('<?php echo $this->translate("Enter Account Number") ?>');
      cheque_info_missing = 1;
    }
    if(scriptJquery('#routing_no').val() == "")
    {
      scriptJquery('#routing_no_missing').html('<?php echo $this->translate("Enter Bank Routing Number") ?>');
      cheque_info_missing = 1;
    }
    
    if (scriptJquery('#cheque_file').attr('required') == 1) {
      if (scriptJquery('#cheque_file').val() == '') {
        scriptJquery('#cheque_file_missing').html('<?php echo $this->translate("Please upload the receipt of transaction.") ?>');
        return;
      }
      cheque_info_missing = 0;
    } else {
      if (scriptJquery('#cheque_file').val() != '')
        cheque_info_missing = 0;
      else
        cheque_file_upload = 1;
    }

    if (cheque_info_missing == 1 && cheque_file_upload == 0) {
        return;
    } else if (cheque_file_upload == 0 && cheque_info_missing == 0) {
      checkout_process_payment_gateway += '<?php echo $this->translate("Cheque No: ")?>'+ scriptJquery('#cheque_no').val() + '<br />' + '<?php echo $this->translate("Account Holder: ") ?>'+ scriptJquery('#signature').val() + '<br />' + '<?php echo $this->translate("Account No: ") ?>'+ scriptJquery('#account_no').val() + '<br />' + '<?php echo $this->translate("Routing No: ") ?>'+ scriptJquery('#routing_no').val();
      payment_method += ','+scriptJquery('#cheque_no').val()+','+scriptJquery('#signature').val()+','+scriptJquery('#account_no').val()+','+scriptJquery('#routing_no').val();
      var reader = new FileReader();
      reader.onload = function (event)
      {
        var img = event.target.result;
        file = img;
        sitestoreproduct_checkout_process_payment_information = checkout_process_payment_gateway;

        checkout(5, String(payment_method), '', file);
      };
      reader.readAsDataURL(scriptJquery('#cheque_file').get(0).files[0]);
    } else if (cheque_info_missing == 0 && cheque_file_upload == 1) {
      checkout_process_payment_gateway += '<?php echo $this->translate("Cheque No: ") ?>' + scriptJquery('#cheque_no').val() + '<br />' + '<?php echo $this->translate("Account Holder: ") ?>' + scriptJquery('#signature').val() + '<br />' + '<?php echo $this->translate("Account No: ") ?>' + scriptJquery('#account_no').val() + '<br />' + '<?php echo $this->translate("Routing No: ") ?>' + scriptJquery('#routing_no').val();
      payment_method += ',' + scriptJquery('#cheque_no').val() + ',' + scriptJquery('#signature').val() + ',' + scriptJquery('#account_no').val() + ',' + scriptJquery('#routing_no').val();
      sitestoreproduct_checkout_process_payment_information = checkout_process_payment_gateway;

      checkout(5, String(payment_method), '', file);
    }
  }

  if (payment_method == 4) {
    var receipt_missing = 1;
    var pay_file_upload = 0;
    if (scriptJquery('#file').attr('required') == 1) {
      if (scriptJquery('#file').val() == '') {
        scriptJquery('#file_missing').html( '<?php echo $this->translate("Please upload the receipt of transaction.") ?>' );
        return;
      }

      receipt_missing = 0;
    } else {
      if (scriptJquery('#file').val() != '')
        receipt_missing = 0;
      else
        pay_file_upload = 1;
    }

    if (receipt_missing == 1 && pay_file_upload == 0) {
      return;
    } else if (pay_file_upload == 0 && receipt_missing == 0) {
      var reader = new FileReader();
      reader.onload = function (event)
      {
        var img = event.target.result;
        checkout_process_payment_gateway += '<?php echo $this->translate("Upload the receipt of Transaction ")?>' + scriptJquery('#file').val();
        file = img;

        sitestoreproduct_checkout_process_payment_information = checkout_process_payment_gateway;

        checkout(5, String(payment_method), '', file);
      };
      reader.readAsDataURL(scriptJquery('#file').get(0).files[0]);
    } else if (receipt_missing == 1 && pay_file_upload == 1) {
      checkout(5, String(payment_method), '', file);
    }
  }

  if (payment_method == 15) {
    var bank_receipt_missing = 1;
    var bank_file_upload = 0;
    if (scriptJquery('#bank_file').attr('required') == 1) {
      if (scriptJquery('#bank_file').val() == '') {
        scriptJquery('#bank_file_missing').html( '<?php echo $this->translate("Please upload the receipt of transaction.") ?>' );
        bank_receipt_missing = 1;
      }

      bank_receipt_missing = 0;
    } else {
      if (scriptJquery('#bank_file').val() != '')
        bank_receipt_missing = 0;
      else
        bank_file_upload = 1;
    }

    if (bank_receipt_missing == 1 && bank_file_upload == 0) {
      return;
    } else if (bank_receipt_missing == 0 && bank_file_upload == 0) {
      var reader = new FileReader();
      reader.onload = function (event)
      {
        var img = event.target.result;
        checkout_process_payment_gateway += '<?php echo $this->translate("Upload the receipt of Transaction ")?>' + scriptJquery('#bank_file').val();
        file = img;

        sitestoreproduct_checkout_process_payment_information = checkout_process_payment_gateway;

        checkout(5, String(payment_method), '', file);
      };
      reader.readAsDataURL(scriptJquery('#bank_file').get(0).files[0]);
    } else if (bank_receipt_missing == 1 && bank_file_upload == 1) {
      checkout(5, String(payment_method), '', file);
    }
  }

  if( payment_method == 6 )
  {
    if(scriptJquery('#tracking_no').val() == "")
    {
      scriptJquery('#tracking_no_missing').html( '<?php echo $this->translate("Enter Tracking No.") ?>' );
      return;
    }
    else
    {
      checkout_process_payment_gateway += '<?php echo $this->translate("Tracking #")?>'+ scriptJquery('#tracking_no').val() + '<br />';
      payment_method += ','+scriptJquery('#tracking_no').val();
    }
  }
  
  if (org_payment_method != 4 && org_payment_method != 15 && org_payment_method != 3) {
    sitestoreproduct_checkout_process_payment_information = checkout_process_payment_gateway;

    checkout(5, String(payment_method), '', '');
  }
}

</script>
