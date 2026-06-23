<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()
        ->prependStylesheet($baseUrl . 'application/modules/Sitevideo/externals/styles/style_sitevideo.css');
?>
<?php $settings = Engine_Api::_()->getApi('settings', 'core'); ?>

<a id="" class="pabsolute"></a>
<?php $navsPRE = 'sitevideo_SlideItMoo_' . $this->identity; ?>



<?php if ($this->vertical): ?> 
    <div class="seaocore_sponsored_widget">
        <div>
            <?php $sitevideo_advsitevideo = true; ?>
            <div id="<?php echo $navsPRE ?>_outer" class="carousel slide sitevideo_carousel_vertical sitevideo_carousel">
                <div id="<?php echo $navsPRE ?>_inner" class="carousel-inner sitevideo_carousel_content b_medium" style="width:<?php echo $this->blockWidth + 2; ?>px;">
                    <div id="<?php echo $navsPRE ?>_items" class="sitevideo_carousel_items_wrapper">
                        <?php foreach ($this->videos as $sitevideo): ?>
                            <?php
                            echo $this->partial(
                                    'list_carousel.tpl', 'sitevideo', array(
                                'sitevideo' => $sitevideo,
                                'vertical' => $this->vertical,
                                'blockHeight' => $this->blockHeight,
                                'blockWidth' => $this->blockWidth,
                                'videoOption' => $this->videoOption,
                            ));
                            ?>	     
                        <?php endforeach; ?>
                    </div>
                </div>
                <?php if (!empty($this->showPagination)) : ?>
                    <div>
                        <button id="sitevideo_featured_video_previous_<?php echo $id; ?>" class="carousel-control-prev" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
                            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                            <span class="visually-hidden">Previous</span>
                        </button>
                        <button  id="sitevideo_featured_video_next_<?php echo $id; ?>" class="carousel-control-next" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
                            <span class="carousel-control-next-icon" aria-hidden="true"></span>
                            <span class="visually-hidden">Next</span>
                        </button>
                    </div>  
                <?php endif; ?>  
                <div class="clr"></div>
            </div>
            <div class="clr"></div>
        </div>
    </div>
<?php else: ?>
    <div id="<?php echo $navsPRE ?>_outer" class="carousel slide sitevideo_carousel sitevideo_carousel_horizontal" data-bs-ride="carousel" style="width: <?php echo (($this->limit <= $this->totalCount ? $this->limit : $this->totalCount) * ($this->blockWidth + 24)) + 60 ?>px; height: <?php echo ($this->blockHeight + 10) ?>px;">
        
        <div id="<?php echo $navsPRE ?>_inner" class="carousel-inner sitevideo_carousel_content" style="height: <?php echo ($this->blockHeight + 5) ?>px;">
            <div id="<?php echo $navsPRE ?>_items" class="sitevideo_carousel_items_wrapper">
                <?php $i = 0; ?>
                <?php foreach ($this->videos as $sitevideo): ?>
                    <?php
                    echo $this->partial(
                            'list_carousel.tpl', 'sitevideo', array(
                        'sitevideo' => $sitevideo,
                        'vertical' => $this->vertical,
                        'blockHeight' => $this->blockHeight,
                        'blockWidth' => $this->blockWidth,
                        'videoOption' => $this->videoOption,
                    ));
                    ?>	
                    <?php $i++; ?>
                <?php endforeach; ?>
            </div>
        </div>
        <?php if (!empty($this->showPagination)) : ?>
            <div>
                <button id="sitevideo_featured_video_previous_<?php echo $id; ?>" class="carousel-control-prev" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="prev">
                    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Previous</span>
                </button>
                <button  id="sitevideo_featured_video_next_<?php echo $id; ?>" class="carousel-control-next" type="button" data-bs-target="#carouselExampleIndicators" data-bs-slide="next">
                    <span class="carousel-control-next-icon" aria-hidden="true"></span>
                    <span class="visually-hidden">Next</span>
                </button>
            </div>
        <?php endif; ?>  
    </div>
<?php endif; ?>

<script type="text/javascript">
    en4.core.runonce.add(function (){

     scriptJquery('.carousel-item')[0].classList.add('active');
     scriptJquery('.carousel-control-next').on('click',function (){
        let current =  scriptJquery('.carousel-item.active');
        if(!(current.is(scriptJquery('.carousel-item').last()))){
            current.removeClass('active');
            current.next().addClass('active');
        } else {
            scriptJquery('.carousel-item').first().addClass('active')
            current.removeClass('active');
        }
    })

     scriptJquery('.carousel-control-prev').on('click',function (){
        let current = scriptJquery('.carousel-item.active');
        if(!(current.is(scriptJquery('.carousel-item').first()))){
            current.removeClass('active');
            current.prev().addClass('active');
        }else {
            scriptJquery('.carousel-item').last().addClass('active')
            current.removeClass('active');
        }
    })
 });
</script>