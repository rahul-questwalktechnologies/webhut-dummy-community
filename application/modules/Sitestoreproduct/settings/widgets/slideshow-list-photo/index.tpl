<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php

 //GET CORE VERSION
    $coreVersion = Engine_Api::_()->getDbtable('modules', 'core')->getModule('core')->version;

    $flowplayerJs = $coreVersion < '4.8.10' ? 'flashembed-1.0.1.pack.js' : 'flowplayer-3.2.13.min.js';
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitestoreproduct/externals/styles/style_sitestoreproduct.css');
?>

<?php if( $this->num_of_slideshow): ?>
  <?php
  ?>

  <?php if ($this->params && $this->video->type == 3): ?>
    <?php
    $this->videoPlayerJs();
    ?>
  <?php endif; ?>

  <?php
  // Starting work for "Slide Show".
  $image_var = '';
  $image_text_var = '';
  $pane_var = '';
  $pagination_var = '';
  $thumbnail_var = '';
  $thumb_span_var = '';
  $title_link_var = '';
  $image_count = 1;

  foreach ($this->show_slideshow_object as $key => $item) {
    if (isset($item['video_id'])) {
      $background_url =null;
      if (!empty($this->sitestoreproduct->video_snapshot_id)) {
        $photoTableObject = Engine_Api::_()->getItem('sitestoreproduct_photo', $this->sitestoreproduct->video_snapshot_id);
        if($photoTableObject)
        $background_url = $photoTableObject->getPhotoUrl();

      }

      $a = $item['video_id'];
      if($background_url){
        $itemPhoto = '<div class="sr_sitestoreproduct_video_snapshot"  onclick="sitestoreproductShowVideo();" style="background-image: url('.$background_url.');" >';
         $itemPhoto .= '<span class="sr_sitestoreproduct_video_snapshot_play_large_button"></span>';
         $itemPhoto .= '</div>';
      }else{
        $itemPhoto = '<div class="sr_sitestoreproduct_video_snapshot" onclick="sitestoreproductShowVideo();">';
         $itemPhoto .= "<a id='sitestoreproduct_video_video_thumb_$a' href='javascript:void(0);' onclick='sitestoreproductShowVideo();'>" .
              $this->itemPhoto($this->video, 'thumb.normal') .
              '<span class="sr_sitestoreproduct_video_snapshot_play_button"></span>'.
              "</a>";
      $itemPhoto .= '</div>';
      }


      $content_link = $this->htmlLink($this->video->getHref(), $this->translate("View Video &raquo;"), array('class' => 'featured_slideshow_view_link', 'target' => '_blank'));
    } else {
      $photoTableObject = Engine_Api::_()->getItem('sitestoreproduct_photo', $item['photo_id']);
      $itemPhoto = (SEA_LIST_LIGHTBOX) ? ("<span class='sr_sitestoreproduct_media_slidebox_fullscreen sr_sitestoreproduct_media_slideshow_controller' onclick='openSeaocoreLightBox(\"".$photoTableObject->getHref() ."\");return false;'><i></i></span>". $this->itemPhoto($photoTableObject, null)) : $this->itemPhoto($photoTableObject, null);
      $content_link = $this->htmlLink($photoTableObject->getHref(), $this->translate("View Photo &raquo;"), array('class' => 'featured_slideshow_view_link', 'target' => '_blank'));
    }

    $image_var .= '<span>' . $itemPhoto . '</span>';
    $pane_var .= "<span>Pane " . ($image_count + 1) . "</span>";
    $pagination_var .= "<span>" . ($image_count + 1) . "</span>";
    $thumb_span_var .= "<span></span>";
    $image_text_var .= "<div class='sr_sitestoreproduct_media_slidebox carousel-item active'>";
    $image_description = "";
    if($this->showCaption) {
      $description = Engine_Api::_()->seaocore()->seaocoreTruncateText($item['description'], $this->captionTruncation);
      $image_description = !empty($description) ? "<div class='sr_sitestoreproduct_media_slidebox_caption'><p>$description</p></div>" : "";
    }
    
    $image_text_var .= "<div class='sr_sitestoreproduct_media_slidebox_photo'><table width='100%' height='100%'><tr><td>" . $itemPhoto .$image_description. "</td></tr></table></div>";
    $image_text_var .= "<div class='featured_slidshow_content'>";

    if (!empty($content_link)) {
      $image_text_var .= "<h3 style='display:none'><span>" . $image_count++ . '_caption_title:' . $item['title'] . '_caption_link:' . $content_link . '</span>' . "</h3>";
    }

    if (!empty($content_info)) {
      $image_text_var .= "<span class='featured_slidshow_info'>" . $content_info . "</span>";
    }
    $image_text_var .= "</div></div>";
  }
  ?>

  <script type="text/javascript">
    <?php if ($this->video): ?>
      
      function sitestoreproductCloseVideo(){
        document.getElementById('slideshow_wrapper').style.display='block';
        document.getElementById('show_video_conent').style.display='none'; 
        scriptJquery('video_embeded_content').empty();
      }
      
      function sitestoreproductShowVideo(){
        document.getElementById('slideshow_wrapper').style.display='none';
        document.getElementById('show_video_conent').style.display='block';
        scriptJquery('video_embeded_content').empty();
        <?php
                                                      

       $flowplayerSwf = Engine_Api::_()->sitestoreproduct()->checkVersion(Engine_Api::_()->getDbtable('modules', 'core')->getModule('core')->version, '4.8.10') ? 'flowplayer-3.1.5.swf' : 'flowplayer-3.2.18.swf';?>
        <?php if ($this->video->type == 3): ?>
          var flashembedAddSlideShowSR = function(){
            flashembed("video_embeded_content",
            {
              src: "<?php echo $this->layout()->staticBaseUrl ?>externals/flowplayer/<?php echo $flowplayerSwf;?>",
              width: 480,
              height: 386,
              wmode: 'transparent'
            },
            {
            config: {
              clip: {
                url: "<?php echo $this->video_location; ?>",
                autoPlay: <?php echo $this->autoPlay; ?>,
                duration: "<?php echo $this->video->duration ?>",
                autoBuffering: true
              },
              plugins: {
                controls: {
                  background: '#000000',
                  bufferColor: '#333333',
                  progressColor: '#444444',
                  buttonColor: '#444444',
                  buttonOverColor: '#666666'
                }
              },
              canvas: {
                backgroundColor:'#000000'
              }
            }
          });
        }
        if(!(typeof flashembed == 'function')){
          new Asset.javascript(  en4.core.staticBaseUrl + 'externals/flowplayer/'+ '<?php echo $flowplayerJs;?>',{
          onLoad :flashembedAddSlideShowSR
          });
        } else {
          flashembedAddSlideShowSR();
        }
        <?php else: ?>
          scriptJquery.crtEle('div', {      
            'class' : 'sr_sitestoreproduct_profile_loading_image',
            'styles':{
              'height': '400px'
            }
          }).injectSeaoCustom(scriptJquery('#video_embeded_content'));

          var request = scriptJquery.ajax({
            url : en4.core.baseUrl+'sitestoreproduct/video/video-player',
            data : {
              format : 'html',
              video_guid: '<?php echo $this->video->getGuid() ?>',
            },
            evalScripts : true,
            success : function(responseHTML) {
              scriptJquery('#video_embeded_content').empty();
              scriptJquery(responseHTML).injectSeaoCustom(scriptJquery('#video_embeded_content'));
              en4.core.runonce.trigger();
            }
          });
        <?php endif; ?>
      }
    <?php endif; ?>
    
  </script>
  
  <?php if($this->showButtonSlide): ?>
  
    <?php if($this->thumbPosition == 'bottom'): ?>
      <div class="sr_sitestoreproduct_media_slideshow_wrapper" style="width:<?php echo $this->slideshow_width;?>px;height:<?php echo $this->totalRow*50+10+$this->slideshow_height?>px">
    <?php elseif($this->thumbPosition == 'left'):?>
      <div class="sr_sitestoreproduct_media_slideshow_wrapper sr_sitestoreproduct_media_slideshow_thumbs_left" style="width:<?php echo $this->totalColumn*50+5+$this->slideshow_width;?>px;height:<?php echo $this->slideshow_height?>px">
    <?php elseif($this->thumbPosition == 'right'):?>
      <div class="sr_sitestoreproduct_media_slideshow_wrapper sr_sitestoreproduct_media_slideshow_thumbs_right" style="width:<?php echo $this->totalColumn*50+5+$this->slideshow_width;?>px;height:<?php echo $this->slideshow_height?>px">        
    <?php endif; ?>
  
  <?php else: ?>
    <div class="sr_sitestoreproduct_media_slideshow_wrapper">
  <?php endif;?>  
    
    
  	<div id="slideshow_wrapper" class="sr_sitestoreproduct_media_slideshow" style="width:<?php echo $this->slideshow_width;?>px;height:<?php echo $this->slideshow_height;?>px;">
			<div class="sr_sitestoreproduct_media_slideshow_mask carousel slide" data-ride="carousel">
				<div id="sitestoreproduct_featured_im_te_advanced_box" class="featured_slideshow_advanced_box carousel-inner">
					<?php echo $image_text_var ?>
				</div>
			</div>

			<div class="sr_sitestoreproduct_media_slideshow_options">
				<p class="buttons" style="<?php if($this->num_of_slideshow<2):?> display:none;<?php endif;?>" >
					<span id="sitestoreproduct_featured_prev8" class="sr_sitestoreproduct_media_pre sr_sitestoreproduct_media_pre_nxt sr_sitestoreproduct_media_slideshow_controller" title="<?php echo $this->translate("Previous")?>" ><i></i></span>
					<span id="sitestoreproduct_featured_stop8" class="sr_sitestoreproduct_media_stop sr_sitestoreproduct_media_stop_play  sr_sitestoreproduct_media_slideshow_controller" title="Stop"><i></i></span>
					<span id="sitestoreproduct_featured_play8" class="sr_sitestoreproduct_media_play sr_sitestoreproduct_media_stop_play sr_sitestoreproduct_media_slideshow_controller" title="Play"><i></i></span>
					<span id="sitestoreproduct_featured_next8" class="sr_sitestoreproduct_media_nxt sr_sitestoreproduct_media_pre_nxt sr_sitestoreproduct_media_slideshow_controller" title="<?php echo $this->translate("Next")?>"><i></i></span>
				</p>
			</div>
      
			<?php if($this->showButtonSlide): ?> 
      
        <?php if($this->thumbPosition == 'bottom'):?>
      
          <div class="sr_sitestoreproduct_media_slideshow_paging_thumbs" style='width:<?php echo $this->slideshow_width; ?>px;bottom:-<?php echo $this->totalRow*50+10?>px;'>
            
        <?php elseif($this->thumbPosition == 'left'):?>
          <div class="sr_sitestoreproduct_media_slideshow_paging_thumbs" style='width:<?php echo $this->totalColumn*50; ?>px;height:<?php echo $this->slideshow_height; ?>px;left:-<?php echo $this->totalColumn*50+5; ?>px;top:0;'>
        <?php elseif($this->thumbPosition == 'right'):?>
          <div class="sr_sitestoreproduct_media_slideshow_paging_thumbs" style='width:<?php echo $this->totalColumn*50; ?>px;height:<?php echo $this->slideshow_height; ?>px;right:-<?php echo $this->totalColumn*50+5?>px;top:0;'>
        <?php endif;?>      
				
					<div class="wrapper" style="<?php if($this->num_of_slideshow<2):?> display:none;<?php endif;?>" >
						<?php $i = 1; foreach ($this->show_slideshow_object as $key => $item): ?>
							<p  class="handles8_more" id="handles8_more_<?php  echo $i; ?>"> 
								<?php 
									if (isset($item['video_id'])) {
		
										if($this->sitestoreproduct->video_snapshot_id) {
											$photoTableObject = Engine_Api::_()->getItem('sitestoreproduct_photo', $this->sitestoreproduct->video_snapshot_id);
											$itemPhoto = $this->itemPhoto($photoTableObject,'thumb.icon');
										}
										else {
											$itemPhoto = $this->itemPhoto($this->video, 'thumb.icon');          
										}
									} 
									else { 
									 $photoTableObject = Engine_Api::_()->getItem('sitestoreproduct_photo', $item['photo_id']);
									 $itemPhoto = $this->itemPhoto($photoTableObject,'thumb.icon');
									}
								?>
								<span class="<?php  echo $i==1?'checked':''; ?>">
									<?php echo $itemPhoto; ?>
								</span>
							</p>
						<?php $i++; endforeach; ?>
					</div>
				</div> 
			<?php else: ?>
				<div class="sr_sitestoreproduct_media_slideshow_paging_buttons">
					<div class="wrapper" style="<?php if($this->num_of_slideshow<2):?> display:none;<?php endif;?>" >
						<?php for ($i = 1; $i <= $this->num_of_slideshow; $i++): ?>
							<p  class="handles8_more" id="handles8_more_<?php  echo $i; ?>">
								<span class="<?php  echo $i==1?'checked':''; ?>"></span>
							</p>
						<?php endfor; ?>
					</div>
				</div>		
			<?php endif; ?>  
  	</div>
	
  <?php if ($this->video): ?>
    <div id="show_video_conent" class="sr_sitestoreproduct_media_slideshow" style="width:<?php echo $this->slideshow_width ?>px; height:<?php echo $this->slideshow_height ?>px; background-color: black;display: none;">
      <div onclick="sitestoreproductCloseVideo()" class="sr_sitestoreproduct_media_slideshow_close"><?php echo $this->translate("Close[X]") ?></div>
      <div id="video_embeded_content" class="sitestoreproduct_video_embed" style="text-align: center;">
      </div>
    </div>
  <?php endif; ?>
<?php endif; ?>
</div>
<style tyle="text/css">
  .sr_sitestoreproduct_media_slidebox_photo td img {
    max-height: <?php echo $this->slideshow_height;?>px;
    max-width: <?php echo $this->slideshow_width;?>px;
  }
  .sitestoreproduct_video_embed object,
  .sitestoreproduct_video_embed embed{
    height: <?php echo $this->slideshow_height - 40;?>px !important;
    width: <?php echo $this->slideshow_width - 30;?>px !important;
  }
</style>  
  
