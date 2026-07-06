<?php
/**
 * SocialEngine
 *
 * @category   Application_Core
 * @package    Install
 * @copyright  Copyright 2006-2020 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: _managerMenu.tpl 9747 2012-07-26 02:08:08Z john $
 * @author     John
 */
?>
<style>
.packagemanager .navigation {
  width: 158px !important;
} 
</style>
<?php if( isset($this->layout()->mainNavigation) ): ?>
  <div class="tabs packagemanager">
    <?php
      echo $this->navigation()
        ->menu()
        ->setContainer($this->layout()->mainNavigation)
        ->render();
    ?>
  </div>
<?php endif; ?>
