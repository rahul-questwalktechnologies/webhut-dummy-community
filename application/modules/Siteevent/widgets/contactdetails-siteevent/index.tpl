<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<div class="siteevent_side_widget siteevent_contact_details o_hidden">
    <?php if ($this->show_phone) : ?>    
        <?php if (empty($this->otherInfo->phone) && $this->viewer()->getIdentity() && $this->can_edit) : ?>
            <div class="siteevent_contect_field" onmouseover="displayImage('phone');" onmouseout="hideImage('phone');">
                <i title="<?php echo $this->translate('Phone'); ?>" class="siteevent_icon_strip siteevent_icon siteevent_icon_contact fleft"></i>
                <div class="siteevent_contect_det">        
                    <input type="text" name="phone" value="<?php if (empty($this->otherInfo->phone)): ?><?php echo $this->translate("Contact Number"); ?><?php else: ?><?php echo $this->otherInfo->phone ?><?php endif; ?>" id="phone" onblur="saveContactDetails('phone')" onclick="onFocus('phone')" />   
                    <div id="showPhoneNumber" style="display:none;"></div> 
                </div>  
                <?php if ($this->can_edit) : ?>	
                    <div class="edit_icon" id="phoneimage" style="display:none;" title="<?php echo $this->translate('edit'); ?>">
                        <a href="javascript:void(0);" onclick="onFocus('phone')"></a>
                    </div>	
                <?php endif; ?>
            </div>   
        <?php elseif (!empty($this->otherInfo->phone)) : ?>
            <div class="siteevent_contect_field" onmouseover="displayImage('phone');" onmouseout="hideImage('phone');">
                <i title="<?php echo $this->translate('Phone'); ?>" class="siteevent_icon_strip siteevent_icon siteevent_icon_contact fleft"></i>
                <div class="siteevent_contect_det">
                    <input type="text" name="phone" value="<?php echo $this->otherInfo->phone ?>" id="phone" onblur="saveContactDetails('phone')" style="display:none;" onclick="onFocus('phone')" />  
                    <div id="showPhoneNumber" style="display:block;"><?php echo $this->otherInfo->phone ?></div>     
                </div>
                <?php if ($this->can_edit) : ?>	
                    <div class="edit_icon" id="phoneimage" style="display:none;" title="<?php echo $this->translate('edit'); ?>">
                        <a href="javascript:void(0);" onclick="onFocus('phone')"></a>
                    </div>	
                <?php endif; ?>
            </div>
        <?php endif; ?>
    <?php endif; ?>

    <?php if ($this->show_email) : ?>   
        <?php if (empty($this->otherInfo->email) && $this->viewer()->getIdentity() && $this->can_edit) : ?>
            <div class="siteevent_contect_field" onmouseover="displayImage('email');" onmouseout="hideImage('email');">
                <i title="<?php echo $this->translate('E-mail'); ?>" class="siteevent_icon_strip siteevent_icon siteevent_icon_mail fleft"></i>
                <div class="siteevent_contect_det">
                    <input type="text" name="email" value="<?php if (empty($this->otherInfo->email)): ?><?php echo $this->translate("Email ID"); ?><?php else: ?><?php echo $this->otherInfo->email ?><?php endif; ?>" id="email" onblur="saveContactDetails('email')" onclick="onFocus('email')" />
                    <div id="showEmailAddress" style="display:none;"></div>
                </div>
                <?php if ($this->can_edit) : ?>
                    <div id="showerrormessage" style="display:none;" class="siteevent_contect_error">  </div> 
                    <div class="edit_icon" id="emailimage" style="display:none;" title="<?php echo $this->translate('edit'); ?>">
                        <a href="javascript:void(0);" onclick="onFocus('email')"></a>
                    </div>  
                <?php endif; ?>
            </div>
        <?php elseif (!empty($this->otherInfo->email)) : ?>
            <div class="siteevent_contect_field" onmouseover="displayImage('email');" onmouseout="hideImage('email');">
                <i title="<?php echo $this->translate('E-mail'); ?>" class="siteevent_icon_strip siteevent_icon siteevent_icon_mail fleft"></i>
                <div class="siteevent_contect_det">
                    <input type="text" name="email" value="<?php echo $this->otherInfo->email ?>" id="email" onblur="saveContactDetails('email')"  style="display:none;" onclick="onFocus('email')" />
                    <div id="showEmailAddress">       
                        <a href='mailto:<?php echo $this->otherInfo->email ?>'><?php echo $this->translate('Email Me') ?></a>
                    </div>
                </div>        
                <?php if ($this->can_edit) : ?>
                    <div id="showerrormessage" style="display:none;" class="siteevent_contect_error">  </div> 
                    <div class="edit_icon" id="emailimage" style="display:none;" title="<?php echo $this->translate('edit'); ?>">
                        <a href="javascript:void(0);" onclick="onFocus('email')"></a>
                    </div>  
                <?php endif; ?>
            </div>
        <?php endif; ?>
    <?php endif; ?>

    <?php if ($this->show_website) : ?>    
        <?php if (empty($this->otherInfo->website) && $this->viewer()->getIdentity() && $this->can_edit) : ?>
            <div class="siteevent_contect_field" onmouseover="displayImage('website');" onmouseout="hideImage('website');">
                <i title="<?php echo $this->translate('Website'); ?>" class="siteevent_icon_strip siteevent_icon siteevent_icon_web fleft"></i>
                <div class="siteevent_contect_det">          
                    <input type="text" name="website" value="<?php if (empty($this->otherInfo->website)): ?><?php echo $this->translate("Website"); ?><?php else: ?><?php echo $this->otherInfo->website ?><?php endif; ?>" id="website" onblur="saveContactDetails('website')" onclick="onFocus('website')" />        
                    <div id="showWebsite" style="display:none;"></div>
                </div>
                <?php if ($this->can_edit) : ?>
                    <div class="edit_icon" id="websiteimage" style="display:none;" title="<?php echo $this->translate('edit'); ?>">
                        <a href="javascript:void(0);" onclick="onFocus('website')"></a>
                    </div>
                <?php endif; ?>
            </div>
        <?php elseif (!empty($this->otherInfo->website)) : ?>
            <div class="siteevent_contect_field" onmouseover="displayImage('website');" onmouseout="hideImage('website');">
                <i title="<?php echo $this->translate('Website'); ?>" class="siteevent_icon_strip siteevent_icon siteevent_icon_web fleft"></i>
                <div class="siteevent_contect_det">
                    <input type="text" name="website" value="<?php echo $this->otherInfo->website ?>" id="website" onblur="saveContactDetails('website')"  style="display:none;" onclick="onFocus('website')" />          
                    <div id="showWebsite">   
                        <?php if (strstr($this->otherInfo->website, 'http://') || strstr($this->otherInfo->website, 'https://')): ?>
                            <a href='<?php echo $this->otherInfo->website ?>' target="_blank" title='<?php echo $this->otherInfo->website ?>' ><?php echo $this->translate(''); ?> <?php echo $this->translate('Visit Website') ?></a>
                        <?php else: ?>
                            <a href='http://<?php echo $this->otherInfo->website ?>' target="_blank" title='<?php echo $this->otherInfo->website ?>' ><?php echo $this->translate(''); ?> <?php echo $this->translate('Visit Website') ?></a>
                        <?php endif; ?>
                    </div>
                </div>
                <?php if ($this->can_edit) : ?>
                    <div class="edit_icon" id="websiteimage" style="display:none;" title="<?php echo $this->translate('edit'); ?>">
                        <a href="javascript:void(0);" onclick="onFocus('website')"></a>
                    </div>
                <?php endif; ?>
            </div>
        <?php endif; ?>    
    <?php endif; ?>
</div>
<script type="text/javascript">

        function displayImage(showimage) {
            if (showimage == 'phone') {
                if (scriptJquery('#phoneimage').length)
                    scriptJquery('#phoneimage').attr('style','display:block');
            }
            else if (showimage == 'email') {
                if (scriptJquery('#emailimage').length)
                    scriptJquery('#emailimage').attr('style','display:block');
            }
            else if (showimage == 'website') {
                if (scriptJquery('#websiteimage').length)
                    scriptJquery('#websiteimage').attr('style','display:block');
            }
        }

        function hideImage(hideImage) {
            if (hideImage == 'phone') {
                if (scriptJquery('#phoneimage').length)
                    scriptJquery('#phoneimage').attr('style','display:none');
            }
            else if (hideImage == 'email') {
                if (scriptJquery('#emailimage').length)
                    scriptJquery('#emailimage').attr('style','display:none');
            }
            else if (hideImage == 'website') {
                if (scriptJquery('#websiteimage').length)
                    scriptJquery('#websiteimage').attr('style','display:none');
            }
        }

        function onFocus(focusid) {
            if (focusid == 'phone') {
                if (scriptJquery('#showPhoneNumber').length)
                    scriptJquery('#showPhoneNumber').attr('style','display:none');
                if (scriptJquery('#phone').length) {
                    if (scriptJquery('#phone').val() == '<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>') {
                        scriptJquery('#phone').val("");
                    }
                    scriptJquery('#phone').attr('style','display:block');
                    scriptJquery('#phone').focus();
                }
            }
            else if (focusid == 'email') {
                if (scriptJquery('#email').length) {
                    if (scriptJquery('#email').val() == '<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>') {
                        scriptJquery('#email').val("");
                    }
                    scriptJquery('#email').attr('style','display:block');
                    scriptJquery('#email').focus();
                }
                if (scriptJquery('#showEmailAddress').length)
                    scriptJquery('#showEmailAddress').attr('style','display:none');
            }
            else if (focusid == 'website') {
                if (scriptJquery('#website').length) {
                    if (scriptJquery('#website').val() == '<?php echo $this->string()->escapeJavascript($this->translate("Website")) ?>') {
                        scriptJquery('#website').val("");
                    }
                    scriptJquery('#website').attr('style','display:block');
                    scriptJquery('#website').focus();
                }
                if (scriptJquery('#showWebsite').length)
                    scriptJquery('#showWebsite').attr('style','display:none');
            }
        }

        function validateEmail(email) {
            if (email != '') {
                var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
                return filter.test(email);
            } else {
                return true;
            }
        }

        function saveContactDetails(blurid) {
            if (blurid == 'phone') {
                if (scriptJquery('#phoneimage').length)
                    scriptJquery('#phoneimage').src = "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Siteevent/externals/images/edit.png";
            }
            else if (blurid == 'email') {
                if (validateEmail(scriptJquery('#email').val())) {
                    if (scriptJquery('#emailimage').length)
                        scriptJquery('#emailimage').attr("src" , "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Siteevent/externals/images/edit.png");
                } else {
                    if (scriptJquery('#showerrormessage').length) {
                        scriptJquery('#showerrormessage').attr('style','display:block');
                        scriptJquery('#showerrormessage').html('<?php echo $this->string()->escapeJavascript($this->translate("Please enter a valid email address.")) ?>');
                    }
                    return false;
                }
            }
            else if (blurid == 'website') {
                if (scriptJquery('#websiteimage').length) {
                    scriptJquery('#websiteimage').attr("src" , "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Siteevent/externals/images/edit.png");
                }
            }

            if (scriptJquery('#phone').length) {
                var phone = scriptJquery('#phone').val();
                if (scriptJquery('#phone').val() == '') {
                    scriptJquery('#phone').val('<?php echo $this->string()->escapeJavascript($this->translate("Contact Number"))) ?>';
                }

                if (phone == '<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>') {
                    phone = "";
                }
            }
            if (scriptJquery('#email').length) {
                var email = scriptJquery('#email').val();
                if (scriptJquery('#email').val() == '') {
                    scriptJquery('#email').val('<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>');
                }

                if (email == '<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>') {
                    email = "";
                }
            }

            if (scriptJquery('#website').length) {
                var website = scriptJquery('#website').val();
                if (scriptJquery('#website').val() == '') {
                    scriptJquery('#website').val('<?php echo $this->string()->escapeJavascript($this->translate("Website")) ?>');
                }

                if (website == '<?php echo $this->string()->escapeJavascript($this->translate("Website")) ?>') {
                    website = "";
                }
            }

            en4.core.request.send(scriptJquery.ajax({
                url: '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'dashboard', 'action' => 'contact'), 'default', true) ?>',
                dataType:'html',
                data: {
                    format: 'html',
                    phone: phone,
                    email: email,
                    website: website,
                    event_id: '<?php echo $this->siteevent->event_id ?>',
                    isajax: 1
                },
                success: function(responseHTML) {

                    if (blurid == 'phone') {
                        if (scriptJquery('#showPhoneNumber').length) {
                            scriptJquery('#showPhoneNumber').attr('style','display:block');
                            scriptJquery('#showPhoneNumber').html(phone);
                        }
                        if (scriptJquery('#phone').length && phone != '')
                            scriptJquery('#phone').attr('style','display:none');
                        if (scriptJquery('#phoneimage').length)
                            scriptJquery('#phoneimage').attr('style','display:none');

                    }
                    else if (blurid == 'email') {
                        if (scriptJquery('#showEmailAddress').length) {
                            scriptJquery('#showEmailAddress').attr('style','display:block');
                            scriptJquery('#showEmailAddress').html('<a href="mailto:' + scriptJquery('#email').value + '">' + '<?php echo $this->string()->escapeJavascript($this->translate("Email Me")) ?>' + '</a>');
                        }
                        if (scriptJquery('#email').length && email != '')
                            scriptJquery('#email').attr('style','display:none');
                        if (scriptJquery('#showerrormessage').length)
                            scriptJquery('#showerrormessage').attr('style','display:none');
                        if (scriptJquery('#emailimage').length)
                            scriptJquery('#emailimage').attr('style','display:none');
                    } else if (blurid == 'website') {
                        if (scriptJquery('#showWebsite').length) {
                            scriptJquery('#showWebsite').attr('style','display:block');
                            var str = website;
                            var splitFromHttp = str.split("http://");
                            var splitFromHttps = str.split("https://");
                            if (typeof splitFromHttp != 'undefined' && splitFromHttp[0] == '') {
                                scriptJquery('#showWebsite').html('<a href="http://' + splitFromHttp[1] + '" target="_blank" title="' + website + '">' + '<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>' + '</a>');
                            }
                            else if (typeof splitFromHttps != 'undefined' && splitFromHttps[0] == '') {
                                scriptJquery('#showWebsite').html('<a href="https://' + splitFromHttps[1] + '" target="_blank" title="' + website + '">' + '<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>' + '</a>');
                            }
                            else {
                                scriptJquery('#showWebsite').html( '<a href="http://' + str + '" target="_blank" title="' + website + '">' + '<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>' + '</a>');
                            }
                        }
                        if (scriptJquery('#website').length && website != '')
                            scriptJquery('#website').attr('style','display:none');
                        if (scriptJquery('#websiteimage').length)
                            scriptJquery('#websiteimage').attr('style','display:none');
                    }
                }
            }));
        }
</script>  