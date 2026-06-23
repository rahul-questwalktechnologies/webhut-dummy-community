-- Updated the request_response_mail_format, added gateway title

UPDATE `engine4_core_mailtemplates` SET `vars` = '[host],[response_title],[store_name],[response_amount],[gateway_title]' 
WHERE `engine4_core_mailtemplates`.`type` = 'sitestoreproduct_payment_request_approve';
