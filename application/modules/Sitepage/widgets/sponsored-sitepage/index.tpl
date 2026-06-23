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
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
  	              . 'application/modules/Seaocore/externals/styles/styles.css');

include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/common_style_css.tpl';
?>
<?php $postedBy = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.postedby', 1);?>
<script language="javascript" type="text/javascript">
  var urlhome="<?php echo $this->url(array(),"sitepage_homesponsored",true); ?>";
</script>

<a id="group_profile_members_anchor" style="position:absolute;"></a>

<div id="carouselExampleControls_<?php echo $this->identity;?>" class="carousel slide" data-bs-ride="carousel">
  <div class="carousel-inner">
    <?php foreach ($this->sitepages as $sitepage): ?>
      <div class="carousel-item">
        <div class="seaocore_sponsored_carousel_items_thumb">
          <?php echo $this->htmlLink(Engine_Api::_()->sitepage()->getHref($sitepage->page_id, $sitepage->owner_id, $sitepage->getSlug()), $this->itemPhoto($sitepage, 'thumb.icon', $sitepage->getTitle()), array('rel' => 'lightbox[galerie]', 'class' => "thumb_icon")) ?>
        </div>

        <div class="seaocore_sponsored_carousel_items_info">
          <div class="seaocore_sponsored_carousel_items_title">
            <?php
            $item_title = Engine_Api::_()->sitepage()->truncation($sitepage->getTitle(), $this->titletruncation);
            echo $this->htmlLink(Engine_Api::_()->sitepage()->getHref($sitepage->page_id, $sitepage->owner_id, $sitepage->getSlug()), $item_title, array('title' => $sitepage->getTitle()))
            ?>
          </div>  
          <?php if($postedBy && $sitepage->show_name):?>
            <div class="seaocore_sponsored_carousel_items_stat seaocore_txt_light">
              <?php echo $this->translate('posted by'); ?>
              <?php echo $this->htmlLink($sitepage->getOwner()->getHref(), Engine_Api::_()->sitepage()->truncation($sitepage->getOwner()->getTitle(), 100), array('title' => $sitepage->getOwner()->getTitle())) ?>
            </div>  
          <?php endif;?>
        </div>
      </div>
    <?php endforeach; ?>
  </div>
  <button class="carousel-control-prev" type="button" data-bs-target="#carouselExampleControls_<?php echo $this->identity;?>" data-bs-slide="prev">
    <span class="carousel-control-prev-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Previous</span>
  </button>
  <button class="carousel-control-next" type="button" data-bs-target="#carouselExampleControls_<?php echo $this->identity;?>" data-bs-slide="next">
    <span class="carousel-control-next-icon" aria-hidden="true"></span>
    <span class="visually-hidden">Next</span>
  </button>
</div>

<script type="text/javascript">
  en4.core.runonce.add(function (){
     scriptJquery("#carouselExampleControls_<?php echo $this->identity;?>").find('.carousel-item')[0].classList.add('active');
     scriptJquery('.carousel-control-next').on('click',function (){
      let current =  scriptJquery('.carousel-item.active.icon-carousel');
      if(!(current.is(scriptJquery("#carouselExampleControls_<?php echo $this->identity;?>").find('.carousel-item').last()))){
        current.removeClass('active');
        current.next().addClass('active');
      } else {
        scriptJquery("#carouselExampleControls_<?php echo $this->identity;?>").find('.carousel-item').first().addClass('active')
        current.removeClass('active');
      }
    })
    scriptJquery('.carousel-control-prev').on('click',function (){
      let current = scriptJquery('.carousel-item.active.icon-carousel');
      if(!(current.is(scriptJquery("#carouselExampleControls_<?php echo $this->identity;?>").find('.carousel-item').first()))){
        current.removeClass('active');
        current.prev().addClass('active');
      } else {
        scriptJquery("#carouselExampleControls_<?php echo $this->identity;?>").find('.carousel-item').last().addClass('active')
        current.removeClass('active');
      }
    })
 });
</script>