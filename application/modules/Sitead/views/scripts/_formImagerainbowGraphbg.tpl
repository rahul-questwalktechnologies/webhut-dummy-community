<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitead
 * @copyright  Copyright 2009-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formimagerainbowGraphbg.tpl 2011-02-16 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
	$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>

<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() {

    scriptJquery('#'+'myRainbow4').minicolors({
      format: 'hex',
      id: 'myDemo4',
      defaultValue: document.getElementById('sitead_graph_bgcolor').value,
      change: function(color) {
        scriptJquery('#'+'sitead_graph_bgcolor').val(color);
      }
    });
      
  }); 
</script>

<?php
echo '
	<div id="sitead_graph_bgcolor-wrapper" class="form-wrapper">
		<div id="sitead_graph_bgcolor-label" class="form-label">
			<label for="sitead_graph_bgcolor" class="optional">
				'.$this->translate('Background Color').'
			</label>
		</div>
		<div id="sitead_graph_bgcolor-element" class="form-element">
			<p class="description">'.$this->translate('Select the background color of the graphs showing ads and campaigns statistics. (Click on the rainbow below to choose your color.)').'</p>
			<input name="sitead_graph_bgcolor" id="sitead_graph_bgcolor" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitead.graph.bgcolor', '#ffffff') . ' type="text">
			<input name="myRainbow4" id="myRainbow4" link="true">
		</div>
	</div>
'
?>