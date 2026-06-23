<?php 
 /**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoretheme
 * @copyright  Copyright 2019-2020 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2019-07-09 15:11:20Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

$menu = $this->navigation()
  ->mainMenuSitecoretheme()
  ->setContainer($this->navigation)
  ->setRenderParentClass(true)
  ->setParentClass('sitecoretheme_main_menu_parent')
  //->setPartial(array('_navFontIcons.tpl', 'sitecoretheme'))
  ->render();
  $staticBaseUrl =  $this->layout()->staticBaseUrl;
//   $menu = "<ul class='navigation'>
//     <li>
//         <a id='mainmenusitecoretheme-Home' class='menu_core_main custom_1484' href='
//         ".$staticBaseUrl."members/home'><div class='con_buttonlink'><i class='_buttonlink' style='background-image: url(https://stage.impactx.co/network/public/core_file/3e/59/b052d174bbafab1d12e71891a0dab824.png)'></i><span class='menuicontext'>Home</span></div></a>
//     </li>
//     <li>
//         <a id='mainmenusitecoretheme-Projects' class='menu_core_main core_main_sitecrowdfunding' href='".$staticBaseUrl."projects/browse'><div class='con_buttonlink'><i class='_buttonlink' style='background-image: url(https://stage.impactx.co/network/public/core_file/40/59/13259d04deeb54c905b85c02c94f5ecc.png)'></i><span class='menuicontext'>Projects</span></div></a>
//     </li>
//     <li>
//         <a id='mainmenusitecoretheme-Platforms' class='menu_core_main custom_1536' href='".$staticBaseUrl."organization/ciyota'><i class='fa fa-light fa-lightbulb menulist'></i><span class='menuicontext'>Platforms</span></a>
//     </li>
//     <li>
//         <a id='mainmenusitecoretheme-Methodologies' class='menu_core_main custom_1580' href='".$staticBaseUrl."impactx/methodologies'><div class='con_buttonlink'><i class='_buttonlink' style='background-image: url(https://platform.gcr.eco/public/core_file/c0/60/aa54799cbcf40c9ef07b04ac6341a228.png)'></i><span class='menuicontext'>Methodologies</span></div></a>
//     </li>
//     <li>
//         <a id='mainmenusitecoretheme-Organizations' class='menu_core_main core_main_sitepage' href='".$staticBaseUrl."organizations'><i class='fa fa-star menulist'></i><span class='menuicontext'>Organizations</span></a>
//     </li>
//     <li>
//         <a id='mainmenusitecoretheme-Invite' class='menu_core_main core_main_invite' href='".$staticBaseUrl."invite'><i class='fa fa-envelope menulist'></i><span class='menuicontext'>Invite</span></a>
//     </li>
// </ul>
// ";
?>
<script type="text/javascript">
  (function () {
    var pannelElement = $(document).getElement('body');
    pannelElement.addClass('global_sitecoretheme_left_panel global_sitecoretheme_left_panel_<?php echo $this->menuPannelType ?>');
<?php if( $this->alwaysOpen ): ?>
      if (matchMedia('only screen and (min-width: 1300px)').matches) {
        pannelElement.addClass('panel-open');
      }
<?php endif; ?>
  })();


function pageBrightWhenOppenNav () {
    var global_wrapper = $(document).getElement('#global_wrapper');
      // if (matchMedia('only screen and (max-width: 1299px)').matches) {
        if (global_wrapper.classList.contains('open_nav')) {
          global_wrapper.classList.remove('open_nav');
        }
      else{
        global_wrapper.addClass('open_nav');
      }
      // }
  };

window.addEvent('domready', function () {
    document.getElementsByClassName("sitecoretheme_main_menu_toggle")[0].setAttribute("onclick", "pageBrightWhenOppenNav()");
    var pannelElement = $(document).getElement('body');
    if (pannelElement.classList.contains('panel-open')) {
    pageBrightWhenOppenNav ();
    }
    });
</script>

<div style="min-width:100px;width:<?php echo $this->d; ?>px;" class="sitecoretheme_menu_pannel <?php if( $this->alwaysOpen ): ?> sitecoretheme_menu_pannel_open<?php endif; ?> <?php if( !$this->menuIcons ): ?> _hide_menu_icons<?php endif; ?>">
  <div class="main_menu_navigation_fixed">

   <?php $user= $this->a;
    if($user==0):
    if( $this->viewer->getIdentity() ): ?>
      <?php $navigation = Engine_Api::_()->getApi('menus', 'core')->getNavigation('user_home'); ?>
      <div class="_main_menu-links-user" <?php if( $this->coverUserPhoto ): ?> style="background-image: url(<?php echo $this->coverUserPhoto->getPhotoUrl('thumb.cover') ?>)"<?php endif; ?>>
        <div class="_user_image">
          <a href="<?php echo $this->viewer()->getHref() ?>" >        
            <?php echo $this->itemPhoto($this->viewer(), 'thumb.icon') ?>
          </a>
        </div>
        <div class="_user_info">
          <div class="_user_name">
            <a href="<?php echo $this->viewer()->getHref() ?>" >
              <?php echo $this->viewer()->getTitle(); ?>
            </a>
          </div>
          <?php if( count($navigation) > 0 ): ?>
            <a class="_quicklink_arrow" id="sitecoretheme_user_quicklinks_action" href="javascript:void(0);"><i class="fa fa-angle-down"></i></a>
          <?php endif; ?>
        </div>
      </div>
      <?php if( count($navigation) > 0 ): ?>
        <div class="_user_quicklinks">
          <div class="_user_quicklinks_caret">
            <span class="_up_side"></span>
          </div>
          <div class="_quicklink_dropdown">
            <?php
            echo $this->navigation()
              ->menu()
              ->setContainer($navigation)
              ->setPartial(array('_navIcons.tpl', 'core'))
              ->render()
            ?>
          </div>
        </div>
      <?php endif; ?>
    <?php endif; ?>
    <?php endif; ?>
  </div>
  <div class="main_menu_left_panel_scroll scrollbars">
    <div class="main_menu_left_panel_section main_menu_navigation">
      <?php echo $menu; ?>
      <button style="background-color: #ffffff00;color: #0b578c;padding: 20%;display: flex;width: 100%;justify-content: center;font-size: 12px;box-shadow: none;font-weight: 600;" class="shobtn" onclick="showMore()" >See more</button>
    </div> 
   <?php $acc=$this->b;
  if($acc==0):
  if( $this->userSettingsNavigation ): ?>
      <div class="clear main_menu_left_panel_section menu_left_panel_settings">
        <div class="main_menu_left_panel_section_header">
          <a href="javascript:;" class="menu_left_panel_section_link">
            <i></i>
            <span><?php echo $this->translate("Account Settings") ?></span>
          </a>
        </div>
        <div class="main_menu_left_panel_section_body">
          <?php
          // Render the menu
          echo $this->navigation()
            ->menu()
            ->setContainer($this->userSettingsNavigation)
            ->render();
          ?>
        </div>
      </div>
    <?php endif; ?>
    <?php endif; ?>

    <?php 
$footer=$this->c;
if($footer==0):
if( $this->footerSection ): ?>
      <div class="clear main_menu_left_panel_section menu_left_panel_footer">
        <div class="main_menu_left_panel_section_body">
          <?php echo $this->content()->renderWidget("sitecoretheme.main-menu-footer", array(
            'logoPath' => $this->settings('sitecoretheme.header.logo.image', ''),
          )); ?>
        </div>
      </div>
    <?php endif; ?>
  <?php endif; ?>
  </div>
</div>
<!--<div class="sitecoretheme_main_menu_toggle panel-toggle"></div>-->
<script type="text/javascript">
  var a =  document.getElementsByClassName('navigation');
  for (var i = a.length - 1; i >= 0; i--) {
  var b = a[i].children;
  if (b.length <= <?php echo $this->e; ?>) {
    document.querySelectorAll('.shobtn').forEach(function(button) {
  button.style.display='none';
    }); 
  }
  for (var i = b.length - 1; i >= 0; i--) {
    if (i > <?php echo $this->e - 1; ?>) {
    b[i].addClass('listicon');
    b[i].style.display='none';
    }
  }
  }
  function showMore() {
 document.querySelectorAll('.listicon').forEach(function(button) {
  button.style.display='block';
    }); 
 document.querySelectorAll('.shobtn').forEach(function(button) {
  button.style.display='none';
    }); 
  } 
</script>
<script type="text/javascript">
  var verticalThemePannelMainMenu = function (type) {
    var setMenuStorage = function (hasOpen) {
      if (typeof (Storage) !== "undefined") {
        hasOpen = hasOpen ? (new Date()) : 0;
        localStorage.setItem("verticalMenuMainOpen", hasOpen);
      }
    };
    var hasMenuOpened = function () {
      if (typeof (Storage) !== "undefined" && matchMedia('only screen and (min-width: 768px)').matches) {
        var openOn = localStorage.getItem("verticalMenuMainOpen", 0);
        if (openOn && openOn != 0) {
          var todayDate = new Date();
          var openDate = new Date(openOn);
          var timeDiff = Math.abs(todayDate.getTime() - openDate.getTime());
          return timeDiff >= 600;
        }
      }
      return false;
    };
    var pannelElement = $(document).getElement('body');
    var scrollContentEl = pannelElement.getElement('.layout_sitecoretheme_menu_main .main_menu_left_panel_scroll');
    var fixedEl = pannelElement.getElement('.layout_sitecoretheme_menu_main .main_menu_navigation_fixed');
    var diffHeaderHeight = 0;
    var setPannelTop = function () {
      if (pannelElement.getElement('.layout_page_header .layout_main')) {
        diffHeaderHeight = pannelElement.getElement('.layout_page_header').getCoordinates().height;
        if (diffHeaderHeight < 63) {
          diffHeaderHeight = 63;
        }
        pannelElement.getElement('.layout_sitecoretheme_menu_main .sitecoretheme_menu_pannel').setStyles({
          'top': diffHeaderHeight + 'px'
        });
      }
    };
    var openPanel = function (event) {
      if (!event) {
        // pannelElement.addClass('panel-open');
      } else {
        pannelElement.toggleClass('panel-open');
      }
      setScrollBarContent();
      setMenuStorage(pannelElement.hasClass('panel-open'));
    };
    var setScrollBarContent = function () {
      setPannelTop();
      var contentHeight = (window.getSize().y - diffHeaderHeight) - fixedEl.getCoordinates().height;
      if (contentHeight != scrollContentEl.getCoordinates().height) {
        scrollContentEl.setStyle('height', contentHeight + 'px');
        scrollBar && scrollBar.updateScrollBars();
      }
    };
    var scrollBar;
    if (!pannelElement.getElement('.layout_page_header .layout_main .generic_layout_container .sitecoretheme_main_menu_toggle')) {
      new Element('div', {
        'class': 'sitecoretheme_main_menu_toggle fa header-panel-toggle'
      }).inject(pannelElement.getElement('.layout_page_header .layout_main .generic_layout_container'), 'top');
    }
    pannelElement.getElements('.sitecoretheme_main_menu_toggle').addEvent('click', openPanel);
    scrollContentEl.getElements('.sitecoretheme_main_menu_parent .collapse_icon').addEvent('click', function (event) {
      var hasOpen = $(event.target).getParent('.sitecoretheme_main_menu_parent').hasClass('submenu_expand');
      scrollContentEl.getElements('.sitecoretheme_main_menu_parent').removeClass('submenu_expand');
      if (!hasOpen) {
        $(event.target).getParent('.sitecoretheme_main_menu_parent').addClass('submenu_expand');
      }
    });
    scrollContentEl.getElements('.menu_left_panel_section_link').addEvent('click', function (event) {
      if ($(event.target).getParent('.main_menu_left_panel_section').hasClass('main_menu_left_panel_section_collapsed')){
      $(event.target).getParent('.main_menu_left_panel_section').removeClass('main_menu_left_panel_section_collapsed');
      } else {
        $(event.target).getParent('.main_menu_left_panel_section').addClass('main_menu_left_panel_section_collapsed');
      }
    });
    <?php if( $this->alwaysOpen ): ?>
      if (matchMedia('only screen and (min-width: 768px)').matches) {
        openPanel();
      }
      pannelElement.getElement('.layout_sitecoretheme_menu_main .sitecoretheme_menu_pannel').removeClass('sitecoretheme_menu_pannel_open');
<?php else: ?>
      $(document).getElement('body').addEvent('click', function (event) {
        $el = $(event.target);
        if (!$el.getParent('.layout_sitecoretheme_menu_main') && !$el.getParent('.sitecoretheme_main_menu_toggle') && !$el.hasClass('sitecoretheme_main_menu_toggle')) {
          pannelElement.removeClass('panel-open');
          setMenuStorage(0);
        }
      });
      setPannelTop();
      if (hasMenuOpened()) {
        openPanel();
      }
      pannelElement.addClass('global_sitecoretheme_panel_animation');
<?php endif; ?>
    window.addEvent('resize', setScrollBarContent);
    setScrollBarContent();
    setTimeout(setScrollBarContent, 500);
    //scrollContentEl.scrollbars({
    //  scrollBarSize: 10,
    //  fade: !("ontouchstart" in document.documentElement),
    //  barOverContent: true
   // });
   // scrollBar = scrollContentEl.retrieve('scrollbars');
    //scrollBar.element.getElement('.scrollbar-content-wrapper').setStyle('float', 'none');
   // scrollBar.element.getElement('.scrollbar-content-wrapper').setStyle('margin-right', '0%');
   // scrollBar.updateScrollBars();
    $('sitecoretheme_user_quicklinks_action') && $('sitecoretheme_user_quicklinks_action').addEvent('click', function () {
      fixedEl.getElement('._user_quicklinks').toggleClass('_user_quicklinks_show');
//      setTimeout(setScrollBarContent, 500);
    });
    en4.core.runonce.add(setScrollBarContent);
  };
  verticalThemePannelMainMenu('<?php echo $this->menuPannelType ?>');
</script>
<style type="text/css">
  .global_sitecoretheme_left_panel .layout_sitecoretheme_menu_main > .sitecoretheme_menu_pannel .main_menu_navigation .navigation>li.active {
    background-color: rgba(255 255 255) !important;
}
  .layout_sitecoretheme_menu_main > .sitecoretheme_menu_pannel .main_menu_navigation .navigation > li a:link, .layout_sitecoretheme_menu_main > .sitecoretheme_menu_pannel .main_menu_navigation .navigation > li a:visited {
    color: #86868659 !important;
    text-decoration: none;
}
  .global_sitecoretheme_left_panel.panel-open .layout_sitecoretheme_menu_main > .sitecoretheme_menu_pannel .main_menu_navigation .navigation>li>a:hover {
    background-color: transparent;
    color: #000;
    border-radius: 0;
    color: #505050B3 !important;
    text-decoration: none;
}
  .global_sitecoretheme_left_panel .layout_sitecoretheme_menu_main > .sitecoretheme_menu_pannel .main_menu_navigation .navigation>li:hover {
    background-color: rgb(255 255 255 / 8%);
}

  .active > a > i.menulist {
    color: #0b578c !important;
  }
  .active > a > div > i._buttonlink {
    filter: none;
     opacity: 1 !important; 
  }
  .active > a > div > span {
    color: #0b578c !important; 
  }
  .con_buttonlink{
    display: flex;
    flex-direction: column;
    align-items: center;
    color: inherit;
  }
  ._buttonlink{
    filter: grayscale(1);
    opacity: 20% !important;
    width: 30px !important;
    height: 30px !important;
    background-size: cover;
  }
  .global_sitecoretheme_left_panel.panel-open .layout_sitecoretheme_menu_main > .sitecoretheme_menu_pannel .main_menu_navigation .navigation>li>a:hover .con_buttonlink > i._buttonlink{
    transition: all .2s ease-in-out;
    filter: grayscale(1);
    opacity: 60% !important;
  }
  .global_sitecoretheme_left_panel.panel-open .layout_sitecoretheme_menu_main > .sitecoretheme_menu_pannel .main_menu_navigation .navigation>li.active>a:hover .con_buttonlink > i._buttonlink{
    transition: all .2s ease-in-out;
    filter: none;
    opacity: 1 !important;
  }

 .menuicontext {
    display: flex;
    justify-content: center;
    font-weight: 400;
    font-size: 11px;
    font-weight: 500;
    letter-spacing: 0.16px;
    color: inherit;
    text-transform: none !important;

  }
  .scrollbar-content {
    overflow: overlay !important;
  }
   @media (min-width: 1300px){
  div#global_wrapper {
    margin-left: 0 !important;
    padding: .9% 1% 0% calc(<?php echo $this->d; ?>px + 1%) !important;
  }
  .sitecoretheme_top_header_container ._main_menu_toggle_wapper ._main_menu_toggle {
    display: none;
}
  div#global_footer{
    position: relative;
    padding: 0% 1% 0 calc(<?php echo $this->d; ?>px + 1%) !important;
    margin-left: 0 !important;
  }
  div.layout_sitecoretheme_banner_images{
    position: relative;
    padding: .9% 1% 0 calc(<?php echo $this->d; ?>px + 1%) !important;
    margin-left: 0 !important;
  }
}
  /*i.fa {
    display: flex;
    justify-content: center;
    margin: 10% 0% 10% 20%;
}*/

.global_sitecoretheme_left_panel .layout_sitecoretheme_menu_main > .sitecoretheme_menu_pannel .main_menu_navigation .menu_core_main i {
    margin: 0% 0% 0% 0%;
    line-height: 1.5;
    width: 100%;
    font-size: 170%;
    font-weight: normal;
    opacity: 1;
    display: flex;
    color: inherit;
    justify-content: center;
}
 }
</style>

<?php
$active = $this->active;
if($active['action'] == 'home' and $active['module'] == 'user'): ?>
<script type="text/javascript">
  document.getElementById('mainmenusitecoretheme-Home').parentElement.classList.add('active');
</script>
<?php endif; ?>


<?php
if($active['action'] == 'browse' and $active['module'] == 'user'): ?>
<script type="text/javascript">
  document.getElementById('mainmenusitecoretheme-Members').parentElement.classList.add('active');
</script>
<?php endif; ?>



<?php
if($active['module'] == 'sitecrowdfunding'): ?>
<script type="text/javascript">
  document.getElementById('mainmenusitecoretheme-Projects').parentElement.classList.add('active');
</script>
<?php endif; ?>


<!-- <?php
//if($active['module'] == 'sitepage'): ?>
<script type="text/javascript">
  document.getElementById('mainmenusitecoretheme-Organizations').parentElement.classList.add('active');
</script>
<?php// endif; ?> -->


<?php
if($active['module'] == 'sitepage' and $active['controller'] == 'index' and $active['action'] == 'view'): 
    $sitepage = Engine_Api::_()->core()->getSubject('sitepage_page');
    $subjectId = $sitepage->getIdentity();?>
        <?php if ($subjectId == 52): ?>
              <script type="text/javascript">
                document.getElementById('mainmenusitecoretheme-Platforms').parentElement.classList.add('active');
              </script>
        <?php else: ?> 
              <script type="text/javascript">
                document.getElementById('mainmenusitecoretheme-Organizations').parentElement.classList.add('active');
              </script>
        <?php endif ?>
<?php elseif ($active['module'] == 'sitepage'):?>
  <?php if (isset($active['page_id']) and $active['page_id']==52 ): ?>
             <script type="text/javascript">
                document.getElementById('mainmenusitecoretheme-Platforms').parentElement.classList.add('active');
              </script>
  <?php else: ?>
    <script type="text/javascript">
      document.getElementById('mainmenusitecoretheme-Organizations').parentElement.classList.add('active');
    </script>
  <?php endif ?>
<?php endif; ?>




<?php
if($active['controller'] == 'methodologies' or $active['controller'] == 'methodology-profile'): ?>
<script type="text/javascript">
  document.getElementById('mainmenusitecoretheme-Methodologies').parentElement.classList.add('active');
</script>
<?php endif; ?>

<script type="text/javascript">
  <?php if( $this->viewer->getIdentity() ): ?>
  let tempurl = document.getElementById("mainmenusitecoretheme-Invite").href;
  document.getElementById("mainmenusitecoretheme-Invite").setAttribute("onclick","Smoothbox.open('"+tempurl +"')");
  document.getElementById("mainmenusitecoretheme-Invite").href = "javascript:void(0)";
<?php endif; ?>
</script>

