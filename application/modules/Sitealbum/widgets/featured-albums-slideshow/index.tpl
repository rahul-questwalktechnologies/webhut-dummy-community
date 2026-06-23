<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitealbum
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()->appendStylesheet($baseUrl . 'application/modules/Sitealbum/externals/styles/style_sitealbum.css');

?>
<?php if ($this->is_ajax_load): ?>

  <?php if (!empty($this->titleLink)) : ?>
    <span class="fright sitealbum_top_link">
      <?php echo $this->translate($this->titleLink); ?>
    </span>
  <?php endif; ?> 

  <?php
  if (!empty($this->num_of_slideshow)) {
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
  <?php } ?>

  <div class="featured_slideshow_wrapper">
    <div class="featured_slideshow_mask carousel slide" data-bs-ride="carousel">
      <div id="sitealbum_featured_album_im_te_advanced_box" class="featured_slideshow_advanced_box carousel-inner">
        <?php $image_count = 1; ?>
        <?php foreach ($this->show_slideshow_object as $type => $album) : ?>
          <?php 
            $activeClass = ($type == 0) ? ' active' : '';
            $carouselClass = 'carousel-item' . $activeClass;
          ?>
          <div class='featured_slidebox <?php echo $carouselClass ?>'>
            <div class='featured_slidshow_img'><?php echo $this->htmlLink($album->getHref(), $this->itemPhoto($album, 'thumb.profile')) ?> </div>
            <div class='featured_slidshow_content'>

              <h3 style='display:none'><span><?php echo $image_count++ . '_caption_title:' . $album->title . '_caption_link:' . $this->htmlLink($album->getHref(), $this->translate("View Album &raquo;"), array('class' => 'featured_slideshow_view_link', 'title' => $album->getTitle())) . '</span>' ?></h3>

              <?php if (!empty($this->albumInfo)) : ?>
                <div class="sitealbum_thumb_info">

                  <?php if (engine_in_array('albumTitle', $this->albumInfo)): ?>
                    <h5 class="o_hidden">
                      <?php echo $this->htmlLink($album, Engine_Api::_()->seaocore()->seaocoreTruncateText($album->getTitle(), $this->albumTitleTruncation)) ?>
                    </h5>
                  <?php endif; ?>

                  <?php if (engine_in_array('ownerName', $this->albumInfo)): ?>
                    <p>
                      <?php echo $this->translate('by'); ?>
                      <?php echo $this->htmlLink($album->getOwner()->getHref(), $album->getOwner()->getTitle(), array('class' => 'thumbs_author')) ?>
                    </p>
                  <?php endif; ?>

                  <?php if (engine_in_array('totalPhotos', $this->albumInfo)): ?>
                    <div class="seao_listings_stats" title="Photos">
                      <i class="seao_icon_strip seao_icon seao_icon_photo"></i>
                      <div title="<?php echo $this->translate(array('%s photo', '%s photos', $album->photos_count), $this->locale()->toNumber($album->photos_count)) ?>" class="o_hidden"><?php echo $this->translate(array('%s photo', '%s photos', $album->photos_count), $this->locale()->toNumber($album->photos_count)) ?></div>
                    </div>
                  <?php endif; ?>

                  <?php echo $this->albumInfo($album, $this->albumInfo, array('truncationLocation' => $this->truncationLocation)); ?>

                  <?php if ($album->description && ($this->truncationDescription > 0)) : ?>
                    <p class="clr">
                      <?php echo Engine_Api::_()->seaocore()->seaocoreTruncateText($album->description, $this->truncationDescription) ?>
                      <?php if (Engine_String::strlen($album->description) > $this->truncationDescription): ?>
                        <?php echo $this->htmlLink($album->getHref(), $this->translate('More &raquo;')) ?>
                      <?php endif; ?>
                    </p>

                  <?php endif; ?>
                </div>

              <?php endif; ?>
            </div>
          </div>
        <?php endforeach;
        ?>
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

<script type="text/javascript">

  scriptJquery('.featured_slideshow_mask .carousel-control-prev').click(function() {
    console.log('previous');
    const acitveEl = scriptJquery('#sitealbum_featured_album_im_te_advanced_box.carousel-inner').find('.carousel-item.active');

    // if no more prev item, do nothing
    if(acitveEl.prev().get(0) == null) {
      acitveEl.removeClass('active');
      scriptJquery('#sitealbum_featured_album_im_te_advanced_box.carousel-inner').find('.carousel-item').last().addClass('active');
      return;
    }

    acitveEl.removeClass('active');
    acitveEl.prev().addClass('active');
  });

  scriptJquery('.featured_slideshow_mask .carousel-control-next').click(function() {
    console.log('next');
    const acitveEl = scriptJquery('#sitealbum_featured_album_im_te_advanced_box.carousel-inner').find('.carousel-item.active');

    // if no more next item, do nothing
    if(acitveEl.next().get(0) == null) {
      acitveEl.removeClass('active');
      scriptJquery('#sitealbum_featured_album_im_te_advanced_box.carousel-inner').find('.carousel-item').first().addClass('active');
      return;      
    }

    acitveEl.removeClass('active');

    acitveEl.next().addClass('active');
  });

</script> 

<?php else: ?>

  <div id="layout_sitealbum_featured_albums_slideshow_<?php echo $this->identity; ?>">
  </div>

  <script type="text/javascript">
    var requestParams = scriptJquery.extend(<?php echo json_encode($this->params); ?>, {'content_id': '<?php echo $this->identity; ?>'})
    var params = {
      'detactLocation': <?php echo $this->detactLocation; ?>,
      'responseContainer': 'layout_sitealbum_featured_albums_slideshow_<?php echo $this->identity; ?>',
      requestParams: requestParams
    };

    en4.seaocore.locationBased.startReq(params);
  </script> 

<?php endif; ?>

