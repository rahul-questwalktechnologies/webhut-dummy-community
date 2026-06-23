<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formCreateReview.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headLink()
        ->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_rating.css');
?>

<script type="text/javascript">

    function doRating(element_id, ratingparam_id, classstar) {

    scriptJquery( '#' + element_id + '_' + ratingparam_id).parent().parent().attr('class','sr-us-box rating-box '+classstar);
    // scriptJquery( '#' + element_id + '_' + ratingparam_id).parent().parent().className= 'sr-us-box rating-box ' + classstar;
    scriptJquery('#review_rate_' + ratingparam_id).val(scriptJquery( '#' + element_id + '_' + ratingparam_id).parent().attr('id'));
  }

  function doDefaultRating(element_id, ratingparam_id, classstar) {
    scriptJquery( '#' + element_id + '_' + ratingparam_id).parent().parent().attr('class','siteevent_ug_rating '+classstar);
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
            <ul id= 'rate_0' class='siteevent_ug_rating <?php echo $rating_value; ?>'>
                <li id="1" class="rate one"><a href="javascript:void(0);" onclick="doDefaultRating('star_1', '0', 'onestar');" title="<?php echo $this->translate("%s Star", 1); ?>"   id="star_1_0">1</a></li>
                <li id="2" class="rate two"><a href="javascript:void(0);"  onclick="doDefaultRating('star_2', '0', 'twostar');" title="<?php echo $this->translate("%s Star", 2); ?>"   id="star_2_0">2</a></li>
                <li id="3" class="rate three"><a href="javascript:void(0);"  onclick="doDefaultRating('star_3', '0', 'threestar');" title="<?php echo $this->translate("%s Star", 3); ?>" id="star_3_0">3</a></li>
                <li id="4" class="rate four"><a href="javascript:void(0);"  onclick="doDefaultRating('star_4', '0', 'fourstar');" title="<?php echo $this->translate("%s Star", 4); ?>"   id="star_4_0">4</a></li>
                <li id="5" class="rate five"><a href="javascript:void(0);"  onclick="doDefaultRating('star_5', '0', 'fivestar');" title="<?php echo $this->translate("%s Star", 5); ?>"  id="star_5_0">5</a></li>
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
                            <li id="1" class="rate one"><a href="javascript:void(0);" onclick="doRating('star_1', '<?php echo $reviewcat->ratingparam_id; ?>', 'onestar-box');" id="star_1_<?php echo $reviewcat->ratingparam_id; ?>" title="<?php echo $this->translate('%s Star', '1'); ?>">1</a></li>
                            <li id="2" class="rate two"><a href="javascript:void(0);" onclick="doRating('star_2', '<?php echo $reviewcat->ratingparam_id; ?>', 'twostar-box');" id="star_2_<?php echo $reviewcat->ratingparam_id; ?>" title="<?php echo $this->translate('%s Star', '2'); ?>">2</a></li>
                            <li id="3" class="rate three"><a href="javascript:void(0);"  onclick="doRating('star_3', '<?php echo $reviewcat->ratingparam_id; ?>', 'threestar-box');" id="star_3_<?php echo $reviewcat->ratingparam_id; ?>" title="<?php echo $this->translate('%s Star', '3'); ?>">3</a></li>
                            <li id="4" class="rate four"><a href="javascript:void(0);"  onclick="doRating('star_4', '<?php echo $reviewcat->ratingparam_id; ?>', 'fourstar-box');" id="star_4_<?php echo $reviewcat->ratingparam_id; ?>" title="<?php echo $this->translate('%s Star', '4'); ?>">4</a></li>
                            <li id="5" class="rate five"><a href="javascript:void(0);"  onclick="doRating('star_5', '<?php echo $reviewcat->ratingparam_id; ?>', 'fivestar-box');" id="star_5_<?php echo $reviewcat->ratingparam_id; ?>" title="<?php echo $this->translate('%s Star', '5'); ?>">5</a></li>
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
    <div class="siteevent_reply_thankyou_msg o_hidden">
        <?php if (empty($this->hasPosted)): ?>
            <?php if (!empty($this->viewer_id)): ?>
                <h4><i class="siteevent_icon_tick siteevent_icon mright5"></i><?php echo $this->translate("Thank You, %s!", $title); ?></h4>
            <?php else: ?>
                <h4><i class="siteevent_icon_tick siteevent_icon mright5"></i><?php echo $this->translate("Thank You!"); ?></h4>
            <?php endif; ?>
            <?php echo $this->translate("Your Review on %s has been successfully submitted.", $this->siteevent->gettitle()); ?>
            <?php if (empty($this->viewer_id)): ?>
                <p><?php echo $this->translate("The site administrator will act on your review and you will receive an email correspondingly."); ?></p>
            <?php endif; ?>
        <?php else: ?>
            <?php if (!empty($this->viewer_id)): ?>
                <h4><i class="siteevent_icon_tick siteevent_icon mright5"></i><?php echo $this->translate("Thank You, %s!", $title); ?></h4>
            <?php else: ?>
                <h4><i class="siteevent_icon_tick siteevent_icon mright5"></i><?php echo $this->translate("Thank You!"); ?></h4>
            <?php endif; ?>
            <?php echo $this->translate("Your Review on %s has been successfully updated.", $this->siteevent->gettitle()); ?>
        <?php endif; ?>
        <ul class="mtop10 siteevent_reply_thankyou_msg_links clr o_hidden">
            <?php if ($this->viewer_id): ?>
                <li id="go_to_review"></li>
            <?php endif; ?>
            <li>
                <a href='<?php echo $this->url(array('event_id' => $this->siteevent->event_id, 'occurrence_id' => $this->occurrence_id, 'slug' => $this->siteevent->getSlug()), "siteevent_entry_view", true) ?>'><?php echo $this->translate("Go to the event %s", $this->siteevent->gettitle()); ?></a>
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
        if (review_has_posted == 0) {
            showRating(scriptJquery('#siteevent_create'), scriptJquery('#overall_rating'), scriptJquery('#rating-box'));
        } else {
            showRating(scriptJquery('#siteevent_update'), scriptJquery('#overall_my_rating'), scriptJquery('#rating-my-edit-box'));
        }
    });

    function showRating(formObject, overallratingid, ratingsmallbox) {

        if (formObject && formObject.find('#pros-wrapper').length) {
            var divRatingId = overallratingid;
            divRatingId.insertBefore(formObject.find('#pros-wrapper'));
            var divRatingbox = ratingsmallbox;
            divRatingbox.insertBefore(formObject.find('#pros-wrapper'));
        } else if (formObject && formObject.find('#title-wrapper').length) {
            var divRatingId = overallratingid;
            divRatingId.insertBefore(formObject.find('#title-wrapper'));
            var divRatingbox = ratingsmallbox;
            divRatingbox.insertBefore(formObject.find('#title-wrapper'));
        } else if (formObject && formObject.find('#body-wrapper').length) {
            var divRatingId = overallratingid;
            divRatingId.insertBefore(formObject.find('#body-wrapper'));
            var divRatingbox = ratingsmallbox;
            divRatingbox.insertBefore(formObject.find('#body-wrapper'));
        }

        if (overallratingid)
            overallratingid.attr('style','display:block');

        if (ratingsmallbox)
            ratingsmallbox.attr('style','display:block');

    }

    var getImageDiv = scriptJquery('#background-image');
    if (scriptJquery('#submit-wrapper').length) {
        getImageDiv.appendTo(scriptJquery('#submit-wrapper'));
    }

    function closeThankYou() {
        Smoothbox.close();
        window.location.href = '<?php echo $this->url(array('event_id' => $this->siteevent->event_id, 'occurrence_id' => $this->occurrence_id, 'slug' => $this->siteevent->getSlug(), 'tab' => Engine_Api::_()->siteevent()->existWidget('siteevent_reviews', 0)), "siteevent_entry_view", true) ?>';
    }

    function submitForm(review_id, formObject, type) {
        var flag = true;
        formElement = formObject;
        var focusEl = '';
        // currentValues = formElement.serialize();
        currentValues = formElement.serializeArray().reduce(function(obj, item){
                obj[item.name] = item.value;
                return obj;
            }, {});
        if (scriptJquery('#overallrating_error').length)
            scriptJquery('#overallrating_error').remove();
        if (scriptJquery('#pros_error').length)
            scriptJquery('#pros_error').remove();
        if (scriptJquery('#cons_error').length)
            scriptJquery('#cons_error').remove();
        if (scriptJquery('#pros_length_error').length)
            scriptJquery('#pros_length_error').remove();
        if (scriptJquery('#cons_length_error').length)
            scriptJquery('#cons_length_error').remove();
        if (scriptJquery('#title_error').length)
            scriptJquery('#title_error').remove();
        if (scriptJquery('#title_length_error').length)
            scriptJquery('#title_length_error').remove();
        if (scriptJquery('#body_error').length)
            scriptJquery('#body_error').remove();
        if (scriptJquery('#body_length_error').length)
            scriptJquery('#body_length_error').remove();
        if (scriptJquery('#captcha_error').length)
            scriptJquery('#captcha_error').remove();
    if(scriptJquery('#siteevent_create').length) {
        scriptJquery('#siteevent_create').find('.form-elements').find('title-wrapper').nextAll().each (function (key,element) { 
                if(scriptJquery('#field_error_' + key).length)
                    scriptJquery('#field_error_' + key).remove();
        if(scriptJquery(element).find('.form-label').find('.required') && scriptJquery(element).find('.form-element').find('.field_container') && scriptJquery(element).find('.form-element').find('.field_container').val() == '') {
                   liElement = scriptJquery.crtEle('span', {'html':'<?php echo $this->translate("* Please complete this field - it is required."); ?>', 'class':'review_error', 'id':'field_error_' + key}).appendTo(scriptJquery(element).find('.form-element'));
                   flag = false;
               
        }   
       });
    }
        if(formElement.find('#review_rate_0').length  && formElement.find('#review_rate_0').val() == 0 ) {
            liElement = scriptJquery.crtEle('span', {'html': '<?php echo $this->translate("* Please complete this field - it is required."); ?>', 'class': 'review_error', 'id': 'overallrating_error'}).appendTo(scriptJquery('#overall_rating-element'));
            flag = false;
        }
        if(formElement.find('#pros').length  && formElement.find('#pros').val() == '' ) {
<?php if (Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.proncons', 1)): ?>
                liElement = scriptJquery.crtEle('span', {'html': '<?php echo $this->translate("* Please complete this field - it is required."); ?>', 'class': 'review_error', 'id': 'pros_error'}).appendTo(scriptJquery('#pros-element'));
                flag = false;
                if (focusEl == '') {
                    focusEl = 'pros';
                }
<?php endif; ?>
        }
        else if(formElement.find('#pros').length  && formElement.find('#pros').val() != '' ) {
            var str = formElement.find('#pros').val();
            var length = str.replace(/\s+/g, '').length;
            if (length < 10) {
                var message = en4.core.language.translate('<?php echo $this->translate("* Please enter at least 10 characters (you entered %s characters).") ?>', length);
                liElement = scriptJquery.crtEle('span', {'html': message, 'class': 'review_error', 'id': 'pros_length_error'}).appendTo(scriptJquery('#pros-element'));
                flag = false;
                if (focusEl == '') {
                    focusEl = 'pros';
                }
            }
        }

            if(formElement.find('#cons').length  && formElement.find('#cons').val() == '' ) {
<?php if (Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.proncons', 1)): ?>
                liElement = scriptJquery.crtEle('span', {'html': '<?php echo $this->translate("* Please complete this field - it is required."); ?>', 'class': 'review_error', 'id': 'cons_error'}).appendTo(scriptJquery('#cons-element'));
                flag = false;
                if (focusEl == '') {
                    focusEl = 'cons';
                }
<?php endif; ?>
        }
        else 
        if(formElement.find('#cons').length  && formElement.find('#cons').val() != '' ) {
            var str = formElement.find('#cons').val();
            var length = str.replace(/\s+/g, '').length;
            if (length < 10) {
                var message = en4.core.language.translate('<?php echo $this->translate("* Please enter at least 10 characters (you entered %s characters).") ?>', length);
                liElement = scriptJquery.crtEle('span', {'html': message, 'class': 'review_error', 'id': 'cons_length_error'}).appendTo(scriptJquery('#cons-element'));
                flag = false;
                if (focusEl == '') {
                    focusEl = 'cons';
                }
            }
        }

        if(formElement.find('#title').length  && formElement.find('#title').val() == '' ) {
            liElement = scriptJquery.crtEle('span', {'html': '<?php echo $this->translate("* Please complete this field - it is required."); ?>', 'class': 'review_error', 'id': 'title_error'}).appendTo(scriptJquery('#title-element'));
            flag = false;
            if (focusEl == '') {
                focusEl = 'title';
            }
        }
        else if(formElement.find('#title').length  && formElement.find('#title').val() != '' ) {

            var str = formElement.find('#title').val();
            var length = str.replace(/\s+/g, '').length;
            if (length < 2) {
                var message = en4.core.language.translate('<?php echo $this->translate("* Please enter at least 2 characters (you entered %s characters).") ?>', length);
                liElement = scriptJquery.crtEle('span', {'html': message, 'class': 'review_error', 'id': 'title_length_error'}).appendTo(scriptJquery('#title-element'));
                flag = false;
                if (focusEl == '') {
                    focusEl = 'title';
                }
            }
        }

<?php if (Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.summary', 1)): ?>
            if(formElement.find('#body').length  && formElement.find('#body').val() == '' ) {
                liElement = scriptJquery.crtEle('span', {'html': '<?php echo $this->translate("* Please complete this field - it is required."); ?>', 'class': 'review_error', 'id': 'body_error'}).appendTo(scriptJquery('#body-element'));
                flag = false;
                if (focusEl == '') {
                    focusEl = 'body';
                }
            } else 
            if(formElement.find('#body').length  && formElement.find('#body').val() != '' ) {
                var str = formElement.find('#body').val();
                var length = str.replace(/\s+/g, '').length;
                if (length < 10) {
                    var message = en4.core.language.translate('<?php echo $this->translate("* Please enter at least 10 characters (you entered %s characters).") ?>', length);
                    liElement = scriptJquery.crtEle('span', {'html': message, 'class': 'review_error', 'id': 'body_length_error'}).appendTo(scriptJquery('#body-element'));
                    flag = false;
                    if (focusEl == '') {
                        focusEl = 'body';
                    }
                }
            }
<?php endif; ?>

        if(formElement.find('#captcha-input').length  && formElement.find('#captcha-input').val() == '' ) {
            liElement = scriptJquery.crtEle('span', {'html': "<?php echo $this->translate("* Please be sure that you've entered the same characters you see in the image."); ?>", 'class': 'review_error', 'id': 'captcha_error'}).appendTo(scriptJquery('#captcha-element'));
            flag = false;
        }

        if (flag == false) {
            if (scriptJquery('#'+focusEl).length)
                scriptJquery('#'+focusEl).focus();
            return false;
        }
        var url = '';
        var hasPosted = '<?php echo $this->hasPosted ?>';
        if (type == 'create') {
            url = '<?php echo $this->url(array('action' => 'create', 'event_id' => $this->event_id), "siteevent_user_general"); ?>';
        } else if (type == 'update') {
            url = '<?php echo $this->url(array('action' => 'update', 'event_id' => $this->event_id), "siteevent_user_general"); ?>';
        }

        if (flag == true) {
            //scriptJquery('#background-image').attr('style','display:block');
            var formSubmitElement = formObject.find('#submit-wrapper').html();
            formObject.find('#submit-wrapper').html(scriptJquery('#background-image').html());

            var request = scriptJquery.ajax({
                url: url + '/review_id/' + review_id,
                dataType:'json',
                method: 'post',
                data: currentValues,
                success: function(responseJSON) {
                    var viewer_id = '<?php echo $this->viewer_id; ?>';
                    var captcha = '<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.captcha', 1); ?>';
                    if (responseJSON && responseJSON.captchaError == 1 && viewer_id == 0 && captcha == 1) {
                        liElement = scriptJquery.crtEle('span', {'html': "<?php echo $this->translate("* Please be sure that you've entered the same characters you see in the image."); ?>", 'class': 'review_error', 'id': 'body_length_error'}).appendTo(scriptJquery('#captcha-element'));
                        formObject.find('#submit-wrapper').html(formSubmitElement);
                        if (scriptJquery('#background-image').length)
                            scriptJquery('#background-image').attr('style','display:none');
                        return;
                    }

                    formObject.html('');
                    if (!hasPosted && scriptJquery('#review-my-rating').length)
                        scriptJquery('#review-my-rating').attr('style','display:none');

                    scriptJquery('#thankYou').attr('style','display:none');

                    if (viewer_id != 0 && scriptJquery('#go_to_review').length)
                        scriptJquery('#go_to_review').html('<a href=' + responseJSON.review_href + '><?php echo $this->translate("Go to your Review"); ?></a>');
                    Smoothbox.open(scriptJquery('#thankYou').html());
                    formElement.attr('style','display:none');
                    if (scriptJquery('#background-image').length)
                        scriptJquery('#background-image').attr('style','display:none');
                }
            });
            // request.send(currentValues);
        }
        return false;
    }

    function validateEmail(email) {
        if (email != '') {
            var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
            return filter.test(email);
        } else {
            return true;
        }
    }

    function showForm() {

        if (scriptJquery('#siteevent_create').length) {
            scriptJquery('#siteevent_create').attr('style','display:block');
            location.hash = 'siteevent_create';
            showRating(scriptJquery('#siteevent_create'), scriptJquery('#overall_rating'), scriptJquery('#rating-box'));
        }
        if (scriptJquery('#siteevent_update').length) {
            location.hash = 'siteevent_update';
            scriptJquery('#siteevent_update').attr('style','display:block');
            showRating(scriptJquery('#siteevent_update'), scriptJquery('#overall_my_rating'), scriptJquery('#rating-my-edit-box'));
            // if (scriptJquery('#siteevent_update').find('#body').length)
                // scriptJquery('#siteevent_update').find('#body').focus();

        }
        return false;
    }

</script>