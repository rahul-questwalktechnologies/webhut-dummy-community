<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagemember
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-03-18 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php 

include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/common_style_css.tpl';

	$this->headLink()
  ->appendStylesheet($this->layout()->staticBaseUrl
    . 'application/modules/Sitepagevideo/externals/styles/style_sitepagevideo.css');
?>

<?php
// Starting work for "Slide Show".
$image_text_var = '';

$image_count = 1;

foreach ($this->show_slideshow_object as $type => $member) { //echo $member->JOINP_COUNT;die;

  $memberPhoto = $this->htmlLink($member->getHref(), $this->itemPhoto($member->getOwner(), 'thumb.profile'));

  $content_link = $this->htmlLink($member->getHref(array()), $this->translate('View Member &raquo;'), array('class' => 'featured_slideshow_view_link'));

  $activeClass = ($type == 0) ? ' active' : '';
  $carouselClass = 'carousel-item' . $activeClass;
  $image_text_var .= "<div class='featured_slidebox $carouselClass'>";
  $image_text_var .= "<div class='featured_slidshow_img'>" . $memberPhoto . "</div>";

  if (!empty($member->displayname)) {

    $title =  $this->htmlLink($this->item('user', $member->user_id)->getHref(), $this->user($member->user_id)->displayname, array('title' => $member->displayname, 'target' => '_blank'));

    $image_text_var .='<h5>' . $this->htmlLink($this->item('user', $member->user_id)->getHref(), $this->user($member->user_id)->displayname, array('title' => $member->displayname, 'target' => '_parent')) . '</h5>';

    $count = $member->JOINP_COUNT; //Engine_Api::_()->getDbtable('membership', 'sitepage')->countPages($member->user_id);

    $image_text_var .= "<div class='featured_slidshow_info'>";
    $image_text_var .= $this->htmlLink(array('route' => 'sitepagemember_approve', 'action' => 'page-join', 'user_id' => $member->user_id), $this->translate(array('%s Page Joined', '%s Pages Joined', $count), $this->locale()->toNumber($count)), array('class' => 'smoothbox')); 
    $image_text_var .= "</div>";
  }

  if (!empty($content_link)) {
    $image_text_var .= "<h3 style='display:none'><span>" . $image_count++ . '_caption_title:' . $title . '_caption_link:' . $content_link . '</span>' . "</h3>";
  }

  $image_text_var .= "</div>";
}
if (!empty($this->num_of_slideshow)) {
?>
  <script type="text/javascript">
    window.addEventListener('DOMContentLoaded',function(){
      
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

      var globalContentElement = en4.seaocore.getDomElements('content');
      var width=scriptJquery('#+'globalContentElement).find(".featured_slideshow_wrapper").clientWidth;
      scriptJquery('#'+globalContentElement).find(".featured_slideshow_mask").style.width= (width-10)+"px";
      var divElements=document.getElementsByClassName('featured_slidebox');   
     for(var i=0;i < divElements.length;i++)
      divElements[i].style.width= (width-10)+"px";
  
      var handles8_more = scriptJquery('#handles8_more span');
      var num_of_slidehsow = "<?php echo $this->num_of_slideshow; ?>";
    });
  </script>
<?php } ?>
<div id="sp_m_f_<?php echo $this->identity ?>">
<div class="featured_slideshow_wrapper">
  <div class="featured_slideshow_mask carousel slide" data-bs-ride="carousel">
    <div id="sitepagemember_featured_member_im_te_advanced_box" class="featured_slideshow_advanced_box carousel-inner">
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
</div>
<script type="text/javascript">
 if($("sp_m_f_<?php echo $this->identity ?>").getParent('.layout_left') || $("sp_m_f_<?php echo $this->identity ?>").getParent('.layout_right')){
     $("sp_m_f_<?php echo $this->identity ?>").getElement(".featured_slideshow_mask").addClass('featured_slideshow_mask_down');
     $("sp_m_f_<?php echo $this->identity ?>").getElements(".featured_slidshow_img").addClass('featured_slidshow_img_down');
     
   }
</script>
<script type="text/javascript">

  scriptJquery('.featured_slideshow_mask .carousel-control-prev').click(function() {
    const acitveEl = scriptJquery('#sitepagemember_featured_member_im_te_advanced_box.carousel-inner').find('.carousel-item.active');

    // if no more prev item, do nothing
    if(acitveEl.prev().get(0) == null) {
      acitveEl.removeClass('active');
      scriptJquery('#sitepagemember_featured_member_im_te_advanced_box.carousel-inner').find('.carousel-item').last().addClass('active');
      return;
    }

    acitveEl.removeClass('active');
    acitveEl.prev().addClass('active');
  });

  scriptJquery('.featured_slideshow_mask .carousel-control-next').click(function() {
    const acitveEl = scriptJquery('#sitepagemember_featured_member_im_te_advanced_box.carousel-inner').find('.carousel-item.active');

    // if no more next item, do nothing
    if(acitveEl.next().get(0) == null) {
      acitveEl.removeClass('active');
      scriptJquery('#sitepagemember_featured_member_im_te_advanced_box.carousel-inner').find('.carousel-item').first().addClass('active');
      return;      
    }

    acitveEl.removeClass('active');

    acitveEl.next().addClass('active');
  });

</script>
<style type="text/css">
  .featured_slideshow_mask_down {
    height: 220px;
  }
  .featured_slidshow_img_down{
    padding-bottom: 5px;
    max-width: none;
    min-width: inherit;
    width: 100%;
    text-align: left;
  }
</style>