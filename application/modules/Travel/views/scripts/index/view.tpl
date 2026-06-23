<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Travel
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    https://socialengine.com/eula
 * @version    $Id: view.tpl 9987 2013-03-20 00:58:10Z john $
 * @author     Donna
 */
?>
<?php   
  // $this->headScript()->appendFile($baseURL . 'externals/jQuery/jquery.min.js');
  $this->headScript()->appendFile($baseURL . 'application/modules/Travel/externals/scripts/slick.min.js');
  $this->headScript()->appendFile($baseURL . 'application/modules/Travel/externals/scripts/simpleLightbox.js');
  $this->headLink()->appendStylesheet($baseUrl . 'application/modules/Travel/externals/styles/simpleLightbox.css');
  $this->headLink()->appendStylesheet($baseUrl . 'application/modules/Travel/externals/styles/slick.css');
?>
<?php if( !$this->travel): ?>
<?php echo $this->translate('The travel you are looking for does not exist or has been deleted.');?>
<?php return; // Do no render the rest of the script in this mode
endif; ?>

<script type="text/javascript">
    en4.core.runonce.add(function() {
        // Enable links
        $$('.travel_entrylist_entry_body').enableLinks();
    });

    var tagAction = window.tagAction = function(tag){
        $('tag').value = tag;
        $('filter_form').submit();
    }
</script>

<form id='filter_form' class='global_form_box' method='post' action='<?php echo $this->url(array('module' => 'travel', 'controller' => 'index', 'action' => 'index'), 'default', true) ?>' style='display:none;'>
<input type="hidden" id="tag" name="tag" value=""/>
</form>

<div class='layout_middle'>
  <div class="travel_top">
  <h3 class="travel_responsive_breadcrumb">
        <?php echo $this->htmlLink(array('route' => 'travel_general'), "Travel", array()); ?>
        <?php echo $this->translate('&#187;'); ?>
        <?php if($category = $this->travel->getCategoryItem()): ?>
            <?php echo $this->htmlLink($category->getHref(),$category->category_name, array()); ?>
            <?php echo $this->translate('&#187;'); ?>
        <?php endif; ?>
        <?php echo $this->travel->getTitle(); ?>
      </h3>
    <?php if($this->travel->photo_id) { ?>
    <div class="travel_left">
      <div class="travels_thumbs_nav vertical slider">
        <?php $mainPhoto = 0; ?>
       <?php foreach( $this->paginator as $photo ): ?>
        <div>
          <div>
          <?php if(!$mainPhoto && $this->main_photo): ?>
            <div class="travels_thumbs_description" style="display: none;">
              <?php if( '' != $this->main_photo->getDescription() ): ?>
              <?php echo Engine_Api::_()->core()->smileyToEmoticons($this->main_photo->getDescription()); ?>
              <?php endif; ?>
            </div>
            <?php echo $this->htmlImage($this->main_photo->getPhotoUrl(), $this->main_photo->getTitle(), array('id' => 'media_photo',"class"=>"travels_thumbs")); ?>
            <?php $mainPhoto = $this->main_photo; ?>
          <?php elseif($this->travel->photo_id != $photo->file_id): ?>
            <?php if(!$mainPhoto): $mainPhoto = $photo; endif; ?>
            <div class="travels_thumbs_description" style="display: none;">
              <?php if( '' != $photo->getDescription() ): ?>
              <?php echo Engine_Api::_()->core()->smileyToEmoticons($photo->getDescription()); ?>
              <?php endif; ?>
            </div>
            <?php echo $this->htmlImage($photo->getPhotoUrl(), $photo->getTitle(), array('id' => 'media_photo',"class"=>"travels_thumbs")); ?>
          <?php endif; ?>
          </div>
        </div>
        <?php endforeach;?>
        </div>
        <div class="travels_thumbs_main_image">
            <div class="travels_thumbs_main">
            </div>
          <div class="travels_thumbs_description">
        </div>
      </div>
    </div>
              <?php } ?>
    <div class="travel_right">
      <h3>
        <?php echo $this->htmlLink(array('route' => 'travel_general'), "Travels", array()); ?>
        <?php echo $this->translate('&#187;'); ?>
        <?php if($category = $this->travel->getCategoryItem()): ?>
            <?php echo $this->htmlLink($category->getHref(),$category->category_name, array()); ?>
            <?php echo $this->translate('&#187;'); ?>
        <?php endif; ?>
        <?php echo $this->travel->getTitle(); ?>
      </h3>
      <h2>
        <?php echo $this->travel->getTitle(); ?>
        <?php if( $this->travel->closed == 1 ): ?>
        <i class="fa fa-times"></i>
        <?php endif;?>
      </h2>
      <div class="travel_entrylist_entry_date">
         <?php echo $this->translate('Posted by');?> <?php echo $this->htmlLink($this->travel->getParent(), $this->travel->getParent()->getTitle()) ?>
          <?php echo $this->timestamp($this->travel->creation_date) ?>
      </div>
       <div class="travels_entrylist">
          <?php echo $this->fieldValueLoop($this->travel, $this->fieldStructure) ?>
      </div>
      <?php if ($this->travel->closed == 1):?>
        <div class="tip">
            <span>
              <?php echo $this->translate('This travel listing has been closed by the poster.');?>
            </span>
        </div>
        <?php endif; ?>
    </div>
  </div>
  <div class="travel_entrylist_entry_body">
         <h3><?php echo $this->translate('About'); ?></h3>
        <?php echo Engine_Api::_()->core()->smileyToEmoticons(nl2br($this->travel->body)); ?>
        <div class="travels_tags">
          <?php if (count($this->travelTags )):?>
          <?php foreach ($this->travelTags as $tag): ?>
          <?php if (!empty($tag->getTag()->text)):?>
          <a href='javascript:void(0);' onclick='javascript:tagAction(<?php echo $tag->getTag()->tag_id; ?>);'>#<?php echo $tag->getTag()->text?></a>&nbsp;
          <?php endif; ?>
          <?php endforeach; ?>
          <?php endif; ?>
          </div>
  </div>

  <div class="travel_stats">
    <?php if( $this->canUpload ): ?>
    <?php echo $this->htmlLink(array(
    'route' => 'travel_extended',
    'controller' => 'photo',
    'action' => 'upload',
    'travel_id' => $this->travel->getIdentity(),
    ), $this->translate('Add Photos')) ?>
    &nbsp;|&nbsp;
    <?php endif; ?>
    <?php if( $this->canEdit ): ?>
    <?php echo $this->htmlLink(array(
    'route' => 'travel_specific',
    'action' => 'edit',
    'travel_id' => $this->travel->getIdentity(),
    //'format' => 'smoothbox'
    ), $this->translate("Edit")/*, array('class' => 'smoothbox')*/); ?>
    &nbsp;|&nbsp;
    <?php endif; ?>
    <?php if( $this->canDelete ): ?>
    <?php echo $this->htmlLink(array(
    'route' => 'travel_specific',
    'action' => 'delete',
    'travel_id' => $this->travel->getIdentity(),
    'format' => 'smoothbox'
    ), $this->translate("Delete"), array('class' => 'smoothbox')); ?>
    &nbsp;|&nbsp;
    <?php endif; ?>
    <?php if( $this->canEdit ): ?>
    <?php if( !$this->travel->closed ): ?>
    <?php echo $this->htmlLink(array(
    'route' => 'travel_specific',
    'action' => 'close',
    'travel_id' => $this->travel->getIdentity(),
    'closed' => 1,
    'QUERY' => array(
    'return_url' => $this->url(),
    ),
    ), $this->translate('Close')) ?>
    <?php else: ?>
    <?php echo $this->htmlLink(array(
    'route' => 'travel_specific',
    'action' => 'close',
    'travel_id' => $this->travel->getIdentity(),
    'closed' => 0,
    'QUERY' => array(
    'return_url' => $this->url(),
    ),
    ), $this->translate('Open')) ?>
    <?php endif; ?>
    &nbsp;|&nbsp;
    <?php endif; ?>
    <?php if( $this->viewer()->getIdentity() ): ?>
    <?php echo $this->htmlLink(array(
    'module' => 'activity',
    'controller' => 'index',
    'action' => 'share',
    'route' => 'default',
    'type' => 'travel',
    'id' => $this->travel->getIdentity(),
    'format' => 'smoothbox'
    ), $this->translate("Share"), array('class' => 'smoothbox')); ?>
    &nbsp;|&nbsp;
    <?php echo $this->htmlLink(array(
    'module' => 'core',
    'controller' => 'report',
    'action' => 'create',
    'route' => 'default',
    'subject' => $this->travel->getGuid(),
    'format' => 'smoothbox'
    ), $this->translate("Report"), array('class' => 'smoothbox')); ?>
    &nbsp;|&nbsp;
    <?php endif ?>
    <?php echo $this->translate(array('%s view', '%s views', $this->travel->view_count), $this->locale()->toNumber($this->travel->view_count)) ?>
  </div>
</div>

<script type="text/javascript">
    $$('.core_main_travel').getParent().addClass('active');
    scriptJquery(document).on("click",".travels_thumbs",function(){
      var tab = scriptJquery(this).attr("tab-index");
      var elm = scriptJquery(".travels_mth[tab-index="+tab+"]");
      scriptJquery(".travels_thumbs_main").prepend(elm.clone());
      scriptJquery(".travels_thumbs_main").siblings(".travels_thumbs_description").html(elm.find(".description").html());
      elm.remove();
      scriptJquery(".travels_thumbs_main a").hide();
      scriptJquery(".travels_mth").eq(0).show();
      $items = scriptJquery('.travels_mth');
      var lightbox = $items.simpleLightbox();
    });
    (function() {
      scriptJquery(".travels_thumbs").each(function(index){
        var src = scriptJquery(this).attr("src");
        scriptJquery(this).attr("tab-index",index);
        var description = scriptJquery(this).siblings(".travels_thumbs_description");
        scriptJquery(".travels_thumbs_main").append(`<a href="${src}" class="travels_mth" tab-index="${index}">
          <div class="description" style="display:none;">${description.html()}</div>
          <img src="${src}" alt="" id="media_photo" class="travels_mthumb"></a>`);
      });
      scriptJquery(".travels_thumbs").eq(0).trigger("click");
    })();

		scriptJquery(document).on('ready', function() {
      scriptJquery(".vertical").slick({
				vertical: true,
				infinite: false,
				draggable: false,
				arrows:true,
        slidesToShow: 4,
				slidesToScroll: 1,
				responsive: [
    {
      breakpoint: 1024,
      settings: {
        slidesToShow: 3,
        slidesToScroll: 3
      }
    },
    {
      breakpoint: 767,
      settings: {
        slidesToShow: 1,
        slidesToScroll: 1,
				vertical: false,
				arrows: false,
				dots: true
      }
    },
     ]
      });
    });

</script>
