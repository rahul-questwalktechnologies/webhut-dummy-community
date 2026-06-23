<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitemenu
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formimagerainbow1.tpl 2014-05-26 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

?>
<?php
$sitemenu_menu_link_color = '#ffffff' ;
?>

<?php  
  $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'externals/jscolor/jscolor.js');
?>
<?php
$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitemenu/externals/styles/mooRainbow.css');
?>	

<?php echo 
'<div id="sitemenu_menu_link_color-wrapper" class="form-wrapper">
		<div id="sitemenu_menu_link_color-label" class="form-label">
			<label for="sitemenu_menu_link_color" class="optional">Select Menu Link color</label>
		</div>
		<div id="sitemenu_menu_link_color-element" class="form-element">
			<input name="sitemenu_menu_link_color" id="sitemenu_menu_link_color" value="' .$sitemenu_menu_link_color. '" type="text" class= "SEcolor" >
		</div>
	</div>';

