<?php
/**
* SocialEngine
*
* @category   Application_Extensions
* @package    Travel
* @copyright  Copyright 2006-2020 Webligo Developments
* @license    https://socialengine.com/eula
* @version    $Id: index.tpl 9747 2016-12-08 02:08:08Z john $
* @author     John
*/
?>

<?php echo $this->partial('_navCategories.tpl', 'core', array('categories' => $this->categories, 'type' => 'travel'));
