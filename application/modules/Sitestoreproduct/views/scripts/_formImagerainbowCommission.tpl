<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbowCommission.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?> 

 <?php
$commission_color = Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestoreproduct.graphcommission.color', '#CD6839')
 ?>

<script type="text/javascript">

	window.addEventListener('DOMContentLoaded', function() {
	    scriptJquery('#myRainbowComissiom').minicolors({
	      format:'hex',
	      defaultValue:"<?php echo $commission_color ?>",
	      change: function() {
	        scriptJquery('#sitestoreproduct_graphcommission_color').val(this.value);
	      }
	    });
	});	
</script>

<?php
echo '
	<div id="sitestoreproduct_graphcommission_color-wrapper" class="form-wrapper">
		<div id="sitestoreproduct_graphcommission_color-label" class="form-label">
			<label for="sitestoreproduct_graphcommission_color" class="optional">
				'.$this->translate('Commission Line Color').'
			</label>
		</div>
		<div id="sitestoreproduct_graphcommission_color-element" class="form-element">
			<p class="description">'.$this->translate('Select the color of the lines which are used to represent Commission in the graphs. (Click on the rainbow below to choose your color.)').'</p>
			<input name="sitestoreproduct_graphcommission_color" id="sitestoreproduct_graphcommission_color" value=' . $commission_color . ' type="text">
			<input name="myRainbowComissiom" id="myRainbowComissiom" link="true" type="image">
		</div>
	</div>
'
?>
