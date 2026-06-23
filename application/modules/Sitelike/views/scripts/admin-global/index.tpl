<?php
 /**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitelike
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2010-11-04 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

if( !empty($this->isModsSupport) ):
	foreach( $this->isModsSupport as $modName ) {
		echo "<div class='tip'><span>" . $this->translate("Note: You do not have the latest version of the '%s'. Please upgrade it to the latest version to enable its integration with Likes Plugin and Widgets.", ucfirst($modName)) . "</span></div>";
	}
endif;
?>
<h2>
  <?php echo $this->translate('Likes Plugin & Widgets') ?>
</h2>
<?php if( engine_count($this->navigation) ): ?>
<div class='tabs'>
  <?php
    // Render the menu
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
  ?>
</div>
<?php endif; ?>
  <div class='settings'>
    <?php if($this->message): ?>
      <ul class="form-notices" >
        <li style="font-size:12px;">
          <?php $base_url = Zend_Controller_Front::getInstance()->getBaseUrl(); ?>
          <?php echo "Your settings have been saved successfully."; ?>
        </li>
      </ul>
    <?php endif; ?>
    <?php
      //RENDEDR THE FORM		
      echo $this->form->render($this);
    ?>
  </div>
