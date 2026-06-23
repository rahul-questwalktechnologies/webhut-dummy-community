<?php
/**
 * SocialEngine
 *
 * @category   Application_Core
 * @package    User
 * @copyright  Copyright 2006-2010 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: account.tpl 10143 2014-03-26 16:18:25Z andres $
 * @author     John
 */
?>
<style>
#signup_account_form #name-wrapper {
  display: none;
}
</style>
<script type="text/javascript">
//<![CDATA[
  window.addEventListener('load', function(){
    if (scriptJquery('#username') && scriptJquery('#profile_address')) {
      scriptJquery('#profile_address').html(scriptJquery('#profile_address')
              .html().replace('<?php echo /* $this->translate( */'yourname'/* ) */ ?>',
                      '<span id="profile_address_text"><?php echo $this->translate('yourname') ?></span>'));
      scriptJquery('#username').keyup({

      })
      scriptJquery("#username").keyup(function(){
       //$('#username').on('keyup', function () {
        console.log('dqw');
        var text = '<?php echo $this->translate('yourname') ?>';
        if (this.val() != '') {
          text = this.val();
        }

        $('profile_address_text').html(text.replace(/[^a-z0-9]/gi, ''));
      });
      // trigger on page-load
      if (scriptJquery('#username').val().length) {
        scriptJquery('#username').trigger('keyup');
      }
    }
  });
//]]>
</script>
<?php 
  $contentHelper = Zend_Controller_Action_HelperBroker::getStaticHelper('Content');
  $siteloginSignupPopUp = !$contentHelper->getEnabled();
?>
<?php
//Check if google login is enable
$coreSettings=Engine_Api::_()->getApi('settings', 'core');
    $socialSites=Array(0=>'google',1=>'linkedin',3=>'pinterest',4=>'flickr',6=>'vk',7=>'facebook',8=>'twitter');
    foreach ($socialSites as $socialsite) {
        $siteintegtration=$socialsite.'IntegrationEnabled';
        if($socialsite == 'facebook' || $socialsite == 'twitter'){                
                $siteEnabled=Engine_Api::_()->sitelogin()->$siteintegtration();
        } else {                
                $siteEnabled = Engine_Api::_()->getDbtable($socialsite, 'sitelogin')->$siteintegtration();
        }                
        if (!empty($siteEnabled)) {
            $siteloginSetting='sitelogin_'.$socialsite;
            $siteSettings = (array) $coreSettings->$siteloginSetting;
               
            $loginEnable = $siteSettings[$socialsite.'Options']; 
            if (engine_in_array('signup', $loginEnable)) {
                $socialsite = ucfirst($socialsite);
                $data['render'.$socialsite] = 1;
            }
        }            
    }
$enable=$coreSettings->getSetting('sitlogin.signupenable', 1);
$isEnableSocialAccount=isset($data['renderFlickr'])||isset($data['renderTwitter'])||isset($data['renderFacebook'])||isset($data['renderLinkedin'])||isset($data['renderGoogle'])||isset($data['renderInstagram'])||isset($data['renderPinterest'])||isset($data['renderYahoo'])||isset($data['renderVk']);

if ($siteloginSignupPopUp) {
    $data['showShadow']=$coreSettings->getSetting('sitlogin.signuplayoutshadowpopup', 1);
    $data['layout']=$coreSettings->getSetting('sitlogin.signuplayoutpopup', 4);

    if(engine_in_array($data['layout'],array("1","2","3")))
        $layout=1;
    elseif(engine_in_array($data['layout'],array("4","5","6")))
        $layout=2;
    elseif(engine_in_array($data['layout'],array("7","8","9")))
        $layout=3;
    elseif(engine_in_array($data['layout'],array("10","11","12")))
        $layout=4;
    elseif(engine_in_array($data['layout'],array("13","14","15")))
        $layout=5;

    $data['button_width']=$coreSettings->getSetting('sitlogin.signuplayoutwidthpopup',33);
    $position=$coreSettings->getSetting('sitelogin.signup.positionpopup', 1);
}else{
    $data['showShadow']=$coreSettings->getSetting('sitlogin.signuplayoutshadow', 1);
    $data['layout']=$coreSettings->getSetting('sitlogin.signuplayout', 13);

    if(engine_in_array($data['layout'],array("1","2","3")))
        $layout=1;
    elseif(engine_in_array($data['layout'],array("4","5","6")))
        $layout=2;
    elseif(engine_in_array($data['layout'],array("7","8","9")))
        $layout=3;
    elseif(engine_in_array($data['layout'],array("10","11","12")))
        $layout=4;
    elseif(engine_in_array($data['layout'],array("13","14","15")))
        $layout=5;

    $data['button_width']=$coreSettings->getSetting('sitlogin.signuplayoutwidth',50);
    $position=$coreSettings->getSetting('sitelogin.signup.position', 2);
}
    
?>
<?php $layoutPos = array(1=> 'left', 2 => 'right', 3 => 'top', 4 => 'bottom')?>
<div id="<?php echo $siteloginSignupPopUp ? 'sociallogin_signup_popup' : 'sociallogin_signup_page' ?>">
<div class="social-signup-layout-<?php echo $layoutPos[$position] ?>">

<?php if( $isEnableSocialAccount && $enable ): ?>
<?php if ($siteloginSignupPopUp): ?>
<?php if($position==2) : ?>
<!-- Bottom-->
    <div class="social-signup-row social-signup-row-bottom" id="socialsignup_popup_div">
        <?php echo $this->form->render($this) ?>
      <div id="Sitelogin-Signuppopup-div" class="sitelogin-signuppopup-box" style="display:none;"> 
          <div class="social-loginpopup-column-2">
            <span>or</span>
          </div>
        <?php echo $this->partial('_layout'.$layout.'.tpl', 'sitelogin',$data); ?>
      </div>
    </div>
    <script type="text/javascript">
        if(document.getElementById("sitemenu_signupform_sociallinks")) {
          document.getElementById("sitemenu_signupform_sociallinks").style.display="none";
        }
        if(document.getElementById("sitehomepagevideo_fb_twi_share_links")) {
          document.getElementById("sitehomepagevideo_fb_twi_share_links").style.display="none";
        }
            if (document.getElementById("signup_account_form")){
                var parentDiv = document.querySelectorAll("[id='signup_account_form']");
                var i, el;
                if (parentDiv.length > 0) {
                    for (i = 0; i < parentDiv.length; i++) {
          
                        var el=document.getElementById("Sitelogin-Signuppopup-div").cloneNode(true);
                        el.id="Sitelogin-Signuppopup-div-"+i;
                        el.style.display="block";

                        if(parentDiv[i].matches('#facebook-wrapper'))
                            scriptJquery(parentDiv[i]).find('#facebook-wrapper').css('display','none');

                        if(parentDiv[i].matches('#twitter-wrapper'))
                            scriptJquery(parentDiv[i]).find('#twitter-wrapper').css('display','none'); 
                        
                        if(scriptJquery(parentDiv[i]).find('div div h3'))
                        {   if(!document.getElementById("Sitelogin-Signuppopup-div-"+i))
                            //el.append(parentDiv[i].getElement('div div'),'after');
                            el.after(scriptJquery(parentDiv[i]).find('div div'));
                        }
                        
                    }
                }
            }           
    </script>
    <style>
      .sitehomepagevideo_signup_form .sitehomepagevideo_left .sitehomepagevideo_login_instead_btn {
           top: -119px !important;
      }
      .sitemenu_login_instead_btn {
          display: none;
      }
    </style>
<?php elseif($position==1) : ?>
<!-- Top -->
<div class="social-signup-row social-signup-row-top" id="socialsignup_popup_div">
  <div id="Sitelogin-Signuppopup-div" class="sitelogin-signuppopup-box" style="display:none;"> 
    <?php echo $this->partial('_layout'.$layout.'.tpl', 'sitelogin',$data); ?>
    <div class="social-loginpopup-column-2">
                <span>or</span>
                </div>
  </div>
    <?php echo $this->form->render($this) ?>
    <script type="text/javascript">
        if(document.getElementById("sitemenu_signupform_sociallinks")) {
          document.getElementById("sitemenu_signupform_sociallinks").style.display="none";
        }
        if(document.getElementById("sitehomepagevideo_fb_twi_share_links")) {
          document.getElementById("sitehomepagevideo_fb_twi_share_links").style.display="none";
        }
            if (document.getElementById("signup_account_form")){
                var parentDiv = document.querySelectorAll("[id='signup_account_form']");
                var i, el;
                if (parentDiv.length > 0) {
                    for (i = 0; i < parentDiv.length; i++) {
          
                        var el=document.getElementById("Sitelogin-Signuppopup-div").cloneNode(true);
                        el.id="Sitelogin-Signuppopup-div-"+i;
                        el.style.display="block";

                        if(parentDiv[i].matches('#facebook-wrapper'))
                            scriptJquery(parentDiv[i]).find('#facebook-wrapper').css('display','none');

                        if(parentDiv[i].matches('#twitter-wrapper'))
                            scriptJquery(parentDiv[i]).find('#twitter-wrapper').css('display','none'); 
                        
                        if(scriptJquery(parentDiv[i]).find('div div h3'))
                        {   if(!document.getElementById("Sitelogin-Signuppopup-div-"+i))
                            //el.inject(parentDiv[i].getElement('div div h3'),'after');
                            el.after(scriptJquery(parentDiv[i]).find('div div h3'));
                        }
                        
                    }
                }
            }           
    </script>
    <style type="text/css">
        .sitemenu_login_instead_btn {
          display: none;
      }
    </style>
</div>
<?php endif; ?>
<?php else: ?>
  <div class="signup_page_heading"><h2><?php echo $this->form->getTitle(); ?></h2></div>
<?php if($position==1) : ?>
<!-- left -->
<div class="social-signup-row social-signup-row-left" id="socialsignup_popup_div">
  <div class="social-signup-column-3">
    <h3>Sign Up With a Social Network</h3>
    <?php echo $this->partial('_layout'.$layout.'.tpl', 'sitelogin',$data); ?>
  </div>

  <div class="social-signup-column-2"></div>

  <div class="social-signup-column-1">
    <?php  echo $this->form->render($this);?>
  </div>
</div>
<?php elseif($position==2) : ?>
<!-- Right -->
<div class="social-signup-row social-signup-row-right" id="socialsignup_popup_div">
  <div class="social-signup-column-1">
    <?php echo $this->form->render($this) ?>
  </div>

  <div class="social-signup-column-2"></div>

  <div class="social-signup-column-3">
    <h3>Sign Up With a Social Network</h3>
    <?php echo $this->partial('_layout'.$layout.'.tpl', 'sitelogin',$data); ?>
  </div>
</div>
<?php elseif($position==4) : ?>
<!-- Bottom-->
<div class="social-signup-row social-signup-row-bottom" id="socialsignup_popup_div">
  <div class="social-signup-column-1">
    <?php echo $this->form->render($this) ?>
  </div>

  <div class="social-signup-column-2"></div>

  <div class="social-signup-column-3">
    <h3>Sign Up With a Social Network</h3>
    <?php echo $this->partial('_layout'.$layout.'.tpl', 'sitelogin',$data); ?>
  </div>
</div>
<?php elseif($position==3) : ?>
<!-- Top -->
<div class="social-signup-row social-signup-row-top" id="socialsignup_popup_div">
  <div class="social-signup-column-3">
    <h3>Sign Up With a Social Network</h3>
    <?php echo $this->partial('_layout'.$layout.'.tpl', 'sitelogin',$data); ?>
  </div>

  <div class="social-signup-column-2"></div>

  <div class="social-signup-column-1">
    <?php echo $this->form->render($this) ?>
  </div>
</div>
<?php endif; ?>
<?php endif; ?>
<?php else: ?>
<?php echo $this->form->render($this) ?>
<?php endif; ?>
</div>
</div>
<script type="text/javascript">
  function passwordRoutine(value){
      var pswd = value;
      // valid length
      if ( pswd.length < 6) {
        scriptJquery('#passwordroutine_length').removeClass('valid').addClass('invalid');
      } else {
        scriptJquery('#passwordroutine_length').removeClass('invalid').addClass('valid');
      }

      //validate special character
      if ( pswd.match(/[#?!@$%^&*-]/) ) {
          if ( pswd.match(/[\\\\:\/]/) ) {
              scriptJquery('#passwordroutine_specialcharacters').removeClass('valid').addClass('invalid');
          } else {
              scriptJquery('#passwordroutine_specialcharacters').removeClass('invalid').addClass('valid');
          }
      } else {
          scriptJquery('#passwordroutine_specialcharacters').removeClass('valid').addClass('invalid');
      }

      //validate capital letter
      if ( pswd.match(/[A-Z]/) ) {
          scriptJquery('#passwordroutine_capital').removeClass('invalid').addClass('valid');
      } else {
          scriptJquery('#passwordroutine_capital').removeClass('valid').addClass('invalid');
      }

      //validate small letter
      if ( pswd.match(/[a-z]/) ) {
          scriptJquery('#passwordroutine_lowerLetter').removeClass('invalid').addClass('valid');
      } else {
          scriptJquery('#passwordroutine_lowerLetter').removeClass('valid').addClass('invalid');
      }

      //validate number
      if ( pswd.match(/\d{1}/) ) {
          scriptJquery('#passwordroutine_number').removeClass('invalid').addClass('valid');
      } else {
          scriptJquery('#passwordroutine_number').removeClass('valid').addClass('invalid');
      }
  }
</script>
