<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php if ($this->show_phone && isset($this->options_create['phone']) && $this->options_create['phone'] == 'Phone') : ?>    
	<?php if (empty($this->sitestore->phone) && $this->viewer()->getIdentity() && $this->can_edit) : ?>
		<div class="sitestore_contect_field" onmouseover="displayImage('phone');" onmouseout="hideImage('phone');">
			<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/icons/mobile.png" alt="Phone" />
			<div class="sitestore_contect_det">        
				<input type="text" name="phone" value="<?php if(empty($this->sitestore->phone)): ?><?php echo $this->translate("Contact Number");?><?php else:?><?php echo $this->sitestore->phone ?><?php endif;?>" id="phone" onblur="saveContactDetails('phone')" onclick="onFocus('phone')" />   
				<div id="showPhoneNumber" style="display:none;"></div> 
			</div>  
			<?php if ($this->can_edit) : ?>	
				<div class="edit_icon" id="phoneimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
					<a href="javascript:void(0);" onclick="onFocus('phone')"></a>
				</div>	
			<?php endif; ?>
		</div>   
	<?php elseif (!empty($this->sitestore->phone)) : ?>
		<div class="sitestore_contect_field" onmouseover="displayImage('phone');" onmouseout="hideImage('phone');">
			<img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestore/externals/images/icons/mobile.png" alt="Phone" />
			<div class="sitestore_contect_det">
				<input type="text" name="phone" value="<?php echo $this->sitestore->phone ?>" id="phone" onblur="saveContactDetails('phone')" style="display:none;" onclick="onFocus('phone')" />  
				<div id="showPhoneNumber" style="display:block;"><?php echo $this->sitestore->phone ?></div>     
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
	<?php if (empty($this->sitestore->email) && $this->viewer()->getIdentity() && $this->can_edit) : ?>
		<div class="sitestore_contect_field" onmouseover="displayImage('email');" onmouseout="hideImage('email');">
			<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/invite.png" alt="E-mail" />
			<div class="sitestore_contect_det">
				<input type="text" name="email" value="<?php if(empty($this->sitestore->email)): ?><?php echo $this->translate("Email ID");?><?php else:?><?php echo $this->sitestore->email ?><?php endif;?>" id="email" onblur="saveContactDetails('email')" onclick="onFocus('email')" />
				<div id="showEmailAddress" style="display:none;"></div>
			</div>
			<?php if ($this->can_edit) : ?>
				<div id="showerrormessage" style="display:none;" class="sitestore_contect_error">  </div> 
				<div class="edit_icon" id="emailimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
					<a href="javascript:void(0);" onclick="onFocus('email')"></a>
				</div>  
			<?php endif; ?>
		</div>
	<?php elseif (!empty($this->sitestore->email)) : ?>
		<div class="sitestore_contect_field" onmouseover="displayImage('email');" onmouseout="hideImage('email');">
			<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/invite.png" alt="E-mail" />
			<div class="sitestore_contect_det">
				<input type="text" name="email" value="<?php echo $this->sitestore->email ?>" id="email" onblur="saveContactDetails('email')"  style="display:none;" onclick="onFocus('email')" />
				<div id="showEmailAddress">
				  <?php if (empty($this->emailme)) :?>
					<a href='mailto:<?php echo $this->sitestore->email ?>'><?php echo $this->translate('Email Me') ?></a>
			    <?php else: ?>
					<a href="javascript:void(0);" onclick="showSmoothBox('<?php echo $this->escape($this->url(array('route' => 'sitestore_profilestore', 'module' => 'sitestore', 'controller' => 'profile', 'action' => 'email-me', "id" => $this->sitestore->store_id), 'default' , true)); ?>'); return false;"><?php echo $this->translate('Email Me') ?></a>
					<?php endif; ?>
					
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
	<?php if (empty($this->sitestore->website) && $this->viewer()->getIdentity() && $this->can_edit) : ?>
		<div class="sitestore_contect_field" onmouseover="displayImage('website');" onmouseout="hideImage('website');">
			<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/icons/web.png" alt="Website" />
			<div class="sitestore_contect_det">          
				<input type="text" name="website" value="<?php if(empty($this->sitestore->website)): ?><?php echo $this->translate("Website");?><?php else:?><?php echo $this->sitestore->website ?><?php endif;?>" id="website" onblur="saveContactDetails('website')" onclick="onFocus('website')" />        
				<div id="showWebsite" style="display:none;"></div>
			</div>
			<?php if ($this->can_edit) : ?>
				<div class="edit_icon" id="websiteimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
					<a href="javascript:void(0);" onclick="onFocus('website')"></a>
				</div>
			<?php endif; ?>
		</div>
	<?php elseif (!empty($this->sitestore->website) ) : ?>
		<div class="sitestore_contect_field" onmouseover="displayImage('website');" onmouseout="hideImage('website');">
			<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/icons/web.png" alt="Website" />
			<div class="sitestore_contect_det">
				<input type="text" name="website" value="<?php echo $this->sitestore->website ?>" id="website" onblur="saveContactDetails('website')"  style="display:none;" onclick="onFocus('website')" />          
				<div id="showWebsite">   
					<?php if (strstr($this->sitestore->website, 'http://') || strstr($this->sitestore->website, 'https://')): ?>
						<a href='<?php echo $this->sitestore->website ?>' target="_blank" title='<?php echo $this->sitestore->website ?>' ><?php echo $this->translate(''); ?> <?php echo $this->translate('Visit Website') ?></a>
					<?php else: ?>
						<a href='http://<?php echo $this->sitestore->website ?>' target="_blank" title='<?php echo $this->sitestore->website ?>' ><?php echo $this->translate(''); ?> <?php echo $this->translate('Visit Website') ?></a>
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

<script type="text/javascript">
 
  function displayImage(showimage) {
    if(showimage == 'phone') {
      if(scriptJquery('#phoneimage')[0])
        scriptJquery('#phoneimage')[0].style.display = "block";      
    } 
    else if(showimage == 'email') {
      if(scriptJquery('#emailimage')[0])
        scriptJquery('#emailimage')[0].style.display = "block";
    } 
    else if(showimage == 'website') {
      if(scriptJquery('#websiteimage')[0])
        scriptJquery('#websiteimage')[0].style.display = "block";
    }
  }
  
  function hideImage(hideImage) {
    if(hideImage == 'phone') {
      if(scriptJquery('#phoneimage')[0])
        scriptJquery('#phoneimage')[0].style.display = "none";
    } 
    else if(hideImage == 'email') {
      if(scriptJquery('#emailimage')[0])
        scriptJquery('#emailimage')[0].style.display = "none";
    } 
    else if(hideImage == 'website') {
      if(scriptJquery('#websiteimage')[0])
        scriptJquery('#websiteimage')[0].style.display = "none";
    }
  }
  
  function onFocus(focusid){
    if(focusid == 'phone') {  
      if(scriptJquery('#showPhoneNumber')[0])
        scriptJquery('#showPhoneNumber')[0].style.display = "none";
      if(scriptJquery('#phone')[0]) {
        if(scriptJquery('#phone')[0].value == '<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>') {
          scriptJquery('#phone')[0].value="";
        }
        scriptJquery('#phone')[0].style.display = "block";
        scriptJquery('#phone').focus();
      }
    }
    else if(focusid == 'email') {
      if(scriptJquery('#email')[0]) {
        if(scriptJquery('#email')[0].value == '<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>') {
          scriptJquery('#email')[0].value="";
        }
        scriptJquery('#email')[0].style.display = "block";
        scriptJquery('#email').focus();  
      }
      if(scriptJquery('#showEmailAddress')[0])
        scriptJquery('#showEmailAddress')[0].style.display = "none";
    }
    else if(focusid == 'website') {
      if(scriptJquery('#website')[0]) {
        if(scriptJquery('#website')[0].value == '<?php echo $this->string()->escapeJavascript($this->translate("Website")) ?>') {
          scriptJquery('#website')[0].value="";
        }
        scriptJquery('#website')[0].style.display = "block";
        scriptJquery('#website').focus();  
      }
      if(scriptJquery('#showWebsite')[0])
        scriptJquery('#showWebsite')[0].style.display = "none";      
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
      if(scriptJquery('#phoneimage')[0])
        scriptJquery('#phoneimage')[0].src = "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/edit.png";
    } 
    else if(blurid == 'email') {     
      if(validateEmail(scriptJquery('#email').val())){
        if(scriptJquery('#emailimage')[0])
          scriptJquery('#emailimage')[0].src = "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/edit.png";
      } else {
        if(scriptJquery('#showerrormessage')[0]) {
          scriptJquery('#showerrormessage')[0].style.display = "block";
          scriptJquery('#showerrormessage')[0].innerHTML = '<?php echo $this->string()->escapeJavascript($this->translate("Please enter a valid email address.")) ?>';
        }
        return false;
      }      
    } 
    else if(blurid == 'website') {
      if(scriptJquery('#websiteimage')[0]) {
        scriptJquery('#websiteimage')[0].src = "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestore/externals/images/edit.png";
      }      
    }
    
    if(scriptJquery('#phone')[0]) {
      var phone = scriptJquery('#phone')[0].value;        
      if(scriptJquery('#phone').val() == '') { 
        scriptJquery('#phone')[0].value = '<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>';
      }
  
      if(phone == '<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>') {
        phone="";
      }      
    }
    if(scriptJquery('#email').length)                                                  {
      var email = scriptJquery('#email')[0].value;
      if(scriptJquery('#email')[0].value == '') { 
        scriptJquery('#email')[0].value = '<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>';        
      }
      
      if(email == '<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>') {
        email="";
      } 
    }   
   
    if(scriptJquery('#website')[0]) {
      var website = scriptJquery('#website')[0].value;
      if(scriptJquery('#website')[0].value == '') { 
        scriptJquery('#website')[0].value = '<?php echo $this->string()->escapeJavascript($this->translate("Website")) ?>';       
      }
      
      if(website == '<?php echo $this->string()->escapeJavascript($this->translate("Website")) ?>') {
        website="";
      } 
    }    

    en4.core.request.send(scriptJquery.ajax({
      url :'<?php echo $this->url(array('module' => 'sitestore', 'controller' => 'profile', 'action' => 'contact-detail'), 'default', true) ?>',
      data : {
        format : 'html',
        phone : phone,
        email : email,
        website : website,
        store_id : '<?php echo $this->sitestore->store_id ?>'
      },
      success : function(responseHTML) {  

        if(blurid == 'phone') {
          if(scriptJquery('#showPhoneNumber')[0]) {
            scriptJquery('#showPhoneNumber')[0].style.display = "block";
            scriptJquery('#showPhoneNumber')[0].innerHTML = phone;            
          }
          if(scriptJquery('#phone')[0] && phone != '')
            scriptJquery('#phone')[0].style.display = "none";   
          if(scriptJquery('#phoneimage')[0]) 
            scriptJquery('#phoneimage')[0].style.display = "none";             

        } 
        else if(blurid == 'email') {          
          if(scriptJquery('#showEmailAddress')[0]) {    
            scriptJquery('#showEmailAddress')[0].style.display = "block";
            scriptJquery('#showEmailAddress')[0].innerHTML = '<a href="mailto:'+scriptJquery('#email')[0].value+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Email Me")) ?>'+'</a>';
          }
          if(scriptJquery('#email')[0] && email != '')
            scriptJquery('#email')[0].style.display = "none";
          if(scriptJquery('#showerrormessage')[0])
            scriptJquery('#showerrormessage')[0].style.display = "none";
          if(scriptJquery('#emailimage')[0])
            scriptJquery('#emailimage')[0].style.display = "none";
        } else if(blurid == 'website') {
          if(scriptJquery('#showWebsite')[0]) { 
            scriptJquery('#showWebsite')[0].style.display = "block";
            var str = website;
            var splitFromHttp = str.split("http://"); 
            var splitFromHttps = str.split("https://");  
            if(typeof splitFromHttp != 'undefined' && splitFromHttp[0] == '') {
              scriptJquery('#showWebsite')[0].innerHTML = '<a href="http://'+splitFromHttp[1]+'" target="_blank" title="'+website+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>'+'</a>';
            } 
            else if(typeof splitFromHttps != 'undefined' && splitFromHttps[0] == ''){
              scriptJquery('#showWebsite')[0].innerHTML = '<a href="https://'+splitFromHttps[1]+'" target="_blank" title="'+website+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>'+'</a>';
            }
            else {
              scriptJquery('#showWebsite')[0].innerHTML = '<a href="http://'+str+'" target="_blank" title="'+website+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>'+'</a>';
            }            
          }
          if(scriptJquery('#website')[0] && website != '')
            scriptJquery('#website')[0].style.display = "none";   
          if(scriptJquery('#websiteimage')[0])
            scriptJquery('#websiteimage')[0].style.display = "none";
        }
      }
    }));
  }
</script>  
<script type="text/javascript">

function showSmoothBox(url)
{
  Smoothbox.open(url);
  parent.Smoothbox.close;
}
</script>
