<?php 
 /**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoretheme
 * @copyright  Copyright 2019-2020 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: Controller.php 2019-07-09 15:11:20Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Sitecoretheme_Widget_FormBannerController extends Engine_Content_Widget_Abstract {

  public function indexAction() {
    $this->view->logo = $this->_getParam('logo', '');
    // $this->view->description = $this->_getParam('description', '');
    $this->view->imgPath = $this->_getParam('image', '');
    $this->view->gradientColor1 = $this->_getParam('gradient_color_first', '');
    $this->view->gradientColor2 = $this->_getParam('gradient_color_second', '');

    $request = Zend_Controller_Front::getInstance()->getRequest();
    
   // Check http request refferer, if it is from organization/project profile page then handle it [Shahabuddin]
    $this->view->title = '';
  


    if( isset($_REQUEST['given_redirect_url']) && !empty($_REQUEST['given_redirect_url']) && strstr($_REQUEST['given_redirect_url'], '64-') ) {
        $tempOldURL = $_REQUEST['given_redirect_url'];
        if( !empty($tempOldURL) ) {
            $tempString = str_replace('64-', '', $tempOldURL);
            $strName = base64_decode($tempString);
//            $strName = str_replace($tempOldURL, $tempNewURL, $_SERVER['HTTP_REFERER']);
        }
    }else if( isset($_REQUEST['return_url']) && !empty($_REQUEST['return_url']) && strstr($_REQUEST['return_url'], '64-') ) {
    
        $tempOldURL = $_REQUEST['return_url'];
        
       
        if( !empty($tempOldURL) ) {
            $tempString = str_replace('64-', '', $tempOldURL);
            $strName = base64_decode($tempString);

        }
    }else if( isset($_SERVER['REDIRECT_URL']) && !empty($_SERVER['REDIRECT_URL']) && strstr($_SERVER['REDIRECT_URL'], '64-') ) {
       $tempOldURL = strstr($_SERVER['REDIRECT_URL'], '64-');
       
        if( !empty($tempOldURL) ) {
            $tempString = str_replace('64-', '', $tempOldURL);
            $strName = base64_decode($tempString);

        }
    }
    else if( isset($_REQUEST['return_url']) && !empty($_REQUEST['return_url']) && strstr($_REQUEST['return_url'], 'project_id') ) {
    
        $strName = $_REQUEST['return_url'];
        
    }
   
  
    if(!strstr( $strName, 'organization') && !strstr( $strName, 'project')) {
        $strName = $_SERVER['HTTP_REFERER'];
    }
    
    if(strstr( $strName, 'return_url')){
        $tempOldURL = strstr( $strName, 'return_url');
        if( !empty($tempOldURL) ) {
            $tempString = str_replace('64-', '', $tempOldURL);
            $strName = base64_decode($tempString);
    }
    }

    if(isset($strName) && (strstr( $strName, 'organization') || strstr( $strName, 'project') )){
          
        $refferUrl = $strName;
        
        $organization = strstr($strName, 'organization');
        
        $project = strstr($strName, 'project');
         
        if(!empty($organization)){
              
                $page_id = Engine_Api::_()->sitepage()->getPageId(end(explode('/', $refferUrl)));
             
                if((int)$page_id){
                    $this->view->pageObj = Engine_Api::_()->getItem('sitepage_page', $page_id);
                    
                   // $this->view->title = $sitepage->title;
                }
                
            }elseif(!empty($project)){
                
                $project_uri = strstr( $project,'project_id');
                
                if($project_uri){
                    $project_info = explode('/', $project_uri);
                    $project_id = isset($project_info[1]) ? $project_info[1] : 0;

                }else{
                  $project_id = end(explode('/', $project));
                }
                
                
                if((int)$project_id)
                {
                   $this->view->pageObj = Engine_Api::_()->getItem('sitecrowdfunding_project', $project_id);
                    //$this->view->title = $project->title;
                }        
                
            }
         
    }
    
    $this->view->pageIdentity = join('-', array(
      $request->getModuleName(),
      $request->getControllerName(),
      $request->getActionName()
    ));
    $this->view->return_url = $request->getParam('return_url');
  }

}