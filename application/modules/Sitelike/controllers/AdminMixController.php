<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitelike
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: AdminMixController.php 6590 2010-11-04 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitelike_AdminMixController extends Core_Controller_Action_Admin {

  public function indexAction() {

    if ( !$this->_helper->requireUser()->isValid() )
      return ;

    //GET NAVIGATION
    $this->view->navigation = $navigation = Engine_Api::_()->getApi( 'menus' , 'core' )
            ->getNavigation( 'sitelike_admin_main' , array ( ) , 'sitelike_admin_mix_settings' ) ;

    $this->view->form = $form = new Sitelike_Form_Admin_Mix() ;

    if ( $this->getRequest()->isPost() && $form->isValid( $this->getRequest()->getPost() ) ) {
      $sitelike_admin_tabb = 'mixed_content_widgets' ;
      $like_serial_array = array ( ) ;
      $sitelike_serial_array = array ( ) ;
      $array = array();
      $table = Engine_Api::_()->getDbtable( 'mixsettings' , 'sitelike' );
      $tableName = $table->info('name');
      $coreTable = Engine_Api::_()->getDbtable('modules', 'core');
      $coreTableName = $coreTable->info('name');

      $select = $table->select()
                      ->setIntegrityCheck( false )
                      ->from($tableName, array ( 'resource_type' , 'module'))
                      ->join( $coreTableName , "$coreTableName . name = $tableName . module" ,array('enabled') )
                      ->where( $tableName . '.enabled = ?' , 1 )
                      ->where( $coreTableName . '.enabled = ?' , 1 );
      $fetchValues = $select->query()->fetchAll();
      $dataValues = array();
      foreach ($fetchValues as $keyValue => $fetchvalue) {
        array_push($dataValues, $fetchvalue['resource_type']);
      }

      $values = $form->getValues() ;

      foreach ($fetchValues as $keyValue => $fetchvalue) {
        $datavalue = $fetchvalue['resource_type'];
        if (!engine_in_array( $datavalue, $values['displayable'])) {
          $enable = 0;
          $formvalues[$datavalue] = $enable;
        } else {
          $enable = 1;
          $formvalues[$datavalue] = $enable;
        }    
      }

      $serial_array = array ( );
      foreach ( $formvalues as $key => $value ) {
        if ( $key == 'like_mix_wid' ) {
          Engine_Api::_()->getApi( 'settings' , 'core' )->setSetting( $key , $value );
        }
        else {
          Engine_Api::_()->getDbtable( 'mixsettings' , 'sitelike' )->setSetting( $key , $value );
        }
      }
      if (!empty($formvalues)) {
        $this->view->message = 1;
      }
    }
  }
}
?>