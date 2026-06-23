<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Cheque.php 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitestore_Plugin_Gateway_Cheque extends Engine_Payment_Plugin_Abstract {

  protected $_gatewayInfo;
  protected $_gateway;

  // General

  /**
   * Constructor
   */
  public function __construct(Zend_Db_Table_Row_Abstract $gatewayInfo) {
    $this->_gatewayInfo = $gatewayInfo;

    // @todo
    // https://www.sandbox.paypal.com/us/cgi-bin/webscr?cmd=_profile-recurring-payments&encrypted_profile_id=
  }

  /**
   * Get the service API
   *
   * @return Engine_Service_Testing
   */
  public function getService() {
    return $this->getGateway()->getService();
  }

  /**
   * Get the gateway object
   *
   * @return Engine_Payment_Gateway
   */
  public function getGateway() {
    if (null == $this->_gateway) {
      $class = 'Engine_Payment_Gateway_Bank';
      Engine_Loader::loadClass($class);
      $gateway = new $class(array(
        'config' => (array) $this->_gatewayInfo->config,
        'testMode' => $this->_gatewayInfo->test_mode,
        'currency' => Engine_Api::_()->getApi('settings', 'core')->getSetting('payment.currency', 'USD'),
      ));
      if (!($gateway instanceof Engine_Payment_Gateway)) {
        $error_msg1 = Zend_Registry::get('Zend_Translate')->_('Plugin class not instance of Engine_Payment_Gateway');
        throw new Engine_Exception($error_msg1);
      }
      $this->_gateway = $gateway;
    }
    return $this->_gateway;
  }

  // Actions

  /**
   * Create a transaction object from specified parameters
   *
   * @return Engine_Payment_Transaction
   */
  public function createTransaction(array $params) {
    $transaction = new Engine_Payment_Transaction($params);
    $transaction->process($this->getGateway());
    return $transaction;
  }

  /**
   * Create an ipn object from specified parameters
   *
   * @return Engine_Payment_Ipn
   */
  public function createIpn(array $params) {
    $ipn = new Engine_Payment_Ipn($params);
    $ipn->process($this->getGateway());
    return $ipn;
  }

  public function detectIpn(array $params)
  {
    return false; // Never detect this as an IPN, or it will break real IPNs
  }

  // SEv4 Specific

  /**
   * Create a transaction for a subscription
   *
   * @param User_Model_User $user
   * @param Zend_Db_Table_Row_Abstract $subscription
   * @param Zend_Db_Table_Row_Abstract $package
   * @param array $params
   * @return Engine_Payment_Gateway_Transaction
   */
  public function createSubscriptionTransaction(User_Model_User $user, Zend_Db_Table_Row_Abstract $subscription, Payment_Model_Package $package, array $params = array()) {

  }

  /**
   * Process return of subscription transaction
   *
   * @param Payment_Model_Order $order
   * @param array $params
   */
  public function onSubscriptionTransactionReturn(
  Payment_Model_Order $order, array $params = array()) {

  }

  public function createStoreTransaction(User_Model_User $user, Zend_Db_Table_Row_Abstract $store, Sitestore_Model_Package $package, array $params = array()) {
    @$transaction = $this->createTransaction($params);
    return $transaction;
  }

  /**
   * Process return of subscription transaction
   *
   * @param Payment_Model_Order $order
   * @param array $params
   */
  public function onStoreTransactionReturn(
  Payment_Model_Order $order, array $params = array()) {

    // Check that gateways match
    if ($order->gateway_id != $this->_gatewayInfo->gateway_id) {
      $error_msg2 = Zend_Registry::get('Zend_Translate')->_('Gateways do not match');
      throw new Engine_Payment_Plugin_Exception($error_msg2);
    }

    // Get related info
    $user = $order->getUser();
    $store = $order->getSource();
    $package = $store->getPackage();
    
    //Coupon pluign work for recuring payment use coupon code.
		if (Engine_Api::_()->getDbtable( 'modules' , 'core' )->isModuleEnabled('sitecoupon') && !empty($params['code'])) {
		
			//COUPON VALUE ACCRORDING TO CODE. CALLING FUNCTION.
			$result = Engine_Api::_()->getDbtable('coupons', 'sitecoupon')->getCode($params['code']);

			$discount_value = 0;
			if ($result->discount_type == 'price') {
				$discount_value = $result->discount_value;
			} else if ($result->discount_type == 'percentage') {
				$discount_value = ($package->price ) * ($result->discount_value / 100);
			}
			$totalValue = $package->price - $discount_value;
			$package->price = $totalValue;
		}
		
    if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitecredit')) {
            //SESSION SET OF CREDITS.     
            $creditSession = new Zend_Session_Namespace('credit_package_payment_'.$package->getType());

            if (!empty($creditSession->packagePaymentCreditDetail)) {
                $creditDetail = unserialize($creditSession->packagePaymentCreditDetail);
                if(!empty($creditDetail['credit_amount']))
                $package->price =$package->price-$creditDetail['credit_amount'];
            }
    }
    // Check subscription state
    if ($store->status == 'trial') {
      return 'active';
    } else if ($store->status == 'pending') {
      return Zend_Registry::get('Zend_Translate')->_('pending');
    }

    // Check for cancel state - the user cancelled the transaction
    if ($params['state'] == 'cancel') {
      // Cancel order and subscription?
      $order->onCancel();
      $store->onPaymentFailure();
      // Error
      $error_msg3 = Zend_Registry::get('Zend_Translate')->_('Your payment has been cancelled and not been charged. If this is not correct, please try again later.');
      throw new Payment_Model_Exception($error_msg3);
    }

    // Update order with profile info and complete status?
    $order->state = 'pending';
    $order->gateway_transaction_id = crc32(microtime() . $order->order_id);
    $order->save();

    // Insert transaction
    $transactionsTable = Engine_Api::_()->getDbtable('transactions', 'sitestore');
    $transactionParams = array(
      'user_id' => $order->user_id,
      'gateway_id' => $this->_gatewayInfo->gateway_id,
      'timestamp' => new Zend_Db_Expr('NOW()'),
      'order_id' => $order->order_id,
      'type' => 'payment',
      'state' => 'pending',
      'gateway_transaction_id' => crc32(microtime() . $order->order_id),
      'amount' => $package->price, // @todo use this or gross (-fee)?
      'currency' => $this->getGateway()->getCurrency(),
    );
    $transaction_id = $transactionsTable->insert($transactionParams);
    
    if(Engine_Api::_()->hasModuleBootstrap('sitegateway')) {
      $transactionParams = array_merge($transactionParams, array('resource_type' => $order->source_type,'resource_id'=>$order->source_id));
      Engine_Api::_()->sitegateway()->insertTransactions($transactionParams);
    }    

    $transaction = Engine_Api::_()->getItem('sitestore_transaction', $transaction_id);
    if(isset($_FILES['file']) && !empty($_FILES['file']['name'])) {
      $transaction->setPhoto($_FILES['file']);
    }    

    // Get benefit setting
    $giveBenefit = Engine_Api::_()->getDbtable('transactions', 'sitestore')->getBenefitStatus($user);

    // Check payment status
    if ($giveBenefit) {

      // Update subscription info
      $store->gateway_id = $this->_gatewayInfo->gateway_id;
      $store->gateway_profile_id = crc32(time() . $order->order_id); // Hack

      // Payment success
      $store->onPaymentSuccess();

      // send notification
      if ($store->didStatusChange()) {
        $httpVar = _ENGINE_SSL ? 'https://' : 'http://';
        $store_baseurl = $httpVar . $_SERVER['HTTP_HOST'] . Zend_Controller_Front::getInstance()->getRouter()->assemble(array('store_url' => $store->store_url), "sitestore_entry_view", true);

        Engine_Api::_()->getApi('mail', 'core')->sendSystem($user, 'sitestore_payment_package_pending', array(
          'package_title' => $package->title,
          'package_description' => $package->description,
          'package_terms' => $package->getPackageDescription(),
          'object_link' => $store_baseurl

        ));
      }
      if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitecredit')) {
              //SESSION SET OF CREDITS.
              $param['user_id']=$user->getIdentity();
                 $creditSession = new Zend_Session_Namespace('credit_package_payment_'.$package->getType());

                  if (!empty($creditSession->packagePaymentCreditDetail)) {
                      $creditDetail = unserialize($creditSession->packagePaymentCreditDetail);
                      if($creditDetail['credit_points']) {
                          $param['type_id']=$order->order_id;
                          $param['credit_point']=-$creditDetail['credit_points'];
                          $param['type']=strtolower($package->getType());
                          $param['reason']='used credits for package purchase';
                          $param['resource_type']=$order->source_type;
                          $param['resource_id']=$order->source_id;
                          $credit_table = Engine_Api::_()->getDbtable('credits','sitecredit');    
                          $credit_table->insertCredit($param);
                      }
                  }
                  $creditSession->packagePaymentCreditDetail = null;

      }
      return 'pending';
    } else {

      // Update subscription info
      $store->gateway_id = $this->_gatewayInfo->gateway_id;
      $store->gateway_profile_id = crc32(time() . $order->order_id); // Hack

      // Payment pending
      $store->onPaymentPending();

      // send notification
      if ($store->didStatusChange()) {
        $httpVar = _ENGINE_SSL ? 'https://' : 'http://';
        $store_baseurl = $httpVar . $_SERVER['HTTP_HOST'] . Zend_Controller_Front::getInstance()->getRouter()->assemble(array('store_url' => $store->store_url), "sitestore_entry_view", true);

        Engine_Api::_()->getApi('mail', 'core')->sendSystem($user, 'sitestore_payment_package_pending', array(
          'package_title' => $package->title,
          'package_description' => $package->description,
          'package_terms' => $package->getPackageDescription(),
          'object_link' => $store_baseurl

        ));
      }

      return 'pending';
    }
  }

  /**
   * Process ipn of subscription transaction
   *
   * @param Payment_Model_Order $order
   * @param Engine_Payment_Ipn $ipn
   */
  public function onSubscriptionTransactionIpn(
  Payment_Model_Order $order, Engine_Payment_Ipn $ipn) {

  }

  /**
   * Process ipn of store transaction
   *
   * @param Payment_Model_Order $order
   * @param Engine_Payment_Ipn $ipn
   */
  public function onStoreTransactionIpn(
  Payment_Model_Order $order, Engine_Payment_Ipn $ipn) {

  }

  /**
   * Cancel a subscription (i.e. disable the recurring payment profile)
   *
   * @params $transactionId
   * @return Engine_Payment_Plugin_Abstract
   */
  public function cancelSubscription($transactionId, $note = null) {

  }

  public function cancelStore($transactionId, $note = null) {
    return $this;
  }

  /**
   * Generate href to a store detailing the order
   *
   * @param string $transactionId
   * @return string
   */
  public function getOrderDetailLink($orderId) {
    return false;
  }

  /**
   * Generate href to a store detailing the transaction
   *
   * @param string $transactionId
   * @return string
   */
  public function getTransactionDetailLink($transactionId) {
    return false;
  }

  /**
   * Get raw data about an order or recurring payment profile
   *
   * @param string $orderId
   * @return array
   */
  public function getOrderDetails($orderId) {
    return false;
  }

  /**
   * Get raw data about a transaction
   *
   * @param $transactionId
   * @return array
   */
  public function getTransactionDetails($transactionId) {
    return false;
  }

  // IPN

  /**
   * Process an IPN
   *
   * @param Engine_Payment_Ipn $ipn
   * @return Engine_Payment_Plugin_Abstract
   */
  public function onIpn(Engine_Payment_Ipn $ipn) {
    throw new Engine_Payment_Plugin_Exception('Not implemented');
  }

  // Forms
  public function getGatewayUserForm(){
    $form = new Payment_Form_Gateway_Cheque(array('settings'=>$this->_gatewayInfo->config));
    $form->populate((array) $this->_gatewayInfo->config);
    return $form;
  }

  /**
   * Get the admin form for editing the gateway info
   *
   * @return Engine_Form
   */
  public function getAdminGatewayForm() {
    return new Payment_Form_Admin_Gateway_Cheque();
  }

  public function processAdminGatewayForm(array $values) {
    return $values;
  }

}