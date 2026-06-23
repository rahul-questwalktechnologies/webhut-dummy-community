<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: process.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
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
<?php elseif($this->isAllowedAmount): ?>
<div>
  <h2> <?php echo $this->translate("Processing Payment") ?></h2>
  <div>
    <center><img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestore/externals/images/loader.gif" /></center>
  </div>
  <div id="LoadingImage" class="sitestore_payment_process">
    <?php echo $this->translate("Processing Request. Please wait .....") ?>
  </div>
</div>
<script type="text/javascript">
    function jsonToQueryString(json) {
      return '?' + 
        Object.keys(json).map(function(key) {
            return encodeURIComponent(key) + '=' +
                encodeURIComponent(json[key]);
        }).join('&');
    }

    scriptJquery( window ).load(function() {
      var url = '<?php echo $this->transactionUrl ?>';
      var data = <?php echo Zend_Json::encode($this->transactionData) ?>;

      window.location.href= url +jsonToQueryString(data);
    });
  </script>
<?php else: ?>
    <div class="tip"><span> <?php echo $this->translate("Minimum amount for this type of transaction is %s", Engine_Api::_()->sitestore()->getPriceWithCurrency($this->minimumAllowedAmount)); ?></span></div>
  <?php endif; ?>
