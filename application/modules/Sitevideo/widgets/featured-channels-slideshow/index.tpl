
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
<?php $id = $this->identity;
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

<div id="categories_manage" class="carousel slide channel" data-bs-ride="carousel" style="height: <?php echo $this->height; ?>px;" >
   <div class="carousel-inner channel" id="featured_slideshow_wrapper_<?php echo $id; ?>" style="height: <?php echo $this->height; ?>px;">
    <div class="featured_slideshow_advanced_box_channel">
        <div  class="featured_slideshow_advanced_box">
            <?php $span = ""; ?>
            <?php foreach ($this->paginator as $channel) : ?>
                <?php
                $tableOtherinfo = Engine_Api::_()->getDbtable('otherinfo', 'sitevideo');
                $channelOtherInfo = $tableOtherinfo->getOtherinfo($channel->channel_id);
                $imageUrl = '';
                $photoId = 0;
                if ($channel->file_id) {
                    $photoId = $channel->file_id;
                }
                if ($photoId)
                    $imageUrl = $this->storage->get($photoId, 'thumb.main')->getPhotoUrl();
                $span .="<span class='inactive'></span>";
                ?>

                <?php if ($channelOtherInfo->url): ?>
                    <?php
                    $url = $channelOtherInfo->url;
                    $target = "_blank";
                    ?>
                <?php else: ?>
                    <?php
                    $url = $channel->getHref();
                    $target = "_self";
                    ?>
                <?php endif; ?>
                <div class="carousel-item channel">
                    <a href="<?php echo $url; ?>" target="<?php echo $target; ?>" >
                        <div style="height: <?php echo $this->height; ?>px;">
                            <div class="carousel-item-image" <?php echo $imageUrl ? "style='background-image:url(" . $imageUrl . ")'" : "style='background-color:gray;'"; ?>>
                                <div class='row col-lg-6 h-100 p-5 bg-dark bg-opacity-50'>
                                    <h3></h3>
                                    <span class="sitevideo_home_featured_overlay"></span>
                                    <div class='channelInfo'>
                                        <?php if (engine_in_array('title', $this->channelOption)): ?>
                                            <div class="sitevideo_home_featured_title">
                                                <h4>
                                                    <?php echo $this->string()->truncate($this->string()->stripTags($channel->getTitle()), $this->titleTruncation); ?>
                                                </h4>
                                            </div>
                                        <?php endif; ?>
                                        <div class="sitevideo_home_featured_stats">
                                            <?php if ($this->showTagline1 && strlen(trim($channelOtherInfo->tagline1)) > 0) : ?>
                                                <div class="sitevideo_home_featured_tag1">
                                                    <?php echo $this->string()->truncate($this->string()->stripTags($channelOtherInfo->tagline1), $this->taglineTruncation) ?>
                                                </div>
                                            <?php endif; ?>
                                            <?php if ($this->showTagline2 && strlen(trim($channelOtherInfo->tagline2)) > 0) : ?>
                                                <div class="sitevideo_home_featured_tag2">
                                                    <?php echo $this->string()->truncate($this->string()->stripTags($channelOtherInfo->tagline2), $this->taglineTruncation) ?>
                                                </div>
                                            <?php endif; ?>
                                            <?php if ($this->showTaglineDesc && strlen(trim($channelOtherInfo->tagline_description)) > 0) : ?>
                                                <div class="sitevideo_home_featured_desc">
                                                    <?php echo $this->string()->truncate($this->string()->stripTags($channelOtherInfo->tagline_description), $this->descriptionTruncation) ?>
                                                </div>
                                            <?php endif; ?>
                                        </div>
                                        <?php if (engine_in_array('subscribe', $this->channelOption)): ?>
                                            <div class="sitevideo_home_featured_subscription">
                                                <?php $this->shareLinks($channel, $this->channelOption, true); ?>
                                            </div>
                                        <?php endif; ?>
                                    </div>
                                    <div class="sitevideo_home_featured_watch_now"> 
                                        <span class="video_overlay"></span>
                                        <span class="watch_now_btn">watch now</span>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </a>
                </div>
            <?php endforeach; ?>
        </div>
    </div>
    <button id="sitevideo_featured_video_previous_<?php echo $id; ?>" class="carousel-control-prev channel" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
        <span class="carousel-control-prev-icon video-carousel" aria-hidden="true"></span>
        <span class="visually-hidden">Previous</span>
    </button>
    <button  id="sitevideo_featured_video_next_<?php echo $id; ?>" class="carousel-control-next channel" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
        <span class="carousel-control-next-icon video-carousel" aria-hidden="true"></span>
        <span class="visually-hidden">Next</span>
    </button>
</div>
</div>
<script type="text/javascript">
    en4.core.runonce.add(function () {
        scriptJquery('.carousel-item.channel')[0].classList.add('active');
        scriptJquery('.carousel-control-next.channel').on('click',function (){
            let current =  scriptJquery('.carousel-item.channel.active');
            if(!(current.is(scriptJquery('.carousel-item.channel').last()))){
                current.removeClass('active');
                current.next().addClass('active');
            } else {
                scriptJquery('.carousel-item').first().addClass('active')
                current.removeClass('active');
            }
        })

        scriptJquery('.carousel-control-prev.channel').on('click',function (){
            let current = scriptJquery('.carousel-item.channel.active');
            if(!(current.is(scriptJquery('.carousel-item.channel').first()))){
                current.removeClass('active');
                current.prev().addClass('active');
            }else {
                scriptJquery('.carousel-item.channel').last().addClass('active')
                current.removeClass('active');
            }
        })
    })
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
    <?php if ($this->fullWidth) : ?>
        en4.core.runonce.add(function () {
            var globalContentElement = en4.seaocore.getDomElements('content');
            scriptJquery('#'+globalContentElement).css({
                'width': '100%',
                'margin-top': '-16px'
            });
        });
    <?php endif; ?>
</script>
