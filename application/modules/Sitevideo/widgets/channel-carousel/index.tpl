<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$width = ($this->channelWidth * 2) + 18;
$height = ($this->channelHeight * 2) + 24;
$maskHeight = ($this->channelHeight * 2) + 31;
$id = $this->identity;
$class = "slide_box_" . $id;
?>
<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headScript()->appendFile($baseUrl . 'application/modules/Sitevideo/externals/scripts/core.js');
$this->headLink()->appendStylesheet($baseUrl . 'application/modules/Sitevideo/externals/styles/style_sitevideo.css');

?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitevideo/externals/scripts/core.js'); ?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/favourite.js'); ?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/like.js'); ?>

<style type="text/css">
  .sitevideo_horizontal_carausel_nav {
    height:<?php echo $maskHeight; ?>px;
  }
</style>

<div id='categories_manage' class="channel-carousel carousel slide" data-bs-ride="carousel" style="height: <?php echo $this->height; ?>px; width: <?php echo $this->width; ?>px;" >
  <div id="featured_slideshow_wrapper_<?php echo $id; ?>" class="channel-carousel carousel-inner">
    <div id="featured_slideshow_mask_<?php echo $id; ?>" class="col-md-12" style="height:<?php echo $maskHeight; ?>px;">
      <?php
      $i = 1;
      $firstItem = true;
      ?>
      <?php $liBuildCond = 1; ?>
      <?php $liExitCond = 0; ?>
      <?php
      $limit = $this->rowLimit;
      $rowLimit = $limit;
      if ($this->rowLimit > 3) :
          $rowLimit = ($this->rowLimit) - 3;
          $limit = $this->rowLimit;
      endif;
      ?>
      <?php foreach ($this->channels as $channel) : ?>

          <?php $content = '<span class="sitevideo_stats sitevideo_grid_stats">'; ?>
          <?php if (engine_in_array('subscribe', $this->channelOption)) : ?>
              <?php $count = $this->locale()->toNumber($channel->subscribe_count); ?>
              <?php $countText = $this->translate(array('%s subscriber', '%s subscribers', $channel->subscribe_count), $count); ?>
              <?php $content .='<span class="sitevideo_bottom_info_subscribers" title="' . $countText . '">' . $count . '</span>'; ?> 
          <?php endif; ?>
          <?php if (engine_in_array('like', $this->channelOption)) : ?>
              <?php $count = $this->locale()->toNumber($channel->likes()->getLikeCount()); ?>
              <?php $countText = $this->translate(array('%s like', '%s likes', $channel->like_count), $count); ?>
              <?php $content .='<span class="sitevideo_bottom_info_likes" title="' . $countText . '">' . $count . '</span>' ?>    
          <?php endif; ?>
          <?php if (engine_in_array('comment', $this->channelOption)) : ?>
              <?php $count = $this->locale()->toNumber($channel->comments()->getCommentCount()); ?>
              <?php $countText = $this->translate(array('%s comment', '%s comments', $channel->comment_count), $count) ?>
              <?php $content .='<span class="sitevideo_bottom_info_comment" title="' . $countText . '">' . $count . "</span>" ?>   
          <?php endif; ?>
          <?php $content .="</span>"; ?>
          <?php if ($i == 1): ?>
              <div class='featured_slidebox video carousel-item sitevideo_featured_horizontal_slidebox <?php echo $class; ?>'>
                  <div class='featured_slidshow_content sitevideo_featured_slidebox_content'>
                      <h3></h3>
                      <ul class="sitevideo_featured_slidebox_block_wrap" id="sitevideo_featured_slidebox_block_wrap_<?php echo $this->identity; ?>">
                      <?php endif; ?>
                      <?php if ($firstItem) : ?>
                          <?php $isFirstItem = true; ?>
                          <?php $firstItem = false; ?>
                          <?php $liBuildCond = 0; ?>
                          <?php $liExitCond = 1; ?>
                          <li class="sitevideo_featured_slidebox_block">
                              <div id="channel_<?php echo $channel->channel_id; ?>" class="sitevideo_featured_block sitevideo_featured_block_first sitevideo_thumb_wrapper" style="width:<?php echo $width; ?>px;height:<?php echo $height; ?>px;">
                                  <?php
                                  if ($channel->file_id) {
                                      echo $this->htmlLink($channel->getHref(), "<span class='video_overlay'></span><span class='watch_now_btn'>" . $this->translate('watch now') . "</span>" . "<i style='background-image:url(" . $channel->getPhotoUrl('thumb.main') . ")'></i>" . $content);
                                  } else {
                                      echo $this->htmlLink($channel->getHref(), "<span class='video_overlay'></span><span class='watch_now_btn'>" . $this->translate('watch now') . "</span>" . $content);
                                  }
                                  ?>
                                  <div class="sitevideo_channel_horizontal_info">
                                      <?php if (engine_in_array('title', $this->channelOption)) : ?>
                                          <h4 class="sitevideo_channel_horizontal_title">
                                              <?php $titleTruncationLimit = $this->titleTruncation; ?>
                                              <?php echo $this->htmlLink($channel->getHref(), $this->string()->truncate($this->string()->stripTags($channel->getTitle()), $titleTruncationLimit)); ?>

                                          </h4>
                                      <?php endif; ?>
                                      <span class="site_video_author_name">
                                          <?php if (engine_in_array('owner', $this->channelOption)) : ?>
                                              <?php $owner = $channel->getOwner(); ?>
                                              <?php echo $this->htmlLink($owner->getHref(), $owner->getTitle()); ?>
                                          <?php endif; ?>
                                      </span>
                                  </div>
                                  <div class="sitevideo_info">
                                      <div class="sitevideo_desc">
                                          <?php echo $this->shareLinks($channel, $this->channelOption); ?>
                                      </div>
                                  </div>
                              </div>
                          </li>
                      <?php else : ?>
                          <?php if ($i % 2 == $liBuildCond) : ?>
                              <?php $k = true; ?>
                              <li class="sitevideo_featured_slidebox_block">
                              <?php endif; ?>
                              <div id="channel_<?php echo $channel->channel_id; ?>" class="sitevideo_featured_block sitevideo_featured_block_other sitevideo_thumb_wrapper" style="width:<?php echo $this->channelWidth; ?>px;height:<?php echo $this->channelHeight; ?>px;">

                                  <?php $fsContent = ""; ?> 
                                  <?php if (engine_in_array('numberOfVideos', $this->channelOption)) : ?>
                                      <?php $fsContent = '<div class="sitevideo_channels_videos_count">' . $this->translate(array('%s video', '%s videos', $channel->videos_count), $this->locale()->toNumber($channel->videos_count)) . '</div>' ?>
                                  <?php endif; ?>
                                  <?php
                                  if ($channel->file_id) {
                                      echo $this->htmlLink($channel->getHref(), "<span class='video_overlay'></span> <span class='watch_now_btn'>" . $this->translate('watch now') . "</span>" . $fsContent . "<i style='background-image:url(" . $channel->getPhotoUrl($this->thumbnailType) . ")'></i>" . $content);
                                  } else {
                                      echo $this->htmlLink($channel->getHref(), "<span class='video_overlay'></span> <span class='watch_now_btn'>" . $this->translate('watch now') . "</span>" . $fsContent . $content);
                                  }
                                  ?>
                                  <div class="sitevideo_channel_horizontal_info">
                                      <?php if (engine_in_array('title', $this->channelOption)) : ?>
                                          <h4 class="sitevideo_channel_horizontal_title">
                                              <?php $titleTruncationLimit = $this->titleTruncation; ?>
                                              <?php echo $this->htmlLink($channel->getHref(), $this->string()->truncate($this->string()->stripTags($channel->getTitle()), $titleTruncationLimit)); ?>

                                          </h4>
                                      <?php endif; ?>
                                      <span class="site_video_author_name">
                                          <?php if (engine_in_array('owner', $this->channelOption)) : ?>
                                              <?php
                                              $owner = $channel->getOwner();
                                              ?>

                                              <?php echo $this->htmlLink($owner->getHref(), $owner->getTitle()); ?>
                                          <?php endif; ?>
                                      </span>
                                  </div>
                                  <div class="sitevideo_info">
                                      <div class="sitevideo_desc">
                                          <?php echo $this->shareLinks($channel, $this->channelOption); ?>
                                      </div>
                                  </div>

                              </div>
                              <?php if ($i % 2 == $liExitCond) : ?>
                                  <?php $k = false; ?>
                              </li>
                          <?php endif; ?>
                      <?php endif; ?>
                      <?php if ($i == $rowLimit): ?>
                          <?php $rowLimit = $limit; ?>
                          <?php if ($k) : ?>
                              <div class="sitevideo_featured_block sitevideo_featured_block_other sitevideo_thumb_wrapper sitevideo_blank" style="width:<?php echo $this->channelWidth; ?>px;height:<?php echo $this->channelHeight; ?>px;">
                              </div>
                          <?php endif; ?>

                          <?php if ($isFirstItem == false && ($i % 2 == $liExitCond)) : ?>
                              <?php echo "</li>"; ?>
                          <?php endif; ?>
                          <?php $i = 0; ?>
                          <?php $liBuildCond = 1; ?>
                          <?php $liExitCond = 0; ?>
                          <?php $isFirstItem = false; ?>
                      </ul>
                  </div>
              </div>
            <?php endif; ?> 
            <?php $i++; ?>
        <?php endforeach; ?>
        <?php if ($i > 1): ?>
            <?php if ($i <= $rowLimit) : ?>
                <?php echo "</ul></div></div>"; ?>
            <?php endif; ?>
        <?php endif; ?>
    </div>
  </div>
</div>

<?php if(!empty($this->showPagination)): ?>
  <div>
    <button id="sitevideo_featured_channel_previous_<?php echo $id; ?>" class="carousel-control-prev video" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
        <span class="carousel-control-prev-icon video-carousel" aria-hidden="true"></span>
        <span class="visually-hidden">Previous</span>
    </button>
    <button  id="sitevideo_featured_channel_next_<?php echo $id; ?>" class="carousel-control-next video" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
        <span class="carousel-control-next-icon video-carousel" aria-hidden="true"></span>
        <span class="visually-hidden">Next</span>
    </button>
  </div>
<?php endif; ?>

<?php
if ($this->showLink == 0) :
  if ($this->category_id) :
    ?>
    <div class="widthfull txt_center mtop10"><button onClick="window.location = '<?php echo $this->category->getHref(); ?>'"><?php echo $this->translate("More From %s", $this->category->getTitle()) ?></button> </div>
  <?php else : ?>
    <div class="widthfull txt_center mtop10"><button onClick="window.location = '<?php echo $this->url(array('action' => 'browse'), 'sitevideo_general', true); ?>'"><?php echo $this->translate("Popular Channels") ?></button> </div>
  <?php endif; ?>
<?php endif; ?>

<script type="text/javascript">
  en4.core.runonce.add(function () {

    scriptJquery('.carousel-item.video')[0].classList.add('active');
    scriptJquery('.carousel-control-prev.video').click(function() {
      const acitveEl = scriptJquery('#featured_slideshow_wrapper_<?php echo $id; ?>.carousel-inner').find('.carousel-item.active');
        // if no more prev item, do nothing
       if(acitveEl.prev().get(0) == null) {
        acitveEl.removeClass('active');
        scriptJquery('#featured_slideshow_wrapper_<?php echo $id; ?>.carousel-inner').find('.carousel-item').last().addClass('active');
        return;
      }
      acitveEl.removeClass('active');
      acitveEl.prev().addClass('active');
    });

    scriptJquery('.carousel-control-next.video').click(function() {
      const acitveEl = scriptJquery('#featured_slideshow_wrapper_<?php echo $id; ?>.carousel-inner').find('.carousel-item.active');
      // if no more next item, do nothing
      if(acitveEl.next().get(0) == null) {
        acitveEl.removeClass('active');
        scriptJquery('#featured_slideshow_wrapper_<?php echo $id; ?>.carousel-inner').find('.carousel-item').first().addClass('active');
          return;      
      }
      acitveEl.removeClass('active');
      acitveEl.next().addClass('active');
    });

    scriptJquery('.carousel-item.video')[0].classList.add('active');
    if (document.getElementsByClassName == undefined) {
      document.getElementsByClassName = function (className)
      {
        var hasClassName = new RegExp("(?:^|\\s)" + className + "(?:$|\\s)");
        var allElements = document.getElementsByTagName("*");
        var results = [];

        var element;
        for (var i = 0; (element = allElements[i]) != null; i++) {
          var elementClass = element.className;
          if (elementClass && elementClass.indexOf(className) != -1 && hasClassName.test(elementClass))
            results.push(element);
        }
        return results;
      }
    }
  });
</script>