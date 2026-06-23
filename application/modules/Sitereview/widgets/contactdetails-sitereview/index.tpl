<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php if ($this->show_phone && isset($this->options_create['phone']) && $this->options_create['phone'] == 'Phone') : ?>    
	<?php if (empty($this->sitereview->phone) && $this->viewer()->getIdentity() && $this->can_edit) : ?>
		<div class="sitereview_contect_field" onmouseover="displayImage('phone');" onmouseout="hideImage('phone');">
			<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/icons/mobile.png" alt="Phone" />
			<div class="sitereview_contect_det">        
				<input type="text" name="phone" value="<?php if(empty($this->sitereview->phone)): ?><?php echo $this->translate("Contact Number");?><?php else:?><?php echo $this->sitereview->phone ?><?php endif;?>" id="phone" onblur="saveContactDetails('phone')" onclick="onFocus('phone')" />   
				<div id="showPhoneNumber" style="display:none;"></div> 
			</div>  
			<?php if ($this->can_edit) : ?>	
				<div class="edit_icon" id="phoneimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
					<a href="javascript:void(0);" onclick="onFocus('phone')"></a>
				</div>	
			<?php endif; ?>
		</div>   
	<?php elseif (!empty($this->sitereview->phone)) : ?>
		<div class="sitereview_contect_field" onmouseover="displayImage('phone');" onmouseout="hideImage('phone');">
			<img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitereview/externals/images/icons/mobile.png" alt="Phone" />
			<div class="sitereview_contect_det">
				<input type="text" name="phone" value="<?php echo $this->sitereview->phone ?>" id="phone" onblur="saveContactDetails('phone')" style="display:none;" onclick="onFocus('phone')" />  
				<div id="showPhoneNumber" style="display:block;"><?php echo $this->sitereview->phone ?></div>     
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
	<?php if (empty($this->sitereview->email) && $this->viewer()->getIdentity() && $this->can_edit) : ?>
		<div class="sitereview_contect_field" onmouseover="displayImage('email');" onmouseout="hideImage('email');">
			<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/invite.png" alt="E-mail" />
			<div class="sitereview_contect_det">
				<input type="text" name="email" value="<?php if(empty($this->sitereview->email)): ?><?php echo $this->translate("Email ID");?><?php else:?><?php echo $this->sitereview->email ?><?php endif;?>" id="email" onblur="saveContactDetails('email')" onclick="onFocus('email')" />
				<div id="showEmailAddress" style="display:none;"></div>
			</div>
			<?php if ($this->can_edit) : ?>
				<div id="showerrormessage" style="display:none;" class="sitereview_contect_error">  </div> 
				<div class="edit_icon" id="emailimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
					<a href="javascript:void(0);" onclick="onFocus('email')"></a>
				</div>  
			<?php endif; ?>
		</div>
	<?php elseif (!empty($this->sitereview->email)) : ?>
		<div class="sitereview_contect_field" onmouseover="displayImage('email');" onmouseout="hideImage('email');">
			<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/invite.png" alt="E-mail" />
			<div class="sitereview_contect_det">
				<input type="text" name="email" value="<?php echo $this->sitereview->email ?>" id="email" onblur="saveContactDetails('email')"  style="display:none;" onclick="onFocus('email')" />
				<div id="showEmailAddress">       
					<a href='mailto:<?php echo $this->sitereview->email ?>'><?php echo $this->translate('Email Me') ?></a>
				</div>
			</div>        
			<?php if ($this->can_edit) : ?>
				<div id="showerrormessage" style="display:none;" class="sitereview_contect_error">  </div> 
				<div class="edit_icon" id="emailimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
					<a href="javascript:void(0);" onclick="onFocus('email')"></a>
				</div>  
			<?php endif; ?>
		</div>
	<?php endif; ?>
<?php endif; ?>

<?php if ($this->show_website && isset($this->options_create['website']) && $this->options_create['website'] == 'Website') : ?>    
	<?php if (empty($this->sitereview->website) && $this->viewer()->getIdentity() && $this->can_edit) : ?>
		<div class="sitereview_contect_field" onmouseover="displayImage('website');" onmouseout="hideImage('website');">
			<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/icons/web.png" alt="Website" />
			<div class="sitereview_contect_det">          
				<input type="text" name="website" value="<?php if(empty($this->sitereview->website)): ?><?php echo $this->translate("Website");?><?php else:?><?php echo $this->sitereview->website ?><?php endif;?>" id="website" onblur="saveContactDetails('website')" onclick="onFocus('website')" />        
				<div id="showWebsite" style="display:none;"></div>
			</div>
			<?php if ($this->can_edit) : ?>
				<div class="edit_icon" id="websiteimage" style="display:none;" title="<?php echo $this->translate('edit');?>">
					<a href="javascript:void(0);" onclick="onFocus('website')"></a>
				</div>
			<?php endif; ?>
		</div>
	<?php elseif (!empty($this->sitereview->website) ) : ?>
		<div class="sitereview_contect_field" onmouseover="displayImage('website');" onmouseout="hideImage('website');">
			<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/icons/web.png" alt="Website" />
			<div class="sitereview_contect_det">
				<input type="text" name="website" value="<?php echo $this->sitereview->website ?>" id="website" onblur="saveContactDetails('website')"  style="display:none;" onclick="onFocus('website')" />          
				<div id="showWebsite">   
					<?php if (strstr($this->sitereview->website, 'http://') || strstr($this->sitereview->website, 'https://')): ?>
						<a href='<?php echo $this->sitereview->website ?>' target="_blank" title='<?php echo $this->sitereview->website ?>' ><?php echo $this->translate(''); ?> <?php echo $this->translate('Visit Website') ?></a>
					<?php else: ?>
						<a href='http://<?php echo $this->sitereview->website ?>' target="_blank" title='<?php echo $this->sitereview->website ?>' ><?php echo $this->translate(''); ?> <?php echo $this->translate('Visit Website') ?></a>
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
      if(scriptJquery('#phoneimage').length)
        scriptJquery('#phoneimage').css( 'display', "block" );      
    } 
    else if(showimage == 'email') {
      if(scriptJquery('#emailimage').length)
        scriptJquery('#emailimage').css( 'display', "block" );
    } 
    else if(showimage == 'website') {
      if(scriptJquery('#websiteimage').length)
        scriptJquery('#websiteimage').css( 'display', "block" );
    }
  }
  
  function hideImage(hideImage) {
    if(hideImage == 'phone') {
      if(scriptJquery('#phoneimage').length)
        scriptJquery('#phoneimage').css( 'display', "none" );
    } 
    else if(hideImage == 'email') {
      if(scriptJquery('#emailimage').length)
        scriptJquery('#emailimage').css( 'display', "none" );
    } 
    else if(hideImage == 'website') {
      if(scriptJquery('#websiteimage').length)
        scriptJquery('#websiteimage').css( 'display', "none" );
    }
  }
  
  function onFocus(focusid){
    if(focusid == 'phone') {  
      if(scriptJquery('#showPhoneNumber').length)
        scriptJquery('#showPhoneNumber').css( 'display', "none" );
      if(scriptJquery('#phone').length) {
        if(scriptJquery('#phone').val() == '<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>') {
          scriptJquery('#phone').val('');
        }
        scriptJquery('#phone').css( 'display', "block" );
        scriptJquery('#phone').focus();
      }
    }
    else if(focusid == 'email') {
      if(scriptJquery('#email').length) {
        if(scriptJquery('#email').val() == '<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>') {
          scriptJquery('#email').val('');
        }
        scriptJquery('#email').css( 'display', "block" );
        scriptJquery('#email').focus();  
      }
      if(scriptJquery('#showEmailAddress').length)
        scriptJquery('#showEmailAddress').css( 'display', "none" );
    }
    else if(focusid == 'website') {
      if(scriptJquery('#website').length) {
        if(scriptJquery('#website').val() == '<?php echo $this->string()->escapeJavascript($this->translate("Website")) ?>') {
          scriptJquery('#website').val('');
        }
        scriptJquery('#website').css( 'display', "block" );
        scriptJquery('#website').focus();  
      }
      if(scriptJquery('#showWebsite').length)
        scriptJquery('#showWebsite').css( 'display', "none" );      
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
        scriptJquery('#phoneimage').attr('src', "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/edit.png");
    } 
    else if(blurid == 'email') {     
      if(validateEmail(scriptJquery('#email').val())){
        if(scriptJquery('#emailimage').length)
          scriptJquery('#emailimage').attr('src' , "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/edit.png");
      } else {
        if(scriptJquery('#showerrormessage').length) {
          scriptJquery('#showerrormessage').css( 'display', "block" );
          scriptJquery('#showerrormessage').html( '<?php echo $this->string()->escapeJavascript($this->translate("Please enter a valid email address.")) ?>' );
        }
        return false;
      }      
    } 
    else if(blurid == 'website') {
      if(scriptJquery('#websiteimage').length) {
        scriptJquery('#websiteimage').attr('src' , "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitereview/externals/images/edit.png");
      }      
    }
    
    if(scriptJquery('#phone').length) {
      var phone = scriptJquery('#phone').val();        
      if(scriptJquery('#phone').val() == '') { 
        scriptJquery('#phone').val('<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>') ;
      }
  
      if(phone == '<?php echo $this->string()->escapeJavascript($this->translate("Contact Number")) ?>') {
        phone="";
      }      
    }
    if(scriptJquery('#email').length) {
      var email = scriptJquery('#email').val();
      if(scriptJquery('#email').val() == '') { 
        scriptJquery('#email').val('<?php echo $this->string()->escapeJavascript($this->translate("Email ID")) ?>') ;        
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
      dataType:'html',
      url :'<?php echo $this->url(array('module' => 'sitereview', 'controller' => 'dashboard', 'action' => 'contact'), 'default', true) ?>',
      data : {
        format : 'html',
        phone : phone,
        email : email,
        website : website,
        listing_id : '<?php echo $this->sitereview->listing_id ?>',
        isajax: 1
      },
      success : function(responseHTML) {  

        if(blurid == 'phone') {
          if(scriptJquery('#showPhoneNumber').length) {
            scriptJquery('#showPhoneNumber').css( 'display', "block" );
            scriptJquery('#showPhoneNumber').html( phone );            
          }
          if(scriptJquery('#phone').length && phone != '')
            scriptJquery('#phone').css( 'display', "none" );   
          if(scriptJquery('#phoneimage').length) 
            scriptJquery('#phoneimage').css( 'display', "none" );             

        } 
        else if(blurid == 'email') {          
          if(scriptJquery('#showEmailAddress').length) {    
            scriptJquery('#showEmailAddress').css( 'display', "block" );
            scriptJquery('#showEmailAddress').html( '<a href="mailto:'+scriptJquery('#email').val()+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Email Me")) ?>'+'</a>' );
          }
          if(scriptJquery('#email').length && email != '')
            scriptJquery('#email').css( 'display', "none" );
          if(scriptJquery('#showerrormessage').length)
            scriptJquery('#showerrormessage').css( 'display', "none" );
          if(scriptJquery('#emailimage').length)
            scriptJquery('#emailimage').css( 'display', "none" );
        } else if(blurid == 'website') {
          if(scriptJquery('#showWebsite').length) { 
            scriptJquery('#showWebsite').css( 'display', "block" );
            var str = website;
            var splitFromHttp = str.split("http://"); 
            var splitFromHttps = str.split("https://");  
            if(typeof splitFromHttp != 'undefined' && splitFromHttp[0] == '') {
              scriptJquery('#showWebsite').html( '<a href="http://'+splitFromHttp[1]+'" target="_blank" title="'+website+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>'+'</a>' );
            } 
            else if(typeof splitFromHttps != 'undefined' && splitFromHttps[0] == ''){
              scriptJquery('#showWebsite').html( '<a href="https://'+splitFromHttps[1]+'" target="_blank" title="'+website+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>'+'</a>' );
            }
            else {
              scriptJquery('#showWebsite').html( '<a href="http://'+str+'" target="_blank" title="'+website+'">'+'<?php echo $this->string()->escapeJavascript($this->translate("Visit Website")) ?>'+'</a>' );
            }            
          }
          if(scriptJquery('#website').length && website != '')
            scriptJquery('#website').css( 'display', "none" );   
          if(scriptJquery('#websiteimage').length)
            scriptJquery('#websiteimage').css( 'display', "none" );
        }
      }
    }));
  }
</script>  

<style type="text/css">

/* contact details */
.layout_sitereview_contactdetails_sitereview {
	clear: both;
	margin-bottom:10px;
	overflow: hidden;
	padding: 5px;
}
.sitereview_contect_field {
	float:left;
	margin-right:15px;
	line-height:22px;
}
[dir="rtl"] .sitereview_contect_field {
	float:right;
	margin-left:15px;
	margin-right:0;
}
.sitereview_contect_field > img {
	float:left;
	margin-right:5px;
	margin-top:4px;
}
[dir="rtl"] .sitereview_contect_field > img{
	float:right;
	margin-right:0;
	margin-left:5px;
}
.layout_left .sitereview_contect_field, .layout_right .sitereview_contect_field {
	clear:both;
	margin-right:0px;
}
.sitereview_contect_det {
	float:left;
}
[dir="rtl"] .sitereview_contect_det{
	float:right;
}
.layout_right .sitereview_contect_det {
	max-width:130px;
	overflow:hidden;
}
.sitereview_contect_det > div {
	font-size:11px;
	font-weight:bold;
}
.sitereview_contect_field input {
	margin-top:3px;
	padding:2px;
	font-size:11px;
	width:120px;
}
.sitereview_contect_field .edit_icon {
	margin-top:4px;
}
.sitereview_contect_error {
	float:left;
	color:#FF0000;
	padding:0 5px;
	font-size:11px;
}
[dir="rtl"] .sitereview_contect_error{
	float:right;
}

.sitereview_contect_field .edit_icon {
	float:right;
	margin-left:5px;
	width:18px;
}
[dir="rtl"] .sitereview_contect_field .edit_icon{
	float:left;
	margin-left:0px;
	margin-right:5px;
}
.sitereview_contect_field .edit_icon a {
	height:18px;
	width:18px;
	display:block;
	background:url(../images/write_edit_icon.png);
}
.sitereview_contect_field .edit_icon a:hover {
	background:url(../images/write_edit_icon.png) 0 18px;
}
</style>