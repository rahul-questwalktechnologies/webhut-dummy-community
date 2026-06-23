<?php

class Sitegifplayer_Form_Admin_Gifphoto_Filter extends Engine_Form
{
  public function init()
  {

    $this->clearDecorators()
      ->addDecorator('FormElements')
      ->addDecorator('Form')
      ->addDecorator('HtmlTag', array('tag' => 'div', 'class' => 'search'))
      ->addDecorator('HtmlTag2', array('tag' => 'div', 'class' => 'clear'));
    $this->setAttribs(array('id' => 'filter_form', 'class' => 'global_form_box'))->setMethod('GET');

    $this->addElement('Text', 'search', array(
      'label' => 'Keyword',
      'decorators' => array(
        'ViewHelper',
        array('Label', array('tag' => null, 'placement' => 'PREPEND')),
        array('HtmlTag', array('tag' => 'div'))
      ),
    ));

    $this->addElement('Select', 'enabled', array(
      'label' => "Show In Box",
      'multiOptions' => array("" => 'Select', "1" => "Yes", "0" => "No"),
      'decorators' => array(
        'ViewHelper',
        array('Label', array('tag' => null, 'placement' => 'PREPEND')),
        array('HtmlTag', array('tag' => 'div'))
      ),
    ));
    $this->addElement('Select', 'show', array(
      'label' => "Order By",
      'multiOptions' => array("" => 'Select', "recent" => "Recently Uploaded", "popular" => "Popularity"),
      'decorators' => array(
        'ViewHelper',
        array('Label', array('tag' => null, 'placement' => 'PREPEND')),
        array('HtmlTag', array('tag' => 'div'))
      ),
    ));

    $this->addElement('Select', 'limit', array(
      'label' => "Images Per Page",
      'multiOptions' => array("" => 'Select', "10" => "10", "20" => "20", "30" => "30", "40" => "40", "50" => "50", "75" => "75", '100' => '100'),
      'value' => 20,
      'decorators' => array(
        'ViewHelper',
        array('Label', array('tag' => null, 'placement' => 'PREPEND')),
        array('HtmlTag', array('tag' => 'div'))
      ),
    ));

    $this->addElement('Button', 'filter', array(
      'label' => 'Search',
      'type' => 'submit',
      'ignore' => true,
      'decorators' => array(
        'ViewHelper',
        array('HtmlTag', array('tag' => 'div')),
      ),
    ));

    //Set default action without URL-specified params
    $params = array();
    foreach( array_keys($this->getValues()) as $key ) {
      $params[$key] = null;
    }
    $this->setAction(Zend_Controller_Front::getInstance()->getRouter()->assemble($params));
  }

}
