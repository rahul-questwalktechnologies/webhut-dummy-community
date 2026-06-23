<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImageraionbowSponsored.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>

<?php  
	$listingtype_id = Zend_Controller_Front::getInstance()->getRequest()->getParam('listingtype_id', 1);
	$sponsored_color = '#FC0505';
	if(!empty($listingtype_id)) {
    $listingType = Engine_Api::_()->getItem('sitereview_listingtype', $listingtype_id);
		$sponsored_color = $listingType->sponsored_color;
	}
?>

<script type="text/javascript">
	window.addEventListener('DOMContentLoaded', function() { 
      scriptJquery('#myRainbow2').minicolors({
        format:'hex',
        defaultValue: "<?php echo $sponsored_color ?>",
        change: function(color) {
          scriptJquery('#sponsored_color').val(this.value);
        }
      });	
	});
</script>

<?php
echo '
	<div id="sponsored_color-wrapper" class="form-wrapper">
		<div id="sponsored_color-label" class="form-label">
			<label for="sponsored_color" class="optional">
				'. $this->translate('Sponsored Label Color').'
			</label>
		</div>
		<div id="sponsored_color-element" class="form-element">
			<p class="description">'.$this->translate('Select the color of the "SPONSORED" labels. (Click on the rainbow below to choose your color.)').'</p>
			<input name="sponsored_color" id="sponsored_color" value=' . $sponsored_color . ' type="text">
			<input name="myRainbow2" id="myRainbow2" link="true" type="image">
		</div>
	</div>
'
?>

<script type="text/javascript">
	function showsponsored(option) {
		if(option == 1) {
			scriptJquery('#sponsored_color-wrapper').css( 'display', 'block' );
		}
		else {
			scriptJquery('#sponsored_color-wrapper').css( 'display', 'none' );
		}
	}
  
  window.addEventListener('DOMContentLoaded', function() {
    showsponsored('<?php echo $listingType->sponsored;?>');
  });   
</script>
