<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbowTax.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?> 
 <?php
$tax_color = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.graphtax.color', '#f705ff')
 ?>

<script type="text/javascript">

	window.addEventListener('DOMContentLoaded', function() {
	    scriptJquery('#myRainbowTax').minicolors({
	      format:'hex',
	      defaultValue:"<?php echo $tax_color ?>",
	      change: function() {
	        scriptJquery('#sitestoreproduct_graphtax_color').val(this.value);
	      }
	    });
	});	
</script>

<?php
echo '
	<div id="sitestoreproduct_graphtax_color-wrapper" class="form-wrapper">
		<div id="sitestoreproduct_graphtax_color-label" class="form-label">
			<label for="sitestoreproduct_graphtax_color" class="optional">
				'.$this->translate('Tax Line Color').'
			</label>
		</div>
		<div id="sitestoreproduct_graphtax_color-element" class="form-element">
			<p class="description">'.$this->translate('Select the color of the lines which are used to represent Tax in the graphs. (Click on the rainbow below to choose your color.)').'</p>
			<input name="sitestoreproduct_graphtax_color" id="sitestoreproduct_graphtax_color" value=' . $tax_color . ' type="text">
			<input name="myRainbowTax" id="myRainbowTax" link="true" type="image">
		</div>
	</div>
'
?>
