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
      if(document.getElementById('phoneimage'))
        document.getElementById('phoneimage').style.display = "block";      
    } 
    else if(showimage == 'email') {
      if(document.getElementById('emailimage'))
        document.getElementById('emailimage').style.display = "block";
    } 
    else if(showimage == 'website') {
      if(document.getElementById('websiteimage'))
        document.getElementById('websiteimage').style.display = "block";
    }
  }
  
  function hideImage(hideImage) {
    if(hideImage == 'phone') {
      if(document.getElementById('phoneimage'))
        document.getElementById('phoneimage').style.display = "none";
    } 
    else if(hideImage == 'email') {
      if(document.getElementById('emailimage'))
        document.getElementById('emailimage').style.display = "none";
    } 
    else if(hideImage == 'website') {
      if(document.getElementById('websiteimage'))
        document.getElementById('websiteimage').style.display = "none";
    }
  }
  
  function onFocus(focusid){
    if(focusid == 'phone') {  
      if(document.getElementById('showPhoneNumber'))
        document.getElementById('showPhoneNumber').style.display = "none";
      if(document.getElementById('phone')) {
        if(document.getElementById('phone').value == '<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>') {
          document.getElementById('phone').value="";
        }
        document.getElementById('phone').style.display = "block";
        document.getElementById('phone').focus();
      }
    }
    else if(focusid == 'email') {
      if(document.getElementById('email')) {
        if(document.getElementById('email').value == '<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>') {
          document.getElementById('email').value="";
        }
        document.getElementById('email').style.display = "block";
        document.getElementById('email').focus();  
      }
      if(document.getElementById('showEmailAddress'))
        document.getElementById('showEmailAddress').style.display = "none";
    }
    else if(focusid == 'website') {
      if(document.getElementById('website')) {
        if(document.getElementById('website').value == '<?php echo $this->string()->escapeJavascript($this->translate("Website")) ?>') {
          document.getElementById('website').value="";
        }
        document.getElementById('website').style.display = "block";
        document.getElementById('website').focus();  
      }
      if(document.getElementById('showWebsite'))
        document.getElementById('showWebsite').style.display = "none";      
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
      if(document.getElementById('phoneimage'))
        document.getElementById('phoneimage').src = "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/edit.png";
    } 
    else if(blurid == 'email') {     
      if(validateEmail(document.getElementById('email').value)){
        if(document.getElementById('emailimage'))
          document.getElementById('emailimage').src = "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/edit.png";
      } else {
        if(document.getElementById('showerrormessage')) {
          document.getElementById('showerrormessage').style.display = "block";
          document.getElementById('showerrormessage').innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("Please enter a valid email address.")) ?>';
        }
        return false;
      }      
    } 
    else if(blurid == 'website') {
      if(document.getElementById('websiteimage')) {
        document.getElementById('websiteimage').src = "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/edit.png";
      }      
    }
    
    if(document.getElementById('phone')) {
      var phone = document.getElementById('phone').value;        
      if(document.getElementById('phone').value == '') { 
        document.getElementById('phone').value = '<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>';
      }
  
      if(phone == '<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>') {
        phone="";
      }      
    }
    if(document.getElementById('email')) {
      var email = document.getElementById('email').value;
      if(document.getElementById('email').value == '') { 
        document.getElementById('email').value = '<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>';        
      }
      
      if(email == '<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>') {
        email="";
      } 
    }   
   
    if(document.getElementById('website')) {
      var website = document.getElementById('website').value;
      if(document.getElementById('website').value == '') { 
        document.getElementById('website').value = '<?php echo $this->string()->escapeJavascript($this->translate("Website")) ?>';       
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
          if(document.getElementById('showPhoneNumber')) {
            document.getElementById('showPhoneNumber').style.display = "block";
            document.getElementById('showPhoneNumber').innerHTML = phone;            
          }
          if(document.getElementById('phone') && phone != '')
            document.getElementById('phone').style.display = "none";   
          if(document.getElementById('phoneimage')) 
            document.getElementById('phoneimage').style.display = "none";             

        } 
        else if(blurid == 'email') {          
          if(document.getElementById('showEmailAddress')) {    
            document.getElementById('showEmailAddress').style.display = "block";
            document.getElementById('showEmailAddress').innerHTML = '<a href="mailto:'+document.getElementById('email').value+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Email Me")) ?>'+'</a>';
          }
          if(document.getElementById('email') && email != '')
            document.getElementById('email').style.display = "none";
          if(document.getElementById('showerrormessage'))
            document.getElementById('showerrormessage').style.display = "none";
          if(document.getElementById('emailimage'))
            document.getElementById('emailimage').style.display = "none";
        } else if(blurid == 'website') {
          if(document.getElementById('showWebsite')) { 
            document.getElementById('showWebsite').style.display = "block";
            var str = website;
            var splitFromHttp = str.split("http://"); 
            var splitFromHttps = str.split("https://");  
            if(typeof splitFromHttp != 'undefined' && splitFromHttp[0] == '') {
              document.getElementById('showWebsite').innerHTML = '<a href="http://'+splitFromHttp[1]+'" target="_blank" title="'+website+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>'+'</a>';
            } 
            else if(typeof splitFromHttps != 'undefined' && splitFromHttps[0] == ''){
              document.getElementById('showWebsite').innerHTML = '<a href="https://'+splitFromHttps[1]+'" target="_blank" title="'+website+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>'+'</a>';
            }
            else {
              document.getElementById('showWebsite').innerHTML = '<a href="http://'+str+'" target="_blank" title="'+website+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>'+'</a>';
            }            
          }
          if(document.getElementById('website') && website != '')
            document.getElementById('website').style.display = "none";   
          if(document.getElementById('websiteimage'))
            document.getElementById('websiteimage').style.display = "none";
        }
      }
    }));
  }
</script>  
