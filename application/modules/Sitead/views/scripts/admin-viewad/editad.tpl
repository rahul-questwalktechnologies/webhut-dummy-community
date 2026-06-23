<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitead
 * @copyright  Copyright 2009-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: editad.tpl  2011-02-16 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<style type="text/css">
.cmaddis
{
	width:<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('ad.block.width', 150); ?>px;
}
</style>

<h2><?php echo $this->translate("Advertisements, Community Ads & Marketing Campaigns Plugin") ?></h2>

<?php if (engine_count($this->navigation)): ?>
  <div class='sitead_admin_tabs'>
  <?php
  // Render the menu
  //->setUlClass()
  echo $this->navigation()->menu()->setContainer($this->navigation)->render()
  ?>
</div>
<?php endif; ?>

  <script type="text/javascript">
    
    window.addEventListener('DOMContentLoaded', function() {

      var endtime_element = document.getElementById("cads_end_date-wrapper");
      endtime_element.style.display = "none";
     
      var value=document.getElementById("end_settings-1").checked;
      if (value)
      {
        endtime_element.style.display = "block";
      }else{

        endtime_element.style.display = "none";
      }


    } );
   
    function endDateField ()
    {
      var endtime_element = document.getElementById("cads_end_date-wrapper");
      endtime_element.style.display = "none";
     
      var value=document.getElementById("end_settings-1").checked; 
      if (value)
      {
        endtime_element.style.display = "block";
      }else{

        endtime_element.style.display = "none";
      }
    }

   
  </script>

  <div>
    <a href='<?php echo $this->url(array('module' => 'sitead', 'controller' => 'viewad'), 'admin_default', true) ?>' class="back buttonlink cmad_icon_back"><?php echo $this->translate('Back to Manage Advertisements') ?></a>
  </div>
  <br />
<?php $blockWidth= (Engine_Api::_()->getApi('settings', 'core')->getSetting('ad.block.width', 150)); $width = 880 - $blockWidth;
$width = $width < 550 ? 550 :$width;?>

  <div class="settings" style="float:left;margin-right:10px; width: <?php echo $width ?>px;">
  <?php echo $this->editform->render($this) ?>
</div>
  <?php
  include_once APPLICATION_PATH . '/application/modules/Sitead/views/scripts/admin-viewad/adpreview.tpl';
?>