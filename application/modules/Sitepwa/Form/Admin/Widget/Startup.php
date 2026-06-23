<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepwa
 * @copyright  Copyright 2018-2019 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Startup.php 2018-11-20 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitepwa_Form_Admin_Widget_Startup extends Engine_Form {
  protected $_mode;

  public function getMode()
  {
    return $this->_mode;
  }

  public function setMode($mode)
  {
    $this->_mode = $mode;
    return $this;
  }

  public function init() {

    $this->setTitle('Choose startup image')
            ->setDescription('Shows your startup image or title. Images are uploaded via the <a href="admin/files" target="_blank">File Media Manager</a>');

    // Get available files
    $logoOptions = Engine_Api::_()->sitepwa()->getImages(array('0' => ''));
    asort($logoOptions);
    $logoOptions[0] = 'Default Image';
    $this->addElement('hidden', 'title', array(
       'order' => 900,
    ));
    $this->addElement('Select', 'image_type', array(
        'label' => 'Select Startup image type',
        'multiOptions' => array('full'=>'Full Page Image','logo'=>'Logo Image'),
            //'onchange' => 'javascript:hide_fields(this.value)'
        'value'=>'logo'
    ));
    $this->addElement('Select', 'logo', array(
        'label' => 'Select Startup image',
        'multiOptions' => $logoOptions,
            //'onchange' => 'javascript:hide_fields(this.value)'
    ));
  }

}