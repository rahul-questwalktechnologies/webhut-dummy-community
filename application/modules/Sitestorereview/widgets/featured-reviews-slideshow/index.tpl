<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestorereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php 
	$this->headLink()
  ->appendStylesheet($this->layout()->staticBaseUrl
    . 'application/modules/Sitestorereview/externals/styles/style_sitestorereview.css');
  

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
$title_link_var .= ").injectSeaoCustom(im_info);";

$image_count = 1;
$photo_review = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestorereview.photo', 1);
foreach ($this->show_slideshow_object as $type => $review) {
  $sitestore_object = Engine_Api::_()->getItem('sitestore_store', $review->store_id);
  $layout = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.layoutcreate', 0);
  $tab_id = Engine_Api::_()->sitestore()->GetTabIdinfo('sitestorereview.profile-sitestorereviews', $review->store_id, $layout);
  if(!empty($photo_review)) {
    $user = Engine_Api::_()->getItem('user', $review->owner_id);
		$reviewPhoto = $this->htmlLink($user->getHref(), $this->itemPhoto($user, 'thumb.profile'), array('title' => $user->getTitle()));
  }
  else {
		$reviewPhoto = $this->htmlLink(Engine_Api::_()->sitestore()->getHref($sitestore_object->store_id, $sitestore_object->owner_id, $sitestore_object->getSlug()), $this->itemPhoto($sitestore_object, 'thumb.normal'), array('title' => $sitestore_object->getTitle()));
  }
  $content_info = null;
  if(Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.postedby', 0)):
  $content_info .= $this->timestamp(strtotime($review->creation_date)) . $this->translate(' - created by ') . $this->htmlLink($review->getOwner()->getHref(), $review->getOwner()->getTitle(),array('title' => $review->getOwner()->getTitle()));
  endif;
  //$content_info = '<div class="sitestore_sidebar_list_details"></div>';
  $content_info.='<p>';
  $content_info.=$this->translate(array('%s comment', '%s comments', $review->comment_count), $this->locale()->toNumber($review->comment_count)) . ', ';
  $content_info.=$this->translate(array('%s view', '%s views', $review->view_count), $this->locale()->toNumber($review->view_count)) . ', ';
  $content_info.=$this->translate(array('%s like', '%s likes', $review->like_count), $this->locale()->toNumber($review->like_count));
  $content_info.='</p>';

  $description = $review->body;

  $content_link = $this->htmlLink($review->getHref(array('tab' => $tab_id)), $this->translate('View Review &raquo;'), array('class' => 'featured_slideshow_view_link'));

  $activeClass = ($type == 0) ? ' active' : '';
  $carouselClass = 'carousel-item' . $activeClass;
  $image_text_var .= "<div class='featured_slidebox $carouselClass'>";
  $image_text_var .= "<div class='featured_slidshow_img'>" . $reviewPhoto . "</div>";


  if (!empty($content_info)) {
    $image_text_var .= "<div class='featured_slidshow_content'>";
  }
  if (!empty($review->title)) {

    $title = $this->htmlLink($review->getHref(array('tab' => $tab_id)), $this->string()->chunk($this->string()->truncate($review->getTitle(), 25), 10),array('title' => $review->getTitle()));

    $image_text_var .='<h5>' . $this->htmlLink($review->getHref(array('tab' => $tab_id)), $review->title) . '</h5>';
		$truncation_limit = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.title.truncation', 18);
		$tmpBody = strip_tags($sitestore_object->title);
		$store_title = ( Engine_String::strlen($tmpBody) > $truncation_limit ? Engine_String::substr($tmpBody, 0, $truncation_limit) . '..' : $tmpBody );
    $image_text_var .= "<div class='featured_slidshow_info'>";
    $image_text_var .= $this->translate("on ") . $this->htmlLink(Engine_Api::_()->sitestore()->getHref($review->store_id, $review->owner_id, $review->getSlug()),  $store_title,array('title' => $sitestore_object->title,'class' => 'bold')); 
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
    $image_text_var .= "<p>" . $truncate_description . " " . $this->htmlLink($review->getHref(array('tab' => $tab_id)), $this->translate('More &raquo;')) . "</p>";
  }

  $image_text_var .= "</div></div>";
}

?>

<div class="featured_slideshow_wrapper">
  <div class="featured_slideshow_mask carousel slide" data-bs-ride="carousel">
    <div id="sitestorereview_featured_review_im_te_advanced_box" class="featured_slideshow_advanced_box carousel-inner">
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
    const acitveEl = scriptJquery('#sitestorereview_featured_review_im_te_advanced_box.carousel-inner').find('.carousel-item.active');

    // if no more prev item, start end
    if(acitveEl.prev().get(0) == null) {
      acitveEl.removeClass('active');
      scriptJquery('#sitestorereview_featured_review_im_te_advanced_box.carousel-inner').find('.carousel-item').last().addClass('active');
      return;
    }

    acitveEl.removeClass('active');
    acitveEl.prev().addClass('active');
  });

  scriptJquery('.featured_slideshow_mask .carousel-control-next').click(function() {
    const acitveEl = scriptJquery('#sitestorereview_featured_review_im_te_advanced_box.carousel-inner').find('.carousel-item.active');

    // if no more next item, start over
    if(acitveEl.next().get(0) == null) {
      acitveEl.removeClass('active');
      scriptJquery('#sitestorereview_featured_review_im_te_advanced_box.carousel-inner').find('.carousel-item').first().addClass('active');
      return;      
    }

    acitveEl.removeClass('active');

    acitveEl.next().addClass('active');
  });

</script>
