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
	
	window.addEventListener('DOMContentLoaded', function() { 
	  var e1 = scriptJquery('#Widget-3');
		if(scriptJquery('#birthday_entries-wrapper')) {
			scriptJquery('#birthday_entries-wrapper').css('display', (e1.is(':checked') ?'none':'block'));
			scriptJquery('#birthday_daystart-wrapper').css('display', (e1.is(':checked') ?'block':'none'));
			
			scriptJquery('#Widget-3').on('click', function(){
				scriptJquery('#birthday_entries-wrapper').css('display', (this.value <= 0 ?'none':'block'));
				scriptJquery('#birthday_daystart-wrapper').css('display', (this.value>0?'block':'none'));
			});
			
			scriptJquery('#Widget-0').on('click', function(){
				scriptJquery('#birthday_entries-wrapper').css('display', (this.value>0?'block':'none'));
				scriptJquery('#birthday_daystart-wrapper').css('display', (this.value <= 0 ?'none':'block'));
			});

			scriptJquery('#Widget-1').on('click', function(){
				scriptJquery('#birthday_entries-wrapper').css('display', (this.value>0?'block':'none'));
				scriptJquery('#birthday_daystart-wrapper').css('display', (this.value <= 0 ?'none':'block'));
			});
				
			scriptJquery('#Widget-2').on('click', function(){
				scriptJquery('#birthday_entries-wrapper').css('display', (this.value>0?'block':'none'));
				scriptJquery('#birthday_daystart-wrapper').css('display', (this.value <= 0 ?'none':'block'));
			});
		}
	});

</script>
<h2>
  <?php echo $this->translate('Birthdays Plugin') ?>
</h2>

<?php if( engine_count($this->navigation) ): ?>
<div class='tabs'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
</div>
<?php endif; ?>

<div class='seaocore_settings_form'>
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
