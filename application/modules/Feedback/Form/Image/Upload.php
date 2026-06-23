<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Feedback
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Upload.php 2010-07-08 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Feedback_Form_Image_Upload extends Engine_Form
{
  public function init()
  {	
    $this
      ->setTitle('Add pictures to your Feedback')
      ->setDescription('Choose pictures from your computer to add to this feedback. (2MB maximum)')
      ->setAttrib('id', 'form-upload')
      ->setAttrib('class', 'global_form feedback_form_upload')
      ->setAttrib('name', 'albums_create')
      ->setAttrib('enctype','multipart/form-data')
      ->setAction(Zend_Controller_Front::getInstance()->getRouter()->assemble(array()))
      ;

    $uploadUrl = Zend_Controller_Front::getInstance()->getRouter()->assemble(array()) . '?ul=1';
    $deleteUrl = $this->getView()->url(array('module'=>'feedback', 'controller' => 'image', 'action'=>'remove'), 'default');
    $feedback_id = Engine_Api::_()->core()->hasSubject('feedback') ? Engine_Api::_()->core()->getSubject()->getIdentity() : 0;
 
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
        'maxFiles' => $photoCount,
        'linkClass' => 'seaocore_icon_add',
        'autoProcessQueue' => true, // it will allow to upload files automatically
        //'linkDescription' => '', // avoid any description now,
        'add_photo_button_link_id' => 'demo1-browse', // If there is external button to upload photo the element id of that button
        'submit_button' => 'submitForm'
      ),
    ));

    // $this->addElement('Button', 'submitForm', array(
    //   'label' => 'Save pictures',
    //   'type' => 'submit',
    // ));
  }
}