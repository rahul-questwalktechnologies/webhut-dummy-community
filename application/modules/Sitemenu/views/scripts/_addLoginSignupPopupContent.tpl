<?php
  // This script must be loaded only one time because it is used to load signup form and signup and login form must not be multiple times
  $isSitemenuAddLoginSignupPopupContentAlreadyShowedUp = Zend_Registry::isRegistered( 'isSitemenuAddLoginSignupPopupContentAlreadyShowedUp' ) ? 
                                                                Zend_Registry::get( 'isSitemenuAddLoginSignupPopupContentAlreadyShowedUp' ) : false;
?>
<?php if ( !$isSitemenuAddLoginSignupPopupContentAlreadyShowedUp ): // Do not show if already showed up ?>
<?php Zend_Registry::set( 'isSitemenuAddLoginSignupPopupContentAlreadyShowedUp', true ); ?>
  <script type="text/javascript">
    var sitemenuSignupLoginPopupContentStorage = '';
    function popupClosed() { }
  </script>
  <div id="sitemenu_parent_div_user_form" style="display:none;">
    <div class='sitemenu_lightbox' id='user_form_default_sea_lightbox' style="display: none;">
      <?php if ( $this->showCloseIcon !== '0' ): ?>
        <div class='sitemenu_lightbox_options'>
          <a  class='close seao_smoothbox_lightbox_close' onclick="popupClosed()" title='<?php echo $this->translate('Close') ?>' ></a>
        </div>
      <?php endif; ?>

      <div id='user_form_div_sea_lightbox'>
        <div id='user_form_div_seaocore' onclick="advancedMenuStopLightBoxClickEvent();">
          <!--TABS FOR LOGIN AND SIGNUP FORM-->
            <?php if ((empty($this->isUserLoginPage) || (empty($this->isUserSignupPage))) && !$this->isPost) :?>
              <div class="headlinesitemenu mbot10">
                <div class=''>
                  <ul class="navigation">
                    <?php if (!empty($this->sitemenuEnableLoginLightbox)): ?>
                      <li id="user_login_form_tab" class="fleft" style="display: none;">
                        <?php echo $this->translate('Sign In') ?>
                      </li>
                    <?php endif; ?>
                    <?php if (!empty($this->sitemenuEnableSignupLightbox)): ?>
                      <li id="user_signup_form_tab" class="fleft" style="display: none;">
                        <?php echo $this->translate('Create Account') ?>
                      </li>
                    <?php endif; ?>
                  </ul>
                </div>
              </div>
            <?php endif; ?>
          
          <!--LOGIN AND SIGNUP PAGE CONTENT-->
          <?php if (!empty($this->sitemenuEnableLoginLightbox)): ?>

            <div id="user_login_form" style="display:none">
              <?php
                if (Engine_Api::_()->hasModuleBootstrap('sitelogin')) {
                  echo $this->action( 'login','auth', 'sitelogin', array( 'disableContent' => true, 'return_url' => '64-' . base64_encode($this->url()) ) );
                } else {
                 echo $this->content()->renderWidget('sitemenu.login-or-signup', array('hasInPopup' => 1));
                }
              ?>
              <?php if (!empty($this->sitemenuEnableSignupLightbox)): ?>
                <?php
                  if (Engine_Api::_()->hasModuleBootstrap('sitelogin')) {
                    Zend_Registry::set('siteloginSignupPopUp', 1);
                  }
                ?>
                <p class="sitemenu_switch_option">Don’t have an account? <a href="javascript:void(0)" onclick="advancedMenuUserLoginOrSignUp('signup', '<?php echo $this->isUserLoginPage ?>', '<?php echo $this->isUserSignupPage ?>');">Sign Up</a></p>
              <?php endif; ?>
            </div>
          <?php endif; ?>

          <?php if (empty($this->isUserSignupPage) && !$this->isPost && !empty($this->sitemenuEnableSignupLightbox)) : ?>

            <div id="user_signup_form" style="display:none">
              <?php
                $ifSitequicksignup = Engine_Api::_()->hasModuleBootstrap('sitequicksignup') && $this->settings( 'sitequicksignup.allow.quick.signup',1 );
                $signupModule = $ifSitequicksignup ? 'sitequicksignup' : 'sitemenu';
                echo $this->action( "index", "signup", $signupModule, array('disableContent' => true) );
              ?>
              <?php if (!empty($this->sitemenuEnableLoginLightbox)): ?>
                <?php
                  if (Engine_Api::_()->hasModuleBootstrap('sitelogin')) {
                    Zend_Registry::set('siteloginSignupPopUp', 1);
                  }
                ?>
                <p class="sitemenu_switch_option">Already a member? <a href="javascript:void(0)" onclick="advancedMenuUserLoginOrSignUp('login', '<?php echo $this->isUserLoginPage ?>', '<?php echo $this->isUserSignupPage ?>');">Sign In</a></p>
              <?php endif; ?>
            </div>
          <?php endif; ?>
        </div>       
      </div>
    </div>
  </div>

<?php endif; ?>