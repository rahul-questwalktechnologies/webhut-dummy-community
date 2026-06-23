<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestorealbum
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php 

	$this->headLink()
  ->appendStylesheet($this->layout()->staticBaseUrl
    . 'application/modules/Sitestorealbum/externals/styles/style_sitestorealbum.css')
?>


<?php
// Starting work for "Slide Show".
$image_text_var = '';
$title_link_var = '';

$title_link_var = "scriptJquery.crtEle('h4').attr('html',";
if ($this->show_link == 'true')
  $title_link_var .= "'<a href=" . '"' . "'+currentItem.link+'" . '"' . ">link</a>'";
if ($this->title == 'true')
  $title_link_var .= "+currentItem.title";
$title_link_var .= ").injectSeaoCustom(im_info);";

$image_count = 1;

foreach ($this->show_slideshow_object as $type => $album) {
  $layout = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.layoutcreate', 0);
  $tab_id = Engine_Api::_()->sitestore()->GetTabIdinfo('sitestore.photos-sitestore', $album->store_id, $layout);
  if($album->photo_id != 0) {
  $albumPhoto = $this->htmlLink($album->getHref(array('tab' => $tab_id)), $this->itemPhoto($album, 'thumb.profile'));
  }
  else {
    $albumPhoto = $this->htmlLink($album->getHref(array('tab' => $tab_id)), $this->itemPhoto($album, 'thumb.normal'));
  }
  $content_info = null;
  if(Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.postedby', 0)):
  $content_info .= $this->timestamp(strtotime($album->creation_date)) . $this->translate(' - created by ') . $this->htmlLink($album->getOwner()->getHref(), $album->getOwner()->getTitle(),array('title' => $album->getOwner()->getTitle()));
  endif;
  //$content_info = '<div class="sitestore_sidebar_list_details"></div>';
  $content_info.='<p>';
  $content_info.=$this->translate(array('%s photo', '%s photos', $album->count()), $this->locale()->toNumber($album->count())) . ', ';
  $content_info.=$this->translate(array('%s comment', '%s comments', $album->comment_count), $this->locale()->toNumber($album->comment_count)) . ', ';
  $content_info.=$this->translate(array('%s view', '%s views', $album->view_count), $this->locale()->toNumber($album->view_count)) . ', ';
  $content_info.=$this->translate(array('%s like', '%s likes', $album->like_count), $this->locale()->toNumber($album->like_count));
  $content_info.='</p>';

  $description = $album->description;

  $content_link = $this->htmlLink($album->getHref(array('tab' => $tab_id)), $this->translate('View Album &raquo;'), array('class' => 'featured_slideshow_view_link'));
  
  $activeClass = ($type == 0) ? ' active' : '';
  $carouselClass = 'carousel-item' . $activeClass;
  $image_text_var .= "<div class='featured_slidebox $carouselClass'>";
  $image_text_var .= "<div class='featured_slidshow_img'>" . $albumPhoto . "</div>";


  if (!empty($content_info)) {
    $image_text_var .= "<div class='featured_slidshow_content'>";
  }
  if (!empty($album->title)) {

    $title = $this->string()->chunk($this->string()->truncate($album->getTitle(), 45), 10);

    $image_text_var .='<h5>' . $this->htmlLink($album->getHref(array('tab' => $tab_id)), $album->title,array('title' => $album->getTitle())) . '</h5>';
    $sitestore_object = Engine_Api::_()->getItem('sitestore_store', $album->store_id);
		$truncation_limit = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.title.truncation', 18);
		$tmpBody = strip_tags($sitestore_object->title);
		$store_title = ( Engine_String::strlen($tmpBody) > $truncation_limit ? Engine_String::substr($tmpBody, 0, $truncation_limit) . '..' : $tmpBody );
    $image_text_var .= "<div class='featured_slidshow_info'>";
    $image_text_var .= $this->translate("in ") . $this->htmlLink(Engine_Api::_()->sitestore()->getHref($album->store_id, $album->owner_id, $album->getSlug()),  $store_title,array('title' => $sitestore_object->title)); 
    $image_text_var .= "</div>";

  }

  if (!empty($content_link)) {
    $image_text_var .= "<h3 style='display:none'><span>" . $image_count++ . '_caption_title:' . $title . '_caption_link:' . $content_link . '</span>' . "</h3>";
  }

  if (!empty($content_info)) {
    $image_text_var .= "<span class='featured_slidshow_info'>" . $content_info . "</span>";
  }

  if (!empty($description)) {
    $truncate_description = ( Engine_String::strlen($description) > 253 ? Engine_String::substr($description, 0, 250) . '...' : $description );
    $image_text_var .= "<p>" . $truncate_description . " " . $this->htmlLink($album->getHref(array('tab' => $tab_id)), $this->translate('More &raquo;')) . "</p>";
  }

  $image_text_var .= "</div></div>";
}
if (!empty($this->num_of_slideshow)) {
?>
<?php } ?>

<div class="featured_slideshow_wrapper">
  <div class="featured_slideshow_mask carousel slide" data-bs-ride="carousel">
    <div id="sitestorealbum_featured_album_im_te_advanced_box" class="featured_slideshow_advanced_box carousel-inner">
      <?php echo $image_text_var ?>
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
    const acitveEl = scriptJquery('#sitestorealbum_featured_album_im_te_advanced_box.carousel-inner').find('.carousel-item.active');

    // if no more prev item, do nothing
    if(acitveEl.prev().get(0) == null) {
      acitveEl.removeClass('active');
      scriptJquery('#sitestorealbum_featured_album_im_te_advanced_box.carousel-inner').find('.carousel-item').last().addClass('active');
      return;
    }

    acitveEl.removeClass('active');
    acitveEl.prev().addClass('active');
  });

  scriptJquery('.featured_slideshow_mask .carousel-control-next').click(function() {
    const acitveEl = scriptJquery('#sitestorealbum_featured_album_im_te_advanced_box.carousel-inner').find('.carousel-item.active');

    // if no more next item, do nothing
    if(acitveEl.next().get(0) == null) {
      acitveEl.removeClass('active');
      scriptJquery('#sitestorealbum_featured_album_im_te_advanced_box.carousel-inner').find('.carousel-item').first().addClass('active');
      return;      
    }

    acitveEl.removeClass('active');

    acitveEl.next().addClass('active');
  });

</script>
