<?php
/**
* SocialEngine
*
* @category   Application_Extensions
* @package    Birthday
* @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
* @license    http://www.socialengineaddons.com/license/
* @version    $Id: index.tpl 6590 2010-17-11 9:40:21Z SocialEngineAddOns $
* @author     SocialEngineAddOns
*/
?>
<script type="text/javascript">
	var sitemailtemplates = '<?php echo $sitemailtemplates = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitemailtemplates');?>';
	window.addEventListener('DOMContentLoaded', function(){  
	  var e1 = scriptJquery('#birthdayemail_reminder-1');
	  var e2 = scriptJquery('#birthdayemail_wish-1');
	  var e3 = scriptJquery('#birthdayemail_reminder-0');
	  var e4 = scriptJquery('#birthdayemail_wish-0');
	  var e5 = scriptJquery('#birthdayemail_demo');
	  scriptJquery('#birthdayemail_reminder_options-wrapper').css('display', (e1.is(':checked') ?'block':'none'));
    if(sitemailtemplates == 0) {
			scriptJquery('#birthdayemail_color-wrapper').css('display', (e1.is(':checked') || e2.is(':checked') ?'block':'none'));
			scriptJquery('#birthdayemail_title_color-wrapper').css('display', (e1.is(':checked') || e2.is(':checked') ?'block':'none'));
			scriptJquery('#birthdayemail_site_title-wrapper').css('display', (e1.is(':checked') || e2.is(':checked') ?'block':'none'));
    }
	  scriptJquery('#birthdayemail_demo-wrapper').css('display', (e1.is(':checked') || e2.is(':checked') ?'block':'none'));
	  //scriptJquery('#birthdayemail_admin-wrapper').css('display', (e1.is(':checked') || e2.is(':checked') ?'block':'none'));
	  scriptJquery('#birthdayemail_wish_image-wrapper').css('display', (e2.is(':checked') ?'block':'none'));
	  scriptJquery('#birthdayemail_wish_image_display-wrapper').css('display', (e2.is(':checked') ?'block':'none'));
	  scriptJquery('#birthdayemail_admin-wrapper').css('display', (e5.is(':checked') && (e1.is(':checked') || e2.is(':checked')) ?'block':'none'));


	  scriptJquery('#birthdayemail_wish-1').on('click', function(){
      if(sitemailtemplates == 0) {
				scriptJquery('#birthdayemail_color-wrapper').css('display', (scriptJquery(this).is(':checked') || e1.is(':checked') ?'block':'none'));
				scriptJquery('#birthdayemail_title_color-wrapper').css('display', (scriptJquery(this).is(':checked') || e1.is(':checked') ?'block':'none'));
				scriptJquery('#birthdayemail_site_title-wrapper').css('display', (scriptJquery(this).is(':checked') || e1.is(':checked') ?'block':'none'));
      }
	    scriptJquery('#birthdayemail_demo-wrapper').css('display', (scriptJquery(this).is(':checked') || e1.is(':checked') ?'block':'none'));
	    scriptJquery('#birthdayemail_admin-wrapper').css('display', (e5.is(':checked') && scriptJquery(this).is(':checked') || e1.is(':checked') ?'block':'none'));
	    scriptJquery('#birthdayemail_wish_image-wrapper').css('display', (scriptJquery(this).is(':checked') ?'block':'none'));
	    scriptJquery('#birthdayemail_wish_image_display-wrapper').css('display', (scriptJquery(this).is(':checked') ?'block':'none'));
	  });

	  scriptJquery('#birthdayemail_wish-0').on('click', function(){
      if(sitemailtemplates == 0) {
				scriptJquery('#birthdayemail_color-wrapper').css('display', (scriptJquery(this).is(':checked') && e3.is(':checked') ?'none':'block'));
				scriptJquery('#birthdayemail_title_color-wrapper').css('display', (scriptJquery(this).is(':checked') && e3.is(':checked') ?'none':'block'));
				scriptJquery('#birthdayemail_site_title-wrapper').css('display', (scriptJquery(this).is(':checked') && e3.is(':checked') ?'none':'block'));
      }
	    scriptJquery('#birthdayemail_demo-wrapper').css('display', (scriptJquery(this).is(':checked') && e3.is(':checked') ?'none':'block'));
	    if (e5.is(':checked') == true) {
	      scriptJquery('#birthdayemail_admin-wrapper').css('display', (scriptJquery(this).is(':checked') && e3.is(':checked') ?'none':'block'));
            }
            else {
	      scriptJquery('#birthdayemail_admin-wrapper').css('display', 'none');
            }
	    
	    scriptJquery('#birthdayemail_wish_image-wrapper').css('display', (scriptJquery(this).is(':checked') ?'none':'block'));
	    scriptJquery('#birthdayemail_wish_image_display-wrapper').css('display', (scriptJquery(this).is(':checked') ?'none':'block'));
	  });
	  
	  scriptJquery('#birthdayemail_reminder-1').on('click', function(){
	    scriptJquery('#birthdayemail_reminder_options-wrapper').css('display', (scriptJquery(this).is(':checked') ?'block':'none'));
      if(sitemailtemplates == 0) {
				scriptJquery('#birthdayemail_color-wrapper').css('display', (scriptJquery(this).is(':checked') || e2.is(':checked') ?'block':'none'));
				scriptJquery('#birthdayemail_title_color-wrapper').css('display', (scriptJquery(this).is(':checked') || e2.is(':checked') ?'block':'none'));
				scriptJquery('#birthdayemail_site_title-wrapper').css('display', (scriptJquery(this).is(':checked') || e2.is(':checked') ?'block':'none'));
      }
	    scriptJquery('#birthdayemail_demo-wrapper').css('display', (scriptJquery(this).is(':checked') || e2.is(':checked') ?'block':'none'));
	    scriptJquery('#birthdayemail_admin-wrapper').css('display', (e5.is(':checked') && (scriptJquery(this).is(':checked') || e2.is(':checked')) ?'block':'none'));
	  });

	  scriptJquery('#birthdayemail_reminder-0').on('click', function(){
	    scriptJquery('#birthdayemail_reminder_options-wrapper').css('display', (scriptJquery(this).is(':checked') ?'none':'block'));
      if(sitemailtemplates == 0) {
				scriptJquery('#birthdayemail_color-wrapper').css('display', (scriptJquery(this).is(':checked') && e4.is(':checked') ?'none':'block'));
				scriptJquery('#birthdayemail_title_color-wrapper').css('display', (scriptJquery(this).is(':checked') && e4.is(':checked') ?'none':'block'));
				scriptJquery('#birthdayemail_site_title-wrapper').css('display', (scriptJquery(this).is(':checked') && e4.is(':checked') ?'none':'block'));
      }
	    scriptJquery('#birthdayemail_demo-wrapper').css('display', (scriptJquery(this).is(':checked') && e4.is(':checked') ?'none':'block'));
            if (e5.is(':checked') == true) {
	      scriptJquery('#birthdayemail_admin-wrapper').css('display', (scriptJquery(this).is(':checked') && e4.is(':checked') ?'none':'block'));
            }
            else {
	      scriptJquery('#birthdayemail_admin-wrapper').css('display', 'none');
            }
	  });
      
	  scriptJquery('#birthdayemail_demo').on('click', function(){
	    scriptJquery('#birthdayemail_admin-wrapper').css('display', (scriptJquery(this).is(':checked') && (e1.is(':checked') || e2.is(':checked')) ?'block':'none'));
	  });

	});
	  

</script>
<h2>
  <?php echo $this->translate('Birthdays Plugin') ?>
</h2>

<?php $sitemailtemplates = Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('sitemailtemplates');?>
<?php if($sitemailtemplates):?>
	<div class="tip">
		<span>
			<?php echo $this->translate('The settings for the colors of the email template have been moved to the Email Templates Plugin. Please %1$svisit here%2$s to see and configure these settings.', '<a href="'.$this->url(array("module" => "sitemailtemplates","controller" => "settings"),"admin_default", true).'">', '</a>');?>
		</span>
	</div>
<?php endif;?>

<?php if( engine_count($this->navigation) ): ?>
<div class='tabs'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
</div>
<?php endif; ?>

<div class='clear'>
  <div class='settings'>
  	<?php if($this->message): ?>
      <ul class="form-notices" >
        <li style="font-size:12px;">
          <?php $base_url = Zend_Controller_Front::getInstance()->getBaseUrl(); ?>
          <?php echo "Your settings have been saved successfully."; ?>
        </li>
      </ul>
    <?php endif; ?>
    <?php echo $this->form->render($this); ?>
  </div>
</div>
