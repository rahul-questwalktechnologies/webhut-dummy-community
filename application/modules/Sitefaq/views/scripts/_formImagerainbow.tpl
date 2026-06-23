<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitefaq
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbow.tpl 6590 2012-18-05 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<script type="text/javascript">
	window.addEventListener('DOMContentLoaded', function() { 
      scriptJquery('#myRainbow1').minicolors({
        format:'hex',
        defaultValue: 'rgb(58, 142, 246)',
        change: function(color) {
          scriptJquery('#featured_color').val(this.value);
        }
      });
	});	
</script>


<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() { 

    scriptJquery('#'+'featured_color').css('backgroundColor', document.getElementById('featured_color').value);

    scriptJquery('#'+'myRainbow1').minicolors({
      format: 'hex',
      defaultValue: document.getElementById('featured_color').value,
      change: function(color) {
        scriptJquery('#'+'featured_color').val(color);
        scriptJquery('#'+'featured_color').css('backgroundColor', color); 
      }
    });
      
  }); 
</script>

<?php
echo '
	<div id="featured_color-wrapper" class="form-wrapper">
		<div id="featured_color-element" class="form-element">
			<p class="description">'.$this->translate('Select the color of the "FEATURED" label. (Click on the rainbow below to choose your color.)').'</p>
			<input name="featured_color" id="featured_color" value=' . '#EC2415' . ' type="text">
			<input name="myRainbow1" id="myRainbow1" link="true">
		</div>
	</div>
'
?>
