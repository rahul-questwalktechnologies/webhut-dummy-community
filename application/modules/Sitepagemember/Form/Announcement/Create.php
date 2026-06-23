<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagemember
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Createanno.php 2013-03-18 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitepagemember_Form_Announcement_Create extends Engine_Form {

  public function init() {

    $this->setTitle('Post New Announcement')
            ->setDescription('Please compose a new announcement for your page below.');

    // Add title
    $this->addElement('Text', 'title', array(
        'label' => 'Title',
        'required' => true,
        'allowEmpty' => false,
        'filters' => array(
              new Engine_Filter_Censor(),
              'StripTags',
            ),
    ));

    if (Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepagemember.tinymceditor', 1)) {
      $upload_url = "";
      $page_id = Zend_Controller_Front::getInstance()->getRequest()->getParam('page_id', null);
      $sitepage = Engine_Api::_()->getItem('sitepage_page', $page_id);
      $isManageAdmin = Engine_Api::_()->sitepage()->isManageAdmin($sitepage, 'spcreate');
      if (!empty($isManageAdmin)) {
        $upload_url = Zend_Controller_Front::getInstance()->getRouter()->assemble(array('action' => "upload-photo", 'page_id' => $page_id, 'special' => 'announcements'), 'sitepage_dashboard', true);
      }
      // Overview
       $editorOptions = array(
            'html' => true,
            'image_advtab' => false,
            'toolbar1' => "ltr,rtl,undo,redo,removeformat,pastetext,|,code,link",
            'elements' => 'overview',
            'upload_url' => $upload_url,
            'forced_root_block' => false,
            'force_p_newlines' => false,
        );
      $this->addElement('TinyMce', 'body', array(
          'label' => 'Body',
          'required' => true,
          'allowEmpty' => false,
          'attribs' => array('rows' => 180, 'cols' => 350, 'style' => 'width:740px; max-width:740px;height:858px;'),
          'editorOptions' => $editorOptions,
          // Engine_Api::_()->seaocore()->tinymceEditorOptions($upload_url),
          'filters' => array(
              new Engine_Filter_Censor(),
              new Engine_Filter_Html(array('AllowedTags' => "strong, b, em, i, u, strike, sub, sup, p, div, pre, address, h1, h2, h3, h4, h5, h6, span, ol, li, ul, a, img, embed, br, hr, table, tr, td, iframe"))),
      ));
    } else {
      $this->addElement('Textarea', 'body', array(
          'label' => 'Body',
          'allowEmpty' => false,
          'required' => true,
          'filters' => array(
            'StripTags',
              new Engine_Filter_Censor(),
              new Engine_Filter_HtmlSpecialChars(),
              new Engine_Filter_EnableLinks(),
          ),
      ));
    }

    $date = (string) date('Y-m-d');

    $start_time = new Seaocore_Form_Element_DatepickerCalendarDateTime('startdate', array(
      'onSelectCustonCodeToExecute' => "scriptJquery('#expirydate-date').datepicker( 'option', 'minDate', date )"
    ));
    $start_time->setLabel("Start Date");
    $start_time->setValue($date . ' 00:00:00');
    $start_time->setDescription("Select an start date for this announcement.");
    $this->addElement($start_time);

    $end_time = new Seaocore_Form_Element_DatepickerCalendarDateTime('expirydate');
    $end_time->setLabel("Expiry Date");
    $end_time->setValue($date . ' 00:00:00');
    $end_time->setDescription("Select an expiry date for this announcement.");
    $this->addElement($end_time);

    $this->addElement('Checkbox', 'status', array(
        'description' => 'Activate Announcement',
        'label' => 'Yes, activate this announcement for my page.',
        'value' => 1,
    ));

    $this->addElement('Button', 'submit', array(
        'label' => 'Post Announcement',
        'ignore' => true,
        'decorators' => array('ViewHelper'),
        'type' => 'submit'
    ));

    $this->setAction(Zend_Controller_Front::getInstance()->getRouter()->assemble(array()))->setMethod('POST');
  }

}
