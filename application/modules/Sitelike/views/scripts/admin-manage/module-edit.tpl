<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitelike
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: module-edit.tpl 6590 2010-11-04 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h2><?php echo $this->translate('Likes Plugin & Widgets') ?></h2>
<?php if( engine_count($this->navigation) ): ?>
<div class='tabs'>
  <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render(); ?>
</div>
<?php endif; ?>
	<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitelike', 'controller' => 'manage', 'action' => 'index'), $this->translate("Back to Manage Modules for Like"), array('class'=>'sitelike_icon_back buttonlink')) ?>
<br style="clear:both;" /><br />
	<div class='settings'>
	<?php		echo $this->form->render($this); ?>
	</div>
<style type="text/css">
.sitelike_icon_back{
	background-image: url(<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitelike/externals/images/back.png);
}
</style>