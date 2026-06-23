<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitemenu
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2014-05-26 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
//WORK FOR MAIN LOOP STARTS HERE

$moreMenu = $tempMenuArray = array();
$moreCountFlag = 1;
$arrValues = $this->arr_values;
$isTitleInside = $parentIsTitleInside = $tempIsTitleInside = 0;
?>
<!-- <?php //if (!empty($this->show_cart)) : ?>
                   <div id="main_menu_cart" class="fleft">
                     <a href="<?php //echo $this->url(array('action' => 'cart'), 'sitestoreproduct_product_general', true) ?>" title="<?php //echo $this->translate('Your Shopping Cart') ?>">
                       <span class="navicon fleft" style="background-image:url(<?php //echo $this->layout()->staticBaseUrl ?>application/modules/Sitemenu/externals/images/cart-icon-white.png);"></span>
  <?php //if (!empty($this->itemCount)) : ?>
                                   <span id="main_menu_cart_item_count" class="seaocore_pulldown_count"><?php //echo $this->itemCount ?></span>
  <?php //else: ?>
                                   <span id="main_menu_cart_item_count"></span>
  <?php //endif; ?>
                     </a>
                   </div>
<?php //endif; ?>-->
<div class="sitemenu_pannel_icons" >
    <ul class="sitemenu_toggle_button">
        <li onclick="sitemenuMainMenuToggleClass();">
            <i class="menuiconbar"></i>
            <i class="menuiconbar"></i>
            <i class="menuiconbar"></i>
        </li>
    </ul>
</div>
<div class="sitemenu_vertical_menu_background_wrapper" onclick="sitemenuMainMenuToggleClass();"></div>
<div class="sitemenu_vertical_menu_wrapper  sitemenu_panel_<?php echo $this->pannelColor?>">
    <div class="menu_item_container" id="mobile_menu_container_<?php echo $this->identity; ?>">
      <?php if($this->pannelStartFromTop):?>
      <div id="sitemenu_fixed_pannel" class="sitemenu_fixed_pannel">
        <div class="sitemenu_fixed_pannel_header">
            <div class="sitemenu_toggle_button_wapper">
              <ul class="sitemenu_toggle_button">
                <li onclick="sitemenuMainMenuToggleClass();">
                  <i class="menuiconbar"></i>
                  <i class="menuiconbar"></i>
                  <i class="menuiconbar"></i>
                </li>
              </ul>
            </div>
            <div class="sitemenu_v_logo" id="sitemenu_v_logo">
            </div>
          </div>
        </div>
        <?php endif; ?>
        <div class="menu_item_container_inner scrollbars">
            <?php if ($this->viewer_id): ?>
            <?php /*We are use the cache for main menu, but this section need to update for all user So are use the veriable which are replace leter*/ ?>
            VERTICAL_MENU_USER_PROFILE_INFO_SECTION
            <?php endif; ?>
            <?php if ($this->show_search_field): ?>  
              <div class="sitemenu_v_search">
                  <form id="global_search_form" action="<?php echo $this->url(array('controller' => 'search'), 'default', true) ?>" method="get">
                      <input type="text" class="text suggested" name="query" id="_titleAjax" size="20" placeholder="Search..." alt='<?php echo $this->translate("Search") ?>'>
                      <i class="fa fa-search" onclick="this.closest('form').submit()"></i>
                  </form>
              </div>
            <?php endif; ?>
            <div class="sitemenu_links">
                <ul class="base_level_menuitems" id="sitemenu_vertical_main_menu">
                    <?php
                    if (!empty($this->mainMenusArray)):
                      foreach ($this->mainMenusArray as $mainMenuTabArray) :
                        if (empty($mainMenuTabArray['info']))
                          continue;

                        $mainMenuTabMenuObj = $mainMenuTabArray['info']['menuObj'];
                        $menuObjParams = $mainMenuTabMenuObj->params;
                        if ($mainMenuTabMenuObj->custom && empty($menuObjParams['show_to_guest']) && !empty($this->isGuest)) {
                          continue;
                        }

                        $menuItemViewType = 1;

                        $navMenuIdArray = null;

                        if (!empty($menuObjParams['nav_menu'])) {
                          $navMenuIdArray = !empty($menuObjParams['sub_navigation']) ? unserialize($menuObjParams['sub_navigation']) : array();
                        }


                        $tempMenuId = $mainMenuTabMenuObj->id;
                        $tempShowInTab = !empty($menuObjParams['show_in_tab']) ? $menuObjParams['show_in_tab'] : 0;
                        $icon = !empty($menuObjParams['icon']) ? $menuObjParams['icon'] : "";
                        $menuTarget = !empty($menuObjParams['target']) ? $menuObjParams['target'] : "";
                        $mainMenuTabObj = $mainMenuTabArray['info']['zendObj'];

                        unset($mainMenuTabArray['info']);
                        // IF THERE IS MORE LINK IN MAIN NAVIGATION
                        if (!empty($this->noOfTabs) && ($moreCountFlag++ > $this->noOfTabs)):
                          if (empty($this->moreLink)) :
                            break;
                          endif;
                          $tempMenuArray['label'] = $mainMenuTabObj->getLabel();
                          $tempMenuArray['menuUri'] = $mainMenuTabObj->getHref();
                          $tempMenuArray['target'] = $menuTarget;
                          $tempMenuArray['tempShowInTab'] = $tempShowInTab;
                          $tempMenuArray['icon'] = $icon;
                          $moreMenu[] = $tempMenuArray;
                          continue;
                        endif;

                        $subMenus = engine_count($mainMenuTabArray);
                        ?>

                    <li class="<?php echo $mainMenuTabObj->get('active') ? 'active' : '' ?>">

                            <?php $mainMenuTaburl = $mainMenuTabObj->getHref(); ?>
                            <a id="mobile_main_menu_<?php echo $tempMenuId; ?>" class="level-top" <?php if (!empty($mainMenuTaburl)) { ?>href=" <?php echo $mainMenuTabObj->getHref(); ?>"  <?php } ?> <?php if (!empty($menuTarget)): ?> target="_blank" <?php endif; ?>>

                                <?php if (((!empty($tempShowInTab) || $tempShowInTab == 2) && !empty($icon))): ?>
                                  <span><i <?php echo (Zend_Uri::check($icon)) ? 'style="background-image:url(' . $icon . ')"' : 'class="fa ' . $icon . '"' ?>></i></span>
                                <?php endif; ?>
                                <?php if ((empty($tempShowInTab) || $tempShowInTab == 2) || !empty($this->isMobile)): ?>
                                  <span><?php echo $this->translate($mainMenuTabObj->getLabel()) ?></span>
                                <?php endif; ?>

                            </a>

                            <?php include APPLICATION_PATH . '/application/modules/Sitemenu/widgets/vertical-menu-main/_navigationMenu.tpl'; ?>

                        </li>
                        <?php
                      endforeach;
                    endif;
                    ?>
                </ul>
            </div>
            <div class="sitemenu_pannel_bottom_icons" >
                <a class="sitemenu_pannel_bottom_toggle" onclick="sitemenuMainMenuToggleClass();">
                    <i class="fa fa-angle-double-left"></i>
                </a>
            </div>
        </div>
    </div>
</div>
<!--WORK FOR MAIN LOOP ENDS-->


<script type="text/javascript">
  var sitemenuVerticalMenuPositions = '<?php echo $this->pannelPositions ?>';
  function sitemenuMainMenuToggleClass() {
      var el = document.getElementsByTagName('body')[0];  
      if (el.classList.contains('sitemenu-pannel-toggle')) {
        el.classList.remove('sitemenu-pannel-toggle');
        return;
      }
      el.classList.add('sitemenu-pannel-toggle');
      refreshSitemenuPanelLayout();
  }
  var sitemenuPanelScrollBar;
  var setupOnRendersitemenuMainMenu = function () {
      var bodyClass = sitemenuVerticalMenuPositions == 'left' ? 'sitemenu-vertical-left-mainmenu' : 'sitemenu-vertical-right-mainmenu';
      var el = document.getElementsByTagName('body')[0];
      el.classList.add(bodyClass, 'sitemenu-vertical-<?php echo $this->pannelType; ?>');
      el.classList.add('sitemenu-vertical-<?php echo $this->pannelType; ?>');
      <?php if($this->pannelStartFromTop):?>
        el.classList.add('sitemenu-vertical-start-top');
      <?php endif;?>
      <?php if ($this->hidePannel): ?>
        el.classList.add('sitemenu-vertical-toggole-button');
        el.addEventListener("click", function (event) {
          $el = scriptJquery(event.target);
          if(!$el.parent('.layout_sitemenu_vertical_menu_main') && !$el.parent('.layout_sitemenu_vertical_header_toggle_button') && !$el.parent('.sitemenu_vertical_toggle_ignore')) {
            var el = document.getElementsByTagName('body')[0];
            if (el.classList.contains('sitemenu-pannel-toggle')) {
              el.classList.remove('sitemenu-pannel-toggle');
            }
          }
        });
      <?php endif;?>

      var menuContentWrapper = scriptJquery('#mobile_menu_container_<?php echo $this->identity; ?>').children('.menu_item_container_inner');
      menuContentWrapper.css('overflow','scroll');
      el=scriptJquery(el);
      if (el.children('.layout_page_header .layout_main')) {
       let createnewelemet = document.createElement('div');
       createnewelemet.className = "generic_layout_container layout_sitemenu_vertical_header_toggle_button";
       createnewelemet.setAttribute("id","sitemenu_vertical_header_toggle_button"); 
       createnewelemet.setAttribute("html",el.children('.sitemenu_pannel_icons').html());
        scriptJquery(createnewelemet).appendTo(el.find('.layout_page_header .layout_main'), 'top');

        if (scriptJquery('#sitemenu_v_logo').length && el.find('.layout_page_header .layout_main .layout_core_menu_logo')) {
          scriptJquery('#sitemenu_v_logo').html(el.find('.layout_page_header .layout_main .layout_core_menu_logo').html());
        }
      }
  };
  var refreshSitemenuPanelLayout = function () {
      var el = document.getElementsByTagName('body')[0];
      var headerHeight = 0;
      <?php if($this->pannelStartFromTop):?>
      headerHeight = scriptJquery('#sitemenu_fixed_pannel').outerHeight();
      <?php else: ?>    
      headerHeight = scriptJquery('.layout_page_header').outerHeight();
      scriptJquery('mobile_menu_container_<?php echo $this->identity; ?>').css('top', headerHeight + 'px');
      scriptJquery(el).css('marginTop', headerHeight + 'px');
      document.querySelectorAll('.layout_page_header').forEach(item => {
           item.classList.add('layout_page_header_fixed');
      });
      <?php endif;?>
      if (scriptJquery('#mobile_menu_container_<?php echo $this->identity; ?>').children('.menu_item_container_inner').css( "height") != (scriptJquery( window ).height() - headerHeight)) {
        scriptJquery('mobile_menu_container_<?php echo $this->identity; ?>').children('.menu_item_container_inner').css('height', scriptJquery( window ).height() - headerHeight + 'px');
      }
      var paddingSpace = 0;
      if (sitemenuVerticalMenuPositions == 'left'  || en4.orientation == 'rtl') {
        paddingSpace = scriptJquery(el).find('.layout_page_header .layout_main').position().left - scriptJquery(el).find('.layout_page_header').position().left;
      } else {
       paddingSpace = scriptJquery(el).find('.layout_page_header').position().right - scriptJquery(el).find('.layout_page_header .layout_main').position().right;
      }
      if( paddingSpace < 51) {
        scriptJquery(el).find('.layout_page_header').addClass('sitemenu-vertical_padding');
      } else {
        scriptJquery(el).find('.layout_page_header').removeClass('sitemenu-vertical_padding');
      }
  };
  window.addEventListener('resize', function() {
    refreshSitemenuPanelLayout();
  });
  setupOnRendersitemenuMainMenu();
  en4.core.runonce.add(function() {
      //var el = document.getElementsByTagName('body')[0];
      //scriptJquery('#sm_user_quicklinks_action') && 
      scriptJquery('#sm_user_quicklinks_action').on('click', function(){      
        scriptJquery('#mobile_menu_container_<?php echo $this->identity; ?>').find('.sm_user_quicklinks').toggleClass('sm_user_quicklinks_show');
      });
     <?php if ($this->openPannelOnLoad): ?>
        sitemenuMainMenuToggleClass();
      <?php else: ?>
        refreshSitemenuPanelLayout();
      <?php endif;?>
        var activeElement = scriptJquery('#sitemenu_vertical_main_menu').find('li.active');
        while(activeElement && activeElement.parent('ul') && activeElement.parent('ul').attr('id') != 'sitemenu_vertical_main_menu') {
          activeElement = activeElement.parent('ul').parent('li')[0];
          if(activeElement)
            activeElement.classList.add('active');
        }
        var activeElement = scriptJquery('#sitemenu_vertical_main_menu').find('li.active');
        while(activeElement) {
          var prevActiveElement = activeElement;
        activeElement =  activeElement.find('li.active')[0];

        if(activeElement) {
          prevActiveElement.find('.collapse_icon').click();
        }

      }
  });
</script>
<!---------Hide main menu icons--------->
<?php if( empty($this->sitemenu_show_link_icon) ) :?>
  <style>
    #sitemenu_vertical_main_menu > li > a.level-top span:first-child i {
      display: none;
    }
  </style>
<?php endif; ?>
