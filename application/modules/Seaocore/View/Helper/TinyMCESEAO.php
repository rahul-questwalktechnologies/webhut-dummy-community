<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Seaocore
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: GetContent.php 6590 2012-26-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
class Seaocore_View_Helper_TinyMCESEAO extends Zend_View_Helper_Abstract {

  /**
   * Assembles action string
   * 
   * @return string
   */
  protected $_version;

  public function tinyMCESEAO() {
    if (!$this->_version) {
      $coremodule = Engine_Api::_()->getDbtable('modules', 'core')->getModule('core');
      $this->_version = $coremodule->version;
    }
    return $this;
  }

  public function addJS($onlyPath = false) {
    #WE ARE NOT USING STATIC BASE URL BECAUSE SOCIAL ENGINE ALSO NOT USE FOR THIS JS
    #CHECK HERE Engine_View_Helper_TinyMce => protected function _renderScript()
    if (empty(Engine_Api::_()->seaocore()->checkVersion($this->_version, '4.7.0'))) {
      if ($onlyPath)
        return $this->view->baseUrl() . '/externals/tinymce/tiny_mce.js';
      $this->view->headScript()->appendFile($this->view->baseUrl() . '/externals/tinymce/tiny_mce.js');
    } else {
      if ($onlyPath)
        return $this->view->baseUrl() . '/externals/tinymce/tinymce.min.js';
      $this->view->headScript()->appendFile($this->view->baseUrl() . '/externals/tinymce/tinymce.min.js');
    }
  }

  public function render($params = array()) {
    if( Zend_Registry::isRegistered('Locale') ) {
      $locale = Zend_Registry::get('Locale');
      if( method_exists($locale, '__toString') ) {
        $locale = $locale->__toString();
      } else {
        $locale = (string) $locale;
      }
      $localeData = Zend_Locale_Data::getList($locale, 'layout');
      $directionality = ( @$localeData['characters'] == 'right-to-left' ? 'rtl' : 'ltr' );

      $params['language'] = $locale;
      $params['directionality'] = $directionality;
    }
    if( !isset($params['upload_url']) ) {
      $params['upload_url'] = '';
    }
    $getTheVersion = Engine_Api::_()->seaocore()->checkVersion($this->_version, '4.7.0');
    if (empty( $getTheVersion ) ) {
      return '
      if (typeof tinymce.editors[' . $params['element_id'] . '] == "object") {
        tinymce.editors[' . $params['element_id'] . '].destroy();
      }
      tinyMCE.init({
        mode: "exact",
        elements : ' . $params['element_id'] . ',
        forced_root_block: false,
        force_p_newlines: false,
        plugins: "directionality,preview,table,layer,style,xhtmlxtras,media,paste,spellchecker,iespell,fullscreen",
        theme: "advanced",
        theme_advanced_buttons1: "ltr,rtl,fullscreen,preview,code,|,cut,copy,paste,pastetext,pasteword,|,undo,redo,|, link,unlink,anchor,charmap,image,media,|,hr,removeformat,cleanup",
        theme_advanced_buttons2: "bold,italic,underline,strikethrough,|,bullist,numlist,|,outdent,indent,blockquote,|,justifyleft,justifycenter,justifyright,justifyfull,|,sub,sup,|,table",
        theme_advanced_buttons3: "formatselect,fontselect,fontsizeselect,|,forecolor,backcolor,|,spellchecker,iespell",
        theme_advanced_toolbar_align: "left",
        theme_advanced_toolbar_location: "top",
        element_format: "html",
        height: "225px",
        convert_urls: false,
        media_strict: false,
        language: "' . $params['language'] . '",
        directionality: "' . $params['directionality'] . '",
        images_upload_url: "' . $params['upload_url'] . '"
      });';
    } else {
       $uploadPlugin = '';
      $plugins = 'directionality,advlist,autolink,lists,link,image,charmap,print,preview,hr,anchor,'
        . 'pagebreak,searchreplace,wordcount,visualblocks,visualchars,code,fullscreen,insertdatetime,'
        . 'media,nonbreaking,save,table,directionality,emoticons,paste';
      if( !empty($params['upload_url']) ) {
        // $plugins .= ',jbimages';
        $uploadPlugin = 'jbimages,';
      }
      $getTheVersion = Engine_Api::_()->seaocore()->checkVersion($this->_version, '4.9.0');
      if( !empty( $getTheVersion ) ) {
        $plugins .= 'imagetools,autosave';
      }
      return '
      tinymce.init({
        selector: ' . $params['element_id'] . ',
        plugins: "table fullscreen media preview code image link lists autosave advlist searchreplace emoticons codesample autolink directionality visualblocks visualchars charmap pagebreak nonbreaking anchor insertdatetime wordcount accordion",
        theme: "silver",
        menubar: true,
        statusbar: true,
        toolbar1: "undo redo removeformat | searchreplace code media image link fullscreen preview emoticons codesample",
        toolbar2: "fontselect fontsizeselect bold italic underline strikethrough forecolor backcolor table | save print anchor ltr rtl | alignleft aligncenter alignright alignjustify | align bullist numlist | lineheight outdent indent blockquote",
        toolbar3: "",
        image_advtab: true,
        element_format: "html",
        autosave_ask_before_unload: false,
        autosave_retention: "300m",
        height: "400px",
        width: "600px",
        convert_urls: false,
        images_upload_url: "",
        disallowPlugins: "table,fullscreen,media,code,image,link,lists,advlist,searchreplace,emoticons,autolink,autosave,preview,directionality,visualblocks,visualchars,codesample,wordcount,accordion,charmap,pagebreak,nonbreaking,anchor,insertdatetime",
        browser_spellcheck: true,
        toolbar_mode: "wrap",
        promotion: false,
        branding: false,
        language: "en",
        directionality: "ltr",
        entity_encoding: "raw",
        add_unload_trigger: "0",
        remove_linebreaks: false

      });';
    }
  }

  public function renderUploadPhotoResult($params = array()) {
    $params['version'] = $this->_version;
    return $this->view->partial(
                    'tinymce/upload-photo.tpl', 'seaocore', $params);
  }

}