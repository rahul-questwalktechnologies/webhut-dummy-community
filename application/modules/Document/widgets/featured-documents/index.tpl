<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()
->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/style_carousel.css') 
->prependStylesheet($baseUrl . 'application/modules/Document/externals/styles/owl.carousel.min.css')
->prependStylesheet($baseUrl . 'application/modules/Document/externals/styles/owl.carousel.css')
->prependStylesheet($baseUrl . 'application/modules/Document/externals/styles/owl.theme.default.css');
$this->headScript()
->appendFile($baseUrl . 'application/modules/Document/externals/scripts/owl.carousel.js');
?>

<?php $widgetIdentity = $this->identity; ?>

<?php $this->ratngShow = 0;?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
        . 'application/modules/Document/externals/styles/style_document.css');
?>
<?php
$identity = $this->identity;
$active_count = 0;
if ($this->id) :
    $identity = $this->id;
endif;
?>

<script type="text/javascript">
  en4.core.runonce.add(function () {
    var j_q = scriptJquery.noConflict();
    j_q(document).ready(function () {
      var jq = scriptJquery.noConflict();
      j_q('#owl-carousel-<?php echo $identity ?>').owlCarousel({
        loop: false,
        margin: 10,
        responsiveClass: true,
        nav: true,
        navContainer: j_q('#owl-carousel-nav-<?php echo $identity ?>'),
        responsive: {
          0: {
            items: 1,
          },
          600: {
            items: 3,
          },
          1000: {
            items: 5,
            loop: false,
            dots: true
          }
        }
      })
    })
  });
</script>

<div class="owl-carousel owl-theme" id="owl-carousel-<?php echo $identity ?>">

  <?php foreach ($this->paginator as $key => $document): ?>

    <div class='item category'>

        <div  class="document_thumb_wrapper carousel_thumb_wrapper _thumb">
            <?php $fsContent = ""; ?>
            <?php if ($document->featured && engine_in_array('featured', $this->widgetSettings['documentOption'])): ?>
                <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
            <?php endif; ?>
            <?php if ($document->sponsored && engine_in_array('sponsored', $this->widgetSettings['documentOption'])): ?>
                <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
            <?php endif; ?>
            <div class="document_social_share_links"> 
                <div class="carousel_title_wrapper">
                    <div class="doc_cat_title">
                        <?php if (engine_in_array('title', $this->widgetSettings['documentOption'])) : ?>
                            <span>
                                <?php echo $this->htmlLink($document->getHref(), Engine_Api::_()->document()->truncateText($document->document_title, 23)); ?>
                            </span>
                        <?php endif; ?>
                    </div>
                    <div class="category_grid_view_thumb_info">
                        <?php if (engine_in_array('owner', $this->widgetSettings['documentOption']) || engine_in_array('rating', $this->widgetSettings['documentOption'])) : ?>

                        <?php if (engine_in_array('owner', $this->widgetSettings['documentOption'])) : ?>
                            <span> <?php echo $this->postedBy($document); ?></span>
                        <?php endif; ?>

                        <?php if ($this->ratngShow && $document->rating > 0 && engine_in_array('rating', $this->widgetSettings['documentOption'])): ?>
                            <div class="document_ratings"><?php echo $this->documentRatingInfo($document, array('widget_id' => $identity . '_l_b')); ?></div>
                        <?php endif; ?>
                        <?php endif; ?>
                    </div>
                </div>
                <?php echo $this->documentShareLinksGrid($document, $this->widgetSettings['documentOption'], true) ?>
            </div>

            <?php
                if ($document->photo_id) {
                    echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='featured_document_carousel_wrapper' style='background-image:url(" . $document->getPhotoUrl() . ");'></i>" . '<div class="document_icon">'. $document->getDocumentExtThumbnailUrl() .'</div>', array('class' => 'featured_document_carousel'));
                } else if ($document->thumbnail) {
                    echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='featured_document_carousel_wrapper' style='background-image:url(" . $document->thumbnail . ");'></i>" . '<div class="document_icon">'. $document->getDocumentExtThumbnailUrl() .'</div>', array('class' => 'featured_document_carousel'));
                } else {
                    $defaultImage = $this->layout()->staticBaseUrl . 'application/modules/Document/externals/images/document_thumb.png';
                    echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span> " . $fsContent . "<i class='featured_document_carousel_wrapper' style='background-image:url(" . $defaultImage . ");'></i>", array('class' => 'featured_document_carousel'));
                }
            ?>
        </div>

    </div>  
  <?php endforeach; ?>
</div>

<div id="owl-carousel-nav-<?php echo $identity ?>"></div>