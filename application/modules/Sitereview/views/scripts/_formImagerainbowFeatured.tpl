<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbowFeatured.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>
<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<?php  
	$listingtype_id = Zend_Controller_Front::getInstance()->getRequest()->getParam('listingtype_id', 1);
	$featured_color = '#30a7ff';
	if(!empty($listingtype_id)) {
    $listingType = Engine_Api::_()->getItem('sitereview_listingtype', $listingtype_id);
		$sponsored_color = $listingType->featured_color;
	}
?>

<script type="text/javascript">
  function hexcolorTonumbercolor(hexcolor) {
		var hexcolorAlphabets = "0123456789ABCDEF";
		var valueNumber = new Array(3);
		var j = 0;
		if(hexcolor.charAt(0) == "#")
		hexcolor = hexcolor.slice(1);
		hexcolor = hexcolor.toUpperCase();
		for(var i=0;i<6;i+=2) {
			valueNumber[j] = (hexcolorAlphabets.indexOf(hexcolor.charAt(i)) * 16) + hexcolorAlphabets.indexOf(hexcolor.charAt(i+1));
			j++;
		}
		return(valueNumber);
	}

	window.addEventListener('DOMContentLoaded', function() {
      scriptJquery('#myRainbow1').minicolors({
        format:'hex',
        defaultValue: "<?php echo $featured_color ?>",
        change: function(color) {
          scriptJquery('#featured_color').val(this.value);
        }
      });
		//showfeatured("<?php //echo $settings->getSetting('sitereview.feature.image',1)?>")
	});	
</script>

<?php
echo '
	<div id="featured_color-wrapper" class="form-wrapper">
		<div id="featured_color-label" class="form-label">
			<label for="featured_color" class="optional">
				'.$this->translate('Featured Label Color').'
			</label>
		</div>
		<div id="featured_color-element" class="form-element">
			<p class="description">'.$this->translate('Select the color of the "FEATURED" labels. (Click on the rainbow below to choose your color.)').'</p>
			<input name="featured_color" id="featured_color" value=' . $featured_color . ' type="text">
			<input name="myRainbow1" id="myRainbow1" link="true" type="image">
		</div>
	</div>
'
?>

<script type="text/javascript">
	function showfeatured(option) {
   scriptJquery('#featured_color-wrapper').css( 'display', 'none' );
   return; //Not Currently Used Show display none, Not remove this
		if(option == 1) {
			scriptJquery('#featured_color-wrapper').css( 'display', 'block' );
		}
		else {
			scriptJquery('#featured_color-wrapper').css( 'display', 'none' );
		}
	}
  
  window.addEventListener('DOMContentLoaded', function() {
    showfeatured('<?php echo $listingType->featured;?>');
  });    
</script>
