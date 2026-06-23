<?php

class Sitegifplayer_Form_Admin_Level extends Authorization_Form_Admin_Level_Abstract
{
  public function init()
  {

    parent::init();

    // My stuff
    $this
      ->setTitle('Member Level Settings')
      ->setDescription("These settings are applied on a per member level basis. Start by selecting the member level you want to modify, then adjust the settings for that level below.");

    if( !$this->isPublic() ) {

      $this->addElement('Radio', 'allow_gif_feed', array(
        'label' => 'Allow GIF Images in Status Box',
        'description' => "Do you want to allow users of this level to share GIF images via status box?",
        'multiOptions' => array(
          '1' => 'Yes',
          '0' => 'No',
        ),
        'value' => 1,
      ));
      $this->getElement('allow_gif_feed')->getDecorator('Description')->setOptions(array('placement' => 'PREPEND', 'escape' => false));
      if (Engine_Api::_()->getDbTable('modules', 'core')->isModuleEnabled('nestedcomment')) {
        $this->addElement('Radio', 'allow_gifcomment', array(
          'label' => 'Enable GIF Images in Comments',
          'description' => "Do you want users of this level to to share GIF images in their comments? For this Advanced Comments Plugin - Nested Comments, Replies, Voting & Attachments widget must be placed.",
          'multiOptions' => array(
            '1' => 'Yes',
            '0' => 'No',
          ),
          'value' => 1,
        ));
        $this->getElement('allow_gifcomment')->getDecorator('Description')->setOptions(array('placement' => 'PREPEND', 'escape' => false));
      }
    }
  }

}
