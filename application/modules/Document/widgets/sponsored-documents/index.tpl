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

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
        . 'application/modules/Seaocore/externals/styles/styles.css');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
        . 'application/modules/Document/externals/styles/style_document.css');
?>
<script language="javascript" type="text/javascript">
    var urlhome = "<?php echo $this->url(array(), "document_homesponsored", true); ?>";
</script>

<script type="text/javascript">
  en4.core.runonce.add(function () {
    var j_q = scriptJquery.noConflict();
    j_q(document).ready(function () {
      var jq = scriptJquery.noConflict();
      j_q('#owl-carousel-<?php echo $this->identity ?>').owlCarousel({
        loop: false,
        margin: 10,
        responsiveClass: true,
        nav: true,
        navContainer: j_q('#owl-carousel-nav-<?php echo $this->identity ?>'),
        responsive: {
          0: {
            items: 1,
          },
          600: {
            items: 2,
          },
          1000: {
            items: 3,
            loop: false,
            dots: true
          }
        }
      })
    })
  });
</script>

<div class="owl-carousel owl-theme" id="owl-carousel-<?php echo $this->identity ?>">

  <?php foreach ($this->documents as $document): ?>

    <div class='item category'>

        <div class="document_thumb_wrapper _thumb">
            <?php $fsContent = ""; ?>
            <?php if ($document->featured && engine_in_array('featured', $this->widgetSettings['documentOption'])): ?>
                <?php $fsContent .= '<div class="document_featured">' . $this->translate("Featured") . '</div>'; ?>
            <?php endif; ?>
            <?php if ($document->sponsored && engine_in_array('sponsored', $this->widgetSettings['documentOption'])): ?>
                <?php $fsContent .= '<div class="document_sponsored" style="background: ' . Engine_Api::_()->getApi('settings', 'core')->getSetting('document.sponsoredcolor', '#FC0505') . '">' . $this->translate("Sponsored") . '</div>'; ?>
            <?php endif; ?>
            <div class="document_social_share_links">
                <?php echo $this->documentShareLinks($document, $this->widgetSettings['documentOption'], true) ?>
            </div>
            <?php
            if ($document->photo_id) {
                echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $document->getPhotoUrl() . ");'></i>" . '<div class="document_icon">'. $document->getDocumentExtThumbnailUrl() .'</div>');
            } else if ($document->thumbnail) {
                echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span>" . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $document->thumbnail . ");'></i>" . '<div class="document_icon">'. $document->getDocumentExtThumbnailUrl() .'</div>');
            } else {
                $defaultImage = $this->layout()->staticBaseUrl . 'application/modules/Document/externals/images/document_thumb.png';
                echo $this->htmlLink($document->getHref(), "<span class='document_overlay'></span> " . $fsContent . "<i class='document_image_wrapper' style='background-image:url(" . $defaultImage . ");'></i>");
            }
            ?>
            <div class="document_info">
                <div class="document_bottom_info">
                    <?php if (engine_in_array('title', $this->widgetSettings['documentOption']) || engine_in_array('rating', $this->widgetSettings['documentOption'])) : ?>
                        <div class="document_title_rating_info">
                            <?php if (engine_in_array('title', $this->widgetSettings['documentOption'])): ?>
                                <?php
                                $document_title = Engine_Api::_()->document()->truncateText($document->document_title, $this->titletruncation);
                                ?>
                                <h3> <?php echo $this->htmlLink($document->getHref(), $document_title, array('title' => $document->document_title)) ?> </h3>
                            <?php endif; ?>
                            <?php if (engine_in_array('rating', $this->widgetSettings['documentOption']) && $document->rating > 0): ?>
                                <div class="document_ratings"><?php echo $this->documentRatingInfo($document); ?></div>
                            <?php endif; ?>
                        </div>
                    <?php endif; ?>

                    <div class="document_stats clr"> 
                        <span class="document_views">
                            <?php if (engine_in_array('comment', $this->widgetSettings['documentOption'])): ?>
                                <?php $count = $this->locale()->toNumber($document->comment_count); ?>
                                <?php $countText = $this->translate(array('%s comment', '%s comments', $document->comment_count), $count); ?>
                                <span class="seaocore_icon_comment" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                </span> 
                            <?php endif; ?> 

                            <?php if (engine_in_array('view', $this->widgetSettings['documentOption'])): ?>
                                <?php $count = $this->locale()->toNumber($document->views); ?>
                                <?php $countText = $this->translate(array('%s view', '%s views', $document->views), $count); ?>
                                <span class="seaocore_icon_view" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                </span> 
                            <?php endif; ?>
                            <?php if (engine_in_array('like', $this->widgetSettings['documentOption'])): ?>
                                <?php $count = $this->locale()->toNumber($document->like_count); ?>
                                <?php $countText = $this->translate(array('%s like', '%s likes', $document->like_count), $count); ?>
                                <span class="seaocore_icon_like" title="<?php echo $countText; ?>"> <?php echo $count; ?> 
                                </span>
                            <?php endif; ?>
                        </span> 
                    </div>
                </div>
            </div>
        </div>
    </div>  
  <?php endforeach; ?>
</div>

<div id="owl-carousel-nav-<?php echo $this->identity ?>"></div>
