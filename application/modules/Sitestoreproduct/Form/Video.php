<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Video.php 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitestoreproduct_Form_Video extends Engine_Form {

  public function init() {
    
    $sitestoreproduct = Engine_Api::_()->getItem('sitestoreproduct_product', Zend_Controller_Front::getInstance()->getRequest()->getParam('product_id', null));
    $view = Zend_Registry::isRegistered('Zend_View') ? Zend_Registry::get('Zend_View') : null;

    $this
            ->setTitle('Add New Video')
            ->setDescription("Add a new video for this product using the form below.")
            ->setAttrib('id', 'form-upload')
            ->setAttrib('name', 'video_create')
            ->setAttrib('enctype', 'multipart/form-data')
            ->setAction(Zend_Controller_Front::getInstance()->getRouter()->assemble(array()));

    $this->addElement('Text', 'title', array(
        'label' => 'Video Title',
        'maxlength' => '100',
        'allowEmpty' => false,
        'required' => true,
        'filters' => array(
            'StripTags',
            new Engine_Filter_Censor(),
            new Engine_Filter_StringLength(array('max' => '100')),
        )
    ));

    $this->addElement('Text', 'tags', array(
        'label' => 'Tags (Keywords)',
        'autocomplete' => 'off',
        'description' => 'Separate tags with commas.',
        'filters' => array(
             'StripTags',
            new Engine_Filter_Censor(),
        )
    ));
    $this->tags->getDecorator("Description")->setOption("placement", "append");

    $this->addElement('Textarea', 'description', array(
        'label' => 'Description',
        'filters' => array(
            'StripTags',
            new Engine_Filter_Censor(),
            new Engine_Filter_EnableLinks(),
        ),
    ));

    $this->addElement('Checkbox', 'search', array(
        'label' => "Show this video in search results",
        'value' => 1,
    ));

    $this->addElement('Select', 'type', array(
        'label' => 'Video Source',
        'multiOptions' => array('0' => ' '),
        'onchange' => "updateTextFields()",
    ));

    $video_options = Array();
    if (Engine_Api::_()->getApi('settings', 'core')->getSetting('video.youtube.apikey')) {
      $video_options[1] = "YouTube";
    }
    $video_options[2] = "Vimeo";

    $ffmpeg_path = Engine_Api::_()->getApi('settings', 'core')->sitestoreproduct_video_ffmpeg_path;
    if (!empty($ffmpeg_path)) {
      $video_options[3] = "My Computer";
    }
    $this->type->addMultiOptions($video_options);

    $this->addElement('Text', 'url', array(
        'label' => 'Video Link (URL)',
        'description' => 'Paste the web address of the video here.',
        'maxlength' => '50',
        'filters' => array(
             'StripTags',
            new Engine_Filter_Censor(),
        )
    ));
    $this->url->getDecorator("Description")->setOption("placement", "append");
    $i=9876;
    $this->addElement('Hidden', 'code', array(
        'order' => $i++,
    ));
    $this->addElement('Hidden', 'id', array(
        'order' => $i++,
    ));
    $this->addElement('Hidden', 'ignore', array(
        'order' => $i++,
    ));

    $data = array(
      'linkTitle' => 'Add Video',
      'linkClass' => 'buttonlink icon_video_new',
      'linkDescription' => 'Click "Add Video" to select a video from your computer. After you have selected video, click on Save Video at the bottom to begin uploading the file. Please wait while your video is being uploaded. When your upload is finished, your video will be processed - you will be notified when it is ready to be viewed.',
      'autostart' => false,
      'autosubmit' => true,
      'view' => 'list',
    );
    // $uploadUrl = $view->url(array('module' => 'sitestoreproduct', 'controller' => 'video', 'action' =>
    //       'upload-video', 'videoFile' => 'file', 'format' => 'json', 'default', true));
    $uploadUrl = Zend_Controller_Front::getInstance()->getRouter()->assemble(array()) . '?ul=1';
      $this->addElement('DropZoneDrogAndDrop', 'file', array(
        'uploadMultiple' => true,
        'url' =>  $uploadUrl,
        'fileType' => 'video',
        'formId' => 'form-upload',
        'viewScript' => array('upload/dropzone-upload-video.tpl', 'seaocore', array()),
        'dropzoneEleAccessVarableName' => 'dropzoneVideoFileEleAccessVar',
        'data' => array(
          'maxFiles' => 10,
          'autoProcessQueue' => false, // it will allow to upload files automatically
          'linkClass' => 'seaocore_icon_add',
        )
      ));

    $this->addElement('Button', 'upload', array(
        'label' => 'Save Video',
        'type' => 'submit',
    ));
    
  }

  public function clearAlbum() {
    $this->getElement('album')->setValue(0);
  }

  public function saveValues() {

    $set_cover = false;

    //GET VALUES FROM FORM
    $values = $this->getValues();

    $params = Array();
    if ((empty($values['owner_id']))) {
      $params['owner_id'] = Engine_Api::_()->user()->getViewer()->user_id;
    } else {
      $params['owner_id'] = $values['owner_id'];
      throw new Zend_Exception("Non-user album owners not yet implemented.");
    }

    if (($values['album'] == 0)) {
      $params['name'] = $values['name'];
      if (empty($params['name'])) {
        $params['name'] = "Untitled Album";
      }
      $params['description'] = $values['description'];
      $params['search'] = $values['search'];
      $album = Engine_Api::_()->getDbtable('albums', 'album')->createRow();
      $set_cover = True;
      $album->setFromArray($params);
      $album->save();
    } else {
      if (is_null($album)) {
        $album = Engine_Api::_()->getItem('album', $values['album']);
      }
    }

    //ADD ACTIVITY AND ATTACHMENTS
    $api = Engine_Api::_()->getDbtable('actions', 'activity');
    $action = $api->addActivity(Engine_Api::_()->user()->getViewer(), $album, 'album_photo_new', null, array('count' => engine_count($values['file'])));

    $count = 0;
    foreach ($values['file'] as $photo_id) {
      $photo = Engine_Api::_()->getItem("album_photo", $photo_id);
      if (!($photo instanceof Core_Model_Item_Abstract) || !$photo->getIdentity())
        continue;

      if ($set_cover) {
        $album->photo_id = $photo_id;
        $album->save();
        $set_cover = false;
      }

      $photo->collection_id = $album->album_id;
      $photo->save();

      if ($action instanceof Activity_Model_Action && $count < 8) {
        $api->attachActivity($action, $photo, Activity_Model_Action::ATTACH_MULTI);
      }
      $count++;
    }
    return $album;
  }

}
