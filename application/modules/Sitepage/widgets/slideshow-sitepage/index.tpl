<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
  include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/common_style_css.tpl';
  
  $postedBy = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.postedby', 1);
  
  // Starting work for "Slide Show".
  $image_var = '';
  $image_text_var = '';
  $pane_var = '';
  $pagination_var = '';
  $thumbnail_var = '';
  $thumb_span_var = '';
  $title_link_var = '';

  $title_link_var = "scriptJquery(document.createElement('h4')).html(";
  if ($this->show_link == 'true')
    $title_link_var .= "'<a href=" . '"' . "'+currentItem.link+'" . '"' . ">link</a>'";
  if ($this->title == 'true')
    $title_link_var .= "+currentItem.title";
  $title_link_var .= ").appendTo(im_info);";

  $image_count = 1;
  $priceEnable = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.price.field', 1);
  $locationEnable = Engine_Api::_()->sitepage()->enableLocation();

?>

<div id="slideshow-sitepage_carousel_<?php echo $this->identity;?>" class="carousel slide" data-bs-ride="carousel">
  <div class="carousel-inner">
    <?php foreach ($this->show_slideshow_object as $type => $item): ?>
      <div class="carousel-item">
        <?php
          $content_info = '';
          $itemPhoto = $this->htmlLink(Engine_Api::_()->sitepage()->getHref($item->page_id, $item->owner_id, $item->getSlug()), $this->itemPhoto($item, 'thumb.profile'));
          
          $content_info = $this->timestamp(strtotime($item->creation_date));
          if($postedBy && $item->show_name):
          $content_info.= $this->translate(' - posted by ') . $this->htmlLink($item->getOwner()->getHref(), $item->getOwner()->getTitle());  
          endif;
          $content_info.='<p>';
          $content_info.=$this->translate(array('%s comment', '%s comments', $item->comment_count), $this->locale()->toNumber($item->comment_count)) . ', ';

          if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitepagemember')) {
                                  
            $memberTitle = Engine_Api::_()->getApi('settings', 'core')->getSetting( 'pagemember.member.title' , 1);
            if ($item->member_title && $memberTitle) : 
                $content_info.= $item->member_count . ' ' .  $item->member_title . ', '; 
            else : 
              $content_info.= $this->translate(array('%s member', '%s members', $item->member_count), $this->locale()->toNumber($item->member_count)) . ', ';
            endif;
          }
          
          
          $sitepagereviewEnabled = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitepagereview');
          if ($sitepagereviewEnabled) {
           $content_info.=$this->translate(array('%s review', '%s reviews', $item->review_count), $this->locale()->toNumber($item->review_count)) . ', ';
          }

          $content_info.=$this->translate(array('%s view', '%s views', $item->view_count), $this->locale()->toNumber($item->view_count)) . ', ';
          $content_info.=$this->translate(array('%s like', '%s likes', $item->like_count), $this->locale()->toNumber($item->like_count));

          $content_info.='</p>';

          $content_location = '';
          if ($locationEnable && $item->location) {
            $content_location = $this->translate("Location: ") . " " . $this->translate($item->location);
          }
          $content_price = '';
          if ($priceEnable && $item->price) {
            $content_price = $this->translate("Price: ") . " " . Engine_Api::_()->sitepage()->getPriceWithCurrency($item->price);
          }

          $description = $item->body;

          $content_link = $this->htmlLink(Engine_Api::_()->sitepage()->getHref($item->page_id, $item->owner_id, $item->getSlug()), $this->translate('View Page &raquo;'), array('class' => 'featured_slideshow_view_link'));

          $image_var .= '<span>' . $itemPhoto . '</span>';

          $pane_var .= "<span>Pane " . ($image_count + 1) . "</span>";
          $pagination_var .= "<span>" . ($image_count + 1) . "</span>";
          $thumbnail_var .= "<div>" . $this->itemPhoto($item, 'thumb.icon') . "</div>";
          $thumb_span_var .= "<span></span>";

          $image_text_var .= "<div class='featured_slidebox'>";
          $image_text_var .= "<div class='featured_slidshow_img'>" . $itemPhoto . "</div>";


          if (!empty($content_info)) {
            $image_text_var .= "<div class='featured_slidshow_content'>";
          }
          if (!empty($item->title)) {
            $tmpBody = strip_tags($item->title);
            $item->title = ( Engine_String::strlen($tmpBody) > 45 ? Engine_String::substr($tmpBody, 0, 45) . '..' : $tmpBody );

            $image_text_var .='<h5>' . $this->htmlLink(Engine_Api::_()->sitepage()->getHref($item->page_id, $item->owner_id, $item->getSlug()), $item->title) . '</h5>';
          }

          if (!empty($content_link)) {
            $image_text_var .= "<h3 style='display:none'><span>" . $image_count++ . '_caption_title:' . $item->title . '_caption_link:' . $content_link . '</span>' . "</h3>";
          }

          if (!empty($content_info)) {
            $image_text_var .= "<span class='featured_slidshow_info'>" . $content_info . "</span>";
          }
          $descriptionSize = 220;
          if (!empty($content_price)) {

            $descriptionSize-=30;
            $image_text_var .= "<span class='featured_slidshow_info'>" . $content_price . "</span>";
          }
          if (!empty($content_price)&& !empty($content_location)) {
             $image_text_var .="<span class='featured_slidshow_info'>, </span>";
          }
          if (!empty($content_location)) {
            $descriptionSize-=30;

            $image_text_var .= "<span class='featured_slidshow_info'>" . $content_location . "</span>";
          }

          if (!empty($description)) {
            $truncate_description = ( Engine_String::strlen($description) > $descriptionSize + 3 ? Engine_String::substr($description, 0, $descriptionSize) . '...' : $description );
            $image_text_var .= "<p>" . $truncate_description . " " . $this->htmlLink(Engine_Api::_()->sitepage()->getHref($item->page_id, $item->owner_id, $item->getSlug()), $this->translate('More &raquo;')) . "</p>";
          }

          $image_text_var .= "</div></div>";

          echo $image_text_var;

          $image_text_var = '';
        ?>
      </div>
    <?php endforeach;?>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#slideshow-sitepage_carousel_<?php echo $this->identity;?>" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#slideshow-sitepage_carousel_<?php echo $this->identity;?>" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>

<script type="text/javascript">
  en4.core.runonce.add(function (){
     scriptJquery('#slideshow-sitepage_carousel_'+"<?php echo $this->identity;?>").find('.carousel-item')[0].classList.add('active');
     scriptJquery('.carousel-control-next').on('click',function (){
      let current =  scriptJquery('.carousel-item.active.icon-carousel');
      if(!(current.is(scriptJquery('#slideshow-sitepage_carousel_'+"<?php echo $this->identity;?>").find('.carousel-item').last()))){
        current.removeClass('active');
        current.next().addClass('active');
      } else {
        scriptJquery('#slideshow-sitepage_carousel_'+"<?php echo $this->identity;?>").find('.carousel-item').first().addClass('active')
        current.removeClass('active');
      }
    })
    scriptJquery('.carousel-control-prev').on('click',function (){
      let current = scriptJquery('.carousel-item.active.icon-carousel');
      if(!(current.is(scriptJquery('#slideshow-sitepage_carousel_'+"<?php echo $this->identity;?>").find('.carousel-item').first()))){
        current.removeClass('active');
        current.prev().addClass('active');
      } else {
        scriptJquery('#slideshow-sitepage_carousel_'+"<?php echo $this->identity;?>").find('.carousel-item').last().addClass('active')
        current.removeClass('active');
      }
    })
 });
</script>