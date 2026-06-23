<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formCreateReview.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headLink()
        ->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitereview/externals/styles/style_rating.css');
?>

<script type="text/javascript">

  function doRating(element_id, ratingparam_id, classstar) {

    scriptJquery( '#' + element_id + '_' + ratingparam_id).parent().parent().attr('class','sr_ug_rating '+classstar);
    // scriptJquery( '#' + element_id + '_' + ratingparam_id).parent().parent().className= 'sr-us-box rating-box ' + classstar;
    scriptJquery('#review_rate_' + ratingparam_id).val(scriptJquery( '#' + element_id + '_' + ratingparam_id).parent().attr('id'));
  }

  function doDefaultRating(element_id, ratingparam_id, classstar) {
    scriptJquery( '#' + element_id + '_' + ratingparam_id).parent().parent().attr('class','sr_ug_rating '+classstar);
    // scriptJquery( '#' + element_id + '_' + ratingparam_id).parent().parent().css('class','sr_ug_rating ' + classstar );
    scriptJquery('#review_rate_' + ratingparam_id).val(scriptJquery( '#' + element_id + '_' + ratingparam_id).parent().attr('id'));
  }

</script>

<?php if (empty($this->isajax) && $this->can_create && !$this->hasPosted): ?>
  <?php $rating_value_2 = 0; ?> 
  <?php if (!empty($this->reviewRateMyData)): ?>  
    <?php foreach ($this->reviewRateMyData as $reviewRateMyData): ?>
      <?php if ($reviewRateMyData['ratingparam_id'] == 0): ?>
        <?php $rating_value_2 = $reviewRateMyData['rating']; ?>
      <?php endif; ?>
    <?php endforeach; ?>
  <?php endif; ?>
  <?php
  switch ($rating_value_2) {
    case 0:
      $rating_value = '';
      break;
    case 1:
      $rating_value = 'onestar';
      break;
    case 2:
      $rating_value = 'twostar';
      break;
    case 3:
      $rating_value = 'threestar';
      break;
    case 4:
      $rating_value = 'fourstar';
      break;
    case 5:
      $rating_value = 'fivestar';
      break;
  }
  ?>

  <div class="form-wrapper" id="overall_rating">
    <div class="form-label">
      <label>
        <?php echo $this->translate("Overall Rating"); ?>
      </label>
    </div>  
    <div id="overall_rating-element" class="form-element">
      <ul id= 'rate_0' class='sr_ug_rating <?php echo $rating_value; ?>'>
        <li id="1" class="rate one"><a href="javascript:void(0);" onclick="doDefaultRating('star_1', '0', 'onestar');" title="<?php echo $this->translate("1 Star"); ?>"   id="star_1_0">1</a></li>
        <li id="2" class="rate two"><a href="javascript:void(0);"  onclick="doDefaultRating('star_2', '0', 'twostar');" title="<?php echo $this->translate("2 Stars"); ?>"   id="star_2_0">2</a></li>
        <li id="3" class="rate three"><a href="javascript:void(0);"  onclick="doDefaultRating('star_3', '0', 'threestar');" title="<?php echo $this->translate("3 Stars"); ?>" id="star_3_0">3</a></li>
        <li id="4" class="rate four"><a href="javascript:void(0);"  onclick="doDefaultRating('star_4', '0', 'fourstar');" title="<?php echo $this->translate("4 Stars"); ?>"   id="star_4_0">4</a></li>
        <li id="5" class="rate five"><a href="javascript:void(0);"  onclick="doDefaultRating('star_5', '0', 'fivestar');" title="<?php echo $this->translate("5 Stars"); ?>"  id="star_5_0">5</a></li>
      </ul>
      <input type="hidden" name='review_rate_0' id='review_rate_0' value='<?php echo $rating_value_2; ?>' />
    </div>
  </div>

  <div id="rating-box">
    <?php $rating_value_1 = 0; ?>
    <?php if (!empty($this->total_reviewcats)): ?>
      <?php foreach ($this->reviewCategory as $reviewcat): ?>
        <?php $rating_value_1 = 0; ?>
        <?php if (!empty($this->reviewRateMyData)): ?>  
          <?php foreach ($this->reviewRateMyData as $reviewRateMyData): ?>
            <?php if ($reviewRateMyData['ratingparam_id'] == $reviewcat->ratingparam_id): ?>
              <?php $rating_value_1 = $reviewRateMyData['rating']; ?>
              <?php break; ?>
            <?php endif; ?>
          <?php endforeach; ?>
        <?php endif; ?>

        <?php
        switch ($rating_value_1) {
          case 0:
            $rating_value = '';
            break;
          case 1:
            $rating_value = 'onestar-box';
            break;
          case 2:
            $rating_value = 'twostar-box';
            break;
          case 3:
            $rating_value = 'threestar-box';
            break;
          case 4:
            $rating_value = 'fourstar-box';
            break;
          case 5:
            $rating_value = 'fivestar-box';
            break;
        }
        ?>

        <div class="form-wrapper">
          <div class="form-label">
            <label>
              <?php echo $this->translate($reviewcat->ratingparam_name); ?>
            </label>
          </div>  
          <div class="form-element">
            <ul id= 'rate_<?php echo $reviewcat->ratingparam_id; ?>' class='sr-us-box rating-box <?php echo $rating_value; ?>'>
              <li id="1" class="rate one"><a href="javascript:void(0);" onclick="doRating('star_1', '<?php echo $reviewcat->ratingparam_id; ?>', 'onestar-box');" id="star_1_<?php echo $reviewcat->ratingparam_id; ?>" title="<?php echo $this->translate('1 Star'); ?>">1</a></li>
              <li id="2" class="rate two"><a href="javascript:void(0);" onclick="doRating('star_2', '<?php echo $reviewcat->ratingparam_id; ?>', 'twostar-box');" id="star_2_<?php echo $reviewcat->ratingparam_id; ?>" title="<?php echo $this->translate('2 Stars'); ?>">2</a></li>
              <li id="3" class="rate three"><a href="javascript:void(0);"  onclick="doRating('star_3', '<?php echo $reviewcat->ratingparam_id; ?>', 'threestar-box');" id="star_3_<?php echo $reviewcat->ratingparam_id; ?>" title="<?php echo $this->translate('3 Stars'); ?>">3</a></li>
              <li id="4" class="rate four"><a href="javascript:void(0);"  onclick="doRating('star_4', '<?php echo $reviewcat->ratingparam_id; ?>', 'fourstar-box');" id="star_4_<?php echo $reviewcat->ratingparam_id; ?>" title="<?php echo $this->translate('4 Stars'); ?>">4</a></li>
              <li id="5" class="rate five"><a href="javascript:void(0);"  onclick="doRating('star_5', '<?php echo $reviewcat->ratingparam_id; ?>', 'fivestar-box');" id="star_5_<?php echo $reviewcat->ratingparam_id; ?>" title="<?php echo $this->translate('5 Stars'); ?>">5</a></li>
            </ul>
            <input type="hidden" name='review_rate_<?php echo $reviewcat->ratingparam_id; ?>' id='review_rate_<?php echo $reviewcat->ratingparam_id; ?>' value='<?php echo $rating_value_1; ?>' />
          </div>
        </div>
      <?php endforeach; ?>
    <?php endif; ?>
  </div>
<?php endif; ?>

<div id="thankYou" style="display:none;">
  <?php $title = ""; ?>
  <?php if (!empty($this->viewer_id)): ?>
    <?php $user_item = Engine_Api::_()->getItem('user', $this->viewer_id); ?>
    <?php $title = $user_item->getTitle(); ?>
  <?php endif; ?>
  <div class="sr_reply_thankyou_msg o_hidden">
    <?php if (empty($this->hasPosted)): ?>
      <?php if (!empty($this->viewer_id)): ?>
        <h4><i class="sr_icon_tick sr_icon mright5"></i><?php echo $this->translate("Thank You, %s!", $title); ?></h4>
      <?php else: ?>
        <h4><i class="sr_icon_tick sr_icon mright5"></i><?php echo $this->translate("Thank You!"); ?></h4>
      <?php endif; ?>
      <?php echo $this->translate("Your Review on %s has been successfully submitted.", $this->sitereview->gettitle()); ?>
      <?php if (empty($this->viewer_id)): ?>
        <p><?php echo $this->translate("The site administrator will act on your review and you will receive an email correspondingly."); ?></p>
      <?php endif; ?>
    <?php else: ?>
      <?php if (!empty($this->viewer_id)): ?>
        <h4><i class="sr_icon_tick sr_icon mright5"></i><?php echo $this->translate("Thank You, %s!", $title); ?></h4>
      <?php else: ?>
        <h4><i class="sr_icon_tick sr_icon mright5"></i><?php echo $this->translate("Thank You!"); ?></h4>
      <?php endif; ?>
      <?php echo $this->translate("Your Review on %s has been successfully updated.", $this->sitereview->gettitle()); ?>
    <?php endif; ?>
    <ul class="mtop10 sr_reply_thankyou_msg_links clr o_hidden">
      <?php if ($this->viewer_id): ?>
        <li id="go_to_review"></li>
      <?php endif; ?>
      <li>
        <a href='<?php echo $this->url(array('listing_id' => $this->sitereview->listing_id, 'slug' => $this->sitereview->getSlug()), "sitereview_entry_view_listtype_$this->listingtype_id", true) ?>'><?php echo $this->translate("Go to the $this->listing_singular_uc %s", $this->sitereview->gettitle()); ?></a>
      </li>
    </ul>
    <div class="clr mtop10">
      <button onclick="closeThankYou();"><?php echo $this->translate('Close'); ?></button>
    </div>
  </div>      
</div>

<div id="background-image" style="display:none;">
  <center><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif" /></center>
</div>

<script type="text/javascript">
  var review_has_posted = '<?php echo $this->hasPosted; ?>';

  en4.core.runonce.add(function() {
    if(review_has_posted == 0) {
      showRating(scriptJquery('#sitereview_create'), scriptJquery('#overall_rating'), scriptJquery('#rating-box'));
    } else {
      showRating(scriptJquery('#sitereview_update'), scriptJquery('#overall_my_rating'), scriptJquery('#rating-my-edit-box'));
    }
  });

  function showRating(formObject, overallratingid, ratingsmallbox) {


    if(formObject && formObject.find('#anonymous_name-wrapper').length) {
      var divRatingId = overallratingid;
      divRatingId.insertBefore(formObject.find('#anonymous_name-wrapper'));
      var divRatingbox = ratingsmallbox;
      divRatingbox.insertBefore(formObject.find('#anonymous_name-wrapper'));
    } else if(formObject && formObject.find('#pros-wrapper').length) {
      var divRatingId = overallratingid;
      divRatingId.insertBefore(formObject.find('#pros-wrapper'));   
      var divRatingbox = ratingsmallbox;
      divRatingbox.insertBefore(formObject.find('#pros-wrapper'));
    } else if(formObject && formObject.find('#title-wrapper').length) {
      var divRatingId = overallratingid;
      divRatingId.insertBefore(formObject.find('#title-wrapper'));   
      var divRatingbox = ratingsmallbox;
      divRatingbox.insertBefore(formObject.find('#title-wrapper'));
    } else if(formObject && formObject.find('#body-wrapper').length) {
      var divRatingId = overallratingid;
      divRatingId.insertBefore(formObject.find('#body-wrapper'));   
      var divRatingbox = ratingsmallbox;
      divRatingbox.insertBefore(formObject.find('#body-wrapper'));
    }

    if(overallratingid)
      overallratingid.attr('style','display:block');

    if(ratingsmallbox)
      ratingsmallbox.attr('style','display:block');

  }
  
  var getImageDiv = scriptJquery('#background-image');
  if(scriptJquery('#submit-wrapper').length) {
    getImageDiv.appendTo(scriptJquery('#submit-wrapper'));
  }    

  function closeThankYou() {
    Smoothbox.close();
    window.location.href = '<?php echo $this->url(array('listing_id' => $this->sitereview->listing_id, 'slug' => $this->sitereview->getSlug(), 'tab' => Engine_Api::_()->sitereview()->existWidget('sitereview_reviews', 0, $this->listingtype_id)), "sitereview_entry_view_listtype_$this->listingtype_id", true) ?>';
  }

  function submitForm(review_id, formObject, type) {
    
    var flag=true;
    formElement = formObject;
    var focusEl='';
    // currentValues = formElement.serialize();
    // currentValues = decodeURIComponent(scriptJquery.param(formElement));

    if(scriptJquery('#overallrating_error').length)
      scriptJquery('#overallrating_error').remove();
    if(scriptJquery('#anonymous_name_error').length)
      scriptJquery('#anonymous_name_error').remove();
    if(scriptJquery('#anonymous_email_error').length)
      scriptJquery('#anonymous_email_error').remove();
    if(scriptJquery('#anonymous_email_valid_error').length)
      scriptJquery('#anonymous_email_valid_error').remove();
    if(scriptJquery('#pros_error').length)
      scriptJquery('#pros_error').remove();
    if(scriptJquery('#cons_error').length)
      scriptJquery('#cons_error').remove();
    if(scriptJquery('#pros_length_error').length)
      scriptJquery('#pros_length_error').remove();
    if(scriptJquery('#cons_length_error').length)
      scriptJquery('#cons_length_error').remove();
    if(scriptJquery('#title_error').length)
      scriptJquery('#title_error').remove();
    if(scriptJquery('#title_length_error').length)
      scriptJquery('#title_length_error').remove();
    if(scriptJquery('#body_error').length)
      scriptJquery('#body_error').remove();
    if(scriptJquery('#body_length_error').length)
      scriptJquery('#body_length_error').remove();
    if(scriptJquery('#captcha_error').length)
      scriptJquery('#captcha_error').remove();
  if(scriptJquery('#sitereview_create').length) {
  scriptJquery('#sitereview_create').find('.form-elements').find('title-wrapper').nextAll().each (function (key, element) { 
                if(scriptJquery('#field_error_' + key).length)
                    scriptJquery('#field_error_' + key).remove();
    if(element.find('.form-label').find('.required') && element.find('.form-element').find('.field_container') && element.find('.form-element').find('.field_container').val() == '') {
                   liElement = scriptJquery.crtEle('span', {'html':'<?php echo $this->translate("* Please complete this field - it is required."); ?>', 'class':'review_error', 'id':'field_error_' + key}).appendTo(element.find('.form-element'));
                   flag = false;
               
        } 
  });
        }

    
    if(formElement.find('#review_rate_0').length  && formElement.find('#review_rate_0').val() == 0 ) {
    // if(typeof formElement['review_rate_0'] != 'undefined' &&  formElement['review_rate_0'].value == 0) {
      liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'overallrating_error'}).html('<?php echo $this->translate("* Please complete this field - it is required."); ?>').appendTo(scriptJquery('#overall_rating-element'));
      flag = false;
    } 

    if(formElement.find('#anonymous_name').length  && formElement.find('#anonymous_name').val() == '') {
      liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'anonymous_name_error'}).html('<?php echo $this->translate("* Please complete this field - it is required."); ?>').appendTo(scriptJquery('#anonymous_name-element'));
      flag = false;
      if(focusEl == '') {
        focusEl = 'anonymous_name';
      }
    } 

    if(formElement.find('#anonymous_email').length  && formElement.find('#anonymous_email').val() == '') {
    // if(formElement['anonymous_email']  && formElement['anonymous_email'].value == '') {
      liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'anonymous_email_error'}).html('<?php echo $this->translate("* Please complete this field - it is required."); ?>').appendTo(scriptJquery('#anonymous_email-element'));
      flag=false;
      if(focusEl == '') {
        focusEl = 'anonymous_email';
      }
    } 
    else if(formElement.find('#anonymous_email').length  && formElement.find('#anonymous_email').val() != '') {
    // else if(formElement['anonymous_email']  && formElement['anonymous_email'].value != '') {
      var test = validateEmail(formElement.find('#anonymous_email').val());
      if(test == false) {
        liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'anonymous_email_valid_error'}).html('<?php echo $this->translate("* Please enter valid email address."); ?>').appendTo(scriptJquery('#anonymous_email-element'));
        flag=false;
        if(focusEl == '') {
          focusEl = 'anonymous_email';
        }
      } 
    }

    if(formElement.find('#pros').length  && formElement.find('#pros').val() == '') {
    // if(formElement['pros']  && formElement['pros'].value == '') {
      <?php if (Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereview.proncons', 1)): ?>
        liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'pros_error'}).html('<?php echo $this->translate("* Please complete this field - it is required."); ?>').appendTo(scriptJquery('#pros-element'));
        flag=false;
        if(focusEl == '') {
          focusEl = 'pros';
        }
      <?php endif; ?>
    } 
    else if(formElement.find('#pros').length  && formElement.find('#pros').val() != '') {
    // else if(formElement['pros'] && formElement['pros'].value != '') {
      var str = formElement.find('#pros').val();
      var length = str.replace(/\s+/g, '').length;
      if(length < 10) {
        var message = en4.core.language.translate('<?php echo $this->translate("* Please enter at least 10 characters (you entered %s characters).") ?>',length);
        liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'pros_length_error'}).html(message).appendTo(scriptJquery('#pros-element'));   
        flag=false;  
        if(focusEl == '') {
          focusEl = 'pros';
        }
      } 
    }

    if(formElement.find('#cons').length  && formElement.find('#cons').val() == '') {
    // if(formElement['cons']  && formElement['cons'].value == '') {
      <?php if (Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereview.proncons', 1)): ?>
        liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'cons_error'}).html('<?php echo $this->translate("* Please complete this field - it is required."); ?>').appendTo(scriptJquery('#cons-element'));
        flag=false;
        if(focusEl == '') {
          focusEl = 'cons';
        }      
      <?php endif; ?>
    } 
    else if(formElement.find('#cons').length  && formElement.find('#cons').val() != '') {
    // else if(formElement['cons'] && formElement['cons'].value != '') {
      var str = formElement.find('#cons').val();
      var length = str.replace(/\s+/g, '').length;
      if(length < 10) {
        var message = en4.core.language.translate('<?php echo $this->translate("* Please enter at least 10 characters (you entered %s characters).") ?>',length);
        liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'cons_length_error'}).html(message).appendTo(scriptJquery('#cons-element'));     
        flag=false;  
        if(focusEl == '') {
          focusEl = 'cons';
        }   
      }
    }

    if(formElement.find('#title').length  && formElement.find('#title').val() == '') {
    // if(formElement['title']  && formElement['title'].value == '') {
      liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'title_error'}).html('<?php echo $this->translate("* Please complete this field - it is required."); ?>').appendTo(scriptJquery('#title-element'));
      flag=false;     
      if(focusEl == '') {
        focusEl = 'title';
      }   
    } 
    else if(formElement.find('#title').length  && formElement.find('#title').val() != '') {
    // else if(formElement['title'] && formElement['title'].value != '') {
      var str = formElement.find('#title').val();
      var length = str.replace(/\s+/g, '').length;
      if(length < 10) {
        var message = en4.core.language.translate('<?php echo $this->translate("* Please enter at least 10 characters (you entered %s characters).") ?>',length);
        liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'title_length_error'}).html(message).appendTo(scriptJquery('#title-element'));
        flag=false;
        if(focusEl == '') {
          focusEl = 'title';
        }        
      }
    }

    <?php if (Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereview.summary', 1)): ?>
    if(formElement.find('#body').length  && formElement.find('#body').val() == '') {
      // if(formElement['body']  && formElement['body'].value == '') {
        liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'body_error'}).html('<?php echo $this->translate("* Please complete this field - it is required."); ?>').appendTo(scriptJquery('#body-element'));
        flag=false;  
        if(focusEl == '') {
          focusEl = 'body';
        }
      } 
      else if(formElement.find('#body').length  && formElement.find('#body').val() != '') {
        // else if(formElement['body'] && formElement['body'].value != '') {
        var str = formElement.find('#body').val();
        var length = str.replace(/\s+/g, '').length;
        if(length < 10) {
          var message = en4.core.language.translate('<?php echo $this->translate("* Please enter at least 10 characters (you entered %s characters).") ?>',length);
          liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'body_length_error'}).html(message).appendTo(scriptJquery('#body-element')); 
          flag=false; 
          if(focusEl == '') {
            focusEl = 'body';
          }       
        } 
      }
    <?php endif; ?>  
  
    if(formElement.find('#captcha-input').length  && formElement.find('#captcha-input').val() == '') {
    // if(formElement['captcha[input]']  && formElement['captcha[input]'].value == '') {
      liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'captcha_error'}).html("<?php echo $this->translate("* Please be sure that you've entered the same characters you see in the image."); ?>").appendTo(scriptJquery('#captcha-element'));
      flag = false; 
    } 

    if(flag == false) {
      if(scriptJquery( '#' + focusEl).length)
        scriptJquery( '#' + focusEl).focus();
      return false;
    }
    var url = '';
    var passData = '';
    var hasPosted = '<?php echo $this->hasPosted ?>';
    if(type == 'create') {
      url = '<?php echo $this->url(array('action' => 'create', 'listing_id' => $this->listing_id), "sitereview_user_general_listtype_$this->listingtype_id"); ?>';
      passData = scriptJquery("#sitereview_create").serialize();
    } else if(type == 'update') {
      url = '<?php echo $this->url(array('action' => 'update', 'listing_id' => $this->listing_id), "sitereview_user_general_listtype_$this->listingtype_id"); ?>';
      passData = scriptJquery("#sitereview_update").serialize();
    }


    if(flag == true) {
      //scriptJquery('#background-image').css( 'display', 'block' );
      var formSubmitElement = formObject.find('#submit-wrapper').html();
      formObject.find('#submit-wrapper').html(scriptJquery('#background-image').html()); 
      var request = scriptJquery.ajax({ 
        dataType:'json',
        url :  url + '/review_id/' + review_id,
        method : 'post',
        data: passData,

        //responseTree, responseElements, responseHTML, responseJavaScript
        success : function(responseJSON) {
          var viewer_id = '<?php echo $this->viewer_id; ?>';
          var captcha = '<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereview.captcha', 1); ?>';
          if(responseJSON && responseJSON.captchaError == 1 && viewer_id == 0 && captcha == 1) {
            liElement = scriptJquery.crtEle('span', {'class':'review_error', 'id' :'body_length_error'}).html("<?php echo $this->translate("* Please be sure that you've entered the same characters you see in the image."); ?>").appendTo(scriptJquery('#captcha-element'));
            formObject.find('#submit-wrapper').html(formSubmitElement);
            if(scriptJquery('#background-image').length)   
              scriptJquery('#background-image').css( 'display', 'none' ); 
            return;
          }

          formObject.html("");
          if(!hasPosted && scriptJquery('#review-my-rating').length)                                                                        
            scriptJquery('#review-my-rating').css( 'display', 'none' );

          scriptJquery('#thankYou').css( 'display', "none" );

          if(viewer_id != 0 && scriptJquery('#go_to_review').length)                                                                        
            scriptJquery('#go_to_review').html( '<a href='+responseJSON.review_href+'><?php echo $this->translate("Go to your Review") ; ?></a>');        
          Smoothbox.open(scriptJquery('#thankYou').html());
          formElement.attr('style','display:none');
          if(scriptJquery('#background-image').length)
            scriptJquery('#background-image').css( 'display', 'none' );
        }
      });
      // request.send(currentValues);
    }  
    return false;
  }

  function validateEmail(email) { 
    if(email != '') {
      var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
      return filter.test(email);
    } else {
      return true;
    }
  }  

  function showForm() {

    if(scriptJquery('#sitereview_create').length) {
      scriptJquery('#sitereview_create').css( 'display', 'block' );
      location.hash = 'sitereview_create';
      showRating(scriptJquery('#sitereview_create'), scriptJquery('#overall_rating'), scriptJquery('#rating-box'));
    }
    if(scriptJquery('#sitereview_update').length) {
      location.hash = 'sitereview_update';
      scriptJquery('#sitereview_update').css( 'display', 'block' );
      if(scriptJquery('#sitereview_update').find('#body'))
        scriptJquery('#sitereview_update').find('#body').focus();
      showRating(scriptJquery('#sitereview_update'), scriptJquery('#overall_my_rating'), scriptJquery('#rating-my-edit-box'));

    }
    return false;
  }

</script>