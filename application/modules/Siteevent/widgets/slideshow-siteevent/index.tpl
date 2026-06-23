<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php $locationEnabled = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.location', 1); ?>
<?php $currency = Engine_Api::_()->getApi('settings', 'core')->getSetting('payment.currency', 'USD'); ?>

<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()
        ->prependStylesheet($baseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent.css');
?>

<?php
?>

<?php if ($this->is_ajax_load): ?>

    <?php
    $ratingValue = $this->ratingType;
    $ratingShow = 'small-star';
    if ($this->ratingType == 'rating_editor') {
        $ratingType = 'editor';
    } elseif ($this->ratingType == 'rating_avg') {
        $ratingType = 'overall';
    } else {
        $ratingType = 'user';
    }
    ?>

    <script type="text/javascript">
        en4.core.runonce.add(function() {
            if (document.getElementsByClassName == undefined) {
                document.getElementsByClassName = function(className)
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
    <div id="carouselExampleControls" class="carousel slide" data-bs-ride="carousel">

              <div class="featured_slideshow_mask carousel-inner" style="height:<?php echo $this->blockHeight; ?>px;">

                <?php $image_count = 1; ?>
                <?php foreach ($this->show_slideshow_object as $type => $item): ?>
                        <div class="carousel-item" style="height:<?php echo $this->blockHeight; ?>px;">
                        <div class='featured_slidshow_img'> 
                            <?php if (!empty($this->statistics) && engine_in_array('featuredLabel', $this->statistics) && $item->featured): ?>
                                <i class="siteevent_list_featured_label" title="<?php echo $this->translate('Featured'); ?>"></i>
                            <?php endif; ?>
                            <?php if (!empty($this->statistics) && engine_in_array('newLabel', $this->statistics) && $item->newlabel): ?>
                                <i class="siteevent_list_new_label" title="<?php echo $this->translate('New'); ?>"></i>
                            <?php endif; ?>
                            <a href="<?php echo $item->getHref(array('showEventType' => $this->showEventType)) ?>">
                                <?php
                                $url = $item->getPhotoUrl('thumb.profile');

                                if (empty($url)): $url = $this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/images/nophoto_event_thumb_normal.png';
                                endif;
                                ?>
                                <span style="background-image: url(<?php echo $url; ?>);"></span>
                            </a>
                            <?php if (!empty($this->statistics) && engine_in_array('sponsoredLabel', $this->statistics) && !empty($item->sponsored)): ?>
                                <div class="siteevent_list_sponsored_label" style="background: <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.sponsoredcolor', '#FC0505'); ?>">
                                    <?php echo $this->translate('SPONSORED'); ?>                 
                                </div>
                            <?php endif; ?>
                        </div>

                        <div class='featured_slidshow_content'>
                            <?php
                            $tmpBody = strip_tags($item->title);
                            $title = ( Engine_String::strlen($tmpBody) > $this->title_truncation ? Engine_String::substr($tmpBody, 0, $this->title_truncation) . '..' : $tmpBody );
                            ?>
                            <h5 class="o_hidden"> <?php echo $this->htmlLink($item->getHref(array('showEventType' => $this->showEventType)), $title, array('title' => $item->getTitle())) ?></h5>
                            <h3 style='display:none'><span><?php echo $image_count++ . '_caption_title:' . $item->title . '_caption_link:' . $this->htmlLink($item->getHref(array('showEventType' => $this->showEventType)), $this->translate("View Event &raquo;"), array('class' => 'featured_slideshow_view_link', 'title' => $item->getTitle())) . '</span>' ?></h3>

                            <?php if (!empty($this->statistics)) : ?>
                                <?php echo $this->eventInfo($item, $this->statistics, array('ratingShow' => $ratingShow, 'ratingValue' => $ratingValue, 'ratingType' => $ratingType, 'truncationLocation' => $this->truncationLocation, 'showEventType' => $this->showEventType)); ?>
                            <?php endif; ?>

                            <span class="featured_slidshow_info">
                                    <?php if (!empty($item->body) && $this->truncationDescription > 0) : ?>
                                    <p class="clr">
                                        <?php echo Engine_Api::_()->seaocore()->seaocoreTruncateText($item->body, $this->truncationDescription) ?>
                                        <?php if (Engine_String::strlen($item->body) > $this->truncationDescription): ?>
                                            <?php echo $this->htmlLink($item->getHref(array('showEventType' => $this->showEventType)), $this->translate('More &raquo;')) ?>
                                    <?php endif; ?>
                                    </p>
                                <?php endif; ?>
                            </span>
                        </div>
                    </div>
                <?php endforeach; ?>
            <!-- </div> -->
        </div>


        <?php if(engine_count($this->show_slideshow_object) > 1): ?>
        <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleControls" data-bs-slide="prev">
        <span class="carousel-control-prev-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Previous</span>
        </button>
        <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleControls" data-bs-slide="next">
        <span class="carousel-control-next-icon" aria-hidden="true"></span>
        <span class="visually-hidden">Next</span>
        </button>
        <?php endif; ?>

    </div>
<?php else: ?>

    <div id="layout_siteevent_slideshow_siteevent_<?php echo $this->identity; ?>">
        <!--    <div class="seaocore_content_loader"></div>-->
    </div>

    <script type="text/javascript">
        var requestParams = scriptJquery.extend(<?php echo json_encode($this->params); ?>, {'content_id': '<?php echo $this->identity; ?>'})
        var params = {
            'detactLocation': <?php echo $this->detactLocation; ?>,
            'responseContainer': 'layout_siteevent_slideshow_siteevent_<?php echo $this->identity; ?>',
            requestParams: requestParams
        };

        en4.seaocore.locationBased.startReq(params);
    </script>  

<?php endif; ?>
<script type="text/javascript">

   en4.core.runonce.add(function (){
        scriptJquery('.carousel-item')[0].classList.add('active');
        let totalCount = scriptJquery('.carousel-item').length;
        if(totalCount > 1) {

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
        }

    });
</script>
