<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: listing-types.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<h2>
  <?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitereviewlistingtype')) { echo $this->translate('Reviews & Ratings - Multiple Listing Types Plugin'); } else { echo $this->translate('Reviews & Ratings Plugin'); }?>
</h2>

<?php if( engine_count($this->navigation) ): ?>
  <div class='seaocore_admin_tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
  </div>
<?php endif; ?>

<?php if(empty($this->sitereviewlistingtypeInsalled)): ?>
  <div class="importlisting_form">
    <div>
      <span>
        <?php echo $this->translate("With Multiple Listing Types Extension, you can easily create multiple listings for different types of content. This extremely power feature helps you in managing and organizing different types of listings on your site. Just like the default listing type %1s below, you can create many other different listing types for Real Estate, Education, News, etc. and have different types of listings organized in them automatically. You can also configure all these  independent listing types such that they appear completely different from each other in terms of Layout, Features, Custom Fields and many more. To view the demo, please go to: %2s. This feature is dependant on our ‘Reviews & Ratings - Multiple Listing Types Extension’. Please install this plugin after downloading it from your Client Area on SocialApps.tech. You may purchase this plugin over %3s here%4s.", $this->defaultListingTypeTitle, "<a href='http://demo.socialengineaddons.com/products' target='_blank'>http://demo.socialengineaddons.com/products</a>", "<a href='http://www.socialengineaddons.com/reviewsextensions/socialengine-multiple-listing-types-extension' target='_blank'>", "</a>");?>
      </span> 
    </div>
  </div>   
<?php elseif(empty($this->sitereviewlistingtypeEnabled)): ?>
  <div class="importlisting_form">
    <div>
      <span><?php echo $this->translate("You have installed the 'Reviews & Ratings - Multiple Listing Types Extension' on your site, but you have not enabled it. Please enable the 'Reviews & Ratings - Multiple Listing Types Extension' by visiting the Manage >> Packages & Plugins section in the Admin Panel to add multiple listing types.");?></span> 
    </div>
  </div> 
<?php endif; ?>
 
<div class='seaocore_settings_form'>
  <div class='settings'> <?php echo $this->form->render($this) ?> </div>
</div>

<script type="text/javascript">

	window.addEventListener('DOMContentLoaded', function() {
    toogleLaguagePhase('none');
		showOverviewText('<?php echo $this->listingType->overview?>');
    hideOwnerReviews('<?php echo $this->listingType->reviews;?>');
    showDescription('<?php echo $this->listingType->body_allow;?>');
       var expiry=0;
      if(scriptJquery('#expiry-2').is(':checked')){
        expiry=2;
      }
      showExpiryDuration(expiry);
	});
   
  showUiOption('<?php echo $this->package; ?>');
  showclaim('<?php echo $this->claimlink ?>');
  showApplication('<?php echo $this->listingType->allow_apply ?>');
    
  function showclaim(option) 
  {
    if(scriptJquery('#claim_show_menu-wrapper').length) {
      if(option == 1) { 
        scriptJquery('#claim_show_menu-wrapper').attr('style','display:block');	
      }
      else{
        scriptJquery('#claim_show_menu-wrapper').attr('style','display:none');
      }		
    }
    if(scriptJquery('#claim_email-wrapper').length) {
      if(option == 1) { 
        scriptJquery('#claim_email-wrapper').attr('style','display:block');	
      }
      else{
        scriptJquery('#claim_email-wrapper').attr('style','display:none');
      }		
    }
  }
  
  function showApplication(option) 
  {
    if(scriptJquery('#show_application-wrapper').length) {
      if(option == 1) { 
        scriptJquery('#show_application-wrapper').attr('style','display:block');	
      }
      else{
        scriptJquery('#show_application-wrapper').attr('style','display:none');
      }		
    }
  }
  
  function showUiOption(option) 
  {
    if(scriptJquery('#package_view-wrapper').length) {
      if(option == 1) { 
        scriptJquery('#package_view-wrapper').attr('style','display:block');	
      }
      else{
        scriptJquery('#package_view-wrapper').attr('style','display:none');
      }		
    }
    if(scriptJquery('#package_description-wrapper').length) {
      if(option == 1) { 
        scriptJquery('#package_description-wrapper').attr('style','display:block');	
      }
      else{
        scriptJquery('#package_description-wrapper').attr('style','display:none');
      }		
    }
    if(scriptJquery('#expiry-wrapper').length) {
      if(option == 1) { 
        scriptJquery('#expiry-wrapper').attr('style','display:none');	
      }
      else{
        scriptJquery('#expiry-wrapper').attr('style','display:block');
      }		
    }
  }

  function showOverviewText(option) {

    if(option == 1) {
      scriptJquery('#overview_creation-wrapper').css( 'display', "block" );
    } else {
      scriptJquery('#overview_creation-wrapper').css( 'display', "none" );
    }
  }

  function hideOwnerReviews(option) {
    if(scriptJquery('#allow_owner_review-wrapper').length) {
      if(option == 2 || option == 3) {
        scriptJquery('#allow_owner_review-wrapper').attr('style','display:block');
scriptJquery('#allow_review-wrapper').attr('style','display:block');
      }else{
        scriptJquery('#allow_owner_review-wrapper').attr('style','display:none');
scriptJquery('#allow_review-wrapper').attr('style','display:none');
      }
    }
  }

  function showExpiryDuration(option) {
    if(scriptJquery('#admin_expiry_duration-wrapper').length) {
      if(option == 2) {
        scriptJquery('#admin_expiry_duration-wrapper').attr('style','display:block');
      }else{
        scriptJquery('#admin_expiry_duration-wrapper').attr('style','display:none');
      }
    }
  }
  
  function showUpdateWarning(){
    if( scriptJquery('#translation_file').is(':checked')){
      var r=confirm("Are you sure that you want to replace language files for this listing type in all languages folders?");
      if (r==false)
      {
        scriptJquery('#translation_file').prop('checked', false);
      }
    }

    if(scriptJquery('#translation_file').is(':checked'))
      toogleLaguagePhase('block');
    else
      toogleLaguagePhase('none');
  }
  
  function toogleLaguagePhase(display){
    <?php $elements = Engine_Api::_()->getApi('language', 'sitereview')->getDataWithoutKeyPhase();
    foreach($elements as $key=>$element):?>
        scriptJquery('#<?php echo $key ?>-wrapper').css( 'display', display );
    <?php endforeach; ?>
    if(scriptJquery('#sitereview_language_phrases-wrapper').length)
      scriptJquery('#sitereview_language_phrases-wrapper').css( 'display', display );
  }

  function showDescription(option) {
    if(scriptJquery('#body_required-wrapper').length) {
      if(option == 1) {
        scriptJquery('#body_required-wrapper').attr('style','display:block');
      } else{
        scriptJquery('#body_required-wrapper').attr('style','display:none');
      }
    }
  }
</script>
