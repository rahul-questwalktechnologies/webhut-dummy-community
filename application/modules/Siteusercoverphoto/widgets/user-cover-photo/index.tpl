<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteusercoverphoto
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2013-06-03 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/styles.css');
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/follow.js');
$this->headScript()
  
  ->appendFile($this->layout()->staticBaseUrl . 'externals/jQuery/jquery-ui.js')
  ->appendFile($this->layout()->staticBaseUrl . 'externals/jQuery/imagesloaded.pkgd.js')
  ->appendFile($this->layout()->staticBaseUrl . 'externals/jQuery/jquery.drag-n-crop.js');
  
$this->headLink()
  ->appendStylesheet($this->layout()->staticBaseUrl . 'externals/jQuery/jquery.drag-n-crop.css');
?>

<?php if( !$this->setMessage ): ?>

  <?php
    $this->headTranslate(array('Cancel Friend Request', 'Add Friend', 'Remove Friend', 'Cancel Follow Request', 'Follow', 'Unfollow', 'Approve Follow Request', 'Unfollow', 'Approve Friend Request', 'Leave Event', 'Join Event', 'Request Invite'));
  ?>

  <?php if( (empty($this->showContent) || !engine_in_array('mainPhoto', $this->showContent) ) ): ?>
    <style type="text/css">
      div.tabs_alt {
        margin-left: 0 ;
      }
      .seaocore_profile_cover_head_section_inner{
        margin-left: 0 !important;
      }
    </style>
  <?php endif; ?>

  <?php
    if( $this->profile_like_button == 1 ) {
      $this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/like.js');
    }
    $this->headScript()
      ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteusercoverphoto/externals/scripts/core.js')
      ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteusercoverphoto/externals/scripts/friends.js');
    $this->headLink()
      ->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/style_coverphoto.css')
      ->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/styles.css');

    if( $this->change_tab_position && 0 ) {
      $this->headLink()
        ->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/style_tabs.css');
    }
    $minHeight = 200;
  ?>

  <?php if( !empty($this->cover_photo_preview) ): ?>
    <?php $href = $this->viewer()->getHref(); ?>
    <div class="tip">
      <span> 
        <?php echo $this->translate('Here, you can upload and set default user cover photo for various pages on your site (Note: This photo will be displayed on various pages as configured by you from the Layout Editor, until members upload a cover photo.). Please %s to go to your profile.', "<a href='$href'>click here</a>"); ?>
      </span>
    </div><br />
  <?php endif; ?>
  <?php if( isset($this->user->level_id) ): ?>
    <?php $level_id = $this->user->level_id; ?>
  <?php else: ?>
    <?php $level_id = 0; ?>
  <?php endif; ?>

  <?php
    $photo_preview_id = Engine_Api::_()->getApi("settings", "core")->getSetting("siteusercoverphoto.cover.photo.preview.level.$level_id.id");
    $class = "seaocore_profile_cover_wrapper";
    if( $this->cover_photo_preview == 2 ) {
      $class = "collage_image_container";
    } elseif( $this->cover_photo_preview == 3 ) {
      $class = "trans_cover_temp";
    }
  ?>
  <div class="<?php echo $class ?>">
    <?php if( $this->sitememberEnabled ): ?>
      <div class="prelative">
        <?php if( is_array($this->showContent) && engine_in_array('featured', $this->showContent) && $this->featured ): ?>
          <span title="<?php echo $this->translate('Featured') ?>" class="seaocore_list_featured_label"><?php echo $this->translate('Featured') ?></span>
        <?php endif; ?> 
        <?php if( is_array($this->showContent) && engine_in_array('sponsored', $this->showContent) && $this->sponsored ): ?>
          <div class="seaocore_coverphoto_profile_label" style='background: <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitemember.sponsoredcolor', '#FC0505'); ?>;'>
            <?php echo $this->translate('SPONSORED'); ?>
          </div>
        <?php endif; ?> 
      </div>
    <?php endif; ?>

    <div class="seaocore_profile_cover_photo_wrapper seaocore_profile_fullwidth_cover_photo <?php if( $this->change_tab_position ): ?> seaocore_profile_cover_inside_tabs <?php endif; ?>" id="siteuser_cover_photo" style='height:<?php echo (!empty($this->user->user_cover) || !empty($this->can_edit) || $photo_preview_id) ? $this->columnHeight : $minHeight; ?>px;'>
    </div>
    <?php if( $this->change_tab_position ): ?>
      <?php $tagClass = array('', 'default_temp_tabs', 'collage_image_temp_tabs', 'transparent_cover_tabs'); ?>
      <div class = "seaocore_cover_inside_container_tabs dnone b_medium <?php echo $tagClass[$this->cover_photo_layout] ?> <?php echo $this->noProfilePhoto ? "seaocore_profile_cover_no_profile_photo" : ''; ?>" ></div>
    <?php endif; ?> 
  </div>
  <div class = "clr"></div>
  <?php if( isset($this->user->user_id) ) :
    ?>
    <?php $user_id = $this->user->user_id; ?>
  <?php else : ?>
    <?php $user_id = 0; ?>
  <?php endif; ?>

  <script type="text/javascript">

    window.addEventListener('DOMContentLoaded', function() { 
      /*  Add a class if not in 1 column  */
      var globalContentElement = en4.seaocore.getDomElements('content');
      var parentDiv = scriptJquery('.layout_siteusercoverphoto_user_cover_photo').parent('.layout_middle');
      document.seaoCoverPhoto = Siteusercoverphoto({

        block: scriptJquery('#siteuser_cover_photo'),
        photoUrl: '<?php echo $this->url(array('action' => 'get-cover-photo', 'user_id' => $user_id, 'special' => 'cover', 'cover_photo_preview' => $this->cover_photo_preview, 'cover_photo_layout' => $this->cover_photo_layout, 'level_id' => $this->level_id, 'profile_like_button' => $this->profile_like_button), 'siteusercoverphoto_profilepage', true); ?>',
        buttons: 'siteusercoverphoto_cover_options',
        positionUrl: '<?php echo $this->url(array('action' => 'reset-position-cover-photo', 'user_id' => $user_id, 'cover_photo_preview' => $this->cover_photo_preview, 'cover_photo_layout' => $this->cover_photo_layout, 'level_id' => $this->level_id, 'profile_like_button' => $this->profile_like_button), 'siteusercoverphoto_profilepage', true); ?>',
        position:<?php echo Zend_Json_Encoder::encode(array('top' => 0, 'left' => 0)); ?>,
        cover_photo_preview: '<?php echo $this->cover_photo_preview; ?>',
        editFontColor: '<?php echo $this->editFontColor; ?>',
        contentFullWidth: 1,
        showContent:<?php echo Zend_Json_Encoder::encode($this->showContent) ?>
      });

    });
    function showSmoothBox(url) {
      Smoothbox.open(url);
    }

    (function () {
      <?php if( $this->cover_photo_layout == 1 ) : ?>
        scriptJquery(".layout_siteusercoverphoto_user_cover_photo").addClass("seao_default_cover_temp");
      <?php elseif( $this->cover_photo_layout == 2 ) : ?>
        scriptJquery(".layout_siteusercoverphoto_user_cover_photo").addClass("collage_image_template");
      <?php elseif( $this->cover_photo_layout == 3 ) : ?>
        scriptJquery(".layout_siteusercoverphoto_user_cover_photo").addClass("transparent_cover_temp");
        scriptJquery(".seaocore_profile_cover_wrapper").addClass("trans_cover_temp");
      <?php endif; ?>
    })();

    <?php if( $this->change_tab_position ): ?>
      setTimeout(function () {
        var seaoCoreOutsidetabContainerSwitch = window.seaoCoreOutsidetabContainerSwitch = function (element) {
          element = scriptJquery(element);
          if (element.prop("tagName").toLowerCase() == 'a') {
            element = element.parent('li'); 
          }
          element.closest('.tabs_parent').find('ul > li').removeClass('active');
          var myContainer = scriptJquery(document.body).find('.seaocore_cover_org_container_tabs').parent();
          scriptJquery(document.body).find('.seaocore_cover_org_container_tabs').addClass('tab_collapsed');
          myContainer.children('div:not(.tabs_alt)').css('display', 'none');
          myContainer.find('ul > li').removeClass('active');
          element.attr('class').split(' ').forEach(function (className) {
            className = className.trim();
            if (className.match(/^tab_[0-9]+$/)) {
              myContainer.children('div.' + className).css('display', null);
              element.addClass('active');
              
              if(myContainer.find('ul > li.' + className + ' > a').length) {
                myContainer.find('ul > li.' + className + ' > a').trigger('click');
              }

              if(myContainer.find('ul > li.' + className + '').length) {
                myContainer.find('ul > li.' + className + '').trigger('click');
              }

              if(myContainer.find('ul').length) {
                myContainer.find('ul').trigger('click');
              }
            }
          });

        };

        var covertabContainer = scriptJquery(document.body).find('.generic_layout_container.layout_middle div.generic_layout_container.layout_core_container_tabs');
        if (covertabContainer.length) {
          var orgTabs = covertabContainer.find('div.tabs_alt.tabs_parent');
          var tabsEl = orgTabs.clone();
          tabsEl.find('ul').attr('id', 'main_tabs');
          tabsEl.find('ul > li > a').each(function (i, el) {
            if (scriptJquery(this).attr('onclick'))
              scriptJquery(this).attr('onclick', scriptJquery(this).attr('onclick').replace('tabContainerSwitch', 'seaoCoreOutsidetabContainerSwitch'));
          });
          tabsEl.find('ul > li.more_tab ul > li').each(function (i, el) {
            if (scriptJquery(this).attr('onclick'))
              scriptJquery(this).attr('onclick', scriptJquery(this).attr('onclick').replace('tabContainerSwitch', 'seaoCoreOutsidetabContainerSwitch'));
          });
          orgTabs.addClass('seaocore_cover_org_container_tabs');
          tabsEl.appendTo(scriptJquery(document.body).find(".seaocore_cover_inside_container_tabs"));
          scriptJquery(document.body).find(".seaocore_cover_inside_container_tabs").removeClass('dnone');
        }

      },250);

      <?php if( $this->tab ): ?>
        setTimeout(function () {
          if (scriptJquery('.tab_layout_advancedactivity_home_feeds').length) {
            seaoCoreOutsidetabContainerSwitch(scriptJquery('.tab_layout_advancedactivity_home_feeds'), 'generic_layout_container layout_advancedactivity_home_feeds'); 
          }
        }, 280);
      <?php endif; ?>

    <?php endif; ?>
    <?php if( $this->contentFullWidth ): ?>
      (function () {
        var globalContentElement = en4.seaocore.getDomElements('content');
        if (scriptJquery('.layout_main')) {
          scriptJquery('.layout_main').css({
            //  'width': globalContentWidth,
            'width': '100%',
            'margin': '0 auto'
          });
          scriptJquery('#'+globalContentElement).css({
            'width': '100%',
            'maxWidth': '100%',
            'paddingLeft': 0,
            'paddingRight': 0
          });
          <?php if(!Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitelinkedin')): ?>
          scriptJquery('#'+globalContentElement).parent().css({
            'paddingTop': 0
          });
          <?php endif; ?>
        }
      })();
    <?php endif; ?>
  </script>
  <?php $resetcolumnHeight = $this->columnHeight - 40; ?>
  <style type="text/css">

    .seaocore_profile_cover_photo{
      height: <?php echo $this->columnHeight ?>px;
    }
    .seaocore_profile_fullwidth_cover_photo .cover_photo_wap, .seaocore_profile_fullwidth_cover_photo .seaocore_profile_cover_head_section_inner{
      height: <?php echo $this->columnHeight ?>px;
    }
    #siteuser_cover_photo #siteusercover_middle_content {
      height: <?php echo $this->columnHeight ?>px;
      margin-top: -<?php echo $this->columnHeight ?>px;
    }
  </style>
<?php else: ?>

  <div class="tip">
    <span>
      <?php $description = Zend_Registry::get('Zend_Translate')->_("You\'re a Super Admin and this message is visible only to you. (Note: The 'User Cover Photo and Information' widget is dependent on the 'SocialEngine Official Album Plugin' or <a href='https://socialengine.younetco.com/advanced-album.html' target='_blank'>'Younet:Advanced Album plugin'</a>.)"); ?>
      <?php echo $description; ?>
    </span>
  </div><br />
<?php endif; ?>


<?php if( Engine_Api::_()->seaocore()->getCurrentActivateTheme() ): ?>    
  <style type="text/css">
    .layout_main {
      margin: 0 auto;
    }
  </style>
<?php endif; ?>
<?php $themeArray = $this->layout()->themes; ?>
<?php
  if( isset($themeArray[0]) ) {
    $theme = $this->layout()->themes[0];
  }
?>
<?php if( $theme == 'insignia' ): ?>
  <style type="text/css">
    .layout_main {
      width: 90%;
      margin: 0 auto;
    }
  </style>
<?php endif; ?>