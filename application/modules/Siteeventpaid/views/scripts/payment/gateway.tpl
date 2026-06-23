<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventpaid
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: gateway.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php if (Engine_API::_()->seaocore()->checkSitemobileMode('fullsite-mode')): ?>
    <?php if (!Engine_Api::_()->seaocore()->checkModuleNameAndNavigation()): ?>
        <?php if (empty($this->hideNavigation)): ?>
            <?php include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/navigation_views.tpl'; ?>
        <?php endif; ?>
    <?php endif; ?>
<?php endif; ?>

<?php if ($this->status == 'pending'): // Check for pending status ?>
    <?php echo $this->translate("Your Event is pending payment. You will receive an email when the payment completes."); ?>
<?php else: ?>
    <?php 
      $settings = Engine_Api::_()->getApi('settings', 'core'); 
      $currentCurrency = $settings->getSetting('payment.currency', 'USD');
    ?>
    <form method="get" action="<?php echo $this->escape($this->url(array(), "siteevent_process_payment", true)) ?>"
          class="global_form" enctype="application/x-www-form-urlencoded">
        <div>
            <div>

                <?php if ($this->creditAllow) : ?>
                <a id="credit_addTextBox" onclick ="switchCreditBox('credit_redeem_box');" class="code_link sitecredit_form_link" href="javascript:void(0);">
                <img id="credit_lab_png" src="application/modules/Sitecredit/externals/images/lab.png" style="display: inline-block;">
                <img id="credit_lar_png" src="application/modules/Sitecredit/externals/images/lar.png" style="display: none;">Redeem Credits</a>
                <br/>
                <div class="bold mtop10" id="credit_redeem_box">
                                   <!-- Use credits -->
                    <div class="credits_box">
                      <div class="mbot5">
                        <label><?php echo $this->translate("Enter credits to avail discount."); ?></label>
                      </div>
                      <div class="mbot5">
                      <input type='text' id='credit_code_value' name='credit_code' onkeypress="return isNumberKey(event)" value = "" onchange="return validateCreditCode()" />
                      </div>
                      <div class='buttons clr mtop5'>
                        <button type='button' onclick="applyCreditcode();" id="apply_credit_package" style="float:left;">
                          <?php echo $this->translate("Use Credits") ?>
                        </button>

                        <button type='button' onclick="cancelCreditcode();" id="apply_credit_package_cancel" style="display:none;float:left;">
                          <?php echo $this->translate("Remove Credits") ?>
                        </button>

                        <div id="apply_credit_spinner" style="display: inline-block;clear:right;padding-left: 15px;"></div>
                      </div>
                    </div>
                    <br/>
                    <div class="credits_msg"><span id='max_credit_msg' class="form-notices">You can redeem upto <?php echo $this->maxcredit?> credits. </span></div>
                    <div class="credits_msg " id='credit_error_msg_div' style="display:none;"><ul class="form-errors" style="margin:5px 0px 0px;"><li style="margin:0px;"><span id='credit_error_msg'></span></li></ul></div>
                    <div class="credits_msg" id='credit_success_msg_div' style="display:none;"><ul class="form-notices" style="margin:5px 0px 0px;"><li style="margin:0px;"><span id='credit_success_msg' ></span></li></ul>
                    </div>
                </div>
            <?php endif; ?>
            <br/><br/>

                <h3>
                    <?php echo $this->translate("Order your Event") ?>
                </h3>
                <p class="form-description">
                    <?php echo $this->translate("You have created an Event that requires payment. You will be taken to a secure checkout area where you can pay for your Event.") ?>
                </p>
                <p style="font-weight: bold; padding-top: 15px; padding-bottom: 15px;max-width:none;">
                    <?php if ($this->package->recurrence): ?>
                        <?php echo $this->translate("Your Event requires payment:") ?>
                    <?php else: ?>
                        <?php echo $this->translate('Please pay a one-time fee to continue:') ?>
                    <?php endif; ?>
                    <?php echo $this->package->getPackageDescription() . "." ?>
                </p>
                <div class="form-elements">
                    <div id="buttons-wrapper" class="form-wrapper">
                        <?php
                        foreach ($this->gateways as $gatewayInfo):
                            $gateway = $gatewayInfo['gateway'];
                            $plugin = $gatewayInfo['plugin'];
                            $gatewayObject = $gateway->getGateway();
                            $supportedCurrencies = $gatewayObject->getSupportedCurrencies();
                            if(!engine_in_array($currentCurrency,$supportedCurrencies))
                              continue;
                            $first = (!isset($first) ? true : false );
                            ?>
                            <?php if (!$first): ?>
                                <?php echo $this->translate('or') ?>
                            <?php endif; ?>
                            <?php if (Engine_API::_()->seaocore()->checkSitemobileMode('fullsite-mode')): ?>
                                <button type="submit" name="execute" onclick="scriptJquery('#gateway_id').val('<?php echo $gateway->gateway_id ?>')">
                                <?php else: ?>
                                    <button type="submit" name="execute" onclick="scriptJquery('##gateway_id').val('<?php echo $gateway->gateway_id ?>')">
                                    <?php endif; ?>
                                    <?php echo $this->translate('Pay with %1$s', $this->translate($gateway->title)) ?>
                                </button>
                            <?php endforeach; ?>
                    </div>
                </div>
            </div>
        </div>
        <input type="hidden" name="gateway_id" id="gateway_id" value="" />
    </form>
<?php endif; ?>

<script type="text/javascript">
        function switchCreditBox (id) {
            if(scriptJquery('#'+id).css('display') == 'block') {
                scriptJquery('#'+id).css('display','none');
                scriptJquery('#credit_lar_png').css('display','inline-block');
                scriptJquery('#credit_lab_png').css('display','none');
            }else {
                scriptJquery('#credit_lab_png').css('display','inline-block');
                scriptJquery('#credit_lar_png').css('display','none');
                scriptJquery('#'+id).css('display','block');
            }
        }


        function applyCreditcode() {
            if( scriptJquery("#credit_code_value").val() == '' ) {
              scriptJquery('#credit_error_msg_div').css('display','block');
              scriptJquery('#credit_error_msg').html('<?php echo $this->translate("Please Enter valid credits."); ?>');
              return;
            }
            if(!validateCreditCode())
            {
              return;
            }
            en4.core.request.send(scriptJquery.ajax({
              dataType: 'json',
              url: "<?php echo $this->url(array('module' => 'sitecredit', 'controller' => 'redeem', 'action' => 'package-purchase'), 'default', true); ?>",
              method: 'post',
              data: {
                format: 'json',
                credit_code: scriptJquery("#credit_code_value").val(),
                package_type: 'Siteeventpaid_package',
                package_id:<?php echo $this->event->package_id ?>,
              },
              beforeSend: function(){
                scriptJquery('#credit_error_msg_div').css('display', 'none');
                scriptJquery('#credit_error_msg').html('');
                scriptJquery("#apply_credit_spinner").html('<img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitecredit/externals/images/loading.gif" />');
              },
              success: function(responseJSON) {
                scriptJquery("#apply_credit_spinner").html('');
                if (responseJSON.credit_error_msg) {
                  scriptJquery('#credit_error_msg_div').css('display','block');
                  scriptJquery('#credit_error_msg').html(responseJSON.credit_error_msg);
                } else if (responseJSON.credit_applied) {
                  scriptJquery('#apply_credit_package_cancel').css('display','block');
                  scriptJquery('#apply_credit_package').css('display', 'none');
                  scriptJquery('#credit_success_msg').html(responseJSON.credit_success_msg);
                  scriptJquery('#credit_success_msg_div').css('display','block');                     
                }
              }
            }));
        }
        function cancelCreditcode() {
           
            en4.core.request.send(scriptJquery.ajax({
              dataType: 'json',
              url: "<?php echo $this->url(array('module' => 'sitecredit', 'controller' => 'redeem', 'action' => 'cancel-package-purchase'), 'default', true); ?>",
              method: 'post',
              data: {
                format: 'json',
                package_type: 'Siteeventpaid_package',
                package_id:<?php echo $this->event->package_id ?>,
              },
              beforeSend: function(){
                scriptJquery('#credit_error_msg').html('');
                scriptJquery('#credit_error_msg_div').css('display', 'none');
                scriptJquery("#apply_credit_spinner").html('<img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/loading.gif" />');
              },
              success: function(responseJSON) {
                scriptJquery("#apply_credit_spinner").html('');
                scriptJquery("#credit_code_value").val('');
                scriptJquery('#credit_success_msg').html('');
                scriptJquery('#credit_success_msg_div').css('display', 'none');
                scriptJquery('#apply_credit_package_cancel').css('display', 'none');
                scriptJquery('#apply_credit_package').css('display', 'block');                
              }
            }));
        }
        function isNumberKey(evt) { 
            var charCode = (evt.charCode) ? evt.which : event.keyCode

            if (charCode > 31 && (charCode < 48 || charCode > 57) || charCode == 46) 
              return false; 
             
            return true; 
        } 
        function validateCreditCode() {
            if(scriptJquery('#credit_code_value').val() < 1) {
                scriptJquery('#credit_error_msg').html("Please enter valid credit points"); 
                scriptJquery('#credit_error_msg_div').css('display','block');
                return false;
            }else {
                scriptJquery('#credit_error_msg_div').css('display','none');
                scriptJquery('#credit_error_msg').html(""); 
                return true;
            }
        }
</script>          