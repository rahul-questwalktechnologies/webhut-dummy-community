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
$width = ($this->videoWidth * 2) + 18;
$height = ($this->videoHeight * 2) + 24;
$maskHeight = ($this->videoHeight * 2) + 31;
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

<div id="_video_categories_manage" class="video carousel slide" data-bs-ride="carousel" style="height: <?php echo $this->height; ?>px;" >
  <div id="featured_slideshow_wrapper_<?php echo $id; ?>" class="video carousel-inner">
    <div id="featured_slideshow_mask_<?php echo $id; ?>" class="row col-md-12" style="height:<?php echo $maskHeight; ?>px;">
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
      <?php foreach ($this->videos as $video) : ?>
          <?php $content = "<div class='sitevideo_stats sitevideo_grid_stats'>"; ?>
          <?php if (engine_in_array('creationDate', $this->videoOption)) : ?>
              <?php
              $content .= $this->timestamp(strtotime($video->creation_date));
              ?>
          <?php endif; ?>
          <?php if (engine_in_array('view', $this->videoOption)) : ?>
              <?php $count = $this->locale()->toNumber($video->view_count); ?>
              <?php $countText = $this->translate(array('%s view', '%s views', $video->view_count), $count); ?>
              <?php
              $content .= '<span class="sitevideo_bottom_info_views" title="' . $countText . '">';
              $content .= $count;
              $content .='</span>';
              ?>
          <?php endif; ?>

          <?php if (engine_in_array('like', $this->videoOption)) : ?>
              <?php
              $count = $this->locale()->toNumber($video->likes()->getLikeCount());
              $countText = $this->translate(array('%s like', '%s likes', $video->like_count), $count);
              $content .= '<span class="sitevideo_bottom_info_likes" title="' . $countText . '">';
              $content .= $count;
              $content .= ' </span>';
              ?>
          <?php endif; ?>
          <?php if (engine_in_array('comment', $this->videoOption)) : ?>
              <?php $count = $this->locale()->toNumber($video->comments()->getCommentCount()); ?>
              <?php $countText = $this->translate(array('%s comment', '%s comments', $video->comment_count), $count); ?>
              <?php
              $content .= ' <span class="sitevideo_bottom_info_comment" title="' . $countText . '">';
              $content .= $count;
              $content .= '</span>';
              ?>
          <?php endif; ?>
          <?php $content .= '</div>'; ?>
          <?php if ($i == 1): ?>
            <div class="video featured_slidebox carousel-item">
              <!-- <div class='featured_slidebox sitevideo_featured_horizontal_slidebox <?php //echo $class; ?>'> -->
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
                              <div id="video_<?php echo $video->video_id; ?>" class="sitevideo_featured_block sitevideo_featured_block_first sitevideo_thumb_wrapper sitevideo_thumb_viewer" style="width:<?php echo $width; ?>px;height:<?php echo $height; ?>px;">
                                  <?php
                                      echo $this->htmlLink($video->getHref(), "<span class='video_overlay'></span> <span class='play_icon'></span>" . $fsContent . $fsDuration . $this->itemBackgroundPhoto($video, 'thumb.main', '', array('tag' => 'i')) . $content);
                                  ?>
                                  <div class="sitevideo_featured_slidebox_info"> 
                                      <span class="sitevideo_featured_slidebox_info_left">                   
                                          <span class="sitevideo_featured_slidebox_info_title">                                   
                                              <?php if (engine_in_array('title', $this->videoOption)) : ?>
                                                  <?php echo $this->htmlLink($video->getHref(), $this->string()->truncate($this->string()->stripTags($video->getTitle()), $this->titleTruncation)) ?>

                                              <?php endif; ?>
                                          </span>
                                          <span class="site_video_author_name">
                                              <?php if (engine_in_array('owner', $this->videoOption)) : ?>
                                                  <?php
                                                  $owner = $video->getOwner();
                                                  ?>

                                                  <?php echo $this->htmlLink($owner->getHref(), $owner->getTitle()); ?>
                                              <?php endif; ?>
                                          </span>
                                      </span>
                                      <?php if ($video->duration && engine_in_array('duration', $this->videoOption)): ?>
                                          <span class="video_length">
                                              <?php
                                              if ($video->duration >= 3600) {
                                                  $duration = gmdate("H:i:s", $video->duration);
                                              } else {
                                                  $duration = gmdate("i:s", $video->duration);
                                              }
                                              ?>
                                              <?php echo $duration; ?>
                                          </span>
                                      <?php endif; ?>
                                  </div>
                                  <div class="sitevideo_info">
                                      <div class="sitevideo_desc">
                                          <?php echo $this->shareLinks($video, $this->videoOption); ?>
                                      </div>
                                  </div>
                              </div>
                          </li>
                      <?php else : ?>
                          <?php if ($i % 2 == $liBuildCond) : ?>
                              <?php $k = true; ?>
                              <li class="sitevideo_featured_slidebox_block">
                              <?php endif; ?>
                              <div id="video_<?php echo $video->video_id; ?>" class="sitevideo_featured_block sitevideo_featured_block_other sitevideo_thumb_wrapper sitevideo_thumb_viewer" style="width:<?php echo $this->videoWidth; ?>px;height:<?php echo $this->videoHeight; ?>px;">
                                  <?php
                                      echo $this->htmlLink($video->getHref(), "<span class='video_overlay'></span> <span class='play_icon'></span>" . $fsContent . $fsDuration . $this->itemBackgroundPhoto($video, 'thumb.main', '', array('tag' => 'i')) . $content);
                                  ?>
                                  <div class="sitevideo_featured_slidebox_info"> 
                                      <span class="sitevideo_featured_slidebox_info_left">                   
                                          <span class="sitevideo_featured_slidebox_info_title">                                   
                                              <?php if (engine_in_array('title', $this->videoOption)) : ?>
                                                  <?php echo $this->htmlLink($video->getHref(), $this->string()->truncate($this->string()->stripTags($video->getTitle()), $this->titleTruncation)) ?>
                                              <?php endif; ?>
                                          </span>
                                          <span class="site_video_author_name">
                                              <?php if (engine_in_array('owner', $this->videoOption)) : ?>
                                                  <?php
                                                  $owner = $video->getOwner();
                                                  ?>
                                                  <?php echo $this->htmlLink($owner->getHref(), $owner->getTitle()); ?>
                                              <?php endif; ?>
                                          </span>
                                      </span>
                                      <?php if ($video->duration && engine_in_array('duration', $this->videoOption)): ?>
                                          <span class="video_length">
                                              <?php
                                              if ($video->duration >= 3600) {
                                                  $duration = gmdate("H:i:s", $video->duration);
                                              } else {
                                                  $duration = gmdate("i:s", $video->duration);
                                              }
                                              ?>
                                              <?php echo $duration; ?>
                                          </span>
                                      <?php endif; ?>
                                  </div>
                                  <div class="sitevideo_info">
                                      <div class="sitevideo_desc">
                                          <?php echo $this->shareLinks($video, $this->videoOption); ?>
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
                              <div class="sitevideo_featured_block sitevideo_featured_block_other sitevideo_thumb_wrapper sitevideo_blank sitevideo_thumb_viewer" style="width:<?php echo $this->videoWidth; ?>px;height:<?php echo $this->videoHeight; ?>px;">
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
              <!-- </div> -->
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
    <button id="sitevideo_featured_video_previous_<?php echo $id; ?>" class="carousel-control-prev video" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
        <span class="carousel-control-prev-icon video-carousel" aria-hidden="true"></span>
        <span class="visually-hidden">Previous</span>
    </button>
    <button  id="sitevideo_featured_video_next_<?php echo $id; ?>" class="carousel-control-next video" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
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
        <div class="widthfull txt_center mtop10"><button onClick="window.location = '<?php echo $this->url(array('action' => 'browse'), 'sitevideo_video_general', true); ?>'"><?php echo $this->translate("Popular Videos") ?></button></div>
    <?php endif; ?>
<?php endif; ?>

<script type="text/javascript">
    en4.core.runonce.add(function (){

      scriptJquery('#featured_slideshow_mask_<?php echo $id; ?>').find('.featured_slidebox')[0].classList.add('active');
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
 });
</script>
<script type="text/javascript">
    en4.core.runonce.add(function () {
        scriptJquery('.layout_sitevideo_video_carousel').find('.carousel-item')[0].classList.add('active');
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