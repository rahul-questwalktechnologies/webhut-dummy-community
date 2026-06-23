<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Advancedactivity
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _aafcomposer.tpl 6590 2012-26-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php   $subject = $this->subject(); ?>
<?php   $viewer = $this->viewer(); ?>
<?php if( $this->enableComposer ): ?>
  <?php

  $statusBoxOptions = $this->settings('advancedactivity.composer.options', array("withtags", "emotions", "userprivacy", "webcam", "postTarget","schedulePost"));
  $allowTargetPost = null;
  if(empty($subject) || (!empty($subject) && $subject->getType() == 'user')){
    $allowTargetPost = Engine_Api::_()->authorization()->isAllowed('advancedactivity_feed', $this->viewer, 'aaf_targeted_post_enable') && (engine_in_array('postTarget',$statusBoxOptions));
  }
  $allowScheduledPost = Engine_Api::_()->authorization()->isAllowed('advancedactivity_feed', $this->viewer, 'aaf_schedule_post_enable') && (engine_in_array('schedulePost',$statusBoxOptions));
  $expandBox = array('activator_icon');
  ?>
  <?php
  $this->headTranslate(array('Publish this on Facebook', 'Publish this on Twitter', 'Publish this on LinkedIn', 'Use Webcam', 'OR', 'Say something about this photo...'));
  ?>
  <?php
  $this->headScript()
    ->appendFile($this->layout()->staticBaseUrl . 'externals/mdetect/mdetect' . ( APPLICATION_ENV != 'development' ? '.min' : '' ) . '.js')
    ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Advancedactivity/externals/scripts/composer.js')
  ;
  $composerOptions = $this->settingsApi->getSetting('advancedactivity.composer.options', array("withtags", "emotions", "userprivacy"));
  ?>
  <?php
  if( engine_in_array("withtags", $composerOptions) ):
    $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Advancedactivity/externals/scripts/feed-tags.js');
  endif;

  $this->headLink()
    ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Advancedactivity/externals/styles/style_statusbar.css');
  $this->headTranslate(array('ADVADV_SHARE', 'Who are you with?'));
  $this->headScript()
    ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/seaomooscroll/SEAOMooHorizontalScrollBar.js')
  ;
  ?>
  <script type='text/javascript'>
    var showVariousTabs = '<?php echo $this->showTabs; ?>';
    function showHideScheduleTimeOptions(element) {
      scriptJquery( '#' + element).removeClass('dnone');
    }
    en4.core.runonce.add(function () {
      scriptJquery('.aaf_schedule_time_schedule').on('click', function (e) {
        e.preventDefault();
        if (scriptJquery('#schedule_time-date').attr('value') === '' || scriptJquery('#schedule_time-hour').attr('value') === '' || scriptJquery('#schedule_time-minute').attr('value') === '') {
          return;
        }
        if(scriptJquery('#schedule_time-ampm').length && scriptJquery('#schedule_time-ampm').attr('value') == ''){
          return;
        }
        scriptJquery('#aaf_schedule_time').addClass('dnone');
        scriptJquery('.adv_button_schedule_post').addClass('active');
        if(scriptJquery('#composer_twitter_toggle').length)
          scriptJquery('#composer_twitter_toggle').css( 'display', 'none' );
        if(scriptJquery('#composer_facebook_toggle').length)
          scriptJquery('#composer_facebook_toggle').css( 'display', 'none' );
        if(scriptJquery('#composer_linkedin_toggle').length)
          scriptJquery('#composer_linkedin_toggle').css( 'display', 'none' );
      });
      scriptJquery('.aaf_schedule_time_cancel').on('click', en4.advancedactivity.resetScheduleTime);
    });
    var cal_schedule_time_onHideStart = function () {
      cal_schedule_time.calendars[0].start = new Date('<?php echo date("Y-m-d H:i:s") ?>');
      cal_schedule_time.navigate(cal_schedule_time.calendars[0], 'm', 0);
    }
    en4.core.runonce.add(function () {
      cal_schedule_time_onHideStart();
    });
    var showAddPhotoInLightbox = "<?php echo (int) Engine_Api::_()->hasModuleBootstrap('sitealbum') && $this->settings('sitealbum.open.lightbox.upload', 1); ?>";
  </script>
  <?php $showAlbumLink = false; ?>
  <?php $showVideoLink = false; ?>
  <?php if( $this->showTabs && Engine_Api::_()->hasModuleBootstrap('sitealbum') && (!$subject || $subject instanceof User_Model_User) ): ?>
    <?php foreach( $this->composePartials as $partial ): ?>
      <?php if( isset($partial[1]) && ($partial[1] == 'sitealbum' || $partial[1] == 'album') ): ?>
        <?php $showAlbumLink = true; ?>
      <?php endif; ?>
      <?php if( isset($partial[1]) && ($partial[1] == 'video' || $partial[1] == 'sitevideo') ): ?>
        <?php $showVideoLink = true; ?>
      <?php endif; ?>
    <?php endforeach; ?>
  <?php endif; ?>
  <div id="aaf_feed_box_container" class="aaf_feed_box_container">
    <div class="" id="feed_box" ></div>
    <div class="adv_post_container nolinks adv_post_container_<?php echo $this->statusBoxDesign ?>" id="activity-post-container" style="display: none;" >
      <form method="post" action="<?php echo $this->url(array('module' => 'advancedactivity', 'controller' => 'index', 'action' => 'post'), 'default', true) ?>" enctype="application/x-www-form-urlencoded" id="activity-form">
        <?php if( $this->statusBoxDesign == 'activator_top' ) : ?>
          <div class="adv_post_compose_menu adv_post_container_attachment_on_top composer_activator_collapse_more_options" id="adv_post_container_icons" data-expand-always="<?php echo (int) engine_in_array($this->statusBoxDesign, $expandBox) ?>">
            <i class="aaf_activaor_end" style="display:none;"></i>
            <span id="aaf_top_expand_more_options" class="aaf_activaor_more">
              <?php echo $this->translate("More") ?>
              <p class="adv_post_compose_menu_show_tip adv_composer_tip">
                <?php echo $this->translate("More") ?>
                <img alt="" src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />
              </p>
              <div class="more-menu-compose-activator">
                <div class="more-menu-compose-activator-list">
                </div>
              </div>
            </span>
          </div>
        <?php else: ?>
          <?php if( $showAlbumLink || $showVideoLink ): ?>
            <div class="compose-tray adv_post_container_attachment adv_post_container_tabs">
              <div class="compose-menu active" id="compose-status-menu-link"><a href="javascript:void(0);" title="<?php echo $this->translate('Update Status'); ?>" onclick='showAafDefaultActivator();' class="item_icon_update"><?php echo $this->translate("Update Status"); ?></a>
              </div>
              <?php if( $showAlbumLink ): ?>
                <div class="compose-menu" id="compose-photo-menu-link">
                  <span class="aaf_media_sep seaocore_txt_light"><?php echo $this->translate('|'); ?></span>
                  <a href="javascript:void(0);" title="<?php echo $this->translate('Add Photo'); ?>" onclick='showAafPhotoActivator();' class="item_icon_photo"><?php echo $this->translate('Add Photo'); ?></a>
                </div>
                <div class="compose-menu">
                  <span class="aaf_media_sep seaocore_txt_light"><?php echo $this->translate('|'); ?></span>
                  <?php if( Engine_Api::_()->hasModuleBootstrap('sitealbum') && $this->settings('sitealbum.open.lightbox.upload', 1) ): ?>
                    <a title="<?php echo $this->translate('Create Photo Album'); ?>" href="<?php echo $this->url(array('action' => 'upload'), 'sitealbum_general', true); ?>" class="seao_smoothbox item_icon_album" data-SmoothboxSEAOClass="seao_add_photo_lightbox"><?php echo $this->translate('Create Photo Album'); ?></a>
                  <?php else: ?>
                    <a title="<?php echo $this->translate('Create Photo Album'); ?>" href="<?php echo $this->url(array('action' => 'upload'), 'sitealbum_general', true); ?>" class="item_icon_album" ><?php echo $this->translate('Create Photo Album'); ?></a>
                  <?php endif; ?>
                </div>
              <?php endif; ?>

              <?php if( Engine_Api::_()->hasModuleBootstrap('sitevideo') && $showVideoLink ): ?>
                <?php $channel_id = 0; ?>
                <?php if( Engine_Api::_()->core()->hasSubject('sitevideo_channel') ): ?>
                  <?php $channel_id = Engine_Api::_()->core()->getSubject('sitevideo_channel')->getIdentity();
                  ?>
                <?php endif; ?>
                <div class="compose-menu" id="compose-video-menu-link">
                  <span class="aaf_media_sep seaocore_txt_light"><?php echo $this->translate('|'); ?></span>
                  <?php if( $channel_id ): ?>
                    <a title="<?php echo $this->translate('Add Video'); ?>" href="<?php echo $this->url(array('action' => 'create', 'channel_id' => $channel_id), 'sitevideo_video_general', true); ?>" class="seao_smoothbox item_icon_video" data-SmoothboxSEAOClass="seao_add_video_lightbox"><?php echo $this->translate('Add Video'); ?></a>
                  <?php else: ?>
                    <?php if( empty($this->parentType) ): ?>
                      <a title="<?php echo $this->translate('Add Video'); ?>" href="<?php echo $this->url(array('action' => 'create'), 'sitevideo_video_general', true); ?>" class="seao_smoothbox item_icon_video" data-SmoothboxSEAOClass="seao_add_video_lightbox"><?php echo $this->translate('Add Video'); ?></a>
                    <?php else : ?>
                      <a title="<?php echo $this->translate('Add Video'); ?>" href="<?php echo $this->url(array('action' => 'create', 'parent_type' => $this->parentType, 'parent_id' => $this->parentId), 'sitevideo_video_general', true); ?>" class="seao_smoothbox item_icon_video" data-SmoothboxSEAOClass="seao_add_video_lightbox"><?php echo $this->translate('Add Video'); ?></a>
                    <?php endif; ?>
                  <?php endif; ?>
                </div>
              <?php elseif( Engine_Api::_()->hasModuleBootstrap('video') && $showVideoLink ): ?>
                <div class="compose-menu" id="compose-video-menu-link">
                  <span class="aaf_media_sep seaocore_txt_light"><?php echo $this->translate('|'); ?></span>
                  <a title="<?php echo $this->translate('Add Video'); ?>" href="javascript:void(0)" class="seao_smoothbox item_icon_video" onclick='showAafVideoActivator();'><?php echo $this->translate('Add Video'); ?></a>
                </div>
              <?php endif; ?>
            </div>
          <?php endif; ?>
        <?php endif; ?>

        <?php 
            $coreVersion = Engine_Api::_()->getDbtable('modules', 'core')->getModule('core')->version;
            $checkVersion = Engine_Api::_()->seaocore()->checkVersion($coreVersion, '5.3.0');
            if($checkVersion){
              $maxlength = Engine_Api::_()->getApi('settings', 'core')->getSetting('activity_postLength',1000);
              if(!empty($maxlength)){
                $maxLengthAtr = "maxLength = '".$maxlength."'";
              }
            }
        ?>

        <div class="adv_post_container_box seaocore_box_sizing">
          <div class="adv_post_box">
            <div id="compose-top-tray" class="compose-tray compose-top-tray adv_post_container_attachment" style="display:none;"></div>
            <textarea id="advanced_activity_body" <?php echo $maxLengthAtr ?> cols="1" rows="1" name="body" placeholder="<?php echo $this->escape($this->translate('Post Something...')) ?>" ></textarea>
            <p id="advanced_activity_body_error_msg"></p>
          </div>
          <input type="hidden" name="return_url" value="<?php echo $this->url() ?>" />
          <?php if( $viewer && $subject && !$viewer->isSelf($subject) ): ?>
            <input type="hidden" name="subject" value="<?php echo $subject->getGuid() ?>" />
          <?php endif; ?>
          <?php if( $this->formToken ): ?>
            <input type="hidden" name="token" value="<?php echo $this->formToken ?>" />
          <?php endif ?>
          <?php if( !$this->alwaysOpen ): ?>
            <a href="javascript:void(0);" onclick="hidestatusbox();" class="adv_post_close" title="<?php echo $this->translate("Close"); ?>"></a>
          <?php endif; ?>
          <div class="aaf_postbox_options" id="aaf_postbox_options">
            <?php if( engine_in_array("emotions", $composerOptions) ) : ?>
              <?php
              echo $this->partial('_emojiBoard.tpl', 'advancedactivity', array(
                'idPrefix' => 'aaf_feed_post_'
              ));
              ?>
              <script type="text/javascript">
                // en4.core.runonce.add(function () {
                //   var wapper = scriptJquery('#aaf_feed_post_emoticons-nested-comment-icons_emoji');
                //   wapper.on('seaoEmojiSelected', function (el) {
                //     composeInstance.attachEmotionIcon(el, wapper.data('iconPathPrefix'));
                //   });
                //   wapper.trigger('seaoEmojiSelected');
                // });
              </script>
  <?php endif; ?>
          </div>
          <div class="composer_preview_display_tray dnone" id="composer_preview_display_tray"></div>
        </div>
        <?php if( $this->statusBoxDesign !== 'activator_icon' ) : ?>
          <div id="compose-tray" class="compose-tray adv_post_container_attachment" style="display:none;"></div>
  <?php endif; ?>
  <?php if( $this->statusBoxDesign !== 'activator_top' ) : ?>
          <div class="adv_post_compose_menu <?php echo engine_in_array($this->statusBoxDesign, $expandBox) ? 'composer_activator_expand_more_options' : 'composer_activator_collapse_more_options' ?>" id="adv_post_container_icons" data-expand-always="<?php echo (int) engine_in_array($this->statusBoxDesign, $expandBox) ?>">
            <span class="aaf_activaor_end" style="display:none;"></span>
            <span id="expand_more_options" class="aaf_activaor_more">
              <p class="adv_post_compose_menu_show_tip adv_composer_tip">
    <?php echo $this->translate("More") ?>
                <img alt="" src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" />
              </p>
            </span>
          </div>
        <?php endif; ?>
        <?php if( $this->statusBoxDesign === 'activator_icon' ) : ?>
          <div id="compose-tray" class="compose-tray adv_post_container_attachment" style="display:none;"></div>
        <?php endif; ?>
        <?php if( $allowTargetPost ): ?>
          <?php echo $this->targetUser(); ?>
  <?php endif; ?>
  <?php if( $allowScheduledPost ): ?>
          <div id="aaf_schedule_time" class="dnone">
            <div class="aaf_smoothbox_popup_overlay"></div>
            <div class="aaf_smoothbox_popup seaocore_box_sizing">
              <div class="aaf_smoothbox_popup_header"><h3><?php echo $this->translate("Schedule Your Post") ?></h3></div>
              <div class="aaf_smoothbox_popup_container">
                <p><?php echo $this->translate("Select date and time on which you want to publish your post") ?></p>
                <?php
                $scheduleForm = new Advancedactivity_Form_SchedulePost(array(
                    'item' => 'schedule_time'
                ));
                $scheduleForm->schedule_time->setDescription($this->userTimeZone());
                echo $scheduleForm->schedule_time;
                ?>
              </div>
              <div class="aaf_smoothbox_popup_buttons">
                <button type="submit" class="aaf_schedule_time_schedule"><?php echo $this->translate("Schedule"); ?></button>
                <button type="button" class="aaf_schedule_time_cancel"><?php echo $this->translate("Cancel"); ?></button>
              </div>
            </div>
          </div>
            <?php endif; ?>
        <div class="adv-activeity-post-container-bottom" id="advanced_compose-menu">
          <div class="advanced_compose-menu-buttons" id="advanced_compose-menu-buttons">
              
            <?php if( $allowTargetPost ): ?>
            <span class="aaf_target_schedule_btn">
            <p class="adv_target_post_tip adv_composer_tip">
                    <span id="adv_button_target_post_tip_lable_tip"> <?php echo $this->translate("Target your Post") ?> </span>
                    <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" alt="" />
                  </p>
                   <a  href="javascript:void(0);" class="button_link adv_button_target_post compose-activator"  onclick="showHideTargetUserOptions()" ><i class="fa fa-crosshairs"></i></a> 
            </span>         

              
            <?php endif; ?>
            <?php if( $allowScheduledPost ): ?>
             <span  class="aaf_target_schedule_btn">
            <p class="adv_schedule_post_tip adv_composer_tip">
                    <span id="adv_button_target_post_tip_lable_tip"> <?php echo $this->translate("Schedule your Post") ?> </span>
                    <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" alt="" />
                  </p>
                   <a  href="javascript:void(0);" class="button_link adv_button_schedule_post" onclick="showHideScheduleTimeOptions('aaf_schedule_time')" ><i class="fa fa-calendar"></i></a> 
            </span>   
             
            <?php endif; ?>

            <?php $content = (isset($this->availableLabels[$this->showDefaultInPrivacyDropdown]) || !empty($this->privacylists) ) ? $this->showDefaultInPrivacyDropdown : $this->settingsApi->getSetting('activity.content', 'everyone'); ?>
            <input type="hidden" id="auth_view" name="auth_view" value="<?php echo $content ?>" />
            <?php 
              $request = Zend_Controller_Front::getInstance()->getRequest();
              $module = $request->getModuleName();
              $controller = $request->getControllerName();
              $action = $request->getActionName();
              if ($module == 'user' && $controller == 'profile' && $action == 'index') {
                $canshare = Engine_Api::_()->getApi('settings', 'core')->getSetting('advancedactivity.post.canedit'); 
              }else{
                $canshare = 1;
              }
            ?>
            <?php if( $this->showPrivacyDropdown && $canshare): ?>
              <?php $availableLabels = $this->availableLabels; ?>
              <?php
              if( empty($this->privacylists) ):
                $showDefaultTip = $showDefault = $availableLabels[$content];
                $showdefaulclass = "aaf_icon_feed_" . $content;
              else:
                $showDefault = $adSeprator = null;
                foreach( $this->privacylists as $klist => $plist ):
                  $showDefault .= $adSeprator . $plist;
                  if( empty($adSeprator) ):
                    $adSeprator = ", ";
                  endif;
                endforeach;
                $showDefaultTip = $showDefault;
                $showdefaulclass = "aaf_icon_feed_list";
                if( engine_count($this->privacylists) > 2 ):
                  if($this->enableNetworkList <= 1){
                    $showDefault = "Custom";
                  } elseif(strpos($this->showDefaultInPrivacyDropdown, "network_") !== false) {
                    $showDefault = "Multiple Networks";
                  } else {
                    $showDefault = "Multiple Friend Lists";
                  }
                  // $showDefault = $this->enableNetworkList <= 1 ? "Custom" : strpos($this->showDefaultInPrivacyDropdown, "network_") !== false ? "Multiple Networks" : "Multiple Friend Lists";
                  $showdefaulclass = "aaf_icon_feed_custom";
                endif;
              endif;
              ?>

              <div class='advancedactivity_privacy_list' id='advancedactivity_friend_list'>
                <span class="aaf_privacy_pulldown" id="pulldown_privacy_list" onClick="togglePrivacyPulldown(event, this)">
                  <p class="adv_privacy_list_tip adv_composer_tip">
                    <span id="adv_custom_list_privacy_lable_tip"> <?php echo $this->translate("Share with %s", $showDefaultTip) ?></span>
                    <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" alt="" />
                  </p>
                  <a href="javascript:void(0);" id="show_default" class="aaf_privacy_pulldown_button">
                    <i class="aaf_privacy_pulldown_icon <?php echo $showdefaulclass ?>"></i>
                    <span><?php echo !empty($showDefault) ? $this->translate($showDefault) : '' ?></span>
                    <i class="aaf_privacy_pulldown_arrow"></i>
                  </a>
                  <div class="aaf_pulldown_contents_wrapper">
                    <div class="aaf_pulldown_contents">
                      <ul>
    <?php // if($content !='friends' || $this->enableList):   ?>
    <?php foreach( $availableLabels as $key => $value ): ?>
                          <li class="<?php echo ( $key == $content ? 'aaf_tab_active' : 'aaf_tab_unactive' ) ?> user_profile_friend_list_<?php echo $key ?> aaf_custom_list" id="privacy_list_<?php echo $key ?>" onclick="setAuthViewValue('<?php echo $key ?>', '<?php echo $this->string()->escapeJavascript($this->translate($value)); ?>', 'aaf_icon_feed_<?php echo $key ?>')" title="<?php echo $this->translate("Share with %s", $this->translate($value)); ?>" >
                            <i class="aaf_privacy_pulldown_icon aaf_icon_feed_<?php echo $key ?>"></i>
                            <div><?php echo $this->translate($value); ?></div>
                          </li>
                        <?php endforeach; ?>
                        <?php // endif;   ?>
                        <?php if( $this->enableList && $this->countList ): ?> 
                          <li class="sep"></li>
                          <?php
                          $keyId = 0;
                          foreach( $this->lists as $list ):
                            ?>
                            <?php
                            if( empty($showDefault) ):
                              $showDefault = $list->title;
                              $keyId = $list->list_id;
                            endif;
                            ?>
                            <li class="<?php echo ( (!empty($this->privacylists) && isset($this->privacylists[$list->list_id])) ? 'aaf_tab_active' : 'aaf_tab_unactive' ) ?> user_profile_friend_list_<?php echo $list->list_id ?> aaf_custom_list" id="privacy_list_<?php echo $list->list_id ?>" onclick="setAuthViewValue('<?php echo $list->list_id ?>', '<?php echo $this->string()->escapeJavascript($this->translate($list->title)) ?>', 'aaf_icon_feed_list')" title="<?php echo $this->translate("Share with %s", $list->title); ?>">
                              <i class="aaf_privacy_pulldown_icon aaf_icon_feed_list"></i>
                              <div>
                            <?php echo $this->translate($list->title) ?>
                              </div>
                            </li>
                          <?php endforeach; ?>
                        <?php endif; ?>
                        <?php if( $this->enableNetworkList ): ?> 
                          <li class="sep"></li>
                          <?php
                          $keyId = 0;
                          foreach( $this->network_lists as $list ):
                            if( empty($showDefault) ):
                              $showDefault = $list->getTitle();
                              $keyId = $list->getIdentity();
                            endif;
                            ?>
                            <li class="<?php echo ( (!empty($this->privacylists) && isset($this->privacylists["network_" . $list->getIdentity()])) ? 'aaf_tab_active' : 'aaf_tab_unactive' ) ?> user_profile_network_list_<?php echo $list->getIdentity() ?> aaf_custom_list" id="privacy_list_<?php echo "network_" . $list->getIdentity() ?>" onclick="setAuthViewValue('<?php echo "network_" . $list->getIdentity() ?>', '<?php echo $this->string()->escapeJavascript($this->translate($list->getTitle())) ?>', 'aaf_icon_feed_network_list')" title="<?php echo $this->translate("Share with %s", $list->getTitle()); ?>">
                              <i class="aaf_privacy_pulldown_icon aaf_icon_feed_network_list"></i>
                              <div>
                            <?php echo $this->translate($list->getTitle()) ?>
                              </div>
                            </li>
      <?php endforeach; ?>
      <?php if( $this->enableNetworkList > 1 ): ?>
                            <li class="sep"></li>
                            <li onclick="addMoreListNetwork();" class="aaf_custom_list"
                                id="user_profile_network_list_custom" title="<?php echo $this->translate("Choose multiple Networks to share with."); ?>"><i class="aaf_privacy_pulldown_icon aaf_icon_feed_custom"></i><div
                                id="user_profile_network_list_custom_div"><?php echo $this->translate("Multiple Networks"); ?></div></li>
                          <?php endif; ?>
                        <?php endif; ?> 

                        <?php if( $this->enableList ): ?>
                          <?php if( $this->countList > 1 ): ?>
                            <?php if( $this->enableNetworkList <= 1 ): ?>
                              <li class="sep"></li>
        <?php endif; ?>
                            <li onclick="addMoreList();" class="aaf_custom_list" id="user_profile_friend_list_custom" title="<?php echo $this->translate("Choose multiple Friend Lists to share with."); ?>">
                              <i class="aaf_privacy_pulldown_icon aaf_icon_feed_custom"></i>
                              <div id="user_profile_friend_list_custom_div"><?php echo $this->enableNetworkList <= 1 ? $this->translate("Custom") : $this->translate("Multiple Friend Lists"); ?>
                              </div>
                            </li>
                              <?php else: ?> 
                            <li onclick="OpenPrivacySmoothBox(<?php echo $this->countList ?>);"
                                class="aaf_custom_list" title="<?php echo $this->translate("Choose multiple Friend Lists to share with.");
                        ?>">
                              <i class="aaf_privacy_pulldown_icon aaf_icon_feed_custom"></i>
                              <div>
                            <?php echo $this->enableNetworkList <= 1 ? $this->translate("Custom") : $this->translate("Multiple Friend Lists"); ?>
                              </div>
                            </li>
      <?php endif; ?>
    <?php endif; ?>
                      </ul>
                    </div>
                  </div>
                </span>
              </div>
            <?php else: ?>
              <input type="hidden" id="auth_view" name="auth_view" value="<?php echo $this->settings('activity.content', 'everyone'); ?>" />
            <?php endif; ?>

  <?php if($this->categoriesList && engine_count($this->categoriesList) ): ?>
              <input type="hidden" id="category_id" name="category_id" value="0" />
              <div class='advancedactivity_privacy_list' id='advancedactivity_categories_list'>            
                <span class="aaf_privacy_pulldown" id="pulldown_categories_list" onClick="toggleCatPulldown(event, this)">
                  <p class="adv_privacy_list_tip adv_composer_tip">
                    <span id="adv_category_lable_tip"> <?php echo $this->translate("Select Category") ?></span>
                    <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Advancedactivity/externals/images/tooltip-arrow-down.png" alt="" />
                  </p>
                  <a href="javascript:void(0);" id="show_category_default" class="aaf_privacy_pulldown_button">
                    <span><?php echo $this->translate('Select Category') ?></span>
                    <i class="aaf_privacy_pulldown_arrow"></i>
                  </a>
                  <div class="aaf_pulldown_contents_wrapper">
                    <div class="aaf_pulldown_contents">
                      <ul>
                        <li class="aaf_tab_active user_profile_friend_list_<?php echo 0 ?> aaf_custom_list" id="category_list_<?php echo 0 ?>" onclick="setAAFCategoyValue('0', '<?php echo $this->string()->escapeJavascript($this->translate('Select Category')); ?>', 'aaf_icon_feed_0')" title="<?php echo $this->translate("Post in No Category"); ?>" >

                          <div>
                        <?php echo $this->translate("No Category"); ?>
                          </div>
                        </li>
    <?php foreach( $this->categoriesList as $key => $value ): ?>
                          <li class="aaf_tab_unactive user_profile_friend_list_<?php echo $value->category_id ?> aaf_custom_list" id="category_list_<?php echo $value->category_id ?>" onclick="setAAFCategoyValue('<?php echo $value->category_id ?>', '<?php echo $this->string()->escapeJavascript($this->translate($value->category_name)); ?>', 'aaf_icon_feed_<?php echo $value->category_id ?>')" title="<?php echo $this->translate("Post in %s", $this->translate($value->category_name)); ?>" >

                            <div>
                          <?php echo $this->translate($value->category_name); ?>
                            </div>
                          </li>
    <?php endforeach; ?>
                      </ul>
                    </div>
                  </div>
                </span>            
              </div> 
            <?php elseif( $this->category_id ): ?>
              <input type="hidden" id="category_id" name="category_id" value="<?php echo $this->category_id ?>" />
  <?php endif; ?>
            <div id="show_loading_main" class="show_loading" style="display:none;"></div>
            <div id="aaf_composer_loading" class="show_loading" style="display:none;"><img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Core/externals/images/loading.gif' alt="Loading" /></div>
            <button id="compose-submit" type="submit"><?php echo $this->translate("ADVADV_SHARE") ?></button>
          </div>
        </div>


      </form>
  <?php echo $this->buySell(); ?> 

      <script type="text/javascript">

        var lastOldTweet = 0;
        var lastOldFB = 0;
        var feedContentURL = en4.core.baseUrl + 'widget/index/name/advancedactivity.feed';
        var composeInstance;
        var active_submitrequest = 1;
        var formhtml;
        var postbyAjax = 1;
        var Share_Translate = "<?php echo $this->string()->escapeJavascript($this->translate("ADVADV_SHARE")); ?>";
        var Who_Are_You_Text = "<?php echo $this->string()->escapeJavascript($this->translate("Who are you with?")); ?>";
        <?php $estatusBoxDesign = explode(" ", $this->statusBoxDesign); ?>
        var statusBoxDesign = '<?php echo engine_in_array("activator_buttons", $estatusBoxDesign) ? true : false; ?>';

        en4.core.runonce.add(function () {
          formhtml = scriptJquery('#activity-form').html();
          previousActionFilter = 'all';
          // @todo integrate this into the composer
          //  if( !DetectMobileQuick()) {
          composeInstance = new Composer('advanced_activity_body', {
            menuElement: 'advanced_compose-menu',
            activatorContent: "adv_post_container_icons",
            trayElement: "compose-tray",
            topTrayElement: "compose-top-tray",
            baseHref: '<?php echo $this->baseUrl() ?>',
            userPhoto: '<?php echo $this->htmlLink($viewer->getHref(), preg_replace(array('/onclick=\'(.*?)\'/is'), '', $this->itemPhoto($viewer, 'thumb.icon')), array('class' => 'user_photo_' . $this->memberPhotoStyle))  ?>',
            lang: {
              'Post Something...': '<?php echo $this->string()->escapeJavascript($this->translate('Post Something...')) ?>'
            },
            hideSubmitOnBlur: true,
            maxAllowActivator: <?php echo $this->maxAllowActivator ? $this->maxAllowActivator : 2 ?>,
            template: '<?php echo  engine_in_array("activator_buttons", $estatusBoxDesign) ? 'activator_buttons': $this->statusBoxDesign; ?>',
            textLimit: '<?php echo $this->settingsApi->getSetting("advancedactivity.feed.char.length", 50) ?>'
          });
          //   }

          // start for aumatic link detection.
          composeInstance.getForm().on('keyup', function (e) {
            if (e.key != 'space' || DetectMobileQuick()) {
              return;
            }
            
            getLinkContent();
          }.bind(composeInstance));
          // end for aumatic link detection.

          postbyAjax = "<?php echo $this->settingsApi->getSetting('advancedactivity.post.byajax', 1) ?>";
  <?php if( $this->postbyWithoutAjax ): ?>
            postbyAjax = 0;
  <?php endif; ?>
          composeInstance.getForm()[0].addEventListener('submit', function (e) {
            // composeInstance.getForm().trigger('editorSubmit');
            // composeInstance.getForm().customeditorSubmit();
            if(typeof(composeInstance.plugins.feeling) != 'undefined'){
              composeInstance.plugins.feeling.submit();
            }

            if (scriptJquery('#child_feeling_id').length) {
              composeInstance.options.allowEmptyWithoutAttachment = true;
            }
            if (DetectMobileQuick() || (activity_type == 1 && postbyAjax == 0)) {
              return;
            }
            e.preventDefault();
            e.stopPropagation();

            if (composeInstance.pluginReady) {
              if (!composeInstance.options.allowEmptyWithAttachment && composeInstance.getContent().trim() == '') {
                e.preventDefault();
                e.stopPropagation();
                return;
              }
            } else {
              if (!composeInstance.options.allowEmptyWithoutAttachment && composeInstance.getContent().trim() == '') {
                e.preventDefault();
                e.stopPropagation();


                return;
              }
            }
            //composeInstance.saveContent();

            if (active_submitrequest == 1) {
              active_submitrequest = 2;
              var submitUri = "<?php echo $this->url(array('module' => 'advancedactivity', 'controller' => 'index', 'action' => 'post'), 'default', true) ?>";
              submitFormAjax(submitUri, composeInstance);
            }
          }.bind(composeInstance));


        });


        var togglePrivacyPulldownEventEnable = false;
        var togglePrivacyPulldown = function (event, element) {
          event = new Event(event);

          togglePrivacyPulldownEventEnable = true;
          scriptJquery('.advancedactivity_privacy_list').each(function (otherElement) {
            if (scriptJquery(this).attr('id') == 'advancedactivity_friend_list') {
              return;
            }
            var pulldownElement = scriptJquery(this).find('aaf_privacy_pulldown_active');
            if (pulldownElement) {
              pulldownElement.addClass('aaf_privacy_pulldown').removeClass('aaf_privacy_pulldown_active');
            }
          });
          if (scriptJquery(element).hasClass('aaf_privacy_pulldown')) {
            scriptJquery(element).removeClass('aaf_privacy_pulldown').addClass('aaf_privacy_pulldown_active');
          } else {
            scriptJquery(element).addClass('aaf_privacy_pulldown').removeClass('aaf_privacy_pulldown_active');
          }
          // OverText.update();
        }

        //hide on body click
        var togglePrivacyPulldownClickEvent = function () {
          var element = scriptJquery('#pulldown_privacy_list');

          if (!togglePrivacyPulldownEventEnable && element && scriptJquery(element).hasClass('aaf_privacy_pulldown_active')) {
            element.addClass('aaf_privacy_pulldown').removeClass('aaf_privacy_pulldown_active');
          }
          togglePrivacyPulldownEventEnable = false;
        }
  <?php if($this->categoriesList && engine_count($this->categoriesList) ): ?>
          var toggleCatPulldownEventEnable = false;
          var toggleCatPulldown = function (event, element) {
            event = new Event(event);

            toggleCatPulldownEventEnable = true;
            scriptJquery('.advancedactivity_privacy_list').each(function (otherElement) {
              if (scriptJquery(this).attr('id') == 'advancedactivity_friend_list') {
                return;
              }
              var pulldownElement = scriptJquery(this).find('aaf_privacy_pulldown_active');
              if (pulldownElement) {
                pulldownElement.addClass('aaf_privacy_pulldown').removeClass('aaf_privacy_pulldown_active');
              }
            });
            if (scriptJquery(element).hasClass('aaf_privacy_pulldown')) {
              scriptJquery(element).removeClass('aaf_privacy_pulldown').addClass('aaf_privacy_pulldown_active');
            } else {
              scriptJquery(element).addClass('aaf_privacy_pulldown').removeClass('aaf_privacy_pulldown_active');
            }
            // OverText.update();
          }
          var toggleCategoryulldownClickEvent = function () {
            var element = scriptJquery('#pulldown_categories_list');

            if (!toggleCatPulldownEventEnable && element && scriptJquery(element).hasClass('aaf_privacy_pulldown_active')) {
              element.addClass('aaf_privacy_pulldown').removeClass('aaf_privacy_pulldown_active');
            }
            toggleCatPulldownEventEnable = false;
          }
          en4.core.runonce.add(function () {
            scriptJquery( document.body).on('click', toggleCategoryulldownClickEvent.bind());
          });
          var setAAFCategoyValue = function (value, label, classicon) {
            var oldValue = scriptJquery('#category_id').val();
            var oldValueArray = oldValue.split(",");
            for (var i = 0; i < oldValueArray.length; i++) {
              var tempListElement = scriptJquery('#category_list_' + oldValueArray[i]);
              if (tempListElement)
                tempListElement.removeClass('aaf_tab_active').addClass('aaf_tab_unactive');
            }
            var tempListElement = scriptJquery('#category_list_' + value);
            tempListElement.addClass('aaf_tab_active').removeClass('aaf_tab_unactive');

            scriptJquery('#category_id').val(value);
            scriptJquery('#show_category_default').html( '<i class="aaf_privacy_pulldown_icon ' + classicon + ' "></i><span>' + label + '</span><i class="aaf_privacy_pulldown_arrow"></i>' );
            if (value == 0) {
              scriptJquery("#adv_category_lable_tip").html( "<?php echo $this->string()->escapeJavascript($this->translate('Select Category')) ?>" );
            } else {
              scriptJquery("#adv_category_lable_tip").html( en4.core.language.translate("<?php echo $this->string()->escapeJavascript($this->translate('Post in %s')) ?>", label) );
            }
          };

  <?php endif; ?>


        window.addEventListener('DOMContentLoaded', function () {
          scriptJquery( document.body).on('click', togglePrivacyPulldownClickEvent.bind());
        });

        var setAuthViewValue = function (value, label, classicon) {
          var oldValue = scriptJquery('#auth_view').val();
          var oldValueArray = oldValue.split(",");
          for (var i = 0; i < oldValueArray.length; i++) {
            var tempListElement = scriptJquery('#privacy_list_' + oldValueArray[i]);
            tempListElement.removeClass('aaf_tab_active').addClass('aaf_tab_unactive');
          }
          var tempListElement = scriptJquery('#privacy_list_' + value);
          tempListElement.addClass('aaf_tab_active').removeClass('aaf_tab_unactive');

          scriptJquery('#auth_view').val(value);
          scriptJquery('#show_default').html( '<i class="aaf_privacy_pulldown_icon ' + classicon + ' "></i><span>' + label + '</span><i class="aaf_privacy_pulldown_arrow"></i>' );



          scriptJquery("#adv_custom_list_privacy_lable_tip").html( en4.core.language.translate("<?php echo $this->string()->escapeJavascript($this->translate('Share with %s')) ?>", label) );
        }

        function addMoreList() {
          Smoothbox.open('<?php echo $this->url(array('module' => 'advancedactivity', 'controller' => 'index', 'action' => 'add-more-list'), 'default', true) ?>');
          var element = scriptJquery('#pulldown_privacy_list');
          if (scriptJquery( '#' + element).hasClass('aaf_privacy_pulldown')) {
            element.removeClass('aaf_privacy_pulldown').addClass('aaf_privacy_pulldown_active');
          } else {
            element.addClass('aaf_privacy_pulldown').removeClass('aaf_privacy_pulldown_active');
          }
        }

        function addMoreListNetwork() {
          Smoothbox.open('<?php echo $this->url(array('module' => 'advancedactivity', 'controller' => 'index', 'action' => 'add-more-list-network'), 'default', true) ?>');
          var element = scriptJquery('#pulldown_privacy_list');
          if (scriptJquery( '#' + element).hasClass('aaf_privacy_pulldown')) {
            element.removeClass('aaf_privacy_pulldown').addClass('aaf_privacy_pulldown_active');
          } else {
            element.addClass('aaf_privacy_pulldown').removeClass('aaf_privacy_pulldown_active');
          }
        }
      </script>

      <?php foreach( $this->composePartials as $partial ): ?>
    <?php echo $this->partial($partial[0], $partial[1], array("isAFFWIDGET" => 1, 'composerType' => 'activity')) ?>
    <?php endforeach; ?>

    </div>
 </div>
  <?php
  $webcam_type = 0; // Default
  $subject_id = 0;
  $webcam = false;
  $webcamTypes = array('sitepage_page', 'sitebusiness_business', 'sitegroup_group', 'sitestore_store');
  if( !empty($subject) ) {
    $subjectType = $subject->getType();
    $subject_id = $subject->getIdentity();
    if( engine_in_array($subjectType, $webcamTypes) ) {
      $webcam_type = array_search($subjectType, $webcamTypes) + 1;
      $webcam = true;
    }
  }

  $is_webcam_enable = false;
  $getSettings = Engine_Api::_()->getApi('settings', 'core')->getSetting('advancedactivity.composer.options', array("withtags", "emotions", "userprivacy", "webcam"));
  if(Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitealbum')) {
    if( engine_in_array('webcam', $getSettings) ) {
      $is_webcam_enable = true;
    }
  } else {
    $is_webcam_enable = $webcam;
  }
  ?>
  <script type="text/javascript">
    if (!DetectMobileQuick()) {
      var _is_webcam_enable = '<?php echo $is_webcam_enable; ?>';
      var _aaf_webcam_type = '<?php echo $webcam_type; ?>';
      var _subject_id = '<?php echo $subject_id; ?>';
    }

    var OpenPrivacySmoothBox = function (count) {
      var msg = "";
      if (count == 0) {
        msg = "<div class='aaf_show_popup'><div class='tip'><span>" +
                "<?php echo $this->string()->escapeJavascript($this->translate('You have currently not organized your friends into lists. To create new friend lists, go to the "Friends" section of ')); ?>" +
                "<a href='<?php echo $viewer->getHref() ?>' ><?php
  echo
  $this->string()->escapeJavascript($this->translate("your profile"))
  ?></a><?php
  echo
  $this->string()->escapeJavascript($this->translate("."))
  ?>" +
                "</span></div><div><button href=\"javascript:void(0);\" onclick=\"javascript:parent.Smoothbox.close()\"><?php echo $this->translate("Close"); ?></button></div>" +
                "</div></div>";
      } else {
        msg = "<div class='aaf_show_popup'><div class='tip'><span>" +
                "<?php echo $this->string()->escapeJavascript($this->translate('You have currently created only one list to organize your friends. Create more friend lists from the "Friends" section of ')); ?>" +
                "<a href='<?php echo $viewer->getHref() ?>' ><?php
  echo
  $this->string()->escapeJavascript($this->translate("your profile"))
  ?></a><?php
  echo
  $this->string()->escapeJavascript($this->translate("."))
  ?>" +
                "</span></div><div><button href=\"javascript:void(0);\" onclick=\"javascript:parent.Smoothbox.close()\"><?php echo $this->translate("Close"); ?></button></div>" +
                "</div></div>";
      }
      Smoothbox.open(msg);
    }
    en4.core.runonce.add(function () {
      en4.core.language.addData({
        "with": "<?php echo $this->string()->escapeJavascript($this->translate("with")); ?>",
        "and": "<?php echo $this->string()->escapeJavascript($this->translate("and")); ?>",
        "others": "<?php echo $this->string()->escapeJavascript($this->translate("others")); ?>",
        "Tweet": "<?php echo $this->string()->escapeJavascript($this->translate("Tweet")); ?>"
      });
      if (window.checkFB) {
        checkFB();
      }

      if (window.checkTwitter) {
        checkTwitter();
      }

      if (window.checkLinkedin) {
        checkLinkedin();
      }
      // }
      doAttachment();
    });
  </script>
<?php endif; ?>
<style> .tag-autosuggest{ position: absolute;}</style>

<?php if(!empty($maxlength)): ?>
<script type="text/javascript">
scriptJquery('#advanced_activity_body').on('input', showHideError );
function showHideError() {
  var maxLength = '<?php echo $maxlength ?>';
  if(scriptJquery('#advanced_activity_body_error_msg').length){
    if(maxLength == scriptJquery('#advanced_activity_body').val().length){
      scriptJquery('#advanced_activity_body_error_msg').html( "<?php echo $this->translate("You have reached maximum characters.") ?>");
    } else{
      scriptJquery('#advanced_activity_body_error_msg').html( '' );
    }
  }
}

scriptJquery('#compose-submit').on('click', removeError );
function removeError() {
  if(scriptJquery('#advanced_activity_body_error_msg').length){
    scriptJquery('#advanced_activity_body_error_msg').html( '' );
  }
}

</script>
<?php endif; ?>
