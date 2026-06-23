<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagealbum
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php 
include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/common_style_css.tpl';
?>
<?php 
	$this->headLink()
  ->appendStylesheet($this->layout()->staticBaseUrl
    . 'application/modules/Sitepagealbum/externals/styles/style_sitepagealbum.css')
	?>
<?php if(empty($this->is_ajax)): ?>
<div class="layout_core_container_tabs">
<div class="tabs_alt tabs_parent">
  <ul id="main_tabs">
    <?php foreach ($this->tabs as $tab): ?>
    <?php $class = $tab->name == $this->activTab->name ? 'active' : '' ?>
      <li class = '<?php echo $class ?>'  id = '<?php echo 'sitepagealbum_' . $tab->name.'_tab' ?>'>
        <a href='javascript:void(0);'  onclick="tabSwitchSitepagealbum('<?php echo$tab->name; ?>');"><?php echo $this->translate($tab->getTitle()) ?></a>
      </li>
    <?php endforeach; ?>
  </ul>
</div>
<div id="hideResponse_div" style="display: none;"></div>
<div id="sitepagelbum_albums_tabs">   
   <?php endif; ?>
   <?php if( $this->paginator->getTotalItemCount() > 0 ): ?>
      <?php if($this->is_ajax !=2): ?>
     <ul class="thumbs sitepage_content_thumbs" id ="sitepagealbum_list_tab_album_content">
       <?php endif; ?>
      <?php foreach( $this->paginator as $album ): ?>
        <?php $layout = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.layoutcreate', 0);
						$tab_id = Engine_Api::_()->sitepage()->GetTabIdinfo('sitepage.photos-sitepage', $album->page_id, $layout);?>
        <li style="margin-left:<?php echo $this->marginPhoto ?>px;margin-right:<?php echo $this->marginPhoto ?>px;">
         <?php if($album->photo_id != 0):?>
						<a class="thumbs_photo" href="<?php echo $album->getHref(array( 'page_id' => $album->page_id, 'album_id' => $album->album_id,'slug' => $album->getSlug(), 'tab' => $tab_id)); ?>">
                <?php echo $this->itemBackgroundPhoto($album, 'thumb.normal', $album->getTitle(), array(
                                'tag' => 'span',         
                                )); 
                              ?>
						</a>
          <?php else:?>
						<a class="thumbs_photo" href="<?php echo $album->getHref(array( 'page_id' => $album->page_id, 'album_id' => $album->album_id,'slug' => $album->getSlug(), 'tab' => $tab_id)); ?>">
								<span><?php echo $this->itemPhoto($album, 'thumb.normal'); ?></span>
						</a>
          <?php endif;?>
          <p class="thumbs_info">
            <span class="thumbs_title">
              <?php echo $this->htmlLink($album->getHref(array('tab' => $tab_id)), $this->string()->chunk($this->string()->truncate($album->getTitle(), 45), 10),array('title' => $album->getTitle())) ?>
            </span>
							<?php $sitepage_object = Engine_Api::_()->getItem('sitepage_page', $album->page_id);?>
							<?php
							$truncation_limit = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.title.truncation', 18);
							$tmpBody = strip_tags($sitepage_object->title);
							$page_title = ( Engine_String::strlen($tmpBody) > $truncation_limit ? Engine_String::substr($tmpBody, 0, $truncation_limit) . '..' : $tmpBody );
							?>
						<?php echo $this->translate("in ") . $this->htmlLink(Engine_Api::_()->sitepage()->getHref($album->page_id, $album->owner_id, $album->getSlug()),  $page_title,array('title' => $sitepage_object->title)) ?>  
            <?php if(Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.postedby', 1)):?>     
							<?php echo $this->translate('by ').$this->htmlLink($album->getOwner()->getHref(), $album->getOwner()->getTitle(), array('title' => $album->getOwner()->getTitle(),'class' => 'thumbs_author')) ?>
            <?php endif;?>
            <br />
            <?php echo $this->translate(array('%s photo', '%s photos', $album->count()),$this->locale()->toNumber($album->count())) ?>
       
          <?php if( $this->activTab->name == 'viewed_pagealbums' ): ?> -
            <?php echo $this->translate(array('%s view', '%s views', $album->view_count), $this->locale()->toNumber($album->view_count)) ?>
          <?php elseif( $this->activTab->name == 'commented_pagealbums' ): ?> -
            <?php echo $this->translate(array('%s comment', '%s comments', $album->comment_count), $this->locale()->toNumber($album->comment_count)) ?>
          <?php elseif( $this->activTab->name == 'liked_pagealbums' ): ?> -
            <?php echo $this->translate(array('%s like', '%s likes', $album->like_count), $this->locale()->toNumber($album->like_count)) ?>
          <?php endif; ?>
          </p>
        </li>
      <?php endforeach;?>
       <?php if($this->is_ajax !=2): ?>  
    </ul>  
      <?php endif; ?>
  <?php else: ?>
    <div class="tip">
      <span>
        <?php echo $this->translate('No albums have been created yet.');?>
      </span>
    </div>
  <?php endif; ?>   
<?php if(empty($this->is_ajax)): ?>    
</div>
<?php if (!empty($this->showViewMore)): ?>
<div class="seaocore_view_more" id="sitepagealbum_albums_tabs_view_more" onclick="viewMoreTabPagealbum()">
  <?php
  echo $this->htmlLink('javascript:void(0);', $this->translate('View More'), array(
      'id' => 'feed_viewmore_link',
      'class' => 'buttonlink icon_viewmore'
  ))
  ?>
</div>
<div class="seaocore_loading" id="sitepagealbum_albums_tabs_loding_image" style="display: none;">
  <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' alt="" />
  <?php echo $this->translate("Loading ...") ?>
</div>
<?php endif; ?>
</div>
<?php endif; ?>

<?php if(empty($this->is_ajax)): ?>
  <script type="text/javascript">
    var tabSwitchSitepagealbum = function (tabName) {
      <?php foreach ($this->tabs as $tab): ?>
        if(document.getElementById('<?php echo 'sitepagealbum_'.$tab->name.'_tab' ?>'))
          scriptJquery('#'+'<?php echo 'sitepagealbum_' .$tab->name.'_tab' ?>').attr('class', '');
      <?php  endforeach; ?>

      if(scriptJquery('#sitepagealbum_'+tabName+'_tab').length)
        scriptJquery('#sitepagealbum_'+tabName+'_tab').attr('class', 'active');

      if(scriptJquery('#sitepagelbum_albums_tabs').length) {
        scriptJquery('#sitepagelbum_albums_tabs').html('<center><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/loader.gif" class="sitepage_tabs_loader_img" /></center>');
      }

      if(scriptJquery('#sitepagealbum_albums_tabs_view_more').length)
        scriptJquery('#sitepagealbum_albums_tabs_view_more').css('display','none');
      
      en4.core.request.send(scriptJquery.ajax({
       method : 'post',
        'url' : en4.core.baseUrl + 'widget/index/mod/sitepagealbum/name/list-albums-tabs-view',
        'data' : {
          format : 'html',
          isajax : 1,
          category_id : '<?php echo $this->category_id;?>',
          tabName: tabName,
          margin_photo : '<?php echo $this->marginPhoto ?>'
        },
        success : function(responseHTML) {
          scriptJquery('#sitepagelbum_albums_tabs').html(responseHTML);
          <?php if(!empty ($this->showViewMore)): ?>
            hideViewMoreLinkSitepageAlbumAlbum();
           <?php endif; ?> 
        }
      }));
    }
  </script>
<?php endif; ?>
<?php if(!empty ($this->showViewMore)): ?>
<script type="text/javascript">
    en4.core.runonce.add(function() {
    hideViewMoreLinkSitepageAlbumAlbum();  
    });
    function getNextPageSitepageAlbumAlbum(){
      return <?php echo sprintf('%d', $this->paginator->getCurrentPageNumber() + 1) ?>
    }
    function hideViewMoreLinkSitepageAlbumAlbum(){
      if(scriptJquery('#sitepagealbum_albums_tabs_view_more').length)
        scriptJquery('#sitepagealbum_albums_tabs_view_more').css('display','<?php echo ( $this->paginator->count() == $this->paginator->getCurrentPageNumber() || $this->count == 0 ? 'none' : '' ) ?>');
    }
        
    function viewMoreTabPagealbum()
  {
    scriptJquery('#sitepagealbum_albums_tabs_view_more').css('display','none');
    scriptJquery('#sitepagealbum_albums_tabs_loding_image').css('display','');
    en4.core.request.send(scriptJquery.ajax({
      method : 'post',
      'url' : en4.core.baseUrl + 'widget/index/mod/sitepagealbum/name/list-albums-tabs-view',
      'data' : {
        format : 'html', 
        isajax : 2,
        category_id : '<?php echo $this->category_id;?>',
        tabName : '<?php echo $this->activTab->name ?>',
        margin_photo : '<?php echo $this->marginPhoto ?>',
        page: getNextPageSitepageAlbumAlbum()
      },
      success : function(responseHTML) {    
        scriptJquery('#hideResponse_div').html(responseHTML);      
        var photocontainer = scriptJquery('#hideResponse_div').find('.layout_sitepagealbum_list_albums_tabs_view').html();
        scriptJquery('#sitepagealbum_list_tab_album_content').html(scriptJquery('#sitepagealbum_list_tab_album_content').html() + photocontainer);
        scriptJquery('#sitepagealbum_albums_tabs_loding_image').css('display','none');
        scriptJquery('#hideResponse_div').html("");        
      }
    }));

    return false;

  }  
</script>
<?php endif; ?>
