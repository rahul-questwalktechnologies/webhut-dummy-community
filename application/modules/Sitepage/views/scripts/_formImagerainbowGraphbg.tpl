<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formimagerainbowGraphbg.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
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
      defaultValue: document.getElementById('sitepage_graph_bgcolor').value,
      change: function(color) {
        scriptJquery('#'+'sitepage_graph_bgcolor').val(this.value);
      }
    });
      
  }); 
</script>

<?php
echo '<div id="sitepage_graph_bgcolor-wrapper" class="form-wrapper">
		<div id="sitepage_graph_bgcolor-label" class="form-label">
			<label for="sitepage_graph_bgcolor" class="optional">
				' . $this->translate('Graph Background Color') . '
			</label>
		</div>
		<div id="sitepage_graph_bgcolor-element" class="form-element">
			<p class="description">' . $this->translate('Select the color of the background of the graph showing Page Insights. (Click on the rainbow below to choose your color.)') . '</p>
			<input name="sitepage_graph_bgcolor" id="sitepage_graph_bgcolor" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.graph.bgcolor', '#ffffff') . ' type="text">
			<input name="myRainbow4" id="myRainbow4" link="true">
		</div>
	</div>'
?>
