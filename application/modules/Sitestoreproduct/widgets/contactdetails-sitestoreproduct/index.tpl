<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
<div class="sitestore_profile_contect_details sr_sitestoreproduct_side_widget">
  <?php if ($this->show_phone && isset($this->options_create['phone']) && $this->options_create['phone'] == 'Phone') : ?>    
    <?php if (empty($this->sitestoreProductOtherInfo->phone) && $this->viewer()->getIdentity() && $this->can_edit) : ?>
      <div class="sitestore_contect_field" onmouseover="displayImage('phone');" onmouseout="hideImage('phone');">
        <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/icons/mobile.png" alt="Phone" />
        <div class="sitestore_contect_det">        
          <input type="text" name="phone" value="<?php if(empty($this->sitestoreProductOtherInfo->phone)): ?><?php echo $this->translate("Contact Number");?><?php else:?><?php echo $this->sitestoreProductOtherInfo->phone ?><?php endif;?>" id="phone" onblur="saveContactDetails('phone')" onclick="onFocus('phone')" />   
          <div id="showPhoneNumber" style="display:none;"></div> 
        </div>  
        <?php if ($this->can_edit) : ?>	
          <div class="edit_icon" id="phoneimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
            <a href="javascript:void(0);" onclick="onFocus('phone')"></a>
          </div>	
        <?php endif; ?>
      </div>   
    <?php elseif (!empty($this->sitestoreProductOtherInfo->phone)) : ?>
      <div class="sitestore_contect_field" onmouseover="displayImage('phone');" onmouseout="hideImage('phone');">
        <img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestore/externals/images/icons/mobile.png" alt="Phone" />
        <div class="sitestore_contect_det">
          <input type="text" name="phone" value="<?php echo $this->sitestoreProductOtherInfo->phone ?>" id="phone" onblur="saveContactDetails('phone')" style="display:none;" onclick="onFocus('phone')" />  
          <div id="showPhoneNumber" style="display:block;"><?php echo $this->sitestoreProductOtherInfo->phone ?></div>     
        </div>
        <?php if ($this->can_edit) : ?>	
          <div class="edit_icon" id="phoneimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
            <a href="javascript:void(0);" onclick="onFocus('phone')"></a>
          </div>	
        <?php endif; ?>
      </div>
    <?php endif; ?>
  <?php endif; ?>

  <?php if ($this->show_email && isset($this->options_create['email']) && $this->options_create['email'] == 'Email') : ?>   
    <?php if (empty($this->sitestoreProductOtherInfo->email) && $this->viewer()->getIdentity() && $this->can_edit) : ?>
      <div class="sitestore_contect_field" onmouseover="displayImage('email');" onmouseout="hideImage('email');">
        <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/invite.png" alt="E-mail" />
        <div class="sitestore_contect_det">
          <input type="text" name="email" value="<?php if(empty($this->sitestoreProductOtherInfo->email)): ?><?php echo $this->translate("Email ID");?><?php else:?><?php echo $this->sitestoreProductOtherInfo->email ?><?php endif;?>" id="email" onblur="saveContactDetails('email')" onclick="onFocus('email')" />
          <div id="showEmailAddress" style="display:none;"></div>
        </div>
        <?php if ($this->can_edit) : ?>
          <div id="showerrormessage" style="display:none;" class="sitestore_contect_error">  </div> 
          <div class="edit_icon" id="emailimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
            <a href="javascript:void(0);" onclick="onFocus('email')"></a>
          </div>  
        <?php endif; ?>
      </div>
    <?php elseif (!empty($this->sitestoreProductOtherInfo->email)) : ?>
      <div class="sitestore_contect_field" onmouseover="displayImage('email');" onmouseout="hideImage('email');">
        <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/invite.png" alt="E-mail" />
        <div class="sitestore_contect_det">
          <input type="text" name="email" value="<?php echo $this->sitestoreProductOtherInfo->email ?>" id="email" onblur="saveContactDetails('email')"  style="display:none;" onclick="onFocus('email')" />
          <div id="showEmailAddress">       
            <a href='mailto:<?php echo $this->sitestoreProductOtherInfo->email ?>'><?php echo $this->translate('Email Me') ?></a>
          </div>
        </div>        
        <?php if ($this->can_edit) : ?>
          <div id="showerrormessage" style="display:none;" class="sitestore_contect_error">  </div> 
          <div class="edit_icon" id="emailimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
            <a href="javascript:void(0);" onclick="onFocus('email')"></a>
          </div>  
        <?php endif; ?>
      </div>
    <?php endif; ?>
  <?php endif; ?>

  <?php if ($this->show_website && isset($this->options_create['website']) && $this->options_create['website'] == 'Website') : ?>    
    <?php if (empty($this->sitestoreProductOtherInfo->website) && $this->viewer()->getIdentity() && $this->can_edit) : ?>
      <div class="sitestore_contect_field" onmouseover="displayImage('website');" onmouseout="hideImage('website');">
        <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/icons/web.png" alt="Website" />
        <div class="sitestore_contect_det">          
          <input type="text" name="website" value="<?php if(empty($this->sitestoreProductOtherInfo->website)): ?><?php echo $this->translate("Website");?><?php else:?><?php echo $this->sitestoreProductOtherInfo->website ?><?php endif;?>" id="website" onblur="saveContactDetails('website')" onclick="onFocus('website')" />        
          <div id="showWebsite" style="display:none;"></div>
        </div>
        <?php if ($this->can_edit) : ?>
          <div class="edit_icon" id="websiteimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
            <a href="javascript:void(0);" onclick="onFocus('website')"></a>
          </div>
        <?php endif; ?>
      </div>
    <?php elseif (!empty($this->sitestoreProductOtherInfo->website) ) : ?>
      <div class="sitestore_contect_field" onmouseover="displayImage('website');" onmouseout="hideImage('website');">
        <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/icons/web.png" alt="Website" />
        <div class="sitestore_contect_det">
          <input type="text" name="website" value="<?php echo $this->sitestoreProductOtherInfo->website ?>" id="website" onblur="saveContactDetails('website')"  style="display:none;" onclick="onFocus('website')" />          
          <div id="showWebsite">   
            <?php if (strstr($this->sitestoreProductOtherInfo->website, 'http://') || strstr($this->sitestoreProductOtherInfo->website, 'https://')): ?>
              <a href='<?php echo $this->sitestoreProductOtherInfo->website ?>' target="_blank" title='<?php echo $this->sitestoreProductOtherInfo->website ?>' ><?php echo $this->translate(''); ?> <?php echo $this->translate('Visit Website') ?></a>
            <?php else: ?>
              <a href='http://<?php echo $this->sitestoreProductOtherInfo->website ?>' target="_blank" title='<?php echo $this->sitestoreProductOtherInfo->website ?>' ><?php echo $this->translate(''); ?> <?php echo $this->translate('Visit Website') ?></a>
            <?php endif; ?>
          </div>
        </div>
        <?php if ($this->can_edit) : ?>
          <div class="edit_icon" id="websiteimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
            <a href="javascript:void(0);" onclick="onFocus('website')"></a>
          </div>
        <?php endif; ?>
      </div>
    <?php endif; ?>    
  <?php endif;?>
</div>
<script type="text/javascript">
 
  function displayImage(showimage) {
      
    if(showimage == 'phone') {
      if(scriptJquery('#phoneimage').length)
        scriptJquery('#phoneimage').css( 'display', 'block' );      
    } 
    else if(showimage == 'email') {
      if(scriptJquery('#emailimage').length)
        scriptJquery('#emailimage').css( 'display', 'block' );
    } 
    else if(showimage == 'website') {
      if(scriptJquery('#websiteimage').length)
        scriptJquery('#websiteimage').css( 'display', 'block' );
    }
  }
  
  function hideImage(hideImage) {
    if(hideImage == 'phone') {
      if(scriptJquery('#phoneimage').length)
        scriptJquery('#phoneimage').css( 'display', 'none' );
    } 
    else if(hideImage == 'email') {
      if(scriptJquery('#emailimage').length)
        scriptJquery('#emailimage').css( 'display', 'none' );
    } 
    else if(hideImage == 'website') {
      if(scriptJquery('#websiteimage').length)
        scriptJquery('#websiteimage').css( 'display', 'none' );
    }
  }
  
  function onFocus(focusid){
    if(focusid == 'phone') {  
      if(scriptJquery('#showPhoneNumber').length)
        scriptJquery('#showPhoneNumber').css( 'display', 'none' );
      if(scriptJquery('#phone').length) {
        if(scriptJquery('#phone').val() == '<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>') {
          scriptJquery('#phone').val("");
        }
        scriptJquery('#phone').css( 'display', 'block' );
        scriptJquery('#phone').focus();
      }
    }
    else if(focusid == 'email') {
      if(scriptJquery('#email').length) {
        if(scriptJquery('#email').val() == '<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>') {
          scriptJquery('#email').val("");
        }
        scriptJquery('#email').css( 'display', 'block' );
        scriptJquery('#email').focus();  
      }
      if(scriptJquery('#showEmailAddress').length)
        scriptJquery('#showEmailAddress').css( 'display', 'none' );
    }
    else if(focusid == 'website') {
      if(scriptJquery('#website').length) {
        if(scriptJquery('#website').val() == '<?php echo $this->string()->escapeJavascript($this->translate("Website")) ?>') {
          scriptJquery('#website').val("");
        }
        scriptJquery('#website').css( 'display', 'block' );
        scriptJquery('#website').focus();  
      }
      if(scriptJquery('#showWebsite').length)
        scriptJquery('#showWebsite').css( 'display', 'none' );      
    }
  }
  
  function validateEmail(email) { 
    if(email != '') {
      var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
      return filter.test(email);
    } else {
      return true;
    }
  }  

  function saveContactDetails(blurid) {
    if(blurid == 'phone') {     
      if(scriptJquery('#phoneimage').length)
        scriptJquery('#phoneimage').attr("scr", "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/edit.png");
    } 
    else if(blurid == 'email') {     
      if(validateEmail(scriptJquery('#email').val())){
        if(scriptJquery('#emailimage').length)
          scriptJquery('#emailimage').attr('src', "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/edit.png");
      } else {
        if(scriptJquery('#showerrormessage').length) {
          scriptJquery('#showerrormessage').css( 'display', 'block' );
          scriptJquery('#showerrormessage').html('<?php echo $this->string()->escapeJavascript($this->translate("Please enter a valid email address.")) ?>');
        }
        return false;
      }      
    } 
    else if(blurid == 'website') {
      if(scriptJquery('#websiteimage').length) {
        scriptJquery('#websiteimage').prop("src", "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/edit.png");
      }      
    }
    
    if(scriptJquery('#phone').length)                                                  {
      var phone = scriptJquery('#phone').val();        
      if(scriptJquery('#phone').val() == '') { 
        scriptJquery('#phone').val('<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>');
      }
  
      if(phone == '<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>') {
        phone="";
      }      
    }
    if(scriptJquery('#email').length)                                                  {
      var email = scriptJquery('#email').val();
      if(scriptJquery('#email').val() == '') { 
        scriptJquery('#email').val('<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>');        
      }
      
      if(email == '<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>') {
        email="";
      } 
    }   
   
    if(scriptJquery('#website').length) {
      var website = scriptJquery('#website').val();
      if(scriptJquery('#website').val() == '') { 
        scriptJquery('#website').val('<?php echo $this->string()->escapeJavascript($this->translate("Website")) ?>');       
      }
      
      if(website == '<?php echo $this->string()->escapeJavascript($this->translate("Website")) ?>') {
        website="";
      } 
    }    

    en4.core.request.send(scriptJquery.ajax({
      url :'<?php echo $this->url(array('module' => 'sitestoreproduct', 'controller' => 'dashboard', 'action' => 'contact'), 'default', true) ?>',
      data : {
        format : 'html',
        phone : phone,
        email : email,
        website : website,
        product_id : '<?php echo $this->sitestoreproduct->product_id ?>',
        isajax: 1
      },
      success : function(responseHTML) {  

        if(blurid == 'phone') {
          if(scriptJquery('#showPhoneNumber').length) {
            scriptJquery('#showPhoneNumber').css( 'display', 'block' );
            scriptJquery('#showPhoneNumber').html(phone);            
          }
          if(scriptJquery('#phone').length && phone != '')
            scriptJquery('#phone').css( 'display', 'none' );   
          if(scriptJquery('#phoneimage').length) 
            scriptJquery('#phoneimage').css( 'display', 'none' );             

        } 
        else if(blurid == 'email') {          
          if(scriptJquery('#showEmailAddress').length) {    
            scriptJquery('#showEmailAddress').css( 'display', 'block' );
            scriptJquery('#showEmailAddress').html('<a href="mailto:'+scriptJquery('#email').val()+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Email Me")) ?>'+'</a>');
          }
          if(scriptJquery('#email').length && email != '')
            scriptJquery('#email').css( 'display', 'none' );
          if(scriptJquery('#showerrormessage').length)                                                 
            scriptJquery('#showerrormessage').css( 'display', 'none' );
          if(scriptJquery('#emailimage').length)
            scriptJquery('#emailimage').css( 'display', 'none' );
        } else if(blurid == 'website') {
          if(scriptJquery('#showWebsite').length) { 
            scriptJquery('#showWebsite').css( 'display', 'block' );
            var str = website;
            var splitFromHttp = str.split("http://"); 
            var splitFromHttps = str.split("https://");  
            if(typeof splitFromHttp != 'undefined' && splitFromHttp[0] == '') {
              scriptJquery('#showWebsite').html('<a href="http://'+splitFromHttp[1]+'" target="_blank" title="'+website+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>'+'</a>');
            } 
            else if(typeof splitFromHttps != 'undefined' && splitFromHttps[0] == ''){
              scriptJquery('#showWebsite').html('<a href="https://'+splitFromHttps[1]+'" target="_blank" title="'+website+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>'+'</a>');
            }
            else {
              scriptJquery('#showWebsite').html('<a href="http://'+str+'" target="_blank" title="'+website+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>'+'</a>');
            }            
          }
          if(scriptJquery('#website').length && website != '')
            scriptJquery('#website').css( 'display', 'none' );   
          if(scriptJquery('#websiteimage').length)
            scriptJquery('#websiteimage').css( 'display', 'none' );
        }
      }
    }));
  }
</script>  
