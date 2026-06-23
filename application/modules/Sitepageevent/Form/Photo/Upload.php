<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepageevent
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Upload.php 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitepageevent_Form_Photo_Upload extends Engine_Form {

  public function init() {
    
    $this
            ->setTitle('Add New Photos')
            ->setDescription('Choose photos on your computer to add to this event. (2MB maximum)')
            ->setAttrib('id', 'form-upload')
            ->setAttrib('class', 'global_form sitepageevent_form_upload')
            ->setAttrib('name', 'albums_create')
            ->setAttrib('enctype', 'multipart/form-data')
            ->setAction(Zend_Controller_Front::getInstance()->getRouter()->assemble(array()));

    $uploadUrl = Zend_Controller_Front::getInstance()->getRouter()->assemble(array()) . '?ul=1';
    $deleteUrl = $this->getView()->url(Array('module' => 'sitepageevent', 'controller' => 'photo', 'action' => 'remove'), 'default');
    $subject = Zend_Controller_Front::getInstance()->getRequest()->getParam('subject');
    $event_id = $subject ? Engine_Api::_()->getItemByGuid($subject)->getIdentity() : 0;
    $vars = array(
        'photoremove' => 1,
        'event_id' => $event_id,
    );
    
    $this->addElement('DropZoneDrogAndDrop', 'file', array(
      'uploadMultiple' => true,
      'url' =>  $uploadUrl,
      'deleteUrl' => $deleteUrl,
      'acceptedFiles' => 'image/*',
      'fileType' => 'image', // default stands for images only
      'formId' => $this->getAttrib('id'),
      'viewScript' => array('upload/dropzone-upload-photo.tpl', 'seaocore', array()),
      'dropzoneEleAccessVarableName' => 'dropzoneAlbumPhotoFileEleAccessVar',
      'data_attibutes' => array(
        'maxFiles' => 1,
        'linkClass' => 'seaocore_icon_add',
        'autoProcessQueue' => true, // it will allow to upload files automatically
        //'linkDescription' => '', // avoid any description now,
        'add_photo_button_link_id' => 'demo1-browse', // If there is external button to upload photo the element id of that button
        'submit_button' => 'submitForm'
      ),
    ));

    $this->addElement('Button', 'submit', array(
        'label' => 'Save Photos',
        'type' => 'submit',
    ));
  }

}

?>
