/* $Id: core.js 2015-05-11 00:00:00Z SocialEngineAddOns Copyright 2015-2016 BigStep Technologies Pvt. Ltd. $ */

function calculateGrandTotal(tax_rate, currencyValue, localeValue, couponReset,creditReset) { 

  var total_tax = 0;
  var subtotal = 0;
  var totalCouponDiscount = 0;
  var currentRowElement = null;
  
  if(couponReset && scriptJquery('#dynamic_discounttotal') && scriptJquery('#coupon_code_value').length) {
      var numberValue = 0;
      scriptJquery('#dynamic_discounttotal').html(parseFloat(numberValue).toLocaleString(localeValue, { style: 'currency', currency: currencyValue }));
      scriptJquery('#coupon_code_value').val('');
      scriptJquery('#coupon_error_msg').html('');
      scriptJquery('#coupon_success_msg').html('');
      
        scriptJquery('.ticket_dropdown').each(function (elem) {
          scriptJquery('#ticket_detail_' + scriptJquery(this).attr('data-ticket_id')).val('');
          scriptJquery('#ticket_detail_' + scriptJquery(this).attr('data-ticket_id')).attr('data-couponId', '');
          scriptJquery('#ticket_detail_' + scriptJquery(this).attr('data-ticket_id')).attr('data-couponDiscountType', '');
          scriptJquery('#ticket_detail_' + scriptJquery(this).attr('data-ticket_id')).attr('data-couponDiscountAmount', '');
        });      
  }  

  if(creditReset) {
    if(scriptJquery('#credit_code_value').length && scriptJquery('#credit_error_msg').length && scriptJquery('#credit_success_msg').length && scriptJquery('#credit_amount').length) {
      scriptJquery('#credit_code_value').val('');
      scriptJquery('#credit_error_msg').html('');
      scriptJquery('#credit_success_msg').html('');
      scriptJquery('#credit_amount').val('');
      if(scriptJquery('#discount_credit_row').length) {
        scriptJquery('#discount_credit_row').css('display', 'none');
      }
      unsetCreditSession();
      creditTotalDiscount=0; 
     }
       
  }  

  creditTotalDiscount=0;
  scriptJquery('.ticket_dropdown').each(function (elem) {
    currentRowElement = scriptJquery('#ticket_detail_' + scriptJquery(this).attr('data-ticket_id'));

    if (currentRowElement.attr('data-couponDiscounttype') == 1) {

      if (scriptJquery(this).val() > 0) {
        totalCouponDiscount = totalCouponDiscount + currentRowElement.attr('data-couponDiscountAmount');
      }
    } else {
      totalCouponDiscount = totalCouponDiscount + ((scriptJquery(this).attr('data-price') * scriptJquery(this).val()) * currentRowElement.attr('data-couponDiscountAmount')) / 100;
    }
    subtotal = subtotal + (scriptJquery(this).attr('data-price') * scriptJquery(this).val());
  });

  subtotal = parseFloat(subtotal).toFixed(2);
  totalCouponDiscount = parseFloat(totalCouponDiscount).toFixed(2);
  scriptJquery('#dynamic_subtotal').html(parseFloat(subtotal).toLocaleString(localeValue, { style: 'currency', currency: currencyValue }));
  scriptJquery('#subtotal').val(subtotal);
  subtotal = parseFloat(subtotal - totalCouponDiscount).toFixed(2);
   if(scriptJquery('#credit_amount').length && scriptJquery('#credit_amount').val()){
    if(subtotal > scriptJquery('#credit_amount').val())
     subtotal -= scriptJquery('#credit_amount').val();
    creditTotalDiscount=scriptJquery('#credit_amount').val();
   } 
  
  if (tax_rate) {
    total_tax = parseFloat(subtotal * (tax_rate / 100)).toFixed(2);
    scriptJquery('#dynamic_tax').html(parseFloat(total_tax).toLocaleString(localeValue, { style: 'currency', currency: currencyValue }));
    scriptJquery('#tax').val(total_tax);
  }
  
  var grandtotal = (parseFloat(subtotal) + parseFloat(total_tax)).toFixed(2);

  scriptJquery('#dynamic_grandtotal').html(parseFloat(grandtotal).toLocaleString(localeValue, { style: 'currency', currency: currencyValue }));
  scriptJquery('#grandtotal').val(grandtotal);
  
  if(scriptJquery('#dynamic_discounttotal').length) {
    scriptJquery('#dynamic_discounttotal').html(parseFloat(totalCouponDiscount).toLocaleString(localeValue, { style: 'currency', currency: currencyValue }));
  }
  if(creditTotalDiscount){
  if(scriptJquery('#discount_credit_row').length)
  {
    scriptJquery('#discount_credit_row').css('display', 'block');
  }  
  if(scriptJquery('#dynamic_discounttotal_credit').length) {
    scriptJquery('#dynamic_discounttotal_credit').html(parseFloat(creditTotalDiscount).toLocaleString(localeValue, { style: 'currency', currency: currencyValue }));
  }
  if(scriptJquery('#discounttotal_credit').length) {
    scriptJquery('#discounttotal_credit').val(creditTotalDiscount);
  }
}
  if(scriptJquery('#discounttotal').length) {
    scriptJquery('#discounttotal').val(totalCouponDiscount);
  }
  
  
  if(capacityApplicable != 0 && ticket_for_sale != 0) {
    checkTicketAvailability(current_occurrence_id);
  }
}

//JS FUNCTION TO CHECK IF NO TICKET SELECTED (0 IN ALL DROPDOWNS)
function validateTicketInformation() {
  var ticket_quantity = '0';
  scriptJquery('.ticket_dropdown').each(function (elem) {
    if (scriptJquery(this).val() > '0') {
      ticket_quantity = '1';
      //break;
    }

  });
  //If viewer not select any payment method then show error message.
  if (ticket_quantity === '0')
  {
    scriptJquery('#no_ticket_selected').html(en4.core.language.translate("Please select at least one ticket to proceed."));
    return;
  }

  document.getElementById("buy_tickets_form").submit();
}

function checkTicketAvailability(occurrence_id) {

    if(scriptJquery('#orderNowButton').length) {
        scriptJquery('#orderNowButton').css('display', 'none');
    }

    if(scriptJquery('#eventIsFull').length) {
        scriptJquery('#eventIsFull').css('display', 'none');
    }    

    var totalTicketsInCart = 0;
    scriptJquery('.ticket_dropdown').each(function (elem) {
      totalTicketsInCart = parseFloat(totalTicketsInCart) + parseFloat(scriptJquery(this).val());
    });
    
    var request = en4.core.request.send(scriptJquery.ajax({
      'dataType': 'json',
      'method': 'post',  
      'url': en4.core.baseUrl + 'siteevent/waitlist/check-ticket-availability',
      'data': {
        'format': 'json',
        'subject': en4.core.subject.guid,
        'occurrence_id': occurrence_id,
        'totalTicketsInCart' : totalTicketsInCart,
      },
      success: function (responseJSON) {
        if(responseJSON.eventIsFull == 1) {
            var orderNowButton = 'none';
            var eventIsFull = 'block'; 
        }else {
            var orderNowButton = 'block';
            var eventIsFull = 'none';
        }  
        
        if(scriptJquery('#orderNowButton').length) {
            scriptJquery('#orderNowButton').css('display', orderNowButton);
        }

        if(scriptJquery('#eventIsFull').length) {
            scriptJquery('#eventIsFull').css('display', eventIsFull);
        }
      }
    }));
}

//BUYERS DETAIL VALIDATION
function validateBuyerInformation() {
    
    var form_validation_error = 0;
    scriptJquery('.buyer_detail_subform').each(function (elem) {

    if(scriptJquery(this).find('.buyer_detail_fname')) {
        var isValidFname = validateNames(scriptJquery(this).find('.buyer_detail_fname').val());
        if(isValidFname != true) {
            scriptJquery(this).find('.buyer_detail_fname_error').css('display','block');
            form_validation_error = 1;
        }
        else {
            scriptJquery(this).find('.buyer_detail_fname_error').css('display','none');
        }
    }

    if(scriptJquery(this).find('.buyer_detail_lname')) {
        var isValidLname = validateNames(scriptJquery(this).find('.buyer_detail_lname').val());
        if(isValidLname != true) {
            scriptJquery(this).find('.buyer_detail_lname_error').css('display','block');
            form_validation_error = 1;
        }
        else {
            scriptJquery(this).find('.buyer_detail_lname_error').css('display','none');
        }        
    }      
      
    if(scriptJquery(this).find('.buyer_detail_email')) {
        var isValidEmail = validateEmail(scriptJquery(this).find('.buyer_detail_email').val());
        if(isValidEmail != true) {
             scriptJquery(this).find('.buyer_detail_email_error').css('display','block');
             form_validation_error = 1;     
        }
         else {
         scriptJquery(this).find('.buyer_detail_email_error').css('display','none');
        }
    }         
 });

 if(form_validation_error == 0) {
  document.getElementById("buyer_details_form").submit();
 }
}

function copyDetails(){

    scriptJquery('.buyer_detail_subform').each(function (elem) {
    if(scriptJquery('#isCopiedDetails').prop('checked')){
      if(scriptJquery(this).find('.buyer_detail_fname'))
      scriptJquery(this).find('.buyer_detail_fname').val(scriptJquery('#user_fname').val());
    
      if(scriptJquery(this).find('.buyer_detail_lname'))
      scriptJquery(this).find('.buyer_detail_lname').val(scriptJquery('#user_lname').val());
    
      if(scriptJquery(this).find('.buyer_detail_email'))
      scriptJquery(this).find('.buyer_detail_email').val(scriptJquery('#user_email').val());
    
      if(scriptJquery(this).find('.buyer_detail_contact'))
      scriptJquery(this).find('.buyer_detail_contact').val(scriptJquery('#user_contact').val());
    }else{
    if(scriptJquery(this).find('.buyer_detail_fname'))
    scriptJquery(this).find('.buyer_detail_fname').val("");
  
    if(scriptJquery(this).find('.buyer_detail_lname'))
    scriptJquery(this).find('.buyer_detail_lname').val("");
  
    if(scriptJquery(this).find('.buyer_detail_email'))
    scriptJquery(this).find('.buyer_detail_email').val("");
  
    if(scriptJquery(this).find('.buyer_detail_contact'))
    scriptJquery(this).find('.buyer_detail_contact').val("");
  }     
 });
  
}

function filter_tickets(viewType) {
    
    scriptJquery('#manage_tickets').html('<div class="seaocore_content_loader"></div>');
        var url = en4.core.baseUrl + 'widget/index/mod/siteeventticket/name/my-tickets';
    var request = scriptJquery.ajax({
        dataType: 'html',
        url: url,
        data: {
            format: 'html',
            subject: en4.core.subject.guid,
            isajax: true,
            pagination: 0,
            viewType: viewType
        },
        evalScripts: true,
        success: function(responseHTML) {
            scriptJquery('#siteevent_manage_event').html(responseHTML);
            en4.core.runonce.trigger();
        }
    });
}

function validateEmail(email) {
    var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
    return filter.test(email);
}

function validateNames(name) {
    
    //var filter = /^[a-zA-Z ]{2,30}$/;
    //return filter.test(name);
    
    var name_length = (name.trim()).length;
    
    return ((name_length > 1 && name_length < 31) ? true : false);
}
