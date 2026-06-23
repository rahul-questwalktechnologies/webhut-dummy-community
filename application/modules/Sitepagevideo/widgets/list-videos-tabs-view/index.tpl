<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagevideo
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php 
include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/common_style_css.tpl';

	$this->headLink()
  ->appendStylesheet($this->layout()->staticBaseUrl
    . 'application/modules/Sitepagevideo/externals/styles/style_sitepagevideo.css')
	?>
<?php if(empty($this->is_ajax)): ?>
<div class="layout_core_container_tabs">
<div class="tabs_alt tabs_parent">
  <ul id="main_tabs">
    <?php foreach ($this->tabs as $tab): ?>
    <?php $class = $tab->name == $this->activTab->name ? 'active' : '' ?>
      <li class = '<?php echo $class ?>'  id = '<?php echo 'sitepagevideo_' . $tab->name.'_tab' ?>'>
        <a href='javascript:void(0);'  onclick="tabSwitchSitepagevideo('<?php echo$tab->name; ?>');"><?php echo $this->translate($tab->getTitle()) ?></a>
      </li>
    <?php endforeach; ?>
  </ul>
</div>
<div id="hideResponse_div" style="display: none;"></div>
<div id="sitepagelbum_videos_tabs">   
   <?php endif; ?>
   <?php if( $this->paginator->getTotalItemCount() > 0 ): ?>
      <?php if($this->is_ajax !=2): ?>
     <ul class="sitepagevideos_browse" id ="sitepagevideo_list_tab_video_content">
       <?php endif; ?>
      <?php foreach( $this->paginator as $video ): ?>
        <?php $layout = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.layoutcreate', 0);
						$tab_id = Engine_Api::_()->sitepage()->GetTabIdinfo('sitepagevideo.profile-sitepagevideos', $video->page_id, $layout);?>
        <li style="margin-left:<?php echo $this->marginPhoto ?>px;margin-right:<?php echo $this->marginPhoto ?>px;">
					<a href="<?php echo $this->url(array('user_id' => $video->owner_id, 'video_id' =>  $video->video_id,'tab' => $tab_id,'slug' => $video->getSlug()),'sitepagevideo_view', true)?>">
						<div class="sitepagevideo_thumb_wrapper">
							<?php if ($video->duration): ?>
								<span class="sitepagevideo_length">
								<?php
								if ($video->duration > 360)
								$duration = gmdate("H:i:s", $video->duration); else
								$duration = gmdate("i:s", $video->duration);
								if ($duration[0] == '0')
								$duration = substr($duration, 1); echo $duration;
								?>
								</span>
							<?php endif; ?>
							<?php  if ($video->photo_id): ?>
								<?php echo   $this->itemPhoto($video, 'thumb.normal'); ?>
							<?php else: ?>
								<img src= "<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepagevideo/externals/images/video.png" class="thumb_normal item_photo_video  thumb_normal" />
							<?php endif;?>
						</div>
					</a>
					<span class="video_title">
          	<?php echo $this->htmlLink($video->getHref(array('tab' => $tab_id)), $this->string()->chunk($this->string()->truncate($video->getTitle(), 45), 10),array('title' => $video->getTitle())) ?>
					</span>
					<span class="video_stats">
						<?php $sitepage_object = Engine_Api::_()->getItem('sitepage_page', $video->page_id);?>
						<?php
							$truncation_limit = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.title.truncation', 18);
							$tmpBody = strip_tags($sitepage_object->title);
							$page_title = ( Engine_String::strlen($tmpBody) > $truncation_limit ? Engine_String::substr($tmpBody, 0, $truncation_limit) . '..' : $tmpBody );
						?>
						<?php echo $this->translate("in ") . $this->htmlLink(Engine_Api::_()->sitepage()->getHref($video->page_id, $video->owner_id, $video->getSlug()),  $page_title,array('title' => $sitepage_object->title)) ?>      
            <?php if(Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.postedby', 1)):?>   
							<?php echo $this->translate('by %1$s',$this->htmlLink($video->getOwner()->getHref(), $video->getOwner()->getTitle(), array('title'=> $video->getOwner()->getTitle(),'class' => 'thumbs_author'))) ?>
            <?php endif;?>
	          <?php if( $this->activTab->name == 'viewed_pagevideos' ): ?> <br />
	            <?php echo $this->translate(array('%s view', '%s views', $video->view_count), $this->locale()->toNumber($video->view_count)) ?>
	          <?php elseif( $this->activTab->name == 'commented_pagevideos' ): ?> <br />
	            <?php echo $this->translate(array('%s comment', '%s comments', $video->comment_count), $this->locale()->toNumber($video->comment_count)) ?>
	          <?php elseif( $this->activTab->name == 'liked_pagevideos' ): ?> <br />
	            <?php echo $this->translate(array('%s like', '%s likes', $video->like_count), $this->locale()->toNumber($video->like_count)) ?>
	          <?php endif; ?>
          </span>
        </li>
      <?php endforeach;?>
       <?php if($this->is_ajax !=2): ?>  
    </ul>  
      <?php endif; ?>
  <?php else: ?>
    <div class="tip">
      <span>
        <?php echo $this->translate('No videos have been created yet.');?>
      </span>
    </div>
  <?php endif; ?>   
<?php if(empty($this->is_ajax)): ?>    
</div>
<?php if (!empty($this->showViewMore)): ?>
<div class="seaocore_view_more" id="sitepagevideo_videos_tabs_view_more" onclick="viewMoreTabVideo()">
  <?php
  echo $this->htmlLink('javascript:void(0);', $this->translate('View More'), array(
      'id' => 'feed_viewmore_link',
      'class' => 'buttonlink icon_viewmore'
  ))
  ?>
</div>
<div class="seaocore_loading" id="sitepagevideo_videos_tabs_loding_image" style="display: none;">
  <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' alt="" />
  <?php echo $this->translate("Loading ...") ?>
</div>
<?php endif; ?>
</div>
<?php endif; ?>

<?php if(empty($this->is_ajax)): ?>
<script type="text/javascript">
  
  var tabSwitchSitepagevideo = function (tabName) {   
//   addWidgetParentClass(tabName);
 <?php foreach ($this->tabs as $tab): ?>
  if(scriptJquery('#<?php echo 'sitepagevideo_'.$tab->name.'_tab' ?>').length)
        scriptJquery('#<?php echo 'sitepagevideo_' .$tab->name.'_tab' ?>').attr('class', '');
  <?php  endforeach; ?>

 if(scriptJquery('#sitepagevideo_'+tabName+'_tab').length)
        scriptJquery('#sitepagevideo_'+tabName+'_tab').attr('class', 'active');
   if(scriptJquery('#sitepagelbum_videos_tabs').length) {
      scriptJquery('#sitepagelbum_videos_tabs').html('<center><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/loader.gif" class="sitepage_tabs_loader_img" /></center>');
    }   
    if(scriptJquery('#sitepagevideo_videos_tabs_view_more').length)
    scriptJquery('#sitepagevideo_videos_tabs_view_more').css('display','none');
    en4.core.request.send(scriptJquery.ajax({
     method : 'post',
      'url' : en4.core.baseUrl + 'widget/index/mod/sitepagevideo/name/list-videos-tabs-view',
      'data' : {
        format : 'html',
        isajax : 1,
        category_id : '<?php echo $this->category_id?>',
        tabName: tabName,
        margin_photo : '<?php echo $this->marginPhoto ?>'
      },
      success : function(responseHTML) {
            scriptJquery('#sitepagelbum_videos_tabs').html(responseHTML);
            <?php if(!empty ($this->showViewMore)): ?>
              hideViewMoreLinkSitepageVideoVideo();
             <?php endif; ?>
           if(en4.sitevideoview)
           en4.sitevideoview.attachClickEvent(Array('item_photo_sitepagevideo_video','sitepagevideo_thumb_wrapper'));
      }
    }));
  }
//  var addWidgetParentClass= function(tabName){
//  var parentEl=$$(".layout_sitepagevideo_list_videos_tabs_view");
//   parentEl.erase('class');
//   parentEl.set('class', 'generic_layout_container layout_sitepagevideo_list_videos_tabs_view layout_sitepagevideo_list_videos_tabs_'+tabName);
//  } 
/*
 en4.core.runonce.add(function() {
   addWidgetParentClass('<?php //echo $this->activTab->name ?>');
 });*/
</script>
<?php endif; ?>
<?php if(!empty ($this->showViewMore)): ?>
<script type="text/javascript">
    en4.core.runonce.add(function() {             
    hideViewMoreLinkSitepageVideoVideo();  
    });
    function getNextPageSitepageVideoVideo(){
      return <?php echo sprintf('%d', $this->paginator->getCurrentPageNumber() + 1) ?>
    }
    function hideViewMoreLinkSitepageVideoVideo(){
      if(scriptJquery('#sitepagevideo_videos_tabs_view_more').length)
        scriptJquery('#sitepagevideo_videos_tabs_view_more').css('display','<?php echo ( $this->paginator->count() == $this->paginator->getCurrentPageNumber() || $this->count == 0 ? 'none' : '' ) ?>');
    }
        
    function viewMoreTabVideo()
  {
    scriptJquery('#sitepagevideo_videos_tabs_view_more').css('display','none');
    scriptJquery('#sitepagevideo_videos_tabs_loding_image').css('display','');
    en4.core.request.send(scriptJquery.ajax({
      method : 'post',
      'url' : en4.core.baseUrl + 'widget/index/mod/sitepagevideo/name/list-videos-tabs-view',
      'data' : {
        format : 'html', 
        isajax : 2,
        category_id : '<?php echo $this->category_id?>',
        tabName : '<?php echo $this->activTab->name ?>',
        margin_photo : '<?php echo $this->marginPhoto ?>',
        page: getNextPageSitepageVideoVideo()
      },
      success : function(responseHTML) {    
        var photocontainer = responseHTML;
        scriptJquery('#sitepagevideo_list_tab_video_content').html(scriptJquery('#sitepagevideo_list_tab_video_content').html() + photocontainer);
        scriptJquery('#sitepagevideo_videos_tabs_loding_image').css('display','none');
        if(en4.sitevideoview)
         en4.sitevideoview.attachClickEvent(Array('item_photo_sitepagevideo_video','sitepagevideo_thumb_wrapper'));        
      }
    }));

    return false;

  }  
</script>
<?php endif; ?>
