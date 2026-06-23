<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Classified
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: view.tpl 9987 2013-03-20 00:58:10Z john $
 * @author     Jung
 */
?>
<?php   
  // $this->headScript()->appendFile($baseURL . 'externals/jQuery/jquery.min.js');
  $this->headScript()->appendFile($baseURL . 'application/modules/Classified/externals/scripts/slick.min.js'); 
  $this->headScript()->appendFile($baseURL . 'application/modules/Classified/externals/scripts/simpleLightbox.js'); 
  $this->headLink()->appendStylesheet($baseUrl . 'application/modules/Classified/externals/styles/simpleLightbox.css'); 
  $this->headLink()->appendStylesheet($baseUrl . 'application/modules/Classified/externals/styles/slick.css');
?>
<?php if( !$this->classified): ?>
<?php echo $this->translate('The classified you are looking for does not exist or has been deleted.');?>
<?php return; // Do no render the rest of the script in this mode
endif; ?>

<script type="text/javascript">
    en4.core.runonce.add(function() {
        // Enable links
        $$('.classified_entrylist_entry_body').enableLinks();
    });

    var tagAction = window.tagAction = function(tag){
        $('tag').value = tag;
        $('filter_form').submit();
    }
</script>

<form id='filter_form' class='global_form_box' method='post' action='<?php echo $this->url(array('module' => 'classified', 'controller' => 'index', 'action' => 'index'), 'default', true) ?>' style='display:none;'>
<input type="hidden" id="tag" name="tag" value=""/>
</form>

<div class='layout_middle'>
  <div class="classified_top">
  <h3 class="classified_responsive_breadcrumb">
        <?php echo $this->htmlLink(array('route' => 'classified_general'), "Classifieds", array()); ?>
        <?php echo $this->translate('&#187;'); ?>
        <?php if($category = $this->classified->getCategoryItem()): ?>
            <?php echo $this->htmlLink($category->getHref(),$category->category_name, array()); ?>
            <?php echo $this->translate('&#187;'); ?>
        <?php endif; ?>
        <?php echo $this->classified->getTitle(); ?>
      </h3>
    <?php if($this->classified->photo_id) { ?>
    <div class="classified_left">
      <div class="classifieds_thumbs_nav vertical slider">
        <?php $mainPhoto = 0; ?>
       <?php foreach( $this->paginator as $photo ): ?>
        <div>
          <div>
          <?php if(!$mainPhoto && $this->main_photo): ?>
            <div class="classifieds_thumbs_description" style="display: none;">
              <?php if( '' != $this->main_photo->getDescription() ): ?>
              <?php echo Engine_Api::_()->core()->smileyToEmoticons($this->main_photo->getDescription()); ?>
              <?php endif; ?>
            </div>
            <?php echo $this->htmlImage($this->main_photo->getPhotoUrl(), $this->main_photo->getTitle(), array('id' => 'media_photo',"class"=>"classifieds_thumbs")); ?>
            <?php $mainPhoto = $this->main_photo; ?>
          <?php elseif($this->classified->photo_id != $photo->file_id): ?>
            <?php if(!$mainPhoto): $mainPhoto = $photo; endif; ?>
            <div class="classifieds_thumbs_description" style="display: none;">
              <?php if( '' != $photo->getDescription() ): ?>
              <?php echo Engine_Api::_()->core()->smileyToEmoticons($photo->getDescription()); ?>
              <?php endif; ?>
            </div>
            <?php echo $this->htmlImage($photo->getPhotoUrl(), $photo->getTitle(), array('id' => 'media_photo',"class"=>"classifieds_thumbs")); ?>
          <?php endif; ?>
          </div>
        </div>
        <?php endforeach;?>
        </div>
        <div class="classifieds_thumbs_main_image">
            <div class="classifieds_thumbs_main">
            </div>
          <div class="classifieds_thumbs_description">
        </div>
      </div>
    </div>
              <?php } ?>
    <div class="classified_right">
      <h3>
        <?php echo $this->htmlLink(array('route' => 'classified_general'), "Classifieds", array()); ?>
        <?php echo $this->translate('&#187;'); ?>
        <?php if($category = $this->classified->getCategoryItem()): ?>
            <?php echo $this->htmlLink($category->getHref(),$category->category_name, array()); ?>
            <?php echo $this->translate('&#187;'); ?>
        <?php endif; ?>
        <?php echo $this->classified->getTitle(); ?>
      </h3>
      <h2>
        <?php echo $this->classified->getTitle(); ?>
        <?php if( $this->classified->closed == 1 ): ?>
        <i class="fa fa-times"></i>
        <?php endif;?>
      </h2>
      <div class="classified_entrylist_entry_date">
         <?php echo $this->translate('Posted by');?> <?php echo $this->htmlLink($this->classified->getParent(), $this->classified->getParent()->getTitle()) ?>
          <?php echo $this->timestamp($this->classified->creation_date) ?>
      </div>
       <div class="classifieds_entrylist">
          <?php echo $this->fieldValueLoop($this->classified, $this->fieldStructure) ?>
      </div>
      <?php if ($this->classified->closed == 1):?>
        <div class="tip">
            <span>
              <?php echo $this->translate('This classified listing has been closed by the poster.');?>
            </span>
        </div>
        <?php endif; ?>
    </div>
  </div>
  <div class="classified_entrylist_entry_body">
         <h3><?php echo $this->translate('About'); ?></h3>
        <?php echo Engine_Api::_()->core()->smileyToEmoticons(nl2br($this->classified->body)); ?>
        <div class="classifieds_tags">
          <?php if (count($this->classifiedTags )):?>
          <?php foreach ($this->classifiedTags as $tag): ?>
          <?php if (!empty($tag->getTag()->text)):?>
          <a href='javascript:void(0);' onclick='javascript:tagAction(<?php echo $tag->getTag()->tag_id; ?>);'>#<?php echo $tag->getTag()->text?></a>&nbsp;
          <?php endif; ?>
          <?php endforeach; ?>
          <?php endif; ?>
          </div>
  </div>

  <div class="classified_stats">
    <?php if( $this->canUpload ): ?>
    <?php echo $this->htmlLink(array(
    'route' => 'classified_extended',
    'controller' => 'photo',
    'action' => 'upload',
    'classified_id' => $this->classified->getIdentity(),
    ), $this->translate('Add Photos')) ?>
    &nbsp;|&nbsp;
    <?php endif; ?>
    <?php if( $this->canEdit ): ?>
    <?php echo $this->htmlLink(array(
    'route' => 'classified_specific',
    'action' => 'edit',
    'classified_id' => $this->classified->getIdentity(),
    //'format' => 'smoothbox'
    ), $this->translate("Edit")/*, array('class' => 'smoothbox')*/); ?>
    &nbsp;|&nbsp;
    <?php endif; ?>
    <?php if( $this->canDelete ): ?>
    <?php echo $this->htmlLink(array(
    'route' => 'classified_specific',
    'action' => 'delete',
    'classified_id' => $this->classified->getIdentity(),
    'format' => 'smoothbox'
    ), $this->translate("Delete"), array('class' => 'smoothbox')); ?>
    &nbsp;|&nbsp;
    <?php endif; ?>
    <?php if( $this->canEdit ): ?>
    <?php if( !$this->classified->closed ): ?>
    <?php echo $this->htmlLink(array(
    'route' => 'classified_specific',
    'action' => 'close',
    'classified_id' => $this->classified->getIdentity(),
    'closed' => 1,
    'QUERY' => array(
    'return_url' => $this->url(),
    ),
    ), $this->translate('Close')) ?>
    <?php else: ?>
    <?php echo $this->htmlLink(array(
    'route' => 'classified_specific',
    'action' => 'close',
    'classified_id' => $this->classified->getIdentity(),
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
    'type' => 'classified',
    'id' => $this->classified->getIdentity(),
    'format' => 'smoothbox'
    ), $this->translate("Share"), array('class' => 'smoothbox')); ?>
    &nbsp;|&nbsp;
    <?php echo $this->htmlLink(array(
    'module' => 'core',
    'controller' => 'report',
    'action' => 'create',
    'route' => 'default',
    'subject' => $this->classified->getGuid(),
    'format' => 'smoothbox'
    ), $this->translate("Report"), array('class' => 'smoothbox')); ?>
    &nbsp;|&nbsp;
    <?php endif ?>
    <?php echo $this->translate(array('%s view', '%s views', $this->classified->view_count), $this->locale()->toNumber($this->classified->view_count)) ?>
  </div>
</div>

<script type="text/javascript">
    $$('.core_main_classified').getParent().addClass('active');
    scriptJquery(document).on("click",".classifieds_thumbs",function(){
      var tab = scriptJquery(this).attr("tab-index");
      var elm = scriptJquery(".classifieds_mth[tab-index="+tab+"]");
      scriptJquery(".classifieds_thumbs_main").prepend(elm.clone());
      scriptJquery(".classifieds_thumbs_main").siblings(".classifieds_thumbs_description").html(elm.find(".description").html());
      elm.remove();
      scriptJquery(".classifieds_thumbs_main a").hide();
      scriptJquery(".classifieds_mth").eq(0).show();
      $items = scriptJquery('.classifieds_mth');
      var lightbox = $items.simpleLightbox();
    });
    (function() {
      scriptJquery(".classifieds_thumbs").each(function(index){
        var src = scriptJquery(this).attr("src");
        scriptJquery(this).attr("tab-index",index);
        var description = scriptJquery(this).siblings(".classifieds_thumbs_description");
        scriptJquery(".classifieds_thumbs_main").append(`<a href="${src}" class="classifieds_mth" tab-index="${index}">
          <div class="description" style="display:none;">${description.html()}</div>
          <img src="${src}" alt="" id="media_photo" class="classifieds_mthumb"></a>`);
      });
      scriptJquery(".classifieds_thumbs").eq(0).trigger("click");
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
