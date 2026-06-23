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

$albumtable=Engine_Api::_()->getDbtable('albums', 'album');
$album_object = $albumtable->fetchRow(array('type = ?' =>'featured_cover','owner_type =?' => 'user','owner_id =?' => $this->user->getIdentity()));
$user_level_id = $this->user->level_id;

?>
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
            <img src="<?php echo Engine_Api::_()->storage()->get(Engine_Api::_()->getApi("settings", "core")->getSetting("siteusercoverphoto.cover.photo.preview.level.$user_level_id.id"), 'thumb.cover')->map() ?>" align="left" class="cover_photo" style="top:<?php echo $this->coverTop ?>px"/>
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
              
            <div class="collage_mid_content">
                <div class="collage_profile_photo">
                  <?php if (is_array($this->showContent) && engine_in_array('mainPhoto', $this->showContent)): ?>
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
                        
                  <?php if (!empty($this->can_edit)) : ?>
                    <div id="siteusercoverphoto_main_options" class="seaocore_profile_cover_options <?php if (empty($this->user->photo_id) && empty($this->cover_photo_preview)) : ?> dblock <?php endif; ?> <?php if (!empty($this->cover_photo_preview)) : ?> seaocore_profile_main_photo_options dnone <?php else: ?> seaocore_profile_main_photo_options <?php endif; ?>">
                      <div class="edit-button">
                        <div class="menu-button-main">
                          <?php if (!empty($this->user->photo_id)) : ?>							
                              <i class="fas fa-pencil-alt"></i>							
                            <?php else: ?>							
                              <i class="fa fa-plus"></i>							
                            <?php endif; ?>
                        </div>
                        <div class="menu-button"> 
                            <?php if (!empty($this->user->photo_id)) : ?>							
                              <i class="fas fa-pencil-alt"></i>							
                            <?php else: ?>							
                              <i class="fa fa-plus"></i>							
                            <?php endif; ?>                           
                            <a href='<?php echo $this->url(array('action' => 'upload-cover-photo', 'user_id' => $this->user->user_id, 'special' => 'profile'), 'siteusercoverphoto_profilepage', true); ?>' class="smoothbox toolTipElement"><i class="fa fa-upload"></i><span class="tooltiptext"><?php echo $this->translate('Upload Photo'); ?></span></a>
                            <a href='<?php echo $this->url(array('action' => 'get-albums-photos', 'user_id' => $this->user->user_id, 'recent' => 1, 'special' => 'profile'), 'siteusercoverphoto_profilepage', true);?>' class="smoothbox toolTipElement"><i class="fa fa-camera-retro"></i><span class="tooltiptext"><?php echo $this->translate('Choose from Albums')?></span></a>
                            
                             <?php if (!empty($this->user->photo_id)) : ?> 
                                   <a href='<?php echo $this->url(array('action' => 'remove-cover-photo', 'user_id' => $this->user->user_id, 'special' => 'profile'), 'siteusercoverphoto_profilepage', true);?>' class="smoothbox toolTipElement"><i class="fas fa-trash"></i><span class="tooltiptext toolTiplast"><?php echo $this->translate('Remove') ?></span></a>
                             <?php endif; ?>
                        </div>
                      </div>
                    </div>
                  
                  <?php endif; ?>	
         
                    <?php endif; ?>
                    <?php if (!empty($this->can_edit)) : ?>
                    <?php
                      if( !empty($album_object)){
                        $buttonLabel = 'Update Collage Photos';
                      } else {
                        $buttonLabel = 'Upload Collage Photos';
                      }
                      ?>
                    <div class="choose_collage_photo">
                    <a href='<?php echo $this->url(array('action' => 'get-featured-photos', 'user_id' => $this->user->user_id, 'recent' => 1, 'special' => 'profile'), 'siteusercoverphoto_profilepage', true);?>' class="smoothbox"><i class="fa fa-camera-retro"></i><?php echo $this->translate($buttonLabel)?></a>
                   </div>
                    <?php endif; ?>
                </div>
                
                <div class="collage_mid_content_details">
                    
                    <div class="seaocore_profile_cover_head_section_inner" id="seaocore_profile_cover_head_section_inner">
                  <?php if (is_array($this->showContent) && (engine_in_array('title', $this->showContent) || engine_in_array('rating', $this->showContent))): ?>
                  <?php if (empty($this->cover_photo_preview)): ?>
                    <div class="seaocore_profile_coverinfo_status">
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
                      
                      <?php if (engine_in_array('reviewbutton', $this->showContent)): ?>
                          <?php if (Engine_Api::_()->hasModuleBootstrap('sitemember')): ?>
                              <?php echo $this->content()->renderWidget("sitemember.review-button", array('cover_photo' => 1)); ?>
                          <?php endif; ?>
                      <?php endif; ?>
                      
                    <?php if (engine_in_array('friendShipButton', $this->showContent) && $this->UserFriendshipAjax($this->user)): ?>
                      <div class="profile_button" id="friendship_user">
                        <?php echo $this->UserFriendshipAjax($this->user) ?>
                      </div>
                    <?php endif; ?>
              
                    <?php if (engine_in_array('composeMessageButton', $this->showContent) && $this->Message($this->user)): ?>   
                      <div class="profile_button">
                        <?php echo $this->Message($this->user) ?>
                      </div>
                    <?php endif; ?>
              
                    
                    <?php if (isset($this->user) && ($this->user->getIdentity() == $this->viewer()->getIdentity())) : ?>
                      <?php if (engine_in_array('updateInfoButton', $this->showContent)): ?>
                        <div class="profile_button">
                          <a href="<?php echo $this->url(array('action' => 'profile', 'controller' => 'edit'), 'user_extended', true); ?>"><i class="fa fa-edit"></i><?php echo $this->translate("Update info");?> </a> 
                        </div>
                      <?php endif; ?>
              
                      <?php if (engine_in_array('settingsButton', $this->showContent)): ?>
                        <div class="profile_button seaocore_profile_settings_btn prelative" id="setting_button_dropdown">
                          <a href="javascript:void(0);" onclick="showSettingsOptions();" class="trans_profile_coverinfo_buttons_dropdown"><i class="fa fa-cog"></i><?php echo $this->translate("Settings"); ?></a> 
                          <ul class="seaocore_profile_options_pulldown siteuser_cover_settings" id="siteuser_cover_settings_pulldown" style="display:none;">
                            <li>
                              <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render(); ?>
                            </li>
                          </ul>
                        </div>
                      <?php endif; ?>
                    <?php endif; ?>
              
                    <?php if (engine_in_array('optionsButton', $this->showContent) && $this->viewer()->getIdentity()): ?>
                      <div class="profile_button seaocore_profile_option_btn prelative" id="others_button_dropdown">
                        <a href="javascript:void(0);" class="trans_profile_coverinfo_buttons_dropdown" onclick="showPulDownOptions();"><i class="fa fa-plus"></i><?php echo $this->translate("Others"); ?></a>
                        <ul class="seaocore_profile_options_pulldown" id="siteuser_cover_settings_options_pulldown" style="display:none;">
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
        
                </div>
            </div>  
            
            <?php 
              if(!empty($album_object)) {
                $phototable=Engine_Api::_()->getDbtable('photos','album');
                $select=$phototable->select();
                $select->where('owner_type =?','user')->where('album_id =?', $album_object->album_id)->order("photo_id DESC")->limit(9);
                $photo_object = $phototable->fetchAll($select);
                $photos = $photo_object->toArray();
            }            
            ?>  
            <?php if(!empty($photos)) : ?>
            <div class="collage_images_box">
              <?php $i=1;
                $class=array(1=>'slideInDown',2=>'slideInLeft',3=>'slide-bl',4=>'rotate-scale-up',5=>'slideInUp',6=>'zoomIn',7=>'slideInLeft',8=>'slide-tl',9=>'rotate-scale-down');
              foreach( $photo_object as $photo ): 
              ?>
              
                <div class="collage_img<?php echo $i ?>">
                  <span class="collage_img<?php echo $i ?>_span animated <?php echo $class[$i] ?>" style="background-image: url(<?php echo $photo->getPhotoUrl('thumb.main'); ?>);"> </span>            

                </div>

              
              <?php $i=$i+1; ?>
              <?php endforeach; ?>
            </div>
            <?php endif;?>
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
              <div id="siteusercoverphoto_main_options" class="seaocore_profile_cover_options <?php if (empty($this->user->photo_id) && empty($this->cover_photo_preview)) : ?> dblock <?php endif; ?> <?php if (!empty($this->cover_photo_preview)) : ?> seaocore_profile_main_photo_options dnone slideIn <?php else: ?> seaocore_profile_main_photo_options <?php endif; ?>">
                <div class="edit-button">
                    <div class="menu-button-main">                   
                      <?php if (!empty($this->user->photo_id)) : ?>							
                        <i class="fas fa-pencil-alt"></i>							
                      <?php else: ?>							
                        <i class="fa fa-plus"></i>							
                      <?php endif; ?>
                    </div>
                    <div class="menu-button">
                      <?php if (!empty($this->user->photo_id)) : ?>							
                        <i class="fas fa-pencil-alt"></i>							
                      <?php else: ?>							
                        <i class="fa fa-plus"></i>							
                      <?php endif; ?>
                      <a href='<?php echo $this->url(array('action' => 'upload-cover-photo', 'user_id' => $this->user->user_id, 'special' => 'profile'), 'siteusercoverphoto_profilepage', true); ?>' class="smoothbox toolTipElement"><i class="fa fa-upload"></i><span class="tooltiptext"><?php echo $this->translate('Upload Photo'); ?></span></a>
                      <a href='<?php echo $this->url(array('action' => 'get-albums-photos', 'user_id' => $this->user->user_id, 'recent' => 1, 'special' => 'profile'), 'siteusercoverphoto_profilepage', true); ?>' class="smoothbox toolTipElement"><i class="fa fa-camera-retro"></i><span class="tooltiptext"><?php echo $this->translate('Choose from Albums'); ?></span></a>
                      
                      <?php if (!empty($this->user->photo_id)) : ?>
                        <a href='<?php echo $this->url(array('action' => 'remove-cover-photo', 'user_id' => $this->user->user_id, 'special' => 'profile'), 'siteusercoverphoto_profilepage', true); ?>' class="smoothbox toolTipElement"><i class="fas fa-trash"></i><span class="tooltiptext toolTiplast"><?php echo $this->translate('Remove'); ?></span></a>
                      <?php endif; ?>
                  </div>
                </div>
              </div>
            <?php endif; ?>	
          </div>
        <?php endif; ?>
        
        <div class="seaocore_profile_cover_head_section_inner slideIn" id="seaocore_profile_cover_head_section_inner">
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
                
                <?php if (engine_in_array('reviewbutton', $this->showContent)): ?>
                    <?php if (Engine_Api::_()->hasModuleBootstrap('sitemember')): ?>
                        <?php echo $this->content()->renderWidget("sitemember.review-button", array('cover_photo' => 1)); ?>
                    <?php endif; ?>
                <?php endif; ?>
                
              <?php if (engine_in_array('friendShipButton', $this->showContent) && $this->UserFriendshipAjax($this->user)): ?>
                <div class="profile_button" id="friendship_user">
                  <?php echo $this->UserFriendshipAjax($this->user) ?>
                </div>
              <?php endif; ?>
        
              <?php if (engine_in_array('composeMessageButton', $this->showContent) && $this->Message($this->user)): ?>   
                <div class="profile_button">
                  <?php echo $this->Message($this->user) ?>
                </div>
              <?php endif; ?>
        
              
              <?php if (isset($this->user) && ($this->user->getIdentity() == $this->viewer()->getIdentity())) : ?>
                <?php if (engine_in_array('updateInfoButton', $this->showContent)): ?>
                  <div class="profile_button">
                    <a href="<?php echo $this->url(array('action' => 'profile', 'controller' => 'edit'), 'user_extended', true); ?>"><i class="fa fa-edit"></i><?php echo $this->translate("Update Info"); ?></a>
                  </div>
                <?php endif; ?>
        
                <?php if (engine_in_array('settingsButton', $this->showContent)): ?>
                  <div class="profile_button seaocore_profile_settings_btn prelative" id="setting_button_dropdown">
                    <a href="javascript:void(0);" onclick="showSettingsOptions();" class="trans_profile_coverinfo_buttons_dropdown"><i class="fa fa-cog"></i>
                      <?php echo $this->translate("Settings"); ?></a>
                    <ul class="seaocore_profile_options_pulldown siteuser_cover_settings" id="siteuser_cover_settings_pulldown" style="display:none;">
                      <li>
                        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render(); ?>
                      </li>
                    </ul>
                  </div>
                <?php endif; ?>
              <?php endif; ?>
        
              <?php if (engine_in_array('optionsButton', $this->showContent) && $this->viewer()->getIdentity()): ?>
                <div class="profile_button seaocore_profile_option_btn prelative" id="others_button_dropdown">
                  <a href="javascript:void(0);" class="trans_profile_coverinfo_buttons_dropdown" onclick="showPulDownOptions();"><i class="fa fa-plus"></i><?php echo $this->translate("Others"); ?></a>
                  <ul class="seaocore_profile_options_pulldown" id="siteuser_cover_settings_options_pulldown" style="display:none;">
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
        <div id="siteusercoverphoto_cover_options" class="temp_cover_options seaocore_profile_cover_options <?php if (empty($this->user->user_cover) || empty($this->photo)) : ?> dblock <?php endif; ?>">
            <div class="edit-button">
                  <div class="menu-button-main">
                    <?php if (!empty($this->user->user_cover) && $this->photo) : ?>
                      <i class="fas fa-pencil-alt"></i>
                    <?php else: ?>
                       <i class="fa fa-plus"></i>
                    <?php endif; ?>
                   </div>
                   <div class="menu-button">
                      <?php if (!empty($this->user->user_cover) && $this->photo) : ?>
                      <i class="fas fa-pencil-alt"></i>
                    <?php else: ?>
                       <i class="fa fa-plus"></i>
                    <?php endif; ?>
                      <a href='<?php echo $this->url(array('action' => 'upload-cover-photo', 'user_id' => $this->user->user_id), 'siteusercoverphoto_profilepage', true); ?>' class="smoothbox toolTipElement"><i class="fa fa-upload"></i><span class="tooltiptext"><?php echo $this->translate('Upload Cover Photo'); ?></span></a>
                      <a href='<?php echo $this->url(array('action' => 'get-albums-photos', 'user_id' => $this->user->user_id , 'recent' => 1), 'siteusercoverphoto_profilepage', true); ?>' class="smoothbox toolTipElement"><i class="fa fa-camera-retro"></i><span class="tooltiptext"><?php echo $this->translate('Choose from Albums'); ?></span></a>

                      <?php if (!Engine_API::_()->seaocore()->isMobile() && Engine_API::_()->seaocore()->checkSitemobileMode('fullsite-mode')): ?>                                   
                        <?php if ( $this->editFontColor ): ?>
                         <a href='<?php echo $this->url(array('action' => 'edit-font-color', 'user_id' => $this->user->user_id), 'siteusercoverphoto_profilepage', true); ?>' class="smoothbox toolTipElement"><i class="fa fa-font"></i><span class="tooltiptext"><?php echo $this->translate('Edit Font Color'); ?></span></a>
                        <?php endif; ?>
                      <?php endif; ?>
                      <?php if (!empty($this->user->user_cover) && $this->photo) : ?>
                        <?php if (!Engine_API::_()->seaocore()->isMobile() && Engine_API::_()->seaocore()->checkSitemobileMode('fullsite-mode')): ?> 
                        <a href="javascript:document.seaoCoverPhoto.reposition.start()" class="toolTipElement"><i class="fas fa-arrows-alt"></i><span class="tooltiptext"><?php echo $this->translate('Reposition'); ?></span></a>
                        <?php endif; ?> 
                          <a href='<?php echo $this->url(array('action' => 'remove-cover-photo', 'user_id' => $this->user->user_id), 'siteusercoverphoto_profilepage', true); ?>' class="smoothbox toolTipElement"><i class="fas fa-trash"></i><span class="tooltiptext toolTiplast"><?php echo $this->translate('Remove Cover Photo'); ?></span></a>
                      <?php endif; ?>
                  </div>
                </div>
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

    <div id="siteusercoverphoto_cover_options" class="temp_cover_options temp_def_cover_options seaocore_profile_cover_options ">
        <div class="edit-button">
            <div class="menu-button-main">
                <?php if (Engine_Api::_()->getApi("settings", "core")->getSetting("siteusercoverphoto.cover.photo.preview.level.$user_level_id.id")) : ?>
                <i class="fas fa-pencil-alt"></i>
                <?php else: ?>
                   <i class="fa fa-plus"></i>
                <?php endif; ?>
              </div>
              <div class="menu-button">
                <?php if (Engine_Api::_()->getApi("settings", "core")->getSetting("siteusercoverphoto.cover.photo.preview.level.$user_level_id.id")) : ?>
                <i class="fas fa-pencil-alt"></i>
                <?php else: ?>
                   <i class="fa fa-plus"></i>
                <?php endif; ?>
                <a href='<?php echo $this->url(array('action' => 'upload-cover-photo', 'user_id' => $this->user->user_id, 'special' => 'cover', 'cover_photo_preview' => $this->cover_photo_preview, 'level_id' => $this->level_id), 'siteusercoverphoto_profilepage', true); ?>' class="smoothbox toolTipElement"><i class="fa fa-upload"></i><span class="tooltiptext"><?php echo $this->translate('Upload Default Cover Photo'); ?></span></a>
                <?php if (Engine_Api::_()->getApi("settings", "core")->getSetting("siteusercoverphoto.cover.photo.preview.level.$user_level_id.id")) : ?>
                  <?php if ($this->siteusercoverphotoChangeTabPosition): ?>
                    <a href='<?php echo $this->url(array('action' => 'edit-font-color', 'user_id' => $this->user->user_id,'cover_photo_preview' => $this->cover_photo_preview, 'level_id' => $this->level_id ), 'siteusercoverphoto_profilepage', true); ?>' class="smoothbox toolTipElement"><i class="fa fa-font"></i><span class="tooltiptext"><?php echo $this->translate('Edit Default Font Color'); ?></span></a>
                  <?php endif; ?>                    
                   <a href="javascript:document.seaoCoverPhoto.reposition.start()" class="toolTipElement"><i class="fas fa-arrows-alt"></i><span class="tooltiptext"><?php echo $this->translate('Reposition'); ?></span></a>
                   <a href='<?php echo $this->url(array('action' => 'remove-cover-photo', 'user_id' => $this->user->user_id,'cover_photo_preview' => $this->cover_photo_preview, 'level_id' => $this->level_id ), 'siteusercoverphoto_profilepage', true); ?>' class="smoothbox toolTipElement"><i class="fas fa-trash"></i><span class="tooltiptext toolTiplast"><?php echo $this->translate('Remove Default Cover Photo'); ?></span></a>
                <?php endif; ?>
            </div>
        </div>
        <?php if (!empty($this->cover_photo_preview)) : ?>
            <div class="save-button dnone">
                <span class="positions-save seaocore_profile_cover_btn"><i><?php echo $this->translate("Save Position"); ?></i></span>
                <span class="positions-cancel seaocore_profile_cover_btn"><i><?php echo $this->translate("Cancel"); ?></i></span>
            </div>
        <?php endif; ?>
    </div>
    <div class="clr"></div>
<?php endif; ?>