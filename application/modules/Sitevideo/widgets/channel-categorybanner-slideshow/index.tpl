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
$id = $this->identity;
$class = "slide_box_" . $id;
?>
<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()->appendStylesheet($baseUrl . 'application/modules/Sitevideo/externals/styles/style_sitevideo.css');
?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitevideo/externals/scripts/core.js'); ?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/favourite.js'); ?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/like.js'); ?>
<?php
$backgroupImage = $this->backgroupImage;
$defaultBackground = $baseUrl . 'application/modules/Sitevideo/externals/images/video1.jpg';
$bcImage = ($backgroupImage) ? $backgroupImage : $defaultBackground;
?>
<div class='categories_manage sitevideo_categories_banner_background' id='categories_manage' style="background-image: url('<?php echo $bcImage; ?>');height:<?php echo $this->backgroundImageHeight; ?>px;"  >
    <div id="featured_slideshow_wrapper_<?php echo $id; ?>" class="featured_slideshow_wrapper sitevideo_cat_banner_slideshow">
        <div id="featured_slideshow_mask_<?php echo $id; ?>" class="featured_slideshow_mask carousel slide" data-bs-ride="carousel" style="height:<?php echo $this->backgroundImageHeight; ?>px;">
            <div id="sitevideo_featured_channel_im_te_advanced_box_<?php echo $id; ?>" class="featured_slideshow_advanced_box carousel-inner">
                <?php $span = ""; ?>
                <?php foreach ($this->paginator as $key => $category) : ?>
                    <?php
                    $span .="<span class='inactive'></span>";
                    $activeClass = ($key == 0) ? ' active' : '';
                    $carouselClass = 'carousel-item' . $activeClass;
                    ?>
                    <div class='featured_slidebox <?php echo $class; ?> <?php echo $carouselClass; ?>'>
                        <div class='featured_slidshow_content'>
                            <h3></h3>
                            <div class="sitevideo_categories_banner_container">
                                <div class="sitevideo_categories_banner_top">   
                                    <h4><?php echo $category->banner_title; ?></h4>
                                    <p><?php echo $category->banner_description; ?></p>
                                </div>
                                <div class="sitevideo_categories_banner_bottom" style="height:<?php echo $this->categoryImageHeight; ?>px;">
                                    <div class="sitevideo_categories_banner_image">
                                        <?php if ($category->banner_id) : ?>
                                            <a <?php if ($category->banner_url) : ?> href="<?php echo $category->banner_url ?>" <?php endif; ?> title="<?php echo $category->banner_title ?>" <?php if ($category->banner_url_window == 1): ?> target ="_blank" <?php endif; ?>>
                                                <?php echo $this->itemPhoto($this->storage->get($category->banner_id, ''), null, null, array()); ?>
                                            </a>
                                        <?php else : ?>
                                            <img alt="" src='<?php echo $baseUrl . "application/modules/Sitevideo/externals/images/video.jpg"; ?>' />
                                        <?php endif; ?>
                                    </div>
                                    <div class="sitevideo_categories_banner_text">
                                        <div class="sitevideo_categories_banner_title">
                                            <?php if ($category->file_id) : ?>
                                                <?php echo $this->itemPhoto($this->storage->get($category->file_id, ''), null, null, array('style' => 'width:30px;height:30px;')); ?>
                                            <?php endif; ?>

                                            <?php echo $this->htmlLink($category->getHref(), $this->string()->truncate($this->string()->stripTags($category->getTitle()), $this->titleTruncation)); ?>
                                        </div>
                                        <div class="sitevideo_categories_banner_tagline">
                                            <?php echo $this->string()->truncate($this->string()->stripTags($category->featured_tagline), $this->taglineTruncation); ?>
                                        </div>
                                        <div class="sitevideo_categories_banner_explorebtn">
                                            <?php if ($this->showExporeButton) : ?>
                                                <?php echo $this->htmlLink($category->getHref(), 'Explore Now'); ?>
                                            <?php endif; ?>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                <?php endforeach; ?>
            </div>

            <div class="buttons">
              <a class="carousel-control-prev" href="javascript:void(0)" role="button" data-bs-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="sr-only">Previous</span>
              </a>
              <a class="carousel-control-next" href="javascript:void(0)" role="button" data-bs-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="sr-only">Next</span>
              </a>
            </div>

        </div>

    </div>
</div>


<script type="text/javascript">

  scriptJquery('.featured_slideshow_mask .carousel-control-prev').click(function() {
    const acitveEl = scriptJquery('#sitevideo_featured_channel_im_te_advanced_box_<?php echo $id; ?>.carousel-inner').find('.carousel-item.active');

    // if no more prev item, start end
    if(acitveEl.prev().get(0) == null) {
      acitveEl.removeClass('active');
      scriptJquery('#sitevideo_featured_channel_im_te_advanced_box_<?php echo $id; ?>.carousel-inner').find('.carousel-item').last().addClass('active');
      return;
    }

    acitveEl.removeClass('active');
    acitveEl.prev().addClass('active');
  });

  scriptJquery('.featured_slideshow_mask .carousel-control-next').click(function() {
    const acitveEl = scriptJquery('#sitevideo_featured_channel_im_te_advanced_box_<?php echo $id; ?>.carousel-inner').find('.carousel-item.active');

    // if no more next item, start over
    if(acitveEl.next().get(0) == null) {
      acitveEl.removeClass('active');
      scriptJquery('#sitevideo_featured_channel_im_te_advanced_box_<?php echo $id; ?>.carousel-inner').find('.carousel-item').first().addClass('active');
      return;      
    }

    acitveEl.removeClass('active');

    acitveEl.next().addClass('active');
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
</script>
<?php if ($this->fullWidth) : ?>
<script>
    en4.core.runonce.add(function () {
        var globalContentElement = en4.seaocore.getDomElements('content');
        if (scriptJquery('.layout_main').length) {
            var globalContentWidth = scriptJquery('#' + globalContentElement).getWidth();
            scriptJquery('.layout_main').css({
                'width': globalContentWidth,
                'margin': '0 auto'
            });
        }
        scriptJquery('#' + globalContentElement).css({
            'width': '100%',
            'margin-top': '-16px'
        });
    });
</script>
<?php endif;?>
