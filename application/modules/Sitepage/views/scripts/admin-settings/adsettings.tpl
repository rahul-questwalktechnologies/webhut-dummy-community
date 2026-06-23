<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: adsettings.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h2 class="fleft"><?php echo $this->translate('Directory / Pages Plugin'); ?></h2>
<?php include APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/manageExtensions.tpl'; ?>

<?php if (engine_count($this->navigation)): ?>
  <div class='seaocore_admin_tabs clr'> <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?> </div>
<?php endif; ?>

<div class='clear sitepage_settings_form'>
  <div class='settings'> 
    <?php echo $this->form->render($this); ?>
  </div>
</div> 

<script type="text/javascript">
//var show_community_ad = '<?php //echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.communityads', 1); ?>';
  window.addEventListener('DOMContentLoaded', function() {
    showads('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.communityads', 1); ?>');
    //showlightboxads('<?php //echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.lightboxads', 1); ?>');
  });

//   function showlightboxads(option) {
//     if(show_community_ad == 1) {
// 			if(document.getElementById('sitepage_adtype-wrapper')) {
// 				if(option == 1) {
// 					document.getElementById('sitepage_adtype-wrapper').style.display = 'block';
// 				}
// 				else {
// 					document.getElementById('sitepage_adtype-wrapper').style.display = 'none';
// 				}
// 			}
// 		}
//   }

  function showads(option) {	 	
    if(option == 1) {
//       if(document.getElementById('sitepage_lightboxads-wrapper')) {
//         document.getElementById('sitepage_lightboxads-wrapper').style.display = 'block';
//         if(document.getElementById('sitepage_lightboxads-1').checked) {
//           document.getElementById('sitepage_adtype-wrapper').style.display = 'block';
//         }
//         else {
//           document.getElementById('sitepage_adtype-wrapper').style.display = 'none';
//         }
//       }
			if(document.getElementById('sitepage_admylikes-wrapper')) {
				document.getElementById('sitepage_admylikes-wrapper').style.display = 'block';
			}
      if(<?php echo $this->isnoteenabled ?>) {
        document.getElementById('sitepage_adnotewidget-wrapper').style.display = 'block';
        document.getElementById('sitepage_adnoteview-wrapper').style.display = 'block';
        document.getElementById('sitepage_adnotebrowse-wrapper').style.display = 'block';
        document.getElementById('sitepage_adnotecreate-wrapper').style.display = 'block';
        document.getElementById('sitepage_adnoteedit-wrapper').style.display = 'block';
        document.getElementById('sitepage_adnotedelete-wrapper').style.display = 'block';
        document.getElementById('sitepage_adnoteaddphoto-wrapper').style.display = 'block';
        document.getElementById('sitepage_adnoteeditphoto-wrapper').style.display = 'block';
        document.getElementById('sitepage_adnotesuccess-wrapper').style.display = 'block';
      }
		  
      if(<?php echo $this->iseventenabled ?>) {
        document.getElementById('sitepage_adeventwidget-wrapper').style.display = 'block';
        document.getElementById('sitepage_adeventcreate-wrapper').style.display = 'block';
        document.getElementById('sitepage_adeventedit-wrapper').style.display = 'block';
        document.getElementById('sitepage_adeventdelete-wrapper').style.display = 'block';
        document.getElementById('sitepage_adeventview-wrapper').style.display = 'block';
        document.getElementById('sitepage_adeventbrowse-wrapper').style.display = 'block';
        	document.getElementById('sitepage_adeventaddphoto-wrapper').style.display = 'block';
				document.getElementById('sitepage_adeventeditphoto-wrapper').style.display = 'block';
      }
		  
      if(<?php echo $this->isalbumenabled ?>) {
        document.getElementById('sitepage_adalbumwidget-wrapper').style.display = 'block';
        document.getElementById('sitepage_adalbumview-wrapper').style.display = 'block';
         document.getElementById('sitepage_adalbumbrowse-wrapper').style.display = 'block';
        document.getElementById('sitepage_adalbumcreate-wrapper').style.display = 'block';
        document.getElementById('sitepage_adalbumeditphoto-wrapper').style.display = 'block';
      }
		  
      if(<?php echo $this->isdiscussionenabled ?>) {
        document.getElementById('sitepage_addicussionwidget-wrapper').style.display = 'block';
        document.getElementById('sitepage_addiscussionview-wrapper').style.display = 'block';
        document.getElementById('sitepage_addiscussioncreate-wrapper').style.display = 'block';
        document.getElementById('sitepage_addiscussionreply-wrapper').style.display = 'block';				
      }
	
      if(<?php echo $this->isdocumentenabled ?>) {
        document.getElementById('sitepage_addocumentwidget-wrapper').style.display = 'block';
        document.getElementById('sitepage_addocumentview-wrapper').style.display = 'block';
        document.getElementById('sitepage_addocumentbrowse-wrapper').style.display = 'block';
        document.getElementById('sitepage_addocumentcreate-wrapper').style.display = 'block';
        document.getElementById('sitepage_addocumentedit-wrapper').style.display = 'block';
        document.getElementById('sitepage_addocumentdelete-wrapper').style.display = 'block';		 		
      }
		  
      if(<?php echo $this->isvideoenabled ?>) {
        document.getElementById('sitepage_advideowidget-wrapper').style.display = 'block';
        document.getElementById('sitepage_advideoview-wrapper').style.display = 'block';
        document.getElementById('sitepage_advideobrowse-wrapper').style.display = 'block';
        document.getElementById('sitepage_advideocreate-wrapper').style.display = 'block';
        document.getElementById('sitepage_advideoedit-wrapper').style.display = 'block';
        document.getElementById('sitepage_advideodelete-wrapper').style.display = 'block';			 		
      }
		  
      if(<?php echo $this->ispollenabled ?>) {
        document.getElementById('sitepage_adpollwidget-wrapper').style.display = 'block';
        document.getElementById('sitepage_adpollview-wrapper').style.display = 'block';
        document.getElementById('sitepage_adpollbrowse-wrapper').style.display = 'block';
        document.getElementById('sitepage_adpollcreate-wrapper').style.display = 'block';
        document.getElementById('sitepage_adpolldelete-wrapper').style.display = 'block';
      }
	
      if(<?php echo $this->isreviewenabled ?>) {
        document.getElementById('sitepage_adreviewwidget-wrapper').style.display = 'block';
        document.getElementById('sitepage_adreviewcreate-wrapper').style.display = 'block';
        document.getElementById('sitepage_adreviewedit-wrapper').style.display = 'block';
        document.getElementById('sitepage_adreviewdelete-wrapper').style.display = 'block';			
        document.getElementById('sitepage_adreviewview-wrapper').style.display = 'block';	
        document.getElementById('sitepage_adreviewbrowse-wrapper').style.display = 'block';		
      }
		  
      if(<?php echo $this->isofferenabled ?>) {
        document.getElementById('sitepage_adofferwidget-wrapper').style.display = 'block';		
        document.getElementById('sitepage_adofferpage-wrapper').style.display = 'block';
        document.getElementById('sitepage_adofferlist-wrapper').style.display = 'block';
      }
			
      if(<?php echo $this->isformenabled ?>) {
        document.getElementById('sitepage_adformwidget-wrapper').style.display = 'block';
        document.getElementById('sitepage_adformcreate-wrapper').style.display = 'block';
      }
	
      if(<?php echo $this->isinviteenabled ?>) {
        document.getElementById('sitepage_adinvite-wrapper').style.display = 'block';
      }
			
      if(<?php echo $this->isbadgeenabled ?>) {
        document.getElementById('sitepage_adbadgeview-wrapper').style.display = 'block';
      }		
			
      if(<?php echo $this->ismoduleenabled ?>) {
        document.getElementById('sitepage_adlocationwidget-wrapper').style.display = 'block';
        document.getElementById('sitepage_adoverviewwidget-wrapper').style.display = 'block';
        document.getElementById('sitepage_adinfowidget-wrapper').style.display = 'block';
        document.getElementById('sitepage_adclaimview-wrapper').style.display = 'block';
        document.getElementById('sitepage_adtagview-wrapper').style.display = 'block';
      }		
      
      if(<?php echo $this->ismusicenabled ?>) {
        document.getElementById('sitepage_admusicwidget-wrapper').style.display = 'block'; 	
        document.getElementById('sitepage_admusicview-wrapper').style.display = 'block';
        document.getElementById('sitepage_admusicbrowse-wrapper').style.display = 'block';
        document.getElementById('sitepage_admusiccreate-wrapper').style.display = 'block';
        document.getElementById('sitepage_admusicedit-wrapper').style.display = 'block';
      }
      
	    //START FOR INRAGRATION WORK WITH OTHER PLUGIN.
      if(<?php echo $this->issitepageintegrationenabled ?>) {
       <?php if(!empty($this->mixSettingsResults)):?>
					<?php	foreach($this->mixSettingsResults as $modNameValue) { ?>
						document.getElementById('sitepage_ad_<?php echo $modNameValue['resource_type'] . '_' . $modNameValue['listingtype_id'] ?>-wrapper').style.display = 'block';
					<?php  } ?>
       <?php endif;?>
      }
   	  //END FOR INRAGRATION WORK WITH OTHER PLUGIN.
      if(<?php echo $this->istwitterenabled ?>) {
        document.getElementById('sitepage_adtwitterwidget-wrapper').style.display = 'block'; 	
      }
			if(<?php echo $this->ismemberenabled ?>) {
        document.getElementById('sitepage_admemberwidget-wrapper').style.display = 'block'; 	
        document.getElementById('sitepage_admemberbrowse-wrapper').style.display = 'block'; 	
      }

    } 
    else {
      if(document.getElementById('sitepage_lightboxads-wrapper')) {
        document.getElementById('sitepage_lightboxads-wrapper').style.display = 'none';
        document.getElementById('sitepage_adtype-wrapper').style.display = 'none';
      }
			if(document.getElementById('sitepage_admylikes-wrapper')) {
				document.getElementById('sitepage_admylikes-wrapper').style.display = 'none';
			}
      if(<?php echo $this->isnoteenabled ?>) {
        document.getElementById('sitepage_adnotewidget-wrapper').style.display = 'none';
        document.getElementById('sitepage_adnoteview-wrapper').style.display = 'none';
        document.getElementById('sitepage_adnotebrowse-wrapper').style.display = 'none';
        document.getElementById('sitepage_adnotecreate-wrapper').style.display = 'none';
        document.getElementById('sitepage_adnoteedit-wrapper').style.display = 'none';
        document.getElementById('sitepage_adnotedelete-wrapper').style.display = 'none';
        document.getElementById('sitepage_adnoteaddphoto-wrapper').style.display = 'none';
        document.getElementById('sitepage_adnoteeditphoto-wrapper').style.display = 'none';
        document.getElementById('sitepage_adnotesuccess-wrapper').style.display = 'none';
      }
			  
      if(<?php echo $this->iseventenabled ?>) {
        document.getElementById('sitepage_adeventwidget-wrapper').style.display = 'none';
        document.getElementById('sitepage_adeventcreate-wrapper').style.display = 'none';
        document.getElementById('sitepage_adeventedit-wrapper').style.display = 'none';
        document.getElementById('sitepage_adeventdelete-wrapper').style.display = 'none';
        document.getElementById('sitepage_adeventview-wrapper').style.display = 'none';
        document.getElementById('sitepage_adeventbrowse-wrapper').style.display = 'none';
        document.getElementById('sitepage_adeventaddphoto-wrapper').style.display = 'none';
				document.getElementById('sitepage_adeventeditphoto-wrapper').style.display = 'none';
      }
		  
      if(<?php echo $this->isalbumenabled ?>) {
        document.getElementById('sitepage_adalbumwidget-wrapper').style.display = 'none';
        document.getElementById('sitepage_adalbumview-wrapper').style.display = 'none';
        document.getElementById('sitepage_adalbumbrowse-wrapper').style.display = 'none';
        document.getElementById('sitepage_adalbumcreate-wrapper').style.display = 'none';
        document.getElementById('sitepage_adalbumeditphoto-wrapper').style.display = 'none';
      }
			  
      if(<?php echo $this->isdiscussionenabled ?>) {
        document.getElementById('sitepage_addicussionwidget-wrapper').style.display = 'none';
        document.getElementById('sitepage_addiscussionview-wrapper').style.display = 'none';
        document.getElementById('sitepage_addiscussioncreate-wrapper').style.display = 'none';
        document.getElementById('sitepage_addiscussionreply-wrapper').style.display = 'none';								
      }
		
      if(<?php echo $this->isdocumentenabled ?>) {
        document.getElementById('sitepage_addocumentwidget-wrapper').style.display = 'none';
        document.getElementById('sitepage_addocumentview-wrapper').style.display = 'none';
        document.getElementById('sitepage_addocumentbrowse-wrapper').style.display = 'none';
        document.getElementById('sitepage_addocumentcreate-wrapper').style.display = 'none';
        document.getElementById('sitepage_addocumentedit-wrapper').style.display = 'none';
        document.getElementById('sitepage_addocumentdelete-wrapper').style.display = 'none';
      }
			  
      if(<?php echo $this->isvideoenabled ?>) {
        document.getElementById('sitepage_advideowidget-wrapper').style.display = 'none';
        document.getElementById('sitepage_advideoview-wrapper').style.display = 'none';
        document.getElementById('sitepage_advideobrowse-wrapper').style.display = 'none';
        document.getElementById('sitepage_advideocreate-wrapper').style.display = 'none';
        document.getElementById('sitepage_advideoedit-wrapper').style.display = 'none';
        document.getElementById('sitepage_advideodelete-wrapper').style.display = 'none';			 		
      }
			  
      if(<?php echo $this->ispollenabled ?>) {
        document.getElementById('sitepage_adpollwidget-wrapper').style.display = 'none';
        document.getElementById('sitepage_adpollview-wrapper').style.display = 'none';
        document.getElementById('sitepage_adpollbrowse-wrapper').style.display = 'none';
        document.getElementById('sitepage_adpollcreate-wrapper').style.display = 'none';
        document.getElementById('sitepage_adpolldelete-wrapper').style.display = 'none';
      }
		
      if(<?php echo $this->isreviewenabled ?>) {
        document.getElementById('sitepage_adreviewwidget-wrapper').style.display = 'none';
        document.getElementById('sitepage_adreviewcreate-wrapper').style.display = 'none';
        document.getElementById('sitepage_adreviewedit-wrapper').style.display = 'none';
        document.getElementById('sitepage_adreviewdelete-wrapper').style.display = 'none';
        document.getElementById('sitepage_adreviewview-wrapper').style.display = 'none';
        document.getElementById('sitepage_adreviewbrowse-wrapper').style.display = 'none';						
      }
		  
      if(<?php echo $this->isofferenabled ?>) {
        document.getElementById('sitepage_adofferwidget-wrapper').style.display = 'none';		
        document.getElementById('sitepage_adofferpage-wrapper').style.display = 'none';
        document.getElementById('sitepage_adofferlist-wrapper').style.display = 'none';
      }
		  			
      if(<?php echo $this->isformenabled ?>) {
        document.getElementById('sitepage_adformwidget-wrapper').style.display = 'none';
        document.getElementById('sitepage_adformcreate-wrapper').style.display = 'none';
      }
	
      if(<?php echo $this->isinviteenabled ?>) {
        document.getElementById('sitepage_adinvite-wrapper').style.display = 'none';
      }
			
      if(<?php echo $this->isbadgeenabled ?>) {
        document.getElementById('sitepage_adbadgeview-wrapper').style.display = 'none';
      }			
				
      if(<?php echo $this->ismoduleenabled ?>) {
        document.getElementById('sitepage_adlocationwidget-wrapper').style.display = 'none';
        document.getElementById('sitepage_adoverviewwidget-wrapper').style.display = 'none';
        document.getElementById('sitepage_adinfowidget-wrapper').style.display = 'none';
        document.getElementById('sitepage_adclaimview-wrapper').style.display = 'none';
        document.getElementById('sitepage_adtagview-wrapper').style.display = 'none';
      }
      
      if(<?php echo $this->ismusicenabled ?>) {
        document.getElementById('sitepage_admusicwidget-wrapper').style.display = 'none'; 	
        document.getElementById('sitepage_admusicview-wrapper').style.display = 'none';
        document.getElementById('sitepage_admusicbrowse-wrapper').style.display = 'none';
        document.getElementById('sitepage_admusiccreate-wrapper').style.display = 'none';
        document.getElementById('sitepage_admusicedit-wrapper').style.display = 'none';
       }

	    //START FOR INRAGRATION WORK WITH OTHER PLUGIN.
      if(<?php echo $this->issitepageintegrationenabled ?>) {
       <?php if(!empty($this->mixSettingsResults)):?>
					<?php	foreach($this->mixSettingsResults as $modNameValue) { ?>
						document.getElementById('sitepage_ad_<?php echo $modNameValue['resource_type'] . '_' . $modNameValue['listingtype_id'] ?>-wrapper').style.display = 'none';
					<?php  } ?>
       <?php endif;?>
      }

			if(<?php echo $this->ismemberenabled ?>) {
        document.getElementById('sitepage_admemberwidget-wrapper').style.display = 'none'; 	
        document.getElementById('sitepage_admemberbrowse-wrapper').style.display = 'none'; 	
      }

	    //END FOR INRAGRATION WORK WITH OTHER PLUGIN.
			if(<?php echo $this->istwitterenabled ?>) {
        document.getElementById('sitepage_adtwitterwidget-wrapper').style.display = 'none'; 	
      }
    } 	
  } 
</script>
