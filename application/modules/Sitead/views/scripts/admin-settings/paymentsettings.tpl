<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitead
 * @copyright  Copyright 2009-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: paymentsettings.tpl 2011-02-16 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2><?php echo $this->translate("Advertisements, Community Ads & Marketing Campaigns Plugin") ?></h2>

<?php if( engine_count($this->navigation) ): ?>
<div class='sitead_admin_tabs'>
  <?php
  // Render the menu
  //->setUlClass()
  echo $this->navigation()->menu()->setContainer($this->navigation)->render()
  ?>
</div>
<?php endif; ?>
<div class='clear'>
  <div class='settings'>
   <?php echo $this->form->render($this); ?>
	</div>
</div>
<script type="text/javascript">
  scriptJquery('input[type=select]:([name=mode])').on('click', function(e){
    scriptJquery(this).parent('.form-wrapper').nextAll(':([id^=mode])').css('display', (scriptJquery(this).attr('value')>0?'none':'none'));
  });
</script>