<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: adsettings.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h2 class="fleft"><?php echo $this->translate('Stores / Marketplace - Ecommerce Plugin'); ?></h2>


<?php if (engine_count($this->navigation)): ?>
  <div class='seaocore_admin_tabs clr'> <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?> </div>
<?php endif; ?>
  
<div class='tabs'>
  <ul class="navigation">
    <li class="active">
    <?php echo $this->htmlLink(array('route'=>'admin_default','module'=>'sitestore','controller'=>'settings','action'=>'adsettings'), $this->translate('Store Ad Settings'), array())
    ?>
    </li>
    <li>
    <?php
      echo $this->htmlLink(array('route'=>'admin_default','module'=>'sitestoreproduct','controller'=>'settings','action'=>'adsettings'), $this->translate('Product Ad Settings'), array())
    ?>
    </li>			
  </ul>
</div>  

<div class='clear sitestore_settings_form'>
  <div class='settings'> 
    <?php echo $this->form->render($this); ?>
  </div>
</div> 

<script type="text/javascript">
//var show_community_ad = '<?php //echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.communityads', 1); ?>';
  window.addEventListener('DOMContentLoaded', function() {
    showads('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.communityads', 1); ?>');
    //showlightboxads('<?php //echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.lightboxads', 1); ?>');
  });

//   function showlightboxads(option) {
//     if(show_community_ad == 1) {
// 			if(scriptJquery('#sitestore_adtype-wrapper').length)                                                  {
// 				if(option == 1) {
// 					scriptJquery('#sitestore_adtype-wrapper').css( 'display', 'block' );                                             
// 				}
// 				else {
// 					scriptJquery('#sitestore_adtype-wrapper').css( 'display', 'none' );                                             
// 				}
// 			}
// 		}
//   }

  function showads(option) {	 	
    if(option == 1) {
//       if(scriptJquery('#sitestore_lightboxads-wrapper').length)                                                  {
//         scriptJquery('#sitestore_lightboxads-wrapper').css( 'display', 'block' );                                             
//         if(scriptJquery('#sitestore_lightboxads-1').checked) {
//           scriptJquery('#sitestore_adtype-wrapper').css( 'display', 'block' );                                             
//         }
//         else {
//           scriptJquery('#sitestore_adtype-wrapper').css( 'display', 'none' );                                             
//         }
//       }
			if(scriptJquery('#sitestore_admylikes-wrapper').length)                                                  {
				scriptJquery('#sitestore_admylikes-wrapper').css( 'display', 'block' );                                             
			}
      if(<?php echo $this->isnoteenabled ?>) {
        scriptJquery('#sitestore_adnotewidget-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adnoteview-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adnotebrowse-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adnotecreate-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adnoteedit-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adnotedelete-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adnoteaddphoto-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adnoteeditphoto-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adnotesuccess-wrapper').css( 'display', 'block' );                                             
      }
		  
      if(<?php echo $this->iseventenabled ?>) {
        scriptJquery('#sitestore_adeventwidget-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adeventcreate-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adeventedit-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adeventdelete-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adeventview-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adeventbrowse-wrapper').css( 'display', 'block' );                                             
        	scriptJquery('#sitestore_adeventaddphoto-wrapper').css( 'display', 'block' );                                             
				scriptJquery('#sitestore_adeventeditphoto-wrapper').css( 'display', 'block' );                                             
      }
		  
      if(<?php echo $this->isalbumenabled ?>) {
        scriptJquery('#sitestore_adalbumwidget-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adalbumview-wrapper').css( 'display', 'block' );                                             
         scriptJquery('#sitestore_adalbumbrowse-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adalbumcreate-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adalbumeditphoto-wrapper').css( 'display', 'block' );                                             
      }
		  
      if(<?php echo $this->isdiscussionenabled ?>) {
        scriptJquery('#sitestore_addicussionwidget-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_addiscussionview-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_addiscussioncreate-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_addiscussionreply-wrapper').css( 'display', 'block' );                                             				
      }
	
      if(<?php echo $this->isdocumentenabled ?>) {
        scriptJquery('#sitestore_addocumentwidget-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_addocumentview-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_addocumentbrowse-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_addocumentcreate-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_addocumentedit-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_addocumentdelete-wrapper').css( 'display', 'block' );                                             		 		
      }
		  
      if(<?php echo $this->isvideoenabled ?>) {
        scriptJquery('#sitestore_advideowidget-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_advideoview-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_advideobrowse-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_advideocreate-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_advideoedit-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_advideodelete-wrapper').css( 'display', 'block' );                                             			 		
      }
		  
      if(<?php echo $this->ispollenabled ?>) {
        scriptJquery('#sitestore_adpollwidget-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adpollview-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adpollbrowse-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adpollcreate-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adpolldelete-wrapper').css( 'display', 'block' );                                             
      }
	
      if(<?php echo $this->isreviewenabled ?>) {
        scriptJquery('#sitestore_adreviewwidget-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adreviewcreate-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adreviewedit-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adreviewdelete-wrapper').css( 'display', 'block' );                                             			
        scriptJquery('#sitestore_adreviewview-wrapper').css( 'display', 'block' );                                             	
        scriptJquery('#sitestore_adreviewbrowse-wrapper').css( 'display', 'block' );                                             		
      }
		  
      if(<?php echo $this->isofferenabled ?>) {
        scriptJquery('#sitestore_adofferwidget-wrapper').css( 'display', 'block' );                                             		
        scriptJquery('#sitestore_adofferstore-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adofferlist-wrapper').css( 'display', 'block' );                                             
      }
			
      if(<?php echo $this->isformenabled ?>) {
        scriptJquery('#sitestore_adformwidget-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adformcreate-wrapper').css( 'display', 'block' );                                             
      }
	
      if(<?php echo $this->isinviteenabled ?>) {
        scriptJquery('#sitestore_adinvite-wrapper').css( 'display', 'block' );                                             
      }
			
      if(<?php echo $this->isbadgeenabled ?>) {
        scriptJquery('#sitestore_adbadgeview-wrapper').css( 'display', 'block' );                                             
      }		
			
      if(<?php echo $this->ismoduleenabled ?>) {
        scriptJquery('#sitestore_adlocationwidget-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adoverviewwidget-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adinfowidget-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adclaimview-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_adtagview-wrapper').css( 'display', 'block' );                                             
      }		
      
      if(<?php echo $this->ismusicenabled ?>) {
        scriptJquery('#sitestore_admusicwidget-wrapper').css( 'display', 'block' );                                              	
        scriptJquery('#sitestore_admusicview-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_admusicbrowse-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_admusiccreate-wrapper').css( 'display', 'block' );                                             
        scriptJquery('#sitestore_admusicedit-wrapper').css( 'display', 'block' );                                             
      }
      
	    //START FOR INRAGRATION WORK WITH OTHER PLUGIN.
      if(<?php echo $this->issitestoreintegrationenabled ?>) {
       <?php if(!empty($this->mixSettingsResults)):?>
					<?php	foreach($this->mixSettingsResults as $modNameValue) { ?>
						scriptJquery('#sitestore_ad_<?php echo $modNameValue['resource_type'] . '_' . $modNameValue['listingtype_id'] ?>-wrapper').css( 'display', 'block' );                                             
					<?php  } ?>
       <?php endif;?>
      }
   	  //END FOR INRAGRATION WORK WITH OTHER PLUGIN.
      if(<?php echo $this->istwitterenabled ?>) {
        scriptJquery('#sitestore_adtwitterwidget-wrapper').css( 'display', 'block' );                                              	
      }
			if(<?php echo $this->ismemberenabled ?>) {
        scriptJquery('#sitestore_admemberwidget-wrapper').css( 'display', 'block' );                                              	
        scriptJquery('#sitestore_admemberbrowse-wrapper').css( 'display', 'block' );                                              	
      }

    } 
    else {
      if(scriptJquery('#sitestore_lightboxads-wrapper').length)                                                  {
        scriptJquery('#sitestore_lightboxads-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adtype-wrapper').css( 'display', 'none' );                                             
      }
			if(scriptJquery('#sitestore_admylikes-wrapper').length)                                                  {
				scriptJquery('#sitestore_admylikes-wrapper').css( 'display', 'none' );                                             
			}
      if(<?php echo $this->isnoteenabled ?>) {
        scriptJquery('#sitestore_adnotewidget-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adnoteview-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adnotebrowse-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adnotecreate-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adnoteedit-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adnotedelete-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adnoteaddphoto-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adnoteeditphoto-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adnotesuccess-wrapper').css( 'display', 'none' );                                             
      }
			  
      if(<?php echo $this->iseventenabled ?>) {
        scriptJquery('#sitestore_adeventwidget-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adeventcreate-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adeventedit-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adeventdelete-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adeventview-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adeventbrowse-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adeventaddphoto-wrapper').css( 'display', 'none' );                                             
				scriptJquery('#sitestore_adeventeditphoto-wrapper').css( 'display', 'none' );                                             
      }
		  
      if(<?php echo $this->isalbumenabled ?>) {
        scriptJquery('#sitestore_adalbumwidget-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adalbumview-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adalbumbrowse-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adalbumcreate-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adalbumeditphoto-wrapper').css( 'display', 'none' );                                             
      }
			  
      if(<?php echo $this->isdiscussionenabled ?>) {
        scriptJquery('#sitestore_addicussionwidget-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_addiscussionview-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_addiscussioncreate-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_addiscussionreply-wrapper').css( 'display', 'none' );                                             								
      }
		
      if(<?php echo $this->isdocumentenabled ?>) {
        scriptJquery('#sitestore_addocumentwidget-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_addocumentview-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_addocumentbrowse-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_addocumentcreate-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_addocumentedit-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_addocumentdelete-wrapper').css( 'display', 'none' );                                             
      }
			  
      if(<?php echo $this->isvideoenabled ?>) {
        scriptJquery('#sitestore_advideowidget-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_advideoview-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_advideobrowse-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_advideocreate-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_advideoedit-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_advideodelete-wrapper').css( 'display', 'none' );                                             			 		
      }
			  
      if(<?php echo $this->ispollenabled ?>) {
        scriptJquery('#sitestore_adpollwidget-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adpollview-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adpollbrowse-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adpollcreate-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adpolldelete-wrapper').css( 'display', 'none' );                                             
      }
		
      if(<?php echo $this->isreviewenabled ?>) {
        scriptJquery('#sitestore_adreviewwidget-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adreviewcreate-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adreviewedit-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adreviewdelete-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adreviewview-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adreviewbrowse-wrapper').css( 'display', 'none' );                                             						
      }
		  
      if(<?php echo $this->isofferenabled ?>) {
        scriptJquery('#sitestore_adofferwidget-wrapper').css( 'display', 'none' );                                             		
        scriptJquery('#sitestore_adofferstore-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adofferlist-wrapper').css( 'display', 'none' );                                             
      }
		  			
      if(<?php echo $this->isformenabled ?>) {
        scriptJquery('#sitestore_adformwidget-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adformcreate-wrapper').css( 'display', 'none' );                                             
      }
	
      if(<?php echo $this->isinviteenabled ?>) {
        scriptJquery('#sitestore_adinvite-wrapper').css( 'display', 'none' );                                             
      }
			
      if(<?php echo $this->isbadgeenabled ?>) {
        scriptJquery('#sitestore_adbadgeview-wrapper').css( 'display', 'none' );                                             
      }			
				
      if(<?php echo $this->ismoduleenabled ?>) {
        scriptJquery('#sitestore_adlocationwidget-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adoverviewwidget-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adinfowidget-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adclaimview-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_adtagview-wrapper').css( 'display', 'none' );                                             
      }
      
      if(<?php echo $this->ismusicenabled ?>) {
        scriptJquery('#sitestore_admusicwidget-wrapper').css( 'display', 'none' );                                              	
        scriptJquery('#sitestore_admusicview-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_admusicbrowse-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_admusiccreate-wrapper').css( 'display', 'none' );                                             
        scriptJquery('#sitestore_admusicedit-wrapper').css( 'display', 'none' );                                             
       }

	    //START FOR INRAGRATION WORK WITH OTHER PLUGIN.
      if(<?php echo $this->issitestoreintegrationenabled ?>) {
       <?php if(!empty($this->mixSettingsResults)):?>
					<?php	foreach($this->mixSettingsResults as $modNameValue) { ?>
						scriptJquery('#sitestore_ad_<?php echo $modNameValue['resource_type'] . '_' . $modNameValue['listingtype_id'] ?>-wrapper').css( 'display', 'none' );                                             
					<?php  } ?>
       <?php endif;?>
      }

			if(<?php echo $this->ismemberenabled ?>) {
        scriptJquery('#sitestore_admemberwidget-wrapper').css( 'display', 'none' );                                              	
        scriptJquery('#sitestore_admemberbrowse-wrapper').css( 'display', 'none' );                                              	
      }

	    //END FOR INRAGRATION WORK WITH OTHER PLUGIN.
			if(<?php echo $this->istwitterenabled ?>) {
        scriptJquery('#sitestore_adtwitterwidget-wrapper').css( 'display', 'none' );                                              	
      }
    } 	
  } 
</script>
