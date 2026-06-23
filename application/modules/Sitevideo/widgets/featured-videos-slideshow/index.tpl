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
<?php $id = $this->identity; ?>
<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headScript()->appendFile($baseUrl . 'application/modules/Sitevideo/externals/scripts/core.js');
$this->headLink()->appendStylesheet($baseUrl . 'application/modules/Sitevideo/externals/styles/style_sitevideo.css');
$this->headLink()->appendStylesheet($baseUrl . 'application/modules/Sitevideo/externals/styles/slideshow.css');


?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitevideo/externals/scripts/core.js'); ?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/favourite.js'); ?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/like.js'); ?>


<div id="categories_manage" class="carousel slide video" data-bs-ride="carousel" style="height: <?php echo $this->height; ?>px;" >
  <!-- <div class="carousel-indicators">
    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="0" class="active" aria-current="true" aria-label="Slide 1"></button>
    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="1" aria-label="Slide 2"></button>
    <button type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide-to="2" aria-label="Slide 3"></button>
</div> -->
<div class="carousel-inner video" id="featured_slideshow_wrapper_<?php echo $id; ?>">
 <?php foreach ($this->paginator as $video) : ?>
    <?php
    $tableOtherinfo = Engine_Api::_()->getDbtable('videootherinfo', 'sitevideo');
    $vidoeOtherInfo = $tableOtherinfo->getOtherinfo($video->video_id);
    $imageUrl = '';
    $photoId = 0;
    if ($video->photo_id) {
        $photoId = $video->photo_id;
    }
    if ($photoId)
        $imageUrl = $this->storage->get($photoId, 'thumb.main')->getPhotoUrl();
    ?>

    <?php if ($vidoeOtherInfo && $vidoeOtherInfo->url): ?>
        <?php
        $url = $vidoeOtherInfo->url;
        $target = "_blank";
        ?>
    <?php else: ?>
        <?php
        $url = $video->getHref();
        $target = "_self";
        ?>
    <?php endif; ?>
    <div class="carousel-item video">
      <a href="<?php echo $url; ?>" target="<?php echo $target; ?>" >
        <div style="height: <?php echo $this->height; ?>px;">
            <div class="carousel-item-image" <?php echo $imageUrl ? "style='background-image:url(" . $imageUrl . ")'" : "style='background-color:gray;'"; ?>>
                <div class='row col-lg-6 h-100 p-5 bg-dark bg-opacity-50'>
                    <h3></h3>
                    <span class=""></span>
                    <div class='videoInfo'>

                        <?php if (engine_in_array('title', $this->videoOption)): ?>
                            <div class="sitevideo_home_featured_title">
                                <h4>
                                    <?php echo $this->string()->truncate($this->string()->stripTags($video->getTitle()), $this->titleTruncation); ?>
                                </h4>
                            </div>
                        <?php endif; ?>
                        <div class="sitevideo_home_featured_stats">
                            <?php if ($this->showTagline1 && strlen(trim($vidoeOtherInfo->tagline1)) > 0) : ?>
                                <div class="sitevideo_home_featured_tag1">
                                    <?php echo $this->string()->truncate($this->string()->stripTags($vidoeOtherInfo->tagline1), $this->taglineTruncation) ?>
                                </div>
                            <?php endif; ?>
                            <?php if ($this->showTagline2 && strlen(trim($vidoeOtherInfo->tagline2)) > 0) : ?>
                                <div class="sitevideo_home_featured_tag2">
                                    <?php echo $this->string()->truncate($this->string()->stripTags($vidoeOtherInfo->tagline2), $this->taglineTruncation) ?>
                                </div>
                            <?php endif; ?>
                            <?php if ($this->showTaglineDesc && strlen(trim($vidoeOtherInfo->tagline_description)) > 0) : ?>
                                <div class="sitevideo_home_featured_desc">
                                    <?php echo $this->string()->truncate($this->string()->stripTags($vidoeOtherInfo->tagline_description), $this->descriptionTruncation) ?>
                                </div>
                            <?php endif; ?>
                        </div>
                        <?php if (engine_in_array('watchlater', $this->videoOption)): ?>
                            <div class="sitevideo_home_featured_watch_later">
                                <?php $this->shareLinks($video, $this->videoOption, true); ?>
                            </div>
                        <?php endif; ?>

                    </div>
                    <div class="sitevideo_home_featured_video_play sitevideo_thumb_viewer">
                        <a href="<?php echo $url; ?>" target="<?php echo $target; ?>" >
                            <span class="video_overlay"></span>
                            <span class="play_icon"></span>
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </a>
</div>
<?php endforeach; ?>
</div>
<button id="sitevideo_featured_video_previous_<?php echo $id; ?>" class="carousel-control-prev video" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
    <span class="carousel-control-prev-icon video-carousel" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
</button>
<button  id="sitevideo_featured_video_next_<?php echo $id; ?>" class="carousel-control-next video" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
    <span class="carousel-control-next-icon video-carousel" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
</button>
</div>
</div>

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
  });
</script>

<script type="text/javascript">
    en4.core.runonce.add(function () {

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

    en4.core.runonce.add(function () { 
        en4.sitevideolightboxview.attachClickEvent(Array('sitevideo_thumb_viewer'));
    });
</script>
