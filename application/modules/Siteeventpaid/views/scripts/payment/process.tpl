<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventpaid
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: process.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?> 
<?php if($this->isAllowedAmount): ?>
<?php if(method_exists($this->gateway->getPlugin(),'getGatewayUserForm')): ?>
  <?php 
    $form = $this->gateway->getPlugin()->getGatewayUserForm();
    $form->setAction($this->returnUrl);
    echo $form->render();
  ?>
  <?php if($form->getSettings()['receipt']): ?>
  <script type="text/javascript">
    window.addEventListener('load', function(){
      scriptJquery('#file').attr('required',true);
    });
  </script>
  <?php endif; ?>

<?php elseif (Engine_API::_()->seaocore()->checkSitemobileMode('fullsite-mode')): ?>
  <div>
    <h2> <?php echo $this->translate("Processing Payment") ?></h2>
    <div>
      <center><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/loader.gif" /></center>
    </div>
    <div id="LoadingImage" class="siteeventpaid_payment_process">  
      <?php echo $this->translate("Processing Request. Please wait .....") ?>
    </div>
  </div>
  <script type="text/javascript">
    // window.addEventListener('load', function () {
    //   var url = '<?php echo $this->transactionUrl ?>';
    //   var data = <?php echo Zend_Json::encode($this->transactionData) ?>;
    //   var request = scriptJquery.ajax({
    //     method:'post',
    //     url: url,
    //     data: data
    //   });
    // });
    function jsonToQueryString(json) {
    return '?' + 
      Object.keys(json).map(function(key) {
        return encodeURIComponent(key) + '=' + encodeURIComponent(json[key]);
    }).join('&');
  }

  scriptJquery( window ).load(function() {
    var url = '<?php echo $this->transactionUrl ?>';
    var data = <?php echo Zend_Json::encode($this->transactionData) ?>;
    window.location.href= url +jsonToQueryString(data);
  });
  </script>

<?php else: ?>

  <div>
    <div>
      <center><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitemobile/modules/Core/externals/images/loading.gif" /></center>
    </div>
    <div id="LoadingImage" style="text-align:center;margin-top:15px;font-size:17px;">  
      <?php echo $this->translate("Processing Request. Please wait .....") ?>
    </div>
  </div>
  <form method="post" action="<?php echo $this->transactionUrl ?>"id="siteevent_package_payment" style="display: none;">
    <?php foreach ($this->transactionData as $key => $value): ?>
      <input type="hidden" name="<?php echo $key ?>"  value="<?php echo $value; ?>"/>
    <?php endforeach; ?>
  </form>
  <script type="text/javascript">
    scriptJquery('#siteevent_package_payment').submit();
  </script>

<?php endif; ?>
<?php else: ?>
    <div class="tip"><span> <?php echo $this->translate("Minimum amount for this type of transaction is %s", Engine_Api::_()->siteevent()->getPriceWithCurrency($this->minimumAllowedAmount)); ?></span></div>
  <?php endif; ?>