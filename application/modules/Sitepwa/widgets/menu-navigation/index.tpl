<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepwa
 * @copyright  Copyright 2018-2019 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2018-11-20 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'externals/dropzone/css/dropzone.css')
                 ->appendStylesheet($this->layout()->staticBaseUrl . 'externals/dropzone/css/style.css');
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'externals/dropzone/js/dropzone.js');

$this->headTranslate( array( 'Remove', 'Click to remove this entry.', 'Upload failed', 'Upload Progress ({size})', '{name} already added.', 'An error occurred.', 'FAILED ( {name} ) : {error}', 'Reached Maximum File Uploads', 'Minimum Files Size Deceeded - {filename} ( {filesize} )', 'Maximum Files Size Exceeded - {filename} ( {filesize} )', 'Invalid File Type - %s (%s)', ) );
echo $this->navigation()
  ->menu()
  ->setContainer($this->navigation)
  ->setPartial(null)
  ->render();
?>
