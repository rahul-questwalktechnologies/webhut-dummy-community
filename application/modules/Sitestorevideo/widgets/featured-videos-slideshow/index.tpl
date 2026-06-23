<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestorevideo
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php 
	$this->headLink()
  ->appendStylesheet($this->layout()->staticBaseUrl
    . 'application/modules/Sitestorevideo/externals/styles/style_sitestorevideo.css');
  

include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/common_style_css.tpl';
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
$title_link_var .= ").appendTo(im_info);";

$image_count = 1;

foreach ($this->show_slideshow_object as $type => $video) {
  $layout = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.layoutcreate', 0);
  $tab_id = Engine_Api::_()->sitestore()->GetTabIdinfo('sitestorevideo.profile-sitestorevideos', $video->store_id, $layout);
  $videoPhoto = '<div class="sitestore_video_thumb_wrapper">';
  if ($video->duration) {
  $videoPhoto .= 
    '<span class="sitestore_video_length">';
      if ($video->duration > 360)
										 $videoPhoto .= $duration = gmdate("H:i:s", $video->duration); else
										 $videoPhoto .= $duration = gmdate("i:s", $video->duration);
									if ($duration[0] == '0')
										 $videoPhoto .= substr($duration, 1);
    $videoPhoto .= '</span>';
  }
  $videoPhoto .= $this->htmlLink($video->getHref(array('tab' => $tab_id)), $this->itemPhoto($video, 'thumb.normal'));
  $videoPhoto .= '</div>';
  $content_info = null;
  if(Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.postedby', 0)):
  $content_info .= $this->timestamp(strtotime($video->creation_date)) . $this->translate(' - created by ') . $this->htmlLink($video->getOwner()->getHref(), $video->getOwner()->getTitle(),array('title' => $video->getOwner()->getTitle()));
  endif;
  //$content_info = '<div class="sitestore_sidebar_list_details"></div>';
  $content_info.='<p>';
  $content_info.=$this->translate(array('%s comment', '%s comments', $video->comment_count), $this->locale()->toNumber($video->comment_count)) . ', ';
  $content_info.=$this->translate(array('%s view', '%s views', $video->view_count), $this->locale()->toNumber($video->view_count)) . ', ';
  $content_info.=$this->translate(array('%s like', '%s likes', $video->like_count), $this->locale()->toNumber($video->like_count));
  $content_info.='</p>';

  $description = $video->description;

  $content_link = $this->htmlLink($video->getHref(array('tab' => $tab_id)), $this->translate('View Video &raquo;'), array('class' => 'featured_slideshow_view_link'));

  $activeClass = ($type == 0) ? ' active' : '';
  $carouselClass = 'carousel-item' . $activeClass;
  $image_text_var .= "<div class='featured_slidebox $carouselClass'>";
  $image_text_var .= "<div class='featured_slidshow_img'>" . $videoPhoto . "</div>";


  if (!empty($content_info)) {
    $image_text_var .= "<div class='featured_slidshow_content'>";
  }
  if (!empty($video->title)) {

    $title = $this->htmlLink($video->getHref(array('tab' => $tab_id)), $this->string()->chunk($this->string()->truncate($video->getTitle(), 45), 10),array('title' => $video->getTitle(),'class'=>'sitestorevideo_title'));

    $image_text_var .='<h5>' . $this->htmlLink($video->getHref(array('tab' => $tab_id)), $video->title,  array('class'=>'sitestorevideo_title')) . '</h5>';
    $sitestore_object = Engine_Api::_()->getItem('sitestore_store', $video->store_id);
		$truncation_limit = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.title.truncation', 18);
		$tmpBody = strip_tags($sitestore_object->title);
		$store_title = ( Engine_String::strlen($tmpBody) > $truncation_limit ? Engine_String::substr($tmpBody, 0, $truncation_limit) . '..' : $tmpBody );
    $image_text_var .= "<div class='featured_slidshow_info'>";
    $image_text_var .= $this->translate("in ") . $this->htmlLink(Engine_Api::_()->sitestore()->getHref($video->store_id, $video->owner_id, $video->getSlug()),  $store_title,array('title' => $sitestore_object->title)); 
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
    $image_text_var .= "<p>" . $truncate_description . " " . $this->htmlLink($video->getHref(array('tab' => $tab_id)), $this->translate('More &raquo;')) . "</p>";
  }

  $image_text_var .= "</div></div>";
}
?>

<div class="featured_slideshow_wrapper">
  <div class="featured_slideshow_mask carousel slide" data-bs-ride="carousel">
    <div id="sitestorevideo_featured_video_im_te_advanced_box" class="featured_slideshow_advanced_box carousel-inner">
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
    const acitveEl = scriptJquery('#sitestorevideo_featured_video_im_te_advanced_box.carousel-inner').find('.carousel-item.active');

    // if no more prev item, start end
    if(acitveEl.prev().get(0) == null) {
      acitveEl.removeClass('active');
      scriptJquery('#sitestorevideo_featured_video_im_te_advanced_box.carousel-inner').find('.carousel-item').last().addClass('active');
      return;
    }

    acitveEl.removeClass('active');
    acitveEl.prev().addClass('active');
  });

  scriptJquery('.featured_slideshow_mask .carousel-control-next').click(function() {
    const acitveEl = scriptJquery('#sitestorevideo_featured_video_im_te_advanced_box.carousel-inner').find('.carousel-item.active');

    // if no more next item, start over
    if(acitveEl.next().get(0) == null) {
      acitveEl.removeClass('active');
      scriptJquery('#sitestorevideo_featured_video_im_te_advanced_box.carousel-inner').find('.carousel-item').first().addClass('active');
      return;      
    }

    acitveEl.removeClass('active');

    acitveEl.next().addClass('active');
  });

</script>
