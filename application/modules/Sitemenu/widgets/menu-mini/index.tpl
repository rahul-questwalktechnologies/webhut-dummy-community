<!-- SOME MULTICURRENCY RELATED WORK START HERE -->
<?php 
$enabled = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitemulticurrency.enabled', 1); 
 $isMulticurrencyEnable = Engine_Api::_()->hasModuleBootstrap('sitemulticurrency');
  $currencyInHeader = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitemulticurrency.headermenu.enabled', 1); 
$infoCurrency = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitemulticurrency.currency.information', 'currencySymbol');
$viewCurrency = false;
$allowedCurr = array();
?>

<?php if (Engine_Api::_()->hasModuleBootstrap('sitemulticurrency') && !empty($isMulticurrencyEnable) && !empty($enabled) && !empty($currencyInHeader) && engine_count(Engine_Api::_()->getDbTable('currencyrates', 'sitemulticurrency')->getAllowedCurrencies()) > 1): ?>

    <?php $allowedCurr = Engine_Api::_()->getDbTable('currencyrates', 'sitemulticurrency')->getAllowedCurrencies(); ?>

    <?php
    $viewCurrency = $infoCurrency;
    $selectedOption = Engine_Api::_()->sitemulticurrency()->getSelectedCurrency();
    $viewer = Engine_Api::_()->user()->getViewer();
    $viewer_id = $viewer->getIdentity();
    $local = ($viewer_id) ? $viewer->locale : 'auto';
    $localeObject = new Zend_Locale($local);

    $selectedCountry = Engine_Api::_()->sitemulticurrency()->getSelectedCountry();
    ?>

    <script type="text/javascript">

        function readCookie(name) {
            var nameEQ = name + "=";
            var ca = document.cookie.split(';');
            for (var i = 0; i < ca.length; i++) {
                var c = ca[i];
                while (c.charAt(0) == ' ')
                    c = c.substring(1, c.length);
                if (c.indexOf(nameEQ) == 0)
                    return c.substring(nameEQ.length, c.length);
            }
            return null;
        }

        //SET THE SELECTED CURRENCY COUNTRY IMAGE ICON ON PAGE LOAD
        window.addEventListener('DOMContentLoaded', function () {

            country = '<?php echo $selectedCountry; ?>';

            var info = '<?php echo $infoCurrency; ?>';

            if (info == 'countryFlag') {
                scriptJquery('#flag_display').src = scriptJquery('#flag_display').src + country + '.png';
            } else {
                var curr = '<?php echo $selectedOption; ?>';
                if( document.getElementById('currency_symbol') ) {
                  document.getElementById('currency_symbol').innerHTML = curr;
                }
            }

        });
    </script>

<?php endif; ?>
<!-- MULTICURRENCY RELATED WORK END HERE -->
<?php if (Engine_Api::_()->hasModuleBootstrap('sitelogin')) :
                                    Zend_Registry::set('siteloginSignupPopUp', 1); 
                        endif;  ?>
<?php 
$tempMenuCount = 0; 
$searchWidgetDisplay = false; 
$locationMenuCount = 0; 
$renderedChangeMyLocationWidget = false; 
?> 
<?php if (empty($this->disable_content)): ?>
    <div class="layout_core_menu_mini <?php echo $this->sitemenu_show_icon? "seaocore_mini-menu-icon" : 'seaocore_mini-menu-icon-label';?>">
        <div id='core_menu_mini_menu'>
            <ul>
                <?php foreach ($this->menuItems as $menuItemArray): ?> 
                    <?php $miniMenuName = $menuItemArray->name; ?>

                  <?php if( $miniMenuName == 'sitemenu_mini_currency' && (empty($enabled) || empty($isMulticurrencyEnable) || empty($currencyInHeader) || engine_count($allowedCurr) <= 1) ): ?>                        
                    <?php continue; ?>                        
                  <?php endif; ?>
                  <?php $miniMenuName = $miniMenuName ? $miniMenuName : @end(@explode(' ', $menuItemArray->class)); ?>
                  <?php if (!empty($this->changeMyLocation) && empty($renderedChangeMyLocationWidget) && ++$locationMenuCount == $this->changeMyLocationPosition):?>
                      <?php $renderedChangeMyLocationWidget = true; ?>
                      <li>
                      <?php echo $this->content()->renderWidget('seaocore.change-my-location', array('detactLocation' => 0, 'updateUserLocation' => 0, 'showLocationPrivacy' => 0, 'showSeperateLink' => 0, 'placedInMiniMenu' => 1, 'locationbox_width' => $this->locationbox_width, 'widgetContentId' => $this->identity)) ?>
                      </li>
                  <?php endif; ?>                  
                  <?php if( !empty($this->searchType) && empty($searchWidgetDisplay) && ++$tempMenuCount == $this->searchPosition ) : ?>
                    <?php $searchWidgetDisplay = true; ?>
                    <li>
                      <?php echo $this->content()->renderWidget('sitemenu.searchbox-sitemenu', array('isMainMenu' => 0, 'advancedMenuProductSearch' => $this->searchType, "advsearch_search_box_width" => $this->searchbox_width, 'showLocationBasedContent' => $this->showLocationBasedContent)) ?>
                    </li>
                  <?php endif; ?>

                    <?php if ($miniMenuName == 'core_mini_auth' || strpos($miniMenuName, 'core_mini_signin')!==FALSE) : ?>                    
                    <!--FOR LOGIN / LOGOUT / SIGNUP-->
                        <li >
                            <a class="updates_signin user_auth_link"
                            <?php if (!empty($this->sitemenuEnableLoginLightbox) && (empty($this->isUserLoginPage) && empty($this->isUserSignupPage))) : ?>
                                     onclick="advancedMenuUserLoginOrSignUp('login', 0, 0);
                                                            return false;"
                                <?php endif; ?>
                                href="<?php echo $menuItemArray->getHref() ?>">          
                                <span><?php echo $this->translate($menuItemArray->getLabel()) ?></span>
                            </a>
                        </li>
                    <!--FOR USER PROFILE-->
                    <?php elseif ($miniMenuName == 'core_mini_signup') : ?>
                        <li>
                            <a class="updates_signup user_signup_link"
                                     <?php if( !empty($this->sitemenuEnableSignupLightbox) && (empty($this->isUserSignupPage) && empty($this->isUserLoginPage)) ): ?>  
                                       onclick="advancedMenuUserLoginOrSignUp('signup', 0, 0);return false;" 
                                     <?php endif; ?>
                                href="<?php echo $menuItemArray->getHref() ?>">          
                                <span><?php echo $this->translate($menuItemArray->getLabel()) ?></span>
                            </a>
                        </li>
                        <!--FOR USER PROFILE-->
                    <?php elseif ($miniMenuName == 'core_mini_profile') : ?>
                        <li >
                            <?php echo $this->htmlLink($this->viewer->getHref(), $this->itemPhoto($this->viewer, 'thumb.icon'), array('title' => $this->translate('My Profile')));
                            $title = explode(' ',$this->viewer->getTitle());
                            echo $this->htmlLink($this->viewer->getHref(), $title[0], array('class' => 'sitemenu_profile_title'));
                             ?>
                        </li>

                    <?php elseif ($miniMenuName == 'core_mini_admin') : ?>
                        <?php if (!empty($this->sitemenu_show_icon) && ((isset($menuItemArray->params['icon']) && !empty($menuItemArray->params['icon'])) || !empty($menuItemArray->icon))) : ?>
                            <?php if (!empty($menuItemArray->params['icon'])) : ?>
                                <?php $tempImageUrl = $menuItemArray->params['icon']; ?>
                            <?php elseif (!empty($menuItemArray->icon)) : ?>
                                <?php $tempImageUrl = $menuItemArray->icon; ?>
                            <?php endif; ?>
                        <?php elseif (!empty($this->sitemenu_show_icon)) : ?>
                            <?php $tempImageUrl = 'far fa-star' ?>
                        <?php endif; ?>
                        <li >
                            <a class="<?php echo $tempImageUrl ?>" href="<?php echo $menuItemArray->getHref(); ?>" title="<?php echo $this->translate($menuItemArray->getLabel()) ?>">          
                                <?php if (!empty($tempImageUrl)) : ?>
                                    <i class="<?php echo $tempImageUrl ?>" /></i>
                                <?php else: ?>
                                    <span><?php echo $this->translate($menuItemArray->getLabel()) ?></span>
                                <?php endif; ?>
                            </a>
                        </li>

                        <!--FOR REMAINING MENUS-->
                    <?php elseif ( engine_in_array($miniMenuName, array('sitemenu_mini_magentocart', 'sitemenu_mini_currency', 'sitemenu_mini_cart', 'sitemenu_mini_notification', 'sitemenu_mini_friend_request', 'core_mini_messages', 'core_mini_settings')) ) : ?>
                        <?php $showSuggestion = 0; ?>
                        <?php $miniMenuAction = $menuItemArray->action; ?>
                        <?php $miniMenuLabelName = $menuItemArray->getLabel(); ?>
                        <?php $miniMenuImageTitleName = $menuItemArray->getLabel(); ?>

                        <?php if ($miniMenuName == 'core_mini_messages') : ?>
                            <?php $miniMenuAction = 'message'; ?>
                            <?php if (strstr($miniMenuLabelName, 'Messages')): ?>
                                <?php $miniMenuLabelName = "Messages" ?>
                            <?php elseif (strstr($miniMenuLabelName, 'MESSAGES')): ?>
                                <?php $miniMenuLabelName = "MESSAGES" ?>
                            <?php endif; ?>
                            <?php $miniMenuImageTitleName = "Messages"; ?>
                        <?php elseif ($miniMenuName == 'core_mini_settings') : ?>
                            <?php $miniMenuAction = 'setting'; ?>
                        <?php endif; ?>
                        <?php if ($miniMenuName == 'sitemenu_mini_friend_request') : ?>
                            <?php $showSuggestion = $this->show_suggestion; ?>
                        <?php endif; ?>

                        <?php
                        $extClass = '';
                        if ($viewCurrency && $miniMenuName == 'sitemenu_mini_currency') {
                            $extClass = $viewCurrency;
                        }
                        ?>
                        <li id="<?php echo $miniMenuName . '_updates_pulldown' ?>" class="updates_pulldown <?php echo $extClass; ?>" onclick="showAdvancedMiniMenuIconContent('<?php echo $miniMenuName; ?>', this, '<?php echo $miniMenuAction; ?>', '<?php echo $this->noOfUpdates; ?>', '<?php echo $showSuggestion ?>');">
                            <div class="seaocore_pulldown_wrapper pulldown_contents_wrapper">
                                <div class="seaocore_pulldown_arrow"></div>
                                <div class="seaocore_pulldown_contents" id="<?php echo $miniMenuName ?>_pulldown_contents" onclick="advancedMiniMenuContentHide('<?php echo $miniMenuName; ?>');">
                                    <ul class="notifications_menu">
                                        <li>
                                            <div class="sitestoreproduct_mini_cart_loading txt_center">
                                                <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitemenu/externals/images/loading.gif" title=" <?php echo $this->translate("Loading ...") ?>">
                                            </div>
                                        </li>
                                    </ul>
                                </div>
                            </div>

                            <?php $miniMenuHref = ''; ?>
                            <?php $spanId = $spanClass = $spanContent = ''?>
                            <?php if ($miniMenuName == 'sitemenu_mini_cart') : ?>
                                <?php $miniMenuHref = $this->url(array("action" => "cart"), 'sitestoreproduct_product_general', true); ?>
                                <?php $tempIconUrl = $this->layout()->staticBaseUrl . "application/modules/Sitemenu/externals/images/cart-icon.png"; ?>
                                <?php if (!empty($this->itemCount)) : ?>
                                    <?php 
                                        $spanId = 'new_item_count';
                                        $spanClass = 'seaocore_pulldown_count';
                                        $spanContent = $this->itemCount;
                                     ?>
                                <?php else: ?>
                                    <?php 
                                        $spanId = 'new_item_count';
                                     ?>
                                <?php endif; ?>
                            <?php elseif ($miniMenuName == 'sitemenu_mini_magentocart') : ?>
                                <?php $miniMenuHref = $this->url(array("action" => "index"), 'sitemagento_cart', true);?>
                                <?php $tempIconUrl = $this->layout()->staticBaseUrl . "application/modules/Sitemenu/externals/images/cart-icon.png"; ?>
                                
                                <?php if (!empty($this->productCount)) : ?>
                                    <?php 
                                        $spanId = 'sitemagento_product_item_count';
                                        $spanClass = 'sitemagento_seaocore_pulldown_count';
                                        $spanContent = $this->productCount;
                                     ?>
                                <?php else: ?>
                                    <?php 
                                        $spanId = 'sitemagento_product_item_count';
                                     ?>
                                <?php endif; ?>
                            <?php elseif ($miniMenuName == 'sitemenu_mini_currency') : ?> 

                                <?php $miniMenuHref = $this->url(array("action" => "currency"), 'sitemulticurrency_currency_general', true); ?>
                                <?php
                                //PLEASE CHNAGE ICON WHEN IT WILL BE DESIGNED
                                $tempIconUrl = ''; //$this->layout()->staticBaseUrl."application/modules/Sitemenu/externals/images/cart-icon.png";
                                ?> 


                            <?php elseif ($miniMenuName == 'sitemenu_mini_notification') : ?>
                                <?php $miniMenuHref = $this->url(array(""), 'recent_activity', true); ?>
                                <?php
                                    $tempIconUrl = $menuItemArray->get('icon') ? $menuItemArray->get('icon') : 'far fa-star';
                                ?>
                                <?php if (!empty($this->sitemenu_show_icon)): ?>
                                    <?php if (!empty($menuItemArray->newNotificationCount)) : ?>
                                        <?php 
                                        $spanId = 'new_notification_count';
                                        $spanClass = 'seaocore_pulldown_count';
                                        $spanContent = $menuItemArray->newNotificationCount;
                                     ?>
                                    <?php else: ?>
                                        <?php 
                                        $spanId = 'new_notification_count';
                                     ?>
                                    <?php endif; ?>
                                <?php endif; ?>
                            <?php elseif ($miniMenuName == 'sitemenu_mini_friend_request') : ?>
                                <?php $miniMenuHref = $this->url(array(""), 'recent_activity', true); ?>
                                <?php                                 
                                    $tempIconUrl = $menuItemArray->get('icon') ? $menuItemArray->get('icon') : 'far fa-star';
                                ?>
                                <?php if (!empty($this->sitemenu_show_icon)): ?>
                                    <?php if (!empty($menuItemArray->newFriendRequestCount)) : ?>
                                        <?php 
                                        $spanId = 'new_friend_request_count';
                                        $spanClass = 'seaocore_pulldown_count';
                                        $spanContent = $menuItemArray->newFriendRequestCount;
                                     ?>
                                    <?php else : ?>
                                        <?php 
                                        $spanId = 'new_friend_request_count';
                                     ?>
                                    <?php endif; ?>
                                <?php endif; ?>
                            <?php elseif ($miniMenuName == 'core_mini_messages') : ?>
                                <?php $miniMenuHref = $this->url(array("action" => "inbox"), 'messages_general', true); ?>
                                <?php  
                                    $tempIconUrl = $menuItemArray->get('icon') ? $menuItemArray->get('icon') : 'far fa-star';
                                ?>
                                <?php if (!empty($this->sitemenu_show_icon)): ?>
                                    <?php if (!empty($this->newMessageCount)) : ?>
                                        <?php 
                                        $spanId = 'new_message_count';
                                        $spanClass = 'seaocore_pulldown_count';
                                        $spanContent = $this->newMessageCount;
                                     ?>
                                    <?php else: ?>
                                        <?php 
                                        $spanId = 'new_message_count';
                                     ?>
                                    <?php endif; ?>
                                <?php endif; ?>
                            <?php elseif ($miniMenuName == 'core_mini_settings') : ?>
                                <?php $miniMenuHref = $this->url(array("controller" => "settings", "action" => "general"), 'user_extended', true); ?>
                                <?php
                                    $tempIconUrl =  $menuItemArray->get('icon') ? $menuItemArray->get('icon') : 'far fa-star'  ;
                                ?>
                            <?php endif; ?>
                            <a class="<?php echo $tempIconUrl ?>" href="<?php
                            if (!empty($miniMenuHref)) : echo $miniMenuHref;
                            else: echo 'javascript:void(0)';
                            endif;
                            ?>"  title="<?php echo $this->translate($miniMenuImageTitleName) ?>" <?php if (!empty($miniMenuHref)) : ?>onclick="return false;" <?php endif; ?>>
                            <?php if(!empty($spanClass) || !empty($spanId)): ?>
                                    <span class="<?php echo $spanClass ?>" id="<?php echo $spanId ?>"><?php echo $spanContent ?></span>
                            <?php endif ?>

                                <?php if (($this->sitemenu_show_icon && !empty($tempIconUrl)) || $miniMenuName == 'sitemenu_mini_cart' || $miniMenuName == 'sitemenu_mini_currency' || $miniMenuName == 'sitemenu_mini_magentocart'): ?>

                                    <?php if ($miniMenuName == 'sitemenu_mini_currency'): ?>

                                        <?php if ($infoCurrency == 'currencySymbol'): ?>
                                            <span id="currency_symbol"></span>
                                        <?php else : ?> 
                                            <img id="flag_display" src="<?php echo $this->layout()->staticBaseUrl . 'application/modules/Sitemulticurrency/externals/images/currency/' ?>">
                                        <?php endif; ?>

                                        <i class="fa fa-caret-down" ></i>

                                    <?php else: ?>              
                                        <i class="<?php echo $tempIconUrl ?>"/></i>
                                    <?php endif; ?>
                                <?php else: ?>
                                    <span><?php echo $this->translate($miniMenuLabelName); ?> </span>
                                    <?php if (empty($this->sitemenu_show_icon)) : ?>

                                        <?php if ($miniMenuName == 'sitemenu_mini_notification') : ?>
                                            <span id="new_notification_count_parent">
                                                <?php if (!empty($menuItemArray->newNotificationCount)) : ?>(<?php endif; ?>
                                                <span id="new_notification_count">
                                                    <?php
                                                    if (!empty($menuItemArray->newNotificationCount)) : echo $menuItemArray->newNotificationCount;
                                                    endif;
                                                    ?>
                                                </span>
                                                <?php if (!empty($menuItemArray->newNotificationCount)) : ?>)<?php endif; ?>
                                            </span>

                                        <?php elseif ($miniMenuName == 'sitemenu_mini_friend_request') : ?>
                                            <span id="new_friend_request_count_parent">
                                                <?php if (!empty($menuItemArray->newFriendRequestCount)) : ?>(<?php endif; ?>
                                                <span id="new_friend_request_count">
                                                    <?php
                                                    if (!empty($menuItemArray->newFriendRequestCount)) : echo $menuItemArray->newFriendRequestCount;
                                                    endif;
                                                    ?>
                                                </span>
                                                <?php if (!empty($menuItemArray->newFriendRequestCount)) : ?>)<?php endif; ?>
                                            </span>

                                        <?php elseif ($miniMenuName == 'core_mini_messages') : ?>
                                            <span id="new_message_count_parent">
                                                <?php if (!empty($menuItemArray->newMessageCount)) : ?>(<?php endif; ?>
                                                <span id="new_message_count">
                                                    <?php
                                                    if (!empty($menuItemArray->newMessageCount)) : echo $this->newMessageCount;
                                                    endif;
                                                    ?>
                                                </span>
                                                <?php if (!empty($menuItemArray->newMessageCount)) : ?>)<?php endif; ?>
                                            </span> 

                                        <?php elseif ($miniMenuName == 'core_mini_messages') : ?>

                                            <?php echo $this->form->render($this); ?>  
                                        <?php endif; ?>
                                    <?php endif; ?>

                                <?php endif; ?>
                            </a>
                        </li>

                    <?php elseif ($miniMenuName == 'core_mini_siteeventticketmytickets'): ?>  
                        <li class="icon_siteevents_my_tickets">
                            <a href="<?php echo $menuItemArray->getHref(); ?>" title="<?php echo $this->translate($menuItemArray->getLabel()) ?>" <?php if (isset($menuItemArray->target) && $menuItemArray->target == '_blank'): ?>target="_blank"<?php endif; ?>>          
                                <?php if (!empty($this->sitemenu_show_icon) && ((isset($menuItemArray->params['icon']) && !empty($menuItemArray->params['icon'])) || !empty($menuItemArray->icon))) : ?>
                                    <?php if (!empty($menuItemArray->params['icon'])) : ?>
                                        <?php $tempImageUrl = $menuItemArray->params['icon']; ?>
                                    <?php elseif (!empty($menuItemArray->icon)) : ?>
                                        <?php $tempImageUrl = $menuItemArray->icon; ?>
                                    <?php endif; ?>
                                    <img src="<?php echo $tempImageUrl ?>" />
                                <?php else: ?>
                                    <span><?php echo $this->translate($menuItemArray->getLabel()) ?></span>
                                <?php endif; ?>
                            </a>
                        </li>          

                    <?php else: ?>
                        <!--FOR OTHER MENUS-->
                        <li>
                            <?php if (!empty($menuItemArray->params['icon'])) : ?>
                                <?php $tempImageUrl = $menuItemArray->params['icon'];  ?>
                            <?php elseif (!empty($menuItemArray->icon)) : ?>
                                <?php $tempImageUrl = $menuItemArray->icon; ?>
                            <?php endif; ?>
                         <a href="<?php echo $menuItemArray->getHref(); ?>" class = "<?php echo $tempImageUrl; ?>" title="<?php echo $menuItemArray->get('title') ? $this->translate($menuItemArray->get('title')): $this->translate($menuItemArray->getLabel()) ?>" <?php if (isset($menuItemArray->target) && $menuItemArray->target == '_blank'): ?>target="_blank"<?php endif; ?>>          
                                <?php if (!empty($this->sitemenu_show_icon) && ((isset($menuItemArray->params['icon']) && !empty($menuItemArray->params['icon'])) || !empty($menuItemArray->icon))) : ?>
                                    <?php if (!empty($menuItemArray->params['icon'])) : ?>
                                        <?php $tempImageUrl = $menuItemArray->params['icon']; ?>
                                    <?php elseif (!empty($menuItemArray->icon)) : ?>
                                        <?php $tempImageUrl = $menuItemArray->icon; ?>
                                    <?php endif; ?>
                                    <img src="<?php echo $tempImageUrl ?>" />
                                <?php else: ?>
                                    <span><?php echo $this->translate($menuItemArray->getLabel()) ?></span>
                                <?php endif; ?>
                            </a>
                        </li>
                    <?php endif; ?>
                <?php endforeach; ?>

                <!--If search box is not created in loop -->
                <?php if (!empty($this->searchType) && empty($searchWidgetDisplay)): ?>
                    <?php // $advancedMenuProductSearch = ($this->searchType == 1) ? 0 : 1;    ?>
                    <li>
                        <?php echo $this->content()->renderWidget('sitemenu.searchbox-sitemenu', array('isMainMenu' => 0, 'advancedMenuProductSearch' => $this->searchType, "advsearch_search_box_width" => $this->searchbox_width, 'showLocationBasedContent' => $this->showLocationBasedContent)) ?>
                    </li>
                <?php endif; ?>

                <?php if (!empty($this->changeMyLocation) && empty($renderedChangeMyLocationWidget)): ?>
                    <li>
                        <?php echo $this->content()->renderWidget('seaocore.change-my-location', array('detactLocation' => 0, 'updateUserLocation' => 0, 'showLocationPrivacy' => 0, 'showSeperateLink' => 0, 'placedInMiniMenu' => 1, 'widgetContentId' => $this->identity)) ?>
                    </li>
                <?php endif; ?> 

            </ul>
        </div>
    </div>
<?php endif; ?>

<!--Sign in/ Sign up smooth box work-->
<?php
if (empty($this->sitemenu_mini_menu_widget) && (empty($this->viewer_id) && empty($this->isUserLoginPage) && empty($this->isUserSignupPage) && (!empty($this->sitemenuEnableLoginLightbox) || !empty($this->sitemenuEnableSignupLightbox)))) :
    if (Engine_Api::_()->hasModuleBootstrap('sitelogin')) :
    Zend_Registry::set('siteloginSignupPopUp', 1); 
    endif; 
    echo $this->partial(
            '_addLoginSignupPopupContent.tpl', 'sitemenu', array(
        'isUserLoginPage' => $this->isUserLoginPage,
        'isUserSignupPage' => $this->isUserSignupPage,
        'isPost' => $this->isPost,
        'sitemenuEnableLoginLightbox' => $this->sitemenuEnableLoginLightbox,
        'sitemenuEnableSignupLightbox' => $this->sitemenuEnableSignupLightbox
    ));
endif;
?>

<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function(){
        manageMiniMenus();

// FOR CHECK NEW UPDATES OF FRIEND REQUEST, NOTIFICATION AND MESSAGE
<?php if (!empty($this->viewer_id)) : ?>
            setInterval(function () {
                checkNewUpdates();
            }, 50000);
<?php endif; ?>
    });
</script>

<style type="text/css">
    /*Global search and Product search width setting in Mini menu*/
    #core_menu_mini_menu #global_search_field{
        width: <?php echo $this->miniSearchWidth ?>px !important;
    } 
</style>

<style type="text/css">
    /*Global search and Product search width setting in Mini menu*/
    .layout_page_header .layout_seaocore_change_my_location>div>a{
        width: <?php echo $this->locationbox_width ?>px !important;
    } 

    #core_menu_mini_menu .seaocore_change_location a {
        max-width : inherit;
    }
</style>
