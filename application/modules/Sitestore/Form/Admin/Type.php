<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Type.php 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitestore_Form_Admin_Type extends Engine_Form {

    public function init() {

        // Get list of Profile Types
        $db = Engine_Db_Table::getDefaultAdapter();
        $profile_type_result = $db->select('option_id, label')
                ->from('engine4_sitestore_store_fields_options')
                ->where('field_id = ?', 1)
                ->query()
                ->fetchAll();
        $profile_type_count = engine_count($profile_type_result);
        $profile_type_array = array('null' => 'No, Create Blank Profile Type');
        for ($i = 0; $i < $profile_type_count; $i++) {
            $profile_type_array[$profile_type_result[$i]['option_id']] = $profile_type_result[$i]['label'];
        }

        $this->setMethod('POST')
                ->setAttrib('class', 'global_form_smoothbox');

        // Add label
        $this->addElement('Text', 'label', array(
            'label' => 'Profile Type Label',
            'required' => true,
            'allowEmpty' => false,
        ));

        // Duplicate Existing
        $this->addElement('Select', 'duplicate', array(
            'label' => 'Duplicate Existing Profile Type?',
            'required' => true,
            'allowEmpty' => false,
            'multiOptions' => $profile_type_array,
        ));


        // Add submit
        $this->addElement('Button', 'submit', array(
            'label' => 'Add Profile Type',
            'type' => 'submit',
            'decorators' => array(
                'ViewHelper',
            ),
        ));

        // Add cancel
        $this->addElement('Cancel', 'cancel', array(
            'label' => 'cancel',
            'link' => true,
            'onclick' => 'parent.Smoothbox.close();',
            'prependText' => ' or ',
            'decorators' => array(
                'ViewHelper',
            ),
        ));

        $this->addDisplayGroup(array('submit', 'cancel'), 'buttons');
    }

}
