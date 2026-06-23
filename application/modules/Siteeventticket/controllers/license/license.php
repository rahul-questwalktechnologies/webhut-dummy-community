<?php
$_SERVER['HTTP_HOST'] = !empty($_SERVER['HTTP_HOST']) ? $_SERVER['HTTP_HOST'] : '';
$file_path = APPLICATION_PATH . '/application/modules/Siteeventticket/controllers/license/ilicense.php';
$is_file_exist = @file_exists($file_path);

$siteeventticket_check_correct_attempt = $siteeventticket_ads_create_host = $siteeventticket_host_name = '';
$siteeventticket_host_name = @str_replace('www.', '', strtolower($_SERVER['HTTP_HOST']));

$siteeventticket_ads_create_host = $siteeventticket_check_correct_attempt = $siteeventticket_host_name;

$siteeventticket_value_encode = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteeventticket.getinfo.type', 0);
$siteeventticket_ad_field = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteeventticket.getview.type', 0);
if (!empty($siteeventticket_ad_field)) {
  $siteeventticket_ad_field = @convert_uudecode($siteeventticket_ad_field);
  $siteeventticket_ads_create_host = $siteeventticket_ad_field;
}

if (!empty($siteeventticket_value_encode)) {
  $siteeventticket_value_decode = @convert_uudecode($siteeventticket_value_encode);
  $siteeventticket_values_array = @unserialize($siteeventticket_value_decode);
  $siteeventticket_check_correct_attempt = $siteeventticket_values_array['host_att'];
}

if (true || !empty($is_file_exist) || (( $siteeventticket_check_correct_attempt == $siteeventticket_host_name ) && ( $siteeventticket_ads_create_host == $siteeventticket_host_name ))) {
  global $get_ticket_id;
  $get_ticket_id = 1;
  global $getEnabledPaymentGateways;
  $getEnabledPaymentGateways = 'paypal,2checkout';
  Zend_Registry::set('siteeventticketBrowseCoupon', 'enabled');
  Zend_Registry::set('siteeventticketCouponContent', 'enabled');
  Zend_Registry::set('siteeventticketEventProfileCoupons', 'enabled');
  Zend_Registry::set('siteeventticketEventStatistics', 'enabled');
  Zend_Registry::set('siteeventticketEventTickets', 'enabled');
  Zend_Registry::set('siteeventticketLatestOrders', 'enabled');
  Zend_Registry::set('siteeventticketMyTickets', 'enabled');
  Zend_Registry::set('siteeventticketSearchCoupon', 'enabled');
  Zend_Registry::set('siteeventticketTicketBuy', 'enabled');
  Zend_Registry::set('siteeventpaidListPackage', 'enabled');
  Zend_Registry::set('siteeventpaidHiddenTicket', 'enabled');
  Zend_Registry::set('siteeventBuyEventSteps', 'paypal,2checkout');
  Zend_Registry::set('siteeventticketEventType', 'global');
} else {
  Zend_Registry::set('siteeventticketBrowseCoupon', 0);
  Zend_Registry::set('siteeventticketCouponContent', 0);
  Zend_Registry::set('siteeventticketEventProfileCoupons', 0);
  Zend_Registry::set('siteeventticketEventStatistics', 0);
  Zend_Registry::set('siteeventticketEventTickets', 0);
  Zend_Registry::set('siteeventticketLatestOrders', 0);
  Zend_Registry::set('siteeventticketMyTickets', 0);
  Zend_Registry::set('siteeventticketSearchCoupon', 0);
  Zend_Registry::set('siteeventticketTicketBuy', 0);
  Zend_Registry::set('siteeventpaidListPackage', 0);
  Zend_Registry::set('siteeventpaidHiddenTicket', 0);
  Zend_Registry::set('siteeventBuyEventSteps', 0);
  Zend_Registry::set('siteeventticketEventType', 0);
}
?>
