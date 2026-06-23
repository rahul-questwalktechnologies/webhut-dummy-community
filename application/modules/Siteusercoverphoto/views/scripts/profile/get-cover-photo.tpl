<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteusercoverphoto
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: get-cover-photo.tpl 6590 2013-06-03 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
  $this->headScript()
    
    ->appendFile($this->layout()->staticBaseUrl . 'externals/jQuery/jquery-ui.js')
    ->appendFile($this->layout()->staticBaseUrl . 'externals/jQuery/imagesloaded.pkgd.js')
    ->appendFile($this->layout()->staticBaseUrl . 'externals/jQuery/jquery.drag-n-crop.js');
    
  $this->headLink()
    ->appendStylesheet($this->layout()->staticBaseUrl . 'externals/jQuery/jquery.drag-n-crop.css');
?>
<?php
$fullSiteMode = !Engine_API::_()->seaocore()->isMobile() && Engine_API::_()->seaocore()->checkSitemobileMode('fullsite-mode');
?>

<script type="text/javascript">
    var fullSiteMode = '<?php echo $fullSiteMode; ?>';
</script>   

<?php
$this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteusercoverphoto/externals/scripts/core.js')
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteusercoverphoto/externals/scripts/friends.js');
$this->headLink()
        ->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/style_coverphoto.css');
?>
<?php $user_level_id = $this->user->level_id; ?>
<?php if (empty($this->cover_photo_preview)): ?>
    <?php if (Engine_Api::_()->authorization()->isAllowed('siteusercoverphoto', $this->user, 'upload') && $this->photo): ?>
        <div class="seaocore_profile_cover_photo cover_photo_wap b_dark">
            <?php if (empty($this->can_edit)) : ?>
                <a href="<?php echo $this->photo->getHref(); ?>" onclick='openSeaocoreLightBox("<?php echo $this->photo->getHref(); ?>");return false;'>
                <?php endif; ?>
                <?php echo $this->itemPhoto($this->photo, 'thumb.cover', '', array('align' => 'left', 'class' => 'cover_photo', 'id' => 'user_cover_image', 'style' => 'top:' . $this->coverTop . 'px')); ?>
                <?php if (empty($this->can_edit)) : ?></a><?php endif; ?>
            <?php if (!empty($this->can_edit)) : ?>
                <div class="cover_tip_wrap dnone">
                    <div class="cover_tip"><?php echo $this->translate("Drag to Reposition Cover Photo") ?></div>
                </div>
                <input type="hidden" name="cover_top" id="cover_top" value="<?php echo $this->coverTop;?>">
            <?php endif; ?>
        </div> <!--//empty($this->user->user_cover) && !$this->photo &&--> 
    <?php elseif (Engine_Api::_()->getApi("settings", "core")->getSetting("siteusercoverphoto.cover.photo.preview.level.$user_level_id.id")): ?>
        <div class="seaocore_profile_cover_photo cover_photo_wap b_dark">
          <img src="<?php echo Engine_Api::_()->storage()->get(Engine_Api::_()->getApi("settings", "core")->getSetting("siteusercoverphoto.cover.photo.preview.level.$user_level_id.id"), 'thumb.cover')->map() ?>" align="left" class="cover_photo" style="top:<?php echo $this->coverTop ?>px" />
        </div>
    <?php else: ?>
        <div class="seaocore_profile_cover_photo_empty"></div>
    <?php endif; ?>

    <?php if ($this->contentFullWidth): ?>
        <div id="siteusercover_middle_content">
            <?php //GET MAIN PHOTO CONTENT;?>
              <?php
              $id = null;
              $coreMenus = Engine_Api::_()->getApi('menus', 'core');
              $this->navigation = $navigation = $coreMenus->getNavigation('user_settings', ( $id ? array('params' => array('id' => $id)) : array()));
              $strach_main_photo = Engine_Api::_()->getApi("settings", "core")->getSetting('siteusercoverphoto.strach.main.photo', 1);
              ?>
              <?php if (!Engine_Api::_()->core()->hasSubject('user')): ?>
                <?php $this->navigationProfile = $coreMenus->getNavigation('user_home'); ?>
              <?php else: ?>
                <?php $this->navigationProfile = $coreMenus->getNavigation('user_profile'); ?>
              <?php endif; ?>
              <?php
              $this->headScript()
                      ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteusercoverphoto/externals/scripts/core.js')
                      ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/like.js')
                      ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteusercoverphoto/externals/scripts/friends.js');
              $this->headLink()
                      ->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/style_coverphoto.css');
              ?>
              
              <?php if (is_array($this->showContent) && engine_in_array('mainPhoto', $this->showContent)): ?>
                <div class="seaocore_profile_main_photo_wrapper">
                  <div class="seaocore_profile_main_photo b_dark">
                    <div class="item_photo <?php if ($strach_main_photo): ?> show_photo_box <?php endif; ?>">
                      <?php if (empty($this->cover_photo_preview)): ?>
                        <?php
                        $href = Engine_Api::_()->seaocore()->getUserPhotoHref($this->user);
                        ?>
                        <?php if (empty($this->can_edit) && $href) : ?>
                          <a href="<?php echo $href; ?>" onclick='openSeaocoreLightBox("<?php echo $href; ?>");
                                    return false;'>
                          <?php endif; ?>
                          <?php // echo $this->itemPhoto($this->user, 'thumb.profile', '', array('align' => 'left', 'id' => 'user_profile_photo')); ?>
                          <?php if($this->user->getPhotoUrl('thumb.profile')):?>
                          <span style="background-image:url('<?php echo $this->user->getPhotoUrl('thumb.profile');?>'); text-align:left;" id="user_profile_photo"></span>
                          <?php else:?>
                           <span style="background-image:url('application/modules/User/externals/images/nophoto_user_thumb_profile.png'); text-align:left;" id="user_profile_photo"></span>
                          <?php endif;?>
                          <?php if (empty($this->can_edit) && $href) : ?></a><?php endif; ?>
                          <?php else: ?>
                          <span style="background-image:url('application/modules/User/externals/images/nophoto_user_thumb_profile.png'); text-align:left;" id="user_profile_photo"></span>
                      <?php endif; ?>
                    </div>
                  </div>
                  <?php if (!empty($this->can_edit)) : ?>
                    <div id="siteusercoverphoto_main_options" class="seaocore_profile_cover_options <?php if (empty($this->user->photo_id) && empty($this->cover_photo_preview)) : ?> dblock <?php endif; ?> <?php if (!empty($this->cover_photo_preview)) : ?> seaocore_profile_main_photo_options dnone <?php else: ?> seaocore_profile_main_photo_options <?php endif; ?>">
                      <ul class="edit-button">
                        <li> 
                          <span class="seaocore_profile_cover_btn">
                            <?php if (!empty($this->user->photo_id)) : ?>							
                              <i class="seaocore_profile_cover_icon_photo_edit"><?php echo $this->translate("Edit Profile Picture"); ?></i>							
                            <?php else: ?>							
                              <i class="seaocore_profile_cover_icon_photo_add"><?php echo $this->translate("Add Profile Picture"); ?></i>							
                            <?php endif; ?>
                          </span>  
              
                          <ul class="seaocore_profile_options_pulldown">
                            <li>
                              <a href='<?php echo $this->url(array('action' => 'upload-cover-photo', 'user_id' => $this->user->user_id, 'special' => 'profile'), 'siteusercoverphoto_profilepage', true); ?>'  class="seaocore_profile_cover_icon_photo_upload smoothbox"><?php echo $this->translate('Upload Photo'); ?></a>
                            </li>
                            <li>
                              <?php echo $this->htmlLink($this->url(array('action' => 'get-albums-photos', 'user_id' => $this->user->user_id, 'recent' => 1, 'special' => 'profile'), 'siteusercoverphoto_profilepage', true), $this->translate('Choose from Albums'), array(' class' => 'seaocore_profile_cover_icon_photo_view smoothbox')); ?>
                            </li> 
                            
                            <?php if (!empty($this->user->photo_id)) : ?>
                              <li>
                                <?php echo $this->htmlLink(array('route' => 'siteusercoverphoto_profilepage', 'action' => 'remove-cover-photo', 'user_id' => $this->user->user_id, 'special' => 'profile'), $this->translate('Remove'), array(' class' => 'smoothbox seaocore_profile_cover_icon_photo_delete')); ?>
                              </li>
                            <?php endif; ?>
                          </ul>
                        </li>
                      </ul>
                    </div>
                  <?php endif; ?>	
                </div>
              <?php endif; ?>
              
              <div class="seaocore_profile_cover_head_section_inner" id="seaocore_profile_cover_head_section_inner">
                  <?php if (is_array($this->showContent) && (engine_in_array('title', $this->showContent) || engine_in_array('rating', $this->showContent))): ?>
                  <?php if (empty($this->cover_photo_preview)): ?>
                    <div class="seaocore_profile_coverinfo_status">
                      <div class="fleft">
                        <h2 style="color:<?php echo $this->fontcolor; ?>">
                        <?php if (engine_in_array('title', $this->showContent)): ?>
                          <?php echo $this->user->getTitle(); ?>
                        <?php endif; ?>
                      
                        <?php if (Engine_Api::_()->hasModuleBootstrap('siteverify')): ?>
                          <?php $verify_count = Engine_Api::_()->getDbtable('verifies', 'siteverify')->getVerifyCount($this->user->user_id); ?>
                          <?php $verify_limit = Engine_Api::_()->authorization()->getPermission($this->user->level_id, 'siteverify', 'verify_limit'); ?>
                          <?php if (!empty($this->showContent) && engine_in_array("verify", $this->showContent) && ($verify_count >= $verify_limit)): ?>  
                          <span class="siteverify_tip_wrapper">
                              <i class="sitemember_list_verify_label mleft5"></i>
                              <span class="siteverify_tip"><?php echo $this->translate('Verified'); ?><i></i></span>
                          </span>
                          <?php endif; ?>
                        <?php endif; ?>
                        </h2>
                      </div>
                        
                      <?php if (engine_in_array('rating', $this->showContent)): ?>
                        <?php if (Engine_Api::_()->hasModuleBootstrap('sitemember')): ?>
                          <div class="mtop5"> 
                            <?php echo $this->content()->renderWidget("sitemember.user-ratings"); ?>
                          </div>
                        <?php endif; ?>
                      <?php endif; ?>
                    </div>
                  <?php else: ?>
                    <div class="seaocore_profile_coverinfo_status">
                      <h2 style="color:<?php echo $this->fontcolor; ?>"><?php echo $this->translate("Display Name") ?></h2>
                    </div>    
                  <?php endif; ?>
                <?php endif; ?>
                <?php if (is_array($this->showContent) && (($this->profile_like_button == 1) || engine_in_array('friendShipButton', $this->showContent) || engine_in_array('composeMessageButton', $this->showContent) || engine_in_array('updateInfoButton', $this->showContent) || engine_in_array('settingsButton', $this->showContent) || engine_in_array('optionsButton', $this->showContent))): ?>
                  <div class="seaocore_profile_coverinfo_buttons">
                    <?php if ($this->profile_like_button == 1) : ?>
                      <div>
                        <?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitelike')): ?>
                          <?php echo $this->content()->renderWidget("sitelike.commoncover-like-button"); ?>
                        <?php else: ?>
                          <?php echo $this->content()->renderWidget("seaocore.like-button"); ?>
                        <?php endif; ?>
                      </div>	
                    <?php endif; ?>

                    <?php $followEnabled = Engine_Api::_()->getApi("settings", "core")->getSetting('user.friends.direction', 1) && Engine_Api::_()->getApi("settings", "core")->getSetting('sitemember.user.follow.enable', 1); ?>
                    <?php if ($followEnabled && engine_in_array('followButton', $this->showContent)): ?>
                      <div>
                        <?php echo $this->content()->renderWidget("seaocore.seaocore-follow"); ?>
                      </div>
                    <?php endif; ?>
                      
                      <?php if (engine_in_array('reviewbutton', $this->showContent)): ?>
                          <?php if (Engine_Api::_()->hasModuleBootstrap('sitemember')): ?>
                              <?php $reviewButton = $this->content()->renderWidget("sitemember.review-button", array('cover_photo' => 1)); ?>
                              <?php echo strlen($reviewButton) > 15 ? $reviewButton : ''; ?>
                          <?php endif; ?>
                      <?php endif; ?>
                      
                    <?php if (engine_in_array('friendShipButton', $this->showContent) && $this->UserFriendshipAjax($this->user)): ?>
                      <div class="seaocore_button" id="friendship_user">
                        <?php echo $this->UserFriendshipAjax($this->user) ?>
                      </div>
                    <?php endif; ?>
              
                    <?php if (engine_in_array('composeMessageButton', $this->showContent) && $this->Message($this->user)): ?>   
                      <div class="seaocore_button">
                        <?php echo $this->Message($this->user) ?>
                      </div>
                    <?php endif; ?>
              
                    
                    <?php if (isset($this->user) && ($this->user->getIdentity() == $this->viewer()->getIdentity())) : ?>
                      <?php if (engine_in_array('updateInfoButton', $this->showContent)): ?>
                        <div class="seaocore_button">
                          <a href="<?php echo $this->url(array('action' => 'profile', 'controller' => 'edit'), 'user_extended', true); ?>"><i class="fa fa-edit"></i>
                            <span><?php echo $this->translate("Update Info"); ?></span>
                          </a>
                        </div>
                      <?php endif; ?>
              
                      <?php if (engine_in_array('settingsButton', $this->showContent)): ?>
                        <div class="seaocore_button seaocore_profile_settings_btn prelative" id="setting_button_dropdown">
                          <a href="javascript:void(0);" onclick="showSettingsOptions();" class="default_profile_coverinfo_buttons_dropdown"><i class="fa fa-cog"></i>
                            <span><?php echo $this->translate("Settings"); ?></span>
                          </a>
                          <ul class="seaocore_profile_options_pulldown siteuser_cover_settings" id="siteuser_cover_settings_pulldown" style="display:none;">
                            <li>
                              <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render(); ?>
                            </li>
                          </ul>
                        </div>
                      <?php endif; ?>
                    <?php endif; ?>
              
                    <?php if (engine_in_array('optionsButton', $this->showContent) && $this->viewer()->getIdentity()): ?>
                      <div class="seaocore_button seaocore_profile_option_btn prelative" id="others_button_dropdown">
                        <a href="javascript:void(0);" onclick="showPulDownOptions();" class="default_profile_coverinfo_buttons_dropdown"><i class="fa fa-plus"></i><?php echo $this->translate("Others"); ?></a>
                        <ul class="seaocore_profile_options_pulldown" id="siteuser_cover_settings_options_pulldown" style="display:none;right:0;">
                          <li>
                            <?php echo $this->navigation()->menu()->setContainer($this->navigationProfile)->setPartial(array('_navIcons.tpl', 'core'))->render(); ?>
                          </li>
                        </ul>
                      </div>
                    <?php endif; ?>
              
                  </div>
                <?php endif; ?>
                <?php if (Engine_Api::_()->hasModuleBootstrap('facebookse') && ($this->profile_like_button == 2)): ?>
                  <div class="seaocore_profile_cover_fb_like_button"> 
                    <?php echo $this->content()->renderWidget("facebookse.facebookse-commonlike", array('module_current' => 'user', 'requested_uri' => $this->user->getHref())); ?>
                  </div>	
                <?php endif; ?>
              
              </div>
              
              <div class="clr"></div>
        </div>
      <?php else: ?>
      <?php //GET MAIN PHOTO CONTENT;?>
      <?php
        $id = null;
        $coreMenus = Engine_Api::_()->getApi('menus', 'core');
        $this->navigation = $navigation = $coreMenus->getNavigation('user_settings', ( $id ? array('params' => array('id' => $id)) : array()));
        $strach_main_photo = Engine_Api::_()->getApi("settings", "core")->getSetting('siteusercoverphoto.strach.main.photo', 1);
        ?>
        <?php if (!Engine_Api::_()->core()->hasSubject('user')): ?>
          <?php $this->navigationProfile = $coreMenus->getNavigation('user_home'); ?>
        <?php else: ?>
          <?php $this->navigationProfile = $coreMenus->getNavigation('user_profile'); ?>
        <?php endif; ?>
        <?php
        $this->headScript()
                ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteusercoverphoto/externals/scripts/core.js')
                ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/like.js')
                ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteusercoverphoto/externals/scripts/friends.js');
        $this->headLink()
                ->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/style_coverphoto.css');
        ?>
        
        <?php if (is_array($this->showContent) && engine_in_array('mainPhoto', $this->showContent)): ?>
          <div class="seaocore_profile_main_photo_wrapper">
            <div class="seaocore_profile_main_photo b_dark">
              <div class="item_photo <?php if ($strach_main_photo): ?> show_photo_box <?php endif; ?>">
                <?php if (empty($this->cover_photo_preview)): ?>
                  <?php
                  $href = Engine_Api::_()->seaocore()->getUserPhotoHref($this->user);
                  ?>
                  <?php if (empty($this->can_edit) && $href) : ?>
                  <a href="<?php echo $href; ?>" onclick='openSeaocoreLightBox("<?php echo $href; ?>");
                            return false;'>
                  <?php endif; ?>
                  <?php // echo $this->itemPhoto($this->user, 'thumb.profile', '', array('align' => 'left', 'id' => 'user_profile_photo')); ?>
                  <?php if($this->user->getPhotoUrl('thumb.profile')):?>
                  <span style="background-image:url('<?php echo $this->user->getPhotoUrl('thumb.profile');?>'); text-align:left;" id="user_profile_photo"></span>
                  <?php else:?>
                   <span style="background-image:url('application/modules/User/externals/images/nophoto_user_thumb_profile.png'); text-align:left;" id="user_profile_photo"></span>
                  <?php endif;?>
                  <?php if (empty($this->can_edit) && $href) : ?></a><?php endif; ?>
                  <?php else: ?>
                  <span style="background-image:url('application/modules/User/externals/images/nophoto_user_thumb_profile.png'); text-align:left;" id="user_profile_photo"></span>
                <?php endif; ?>
              </div>
            </div>
            <?php if (!empty($this->can_edit)) : ?>
              <div id="siteusercoverphoto_main_options" class="seaocore_profile_cover_options <?php if (empty($this->user->photo_id) && empty($this->cover_photo_preview)) : ?> dblock <?php endif; ?> <?php if (!empty($this->cover_photo_preview)) : ?> seaocore_profile_main_photo_options dnone <?php else: ?> seaocore_profile_main_photo_options <?php endif; ?>">
                <ul class="edit-button">
                  <li> 
                    <span class="seaocore_profile_cover_btn">
                      <?php if (!empty($this->user->photo_id)) : ?>							
                        <i class="seaocore_profile_cover_icon_photo_edit"><?php echo $this->translate("Edit Profile Picture"); ?></i>							
                      <?php else: ?>							
                        <i class="seaocore_profile_cover_icon_photo_add"><?php echo $this->translate("Add Profile Picture"); ?></i>							
                      <?php endif; ?>
                    </span>  
        
                    <ul class="seaocore_profile_options_pulldown">
                      <li>
                        <a href='<?php echo $this->url(array('action' => 'upload-cover-photo', 'user_id' => $this->user->user_id, 'special' => 'profile'), 'siteusercoverphoto_profilepage', true); ?>'  class="seaocore_profile_cover_icon_photo_upload smoothbox"><?php echo $this->translate('Upload Photo'); ?></a>
                      </li>
                      <li>
                        <?php echo $this->htmlLink($this->url(array('action' => 'get-albums-photos', 'user_id' => $this->user->user_id, 'recent' => 1, 'special' => 'profile'), 'siteusercoverphoto_profilepage', true), $this->translate('Choose from Albums'), array(' class' => 'seaocore_profile_cover_icon_photo_view smoothbox')); ?>
                      </li> 
                      
                      <?php if (!empty($this->user->photo_id)) : ?>
                        <li>
                          <?php echo $this->htmlLink(array('route' => 'siteusercoverphoto_profilepage', 'action' => 'remove-cover-photo', 'user_id' => $this->user->user_id, 'special' => 'profile'), $this->translate('Remove'), array(' class' => 'smoothbox seaocore_profile_cover_icon_photo_delete')); ?>
                        </li>
                      <?php endif; ?>
                    </ul>
                  </li>
                </ul>
              </div>
            <?php endif; ?>	
          </div>
        <?php endif; ?>
        
        <div class="seaocore_profile_cover_head_section_inner" id="seaocore_profile_cover_head_section_inner">
            <?php if (is_array($this->showContent) && (engine_in_array('title', $this->showContent) || engine_in_array('rating', $this->showContent))): ?>
            <?php if (empty($this->cover_photo_preview)): ?>
              <div class="seaocore_profile_coverinfo_status">
                <div class="fleft">
                  <h2 style="color:<?php echo $this->fontcolor; ?>">
                  <?php if (engine_in_array('title', $this->showContent)): ?>
                    <?php echo $this->user->getTitle(); ?>
                  <?php endif; ?>
                
                  <?php if (Engine_Api::_()->hasModuleBootstrap('siteverify')): ?>
                    <?php $verify_count = Engine_Api::_()->getDbtable('verifies', 'siteverify')->getVerifyCount($this->user->user_id); ?>
                    <?php $verify_limit = Engine_Api::_()->authorization()->getPermission($this->user->level_id, 'siteverify', 'verify_limit'); ?>
                    <?php if (!empty($this->showContent) && engine_in_array("verify", $this->showContent) && ($verify_count >= $verify_limit)): ?>  
                    <span class="siteverify_tip_wrapper">
                        <i class="sitemember_list_verify_label mleft5"></i>
                        <span class="siteverify_tip"><?php echo $this->translate('Verified'); ?><i></i></span>
                    </span>
                    <?php endif; ?>
                  <?php endif; ?>
                  </h2>
                </div>
                  
                <?php if (engine_in_array('rating', $this->showContent)): ?>
                  <?php if (Engine_Api::_()->hasModuleBootstrap('sitemember')): ?>
                    <div class="mtop5"> 
                      <?php echo $this->content()->renderWidget("sitemember.user-ratings"); ?>
                    </div>
                  <?php endif; ?>
                <?php endif; ?>
              </div>
            <?php else: ?>
              <div class="seaocore_profile_coverinfo_status">
                <h2 style="color:<?php echo $this->fontcolor; ?>"><?php echo $this->translate("Display Name") ?></h2>
              </div>    
            <?php endif; ?>
          <?php endif; ?>
          <?php if (is_array($this->showContent) && (($this->profile_like_button == 1) || engine_in_array('friendShipButton', $this->showContent) || engine_in_array('composeMessageButton', $this->showContent) || engine_in_array('updateInfoButton', $this->showContent) || engine_in_array('settingsButton', $this->showContent) || engine_in_array('optionsButton', $this->showContent))): ?>
            <div class="seaocore_profile_coverinfo_buttons">
              <?php if ($this->profile_like_button == 1) : ?>
                <div>
                  <?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitelike')): ?>
                    <?php echo $this->content()->renderWidget("sitelike.commoncover-like-button"); ?>
                  <?php else: ?>
                    <?php echo $this->content()->renderWidget("seaocore.like-button"); ?>
                  <?php endif; ?>
                </div>	
              <?php endif; ?>

              <?php $followEnabled = Engine_Api::_()->getApi("settings", "core")->getSetting('user.friends.direction', 1) && Engine_Api::_()->getApi("settings", "core")->getSetting('sitemember.user.follow.enable', 1); ?>
              <?php if ($followEnabled && engine_in_array('followButton', $this->showContent)): ?>
                <div>
                  <?php echo $this->content()->renderWidget("seaocore.seaocore-follow"); ?>
                </div>
              <?php endif; ?>
                
                <?php if (engine_in_array('reviewbutton', $this->showContent)): ?>
                    <?php if (Engine_Api::_()->hasModuleBootstrap('sitemember')): ?>
                         <?php $reviewButton = $this->content()->renderWidget("sitemember.review-button", array('cover_photo' => 1)); ?>
                              <?php echo strlen($reviewButton) > 15 ? $reviewButton : ''; ?> 
                    <?php endif; ?>
                <?php endif; ?>
                
              <?php if (engine_in_array('friendShipButton', $this->showContent) && $this->UserFriendshipAjax($this->user)): ?>
                <div class="seaocore_button" id="friendship_user">
                  <?php echo $this->UserFriendshipAjax($this->user) ?>
                </div>
              <?php endif; ?>
        
              <?php if (engine_in_array('composeMessageButton', $this->showContent) && $this->Message($this->user)): ?>   
                <div class="seaocore_button">
                  <?php echo $this->Message($this->user) ?>
                </div>
              <?php endif; ?>
        
              
              <?php if (isset($this->user) && ($this->user->getIdentity() == $this->viewer()->getIdentity())) : ?>
                <?php if (engine_in_array('updateInfoButton', $this->showContent)): ?>
                  <div class="seaocore_button">
                    <a href="<?php echo $this->url(array('action' => 'profile', 'controller' => 'edit'), 'user_extended', true); ?>"><i class="fa fa-edit"></i>
                      <span><?php echo $this->translate("Update Info"); ?></span>
                    </a>
                  </div>
                <?php endif; ?>
        
                <?php if (engine_in_array('settingsButton', $this->showContent)): ?>
                  <div class="seaocore_button seaocore_profile_settings_btn prelative">
                    <a href="javascript:void(0);" onclick="showSettingsOptions();" id="setting_button_dropdown" class="default_profile_coverinfo_buttons_dropdown"><i class="fa fa-cog"></i>
                      <span><?php echo $this->translate("Settings"); ?></span>
                    </a>
                    <ul class="seaocore_profile_options_pulldown siteuser_cover_settings" id="siteuser_cover_settings_pulldown" style="display:none;">
                      <li>
                        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render(); ?>
                      </li>
                    </ul>
                  </div>
                <?php endif; ?>
              <?php endif; ?>
        
              <?php if (engine_in_array('optionsButton', $this->showContent) && $this->viewer()->getIdentity()): ?>
                <div class="seaocore_button seaocore_profile_option_btn prelative" id="others_button_dropdown">
                  <a href="javascript:void(0);" onclick="showPulDownOptions();" class="default_profile_coverinfo_buttons_dropdown"><i class="fa fa-plus"></i><?php echo $this->translate("Others"); ?></a>
                  <ul class="seaocore_profile_options_pulldown" id="siteuser_cover_settings_options_pulldown" style="display:none;right:0;">
                    <li>
                      <?php echo $this->navigation()->menu()->setContainer($this->navigationProfile)->setPartial(array('_navIcons.tpl', 'core'))->render(); ?>
                    </li>
                  </ul>
                </div>
              <?php endif; ?>
        
            </div>
          <?php endif; ?>
          <?php if (Engine_Api::_()->hasModuleBootstrap('facebookse') && ($this->profile_like_button == 2)): ?>
            <div class="seaocore_profile_cover_fb_like_button"> 
              <?php echo $this->content()->renderWidget("facebookse.facebookse-commonlike", array('module_current' => 'user', 'requested_uri' => $this->user->getHref())); ?>
            </div>	
          <?php endif; ?>
        
        </div>
        
        <div class="clr"></div>
        <?php endif; ?>

        <?php if (!empty($this->can_edit)) : ?>
        <div id="siteusercoverphoto_cover_options" class="seaocore_profile_cover_options">
            <ul class="edit-button">
                <li>
                    <?php if (!empty($this->user->user_cover) && $this->photo) : ?>
                        <span class="seaocore_profile_cover_btn">
                            <i class="seaocore_profile_cover_icon_photo_edit"><?php echo $this->translate("Edit Cover Photo"); ?></i>
                        </span>
                    <?php else: ?>
                        <span class="seaocore_profile_cover_btn">
                            <i class="seaocore_profile_cover_icon_photo_add"><?php echo $this->translate("Add Cover Photo"); ?></i>
                        </span>
                    <?php endif; ?>

                    <ul class="seaocore_profile_options_pulldown">
                        <li>
                            <a href='<?php echo $this->url(array('action' => 'upload-cover-photo', 'user_id' => $this->user->user_id), 'siteusercoverphoto_profilepage', true); ?>'  class="seaocore_profile_cover_icon_photo_upload smoothbox"><?php echo $this->translate('Upload Cover Photo'); ?></a>
                        </li>
                        <li>
                            <?php echo $this->htmlLink($this->url(array('action' => 'get-albums-photos', 'user_id' => $this->user->user_id, 'recent' => 1), 'siteusercoverphoto_profilepage', true), $this->translate('Choose from Albums'), array(' class' => 'seaocore_profile_cover_icon_photo_view smoothbox')); ?>
                        </li>
                        <?php if (!Engine_API::_()->seaocore()->isMobile() && Engine_API::_()->seaocore()->checkSitemobileMode('fullsite-mode')): ?>
                          <?php if ($this->siteusercoverphotoChangeTabPosition && $this->editFontColor): ?>
                            <li>
                                <?php echo $this->htmlLink(array('route' => 'siteusercoverphoto_profilepage', 'action' => 'edit-font-color', 'user_id' => $this->user->user_id), $this->translate('Edit Font Color'), array(' class' => 'smoothbox seaocore_profile_cover_icon_photo_color')); ?>
                            </li>
                          <?php endif; ?>
                        <?php endif; ?>
                        <?php if (!empty($this->user->user_cover) && $this->photo) : ?>
                            <?php if (!Engine_API::_()->seaocore()->isMobile() && Engine_API::_()->seaocore()->checkSitemobileMode('fullsite-mode')): ?> 
                                <li><a  href="javascript:document.seaoCoverPhoto.reposition.start()" class="cover_reposition seaocore_profile_cover_icon_move">
                                        <?php echo $this->translate("Reposition"); ?></a>
                                </li><?php endif; ?>
                            <li>
                                <?php echo $this->htmlLink(array('route' => 'siteusercoverphoto_profilepage', 'action' => 'remove-cover-photo', 'user_id' => $this->user->user_id), $this->translate('Remove Cover Photo'), array(' class' => 'smoothbox seaocore_profile_cover_icon_photo_delete')); ?>
                            </li>
                        <?php endif; ?>
                    </ul>
                </li>
            </ul>
            <?php if (!empty($this->user->user_cover)) : ?>
                <div class="save-button dnone">
                    <span class="positions-save seaocore_profile_cover_btn"><i><?php echo $this->translate("Save Position"); ?></i></span>
                    <span class="positions-cancel seaocore_profile_cover_btn"><i><?php echo $this->translate("Cancel"); ?></i></span>
                </div>
            <?php endif; ?>
        </div>
    <?php endif; ?>
    <div class="clr"></div>
<?php else: ?>
    <?php $user_level_id = $this->level_id; ?>
    <div class="seaocore_profile_cover_photo cover_photo_wap b_dark">
        <?php if (Engine_Api::_()->getApi("settings", "core")->getSetting("siteusercoverphoto.cover.photo.preview.level.$user_level_id.id")): ?>
            <img src="<?php echo Engine_Api::_()->storage()->get(Engine_Api::_()->getApi("settings", "core")->getSetting("siteusercoverphoto.cover.photo.preview.level.$user_level_id.id"), 'thumb.cover')->map() ?>" align="left" class="cover_photo" style='top: <?php echo $this->coverTop ?>px' />
            <div class="cover_tip_wrap dnone">
                <div class="cover_tip"><?php echo $this->translate("Drag to Reposition Default Cover Photo") ?></div>
            </div>
        <?php else: ?>
            <div class="seaocore_profile_cover_photo_empty"></div>
        <?php endif; ?>
    </div>

    <div id="siteusercoverphoto_cover_options" class="seaocore_profile_cover_options">
        <ul class="edit-button">
            <li>
                <?php if (Engine_Api::_()->getApi("settings", "core")->getSetting("siteusercoverphoto.cover.photo.preview.level.$user_level_id.id")) : ?>
                    <span class="seaocore_profile_cover_btn">
                        <i class="seaocore_profile_cover_icon_photo_edit"><?php //echo $this->translate("Edit Default Cover Photo"); ?></i>
                    </span>
                <?php else: ?>
                    <span class="seaocore_profile_cover_btn">
                        <i class="seaocore_profile_cover_icon_photo_add"><?php //echo $this->translate("Add Default Cover Photo"); ?></i>
                    </span>
                <?php endif; ?>
                <ul class="seaocore_profile_options_pulldown">
                    <li>
                        <a href='<?php echo $this->url(array('action' => 'upload-cover-photo', 'user_id' => $this->user->user_id, 'special' => 'cover', 'cover_photo_preview' => $this->cover_photo_preview, 'level_id' => $this->level_id), 'siteusercoverphoto_profilepage', true); ?>'  class="seaocore_profile_cover_icon_photo_upload smoothbox"><?php echo $this->translate('Upload Default Cover Photo'); ?></a>
                    </li>

                    <?php if (Engine_Api::_()->getApi("settings", "core")->getSetting("siteusercoverphoto.cover.photo.preview.level.$user_level_id.id")) : ?>

                        <?php if ($this->siteusercoverphotoChangeTabPosition): ?>
                            <li>
                                <?php echo $this->htmlLink(array('route' => 'siteusercoverphoto_profilepage', 'action' => 'edit-font-color', 'cover_photo_preview' => $this->cover_photo_preview, 'user_id' => $this->user->user_id), $this->translate('Edit Default Font Color'), array(' class' => 'smoothbox seaocore_profile_cover_icon_photo_color')); ?>
                            </li>
                        <?php endif; ?>

                        <li><a  href="javascript:document.seaoCoverPhoto.reposition.start()" class="cover_reposition seaocore_profile_cover_icon_move">
                                <?php echo $this->translate("Reposition"); ?></a>
                        </li>
                        <li>
                            <?php echo $this->htmlLink(array('route' => 'siteusercoverphoto_profilepage', 'action' => 'remove-cover-photo', 'user_id' => $this->user->user_id, 'cover_photo_preview' => $this->cover_photo_preview, 'level_id' => $this->level_id), $this->translate('Remove Default Cover Photo'), array(' class' => 'smoothbox seaocore_profile_cover_icon_photo_delete')); ?>
                        </li>
                    <?php endif; ?>
                </ul>
            </li>
        </ul>
        <?php if (!empty($this->cover_photo_preview)) : ?>
            <div class="save-button dnone">
                <span class="positions-save seaocore_profile_cover_btn"><i><?php echo $this->translate("Save Position"); ?></i></span>
                <span class="positions-cancel seaocore_profile_cover_btn"><i><?php echo $this->translate("Cancel"); ?></i></span>
            </div>
        <?php endif; ?>
    </div>
    <div class="clr"></div>
<?php endif; ?>

<script type="text/javascript">
  var x = document.getElementsByClassName("layout_siteusercoverphoto_user_cover_photo");
  for (var i = 0; i < x.length; i++) {
        <?php if($this->siteusercoverphotoChangeTabPosition) : ?>
        x[0].classList.add('default_temp_inside');
        <?php else: ?>
        x[0].classList.add('default_temp_outside');
        <?php endif;?>
    }

</script>