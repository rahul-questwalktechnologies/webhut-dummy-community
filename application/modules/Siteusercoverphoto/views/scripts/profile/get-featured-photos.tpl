<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteusercoverphoto
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: get-featured-photos.tpl 6590 2013-06-03 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headLink()
        ->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/style_coverphoto.css');
?>
<div class="seaocore_popup">
  <div class="seaocore_popup_top">
    <div class="seaocore_popup_des">
      <?php if ($this->album_id || $this->recentAdded): ?>
        <?php if ($this->special == 'cover') : ?>
          <b><?php echo $this->translate("Choose User Cover Photo") ?></b>
        <?php else: ?>
          <b><?php echo $this->translate("Choose Collage Photos") ?></b>
        <?php endif; ?>
      <?php else: ?>
        <?php if ($this->special == 'cover') : ?>
          <b><?php echo $this->translate("Select Album to choose User Cover Photo") ?></b>
        <?php else: ?>
          <b><?php echo $this->translate("Select Album to choose Collage Photos") ?></b>
        <?php endif; ?>
      <?php endif; ?>
    </div>
  </div>
  <?php if ($this->album_id || $this->recentAdded): ?>
    <div class="seaocore_popup_options">
      <div class="seaocore_popup_options_left">
        <b><?php echo $this->album_id ? $this->translate("Photos in %s", $this->album->getTitle()) : $this->translate("Recent Photos"); ?></b>
      </div>
      <div class="fright">
        <a class="buttonlink seaocore_profile_cover_icon_photo_view" href="<?php echo $this->url(array('action' => 'get-featured-photos', 'user_id' => $this->user->user_id, 'format' => 'smoothbox', 'special' => $this->special), 'siteusercoverphoto_profilepage', true); ?>"><?php echo $this->translate("View Albums") ?></a>
        <a class="buttonlink seaocore_profile_cover_icon_photo_view" href="<?php echo $this->url(array('action' => 'upload-featured-album', 'user_id' => $this->user->user_id, 'format' => 'smoothbox', 'special' => $this->special), 'siteusercoverphoto_profilepage', true); ?>"><?php echo $this->translate("Upload Photos") ?></a>
      </div>
    </div>
  <?php endif; ?>

  <?php if ($this->special != 'cover') : ?>
    <div class="tip">
      <span>
        For a better collage display, select / upload at least 4 pictures. Maximum 9 pictures can be displayed in the collage. If more than that will be selected, only the last 9 will display.
      </span>
    </div>
  <?php endif; ?>

  <div class="seaocore_popup_content">
    <div class="seaocore_popup_content_inner">
      <?php if ($this->album_id || $this->recentAdded): ?>
        <?php if ($this->paginator && $this->paginator->getTotalItemCount() > 0) : ?>
          <div class="clr seaocore_choose_photos_content">
            <ul class="thumbs">
              <?php foreach ($this->paginator as $photo): ?>

                <li> 
                  <div id="<?php echo $photo->photo_id ?>" onclick="selectphotos(this)">
                    <a href="javascript:void(0);" title="<?php echo $photo->title; ?>" class="thumbs_photo">
                        <span style="background-image: url(<?php echo $photo->getPhotoUrl('thumb.normal'); ?>);"></span>
                    </a>
                  </div>    
                </li>
              <?php endforeach; ?>
            </ul>
          </div>
        <?php else: ?>
          <div class="tip" style="margin-top:10px;">
            <span>
              <?php echo $this->translate("There are currently no photos available.") ?>
            </span>
          </div>
        <?php endif; ?>
      <?php else: ?> 
        <?php if ($this->paginator && $this->paginator->getTotalItemCount() > 0) : ?>
          <div class="clr seaocore_choose_photos_content">
            <ul class="thumbs">
              <?php foreach ($this->paginator as $albums): ?>
                <?php if ($albums->count() < 1): continue;
                endif; ?>
                <li> 
                  <?php if ($albums->photo_id != 0): ?>
                    <a href="<?php echo $this->url(array('action' => 'get-featured-photos', 'user_id' => $this->user->user_id, 'album_id' => $albums->album_id, 'format' => 'smoothbox', 'special' => $this->special), 'siteusercoverphoto_profilepage', true); ?>" title="<?php echo $albums->title; ?>" class="thumbs_photo">
                      <span style="background-image: url(<?php echo $albums->getPhotoUrl('thumb.normal'); ?>);"></span></a>
                  <?php else: ?>
                    <a href="<?php echo $this->url(array('action' => 'get-featured-photos', 'user_id' => $this->user->user_id, 'album_id' => $albums->album_id, 'format' => 'smoothbox', 'special' => $this->special), 'siteusercoverphoto_profilepage', true); ?>" class="thumbs_photo" title="<?php echo $albums->title; ?>" >
                      <span><?php echo $this->itemPhoto($albums, 'thumb.normal'); ?></span>
                    </a>
                  <?php endif; ?>
                  <div class="siteuser_profile_album_title">
                    <a href="<?php echo $this->url(array('action' => 'get-featured-photos', 'user_id' => $this->user->user_id, 'album_id' => $albums->album_id, 'special' => $this->special, 'format' => 'smoothbox'), 'siteusercoverphoto_profilepage', true) ?>" title="<?php echo $albums->title; ?>"><?php echo $albums->title; ?></a>
                  </div>
                </li>		      
              <?php endforeach; ?>
            </ul>
          </div>
        <?php else: ?>
          <div class="tip">
            <span>
              <?php echo $this->translate("There are currently no albums available.") ?>
            </span>
          </div>
        <?php endif; ?>
      <?php endif; ?>
    </div>
  </div>
  <div class="collage_popup_btm fleft">
    <button href="javascript:void(0);" onclick="javascript:parent.Smoothbox.close()"><?php echo $this->translate("Cancel") ?></button>
  </div>
  <div class="collage_popup_btm fright" id="save_featured_photos" >
    <button href="javascript:void(0);" onclick="upload()"><?php echo $this->translate("Save") ?></button>
  </div>
</div>
<?php $photo_id=array();?>                  
<script type="text/javascript">
    var photos=[];
    //var i=0;
    function selectphotos(e) {
      e = scriptJquery(e);
      if(!e.hasClass("selected")){
          e.addClass("selected");
          photos.push( e.attr('id'));
      } else {
          e.removeClass("selected");
          var index = photos.indexOf( e.attr('id') );
          if (index > -1) {
              photos.splice(index, 1);
          }
      }
    }
    function upload() {
        if(photos.length <= 3) {
        alert("Please select at least 4 images");
        return;
        }
        if( typeof photos == 'undefined' || photos.length <= 0 ) {
          parent.Smoothbox.close();
          return;
        }
        var myJsonString = encodeURIComponent(photos);
        var photosid = '/photo_id/'+myJsonString;
        var url ='user/profilepage/upload-featured-photo/user_id/'+"<?php echo $this->user->user_id ?>"+photosid+'/format/smoothbox/special/profile';
        Smoothbox.open(en4.core.baseUrl +url);
  
    }                     
</script>                                  