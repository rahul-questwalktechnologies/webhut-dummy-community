<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/jquery.min.js');
$this->headScript()
->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/wow.js')
?>

 <script>
	  new WOW().init();
</script>

<?php 
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()
        ->prependStylesheet($baseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent.css');
?>
    <?php $settings = Engine_Api::_()->getApi('settings', 'core'); ?>
    <?php $navsPRE = 'siteevent_SlideItMoo_' . $this->identity; ?>

    <?php
    $ratingValue = $this->ratingType;
    $ratingShow = 'small-star';
    if ($this->ratingType == 'rating_editor') {
        $ratingType = 'editor';
    } elseif ($this->ratingType == 'rating_avg') {
        $ratingType = 'overall';
    } else {
        $ratingType = 'user';
    }
    ?>


	<?php if( !empty($this->description) ) : ?>
		<div class="widgets_title_border">
		   <span></span>
		   <i></i>
		   <span></span>
	   </div>
	   <div class="widgets_title_description">
		<?php echo $this->description; ?>
	   </div>
	<?php endif; ?>
	
	<div class="siteevent_popular_image_view">
		<?php $i = 0; ?>
		<?php foreach ($this->events as $siteevent): ?>
			<?php
				if (!isset($this->showEventType)) {
					$this->showEventType = '';
				}
			?>

			  <?php $locationEnabled = Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.location', 1); ?>
			  <?php $currency = Engine_Api::_()->getApi('settings', 'core')->getSetting('payment.currency', 'USD'); ?>

			  <div class="siteevent_popular_image_view_grid wow animated zoomIn" style="height: <?php echo ($this->blockHeight) ?>px;">
				  <div class="siteevent_popular_image_view_grid_inner">
					  <a  href="<?php echo $siteevent->getHref(array('showEventType' => $this->showEventType)) ?>" class ="" title="<?php echo $siteevent->getTitle() ?>">
						  <?php
						  $url = $this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/images/nophoto_event_thumb_main.png';
						  $temp_url = $siteevent->getPhotoUrl('thumb.main');
						  if (!empty($temp_url)): $url = $siteevent->getPhotoUrl('thumb.main');
						  endif;
						  ?>
						  <span style="background-image: url(<?php echo $url; ?>);"></span>
					  </a>
					  <div class="siteevent_popular_image_view_grid_info">
					  <div class="info_wrapper" style="height: <?php echo ($this->blockHeight-30) ?>px;">
					  <?php if ($siteevent->featured): ?>
						  <i class="siteevent_list_featured_label" title="<?php echo $this->translate('Featured'); ?>"></i>
					  <?php endif; ?>
					  <?php if ($siteevent->sponsored): ?>
						  <i class="siteevent_list_sponsored_label" title="<?php echo $this->translate('Sponsored'); ?>"></i>
					  <?php endif; ?>

						  <div class="siteevent_duration">
							<?php


								  $dateTimeInfo = array();
								  $dateTimeInfo['occurrence_id'] = $siteevent->occurrence_id;
								  $dateTimeInfo['showStartDateTime'] = 1;
								  $dateTimeInfo['showEndDateTime'] = 1;
								  $this->eventDateTime($siteevent, $dateTimeInfo);
							?>
						  </div>
					  <div class="siteevent_name">
						  <?php echo $this->htmlLink($siteevent->getHref(array('showEventType' => $this->showEventType)), Engine_Api::_()->seaocore()->seaocoreTruncateText($siteevent->getTitle(), $this->title_truncation), array('title' => $siteevent->getTitle())) ?>
					  </div>

						  <div class="siteevent_viewdetails">
							<?php echo $this->htmlLink($siteevent->getHref(array('showEventType' => $this->showEventType)),  $this->translate('View Details')); ?>
							 </div>
						  </div>
						  </div>
				  </div>

			  </div>
			<?php $i++; ?>
		<?php endforeach; ?>

		<?php if (!empty($this->showMorelink)) : ?>
			<?php $href = $this->url(array('action' => 'home', 'module' => 'siteevent'), 'siteevent_general')?>
			<a class="widgets_viewall_link" href="<?php echo $href ?>" target="_blank">See All<i class="fa fa-angle-double-right"></i></a>
		<?php endif; ?>  
            
            	
</div>
           
<style>
	@media only screen and (max-width: 1199px) {
		.siteevent_popular_image_view_grid {width: 31.5%;}
	}
	@media only screen and (max-width: 767px) {
		.siteevent_popular_image_view_grid {width: 47.9%;}
	}
	@media only screen and (max-width: 600px) {
		.siteevent_popular_image_view_grid {width: 100%; margin-left: 0; margin-right: 0;}
	}
	@media only screen and (min-width: 1200px) {
		.siteevent_popular_image_view_grid {width : <?php echo ($this->blockWidth) ?>px;}
	}
</style>

