<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: sections.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

if (empty($this->is_ajax)) : ?>
  <?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl'; ?>
  <div class="layout_middle">
    <?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/edit_tabs.tpl'; ?>
    <div class="sitestore_edit_content">
      <div class="sitestore_edit_header">
        <?php echo $this->htmlLink(Engine_Api::_()->sitestore()->getHref($this->sitestore->store_id, $this->sitestore->owner_id, $this->sitestore->getSlug()),$this->translate('VIEW_STORE')) ?>
        <h3><?php echo $this->translate('Dashboard: ').$this->sitestore->title; ?></h3>
      </div>
      <div id="show_tab_content">
<?php endif;

$baseurl = Zend_Controller_Front::getInstance()->getBaseUrl();
if (empty($this->view_product)):
  ?>
<?php if (empty($this->show_sections)): ?>
<div class="sitestore_manage_product">
  <h3 class="mbot5"><?php echo $this->translate("Store Sections") ?></h3>
  <p>
    <?php echo $this->translate("Store Sections help buyers to easily browse your store. Below, you can add and manage various Sections for this store. If you will take the mouse hover at the icon before the section name, then a small hand like cursor will appear and you can drag and drop the sections then to re-order them according to you and these will appear in the same order to users on your Store's Profile.") ?>  
  </p>
  <div class="sitestore_section_manage clr mtop10">
<?php
endif;

include APPLICATION_PATH . '/application/modules/Sitestoreproduct/views/scripts/_showSection.tpl';
endif;
if (engine_count($this->getProductsBySectionObj) && empty($this->show_sections)):
include APPLICATION_PATH . '/application/modules/Sitestoreproduct/views/scripts/_showProduct.tpl';
endif;
?>
<?php if (empty($this->show_sections)): ?>
  </div>
  </div>
<?php endif; ?>
<?php if (empty($this->is_ajax)) : ?>
      </div>
    </div>
  </div>
<?php endif; ?> 
<script type="text/javascript">  
  function deleteSection(sectionId){
    var show_delete_section_message = '';
    show_delete_section_message = '<?php echo $this->string()->escapeJavascript($this->translate("Are you sure you want to delete this section?")); ?>';
    if(confirm(show_delete_section_message)){
      scriptJquery('#show_tab_content').html('<div class="seaocore_content_loader"></div>');
      var request = scriptJquery.ajax({    
        url : '<?php echo $baseurl ?>'+'/sitestoreproduct/index/section-delete',
        method: 'get',
        data : {
          format : 'html',
          sectionId: sectionId,
          store_id: <?php echo $this->store_id; ?>,
          is_ajax: true,
        },    
        success : function(responseHTML) {
          scriptJquery('#show_tab_content').html(responseHTML);  
        }
      });  
    }
  }
  
  
  function showSectionProducts(sectionId){
    scriptJquery('#show_section_products').html('<div class="seaocore_content_loader"></div>');
    var request = scriptJquery.ajax({    
      url : '<?php echo $baseurl ?>'+'/sitestoreproduct/index/sections',
      method: 'get',
      data : {
        format : 'html',      
        view_product: 1,
        store_id: <?php echo $this->store_id; ?>,
        sections: sectionId,
        is_ajax: true,
      },    
      success : function(responseHTML) {
        scriptJquery('#show_section_products').html(responseHTML);  
      }
    });  
    request.send();
  }
  
  function createSection() 
  {
    var secarea = document.getElementById('sections');
    var newdiv = document.createElement('div');
    newdiv.id = 'sec_new';
    newdiv.className="sitestore_section_list";
    newdiv.innerHTML ='<div class="sections_name o_hiden"><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitestoreproduct/externals/images/drag.png" border="0" class="sitestore_subcat_handle handle handle_cat"><span id="sec_new_span"><input type="text" id="sec_new_input" maxlength="100" onBlur="saveSection(\'new\')" onkeypress="return noenter_sec(\'new\', event)"><span id="loading_image"></span></span></div>';
    secarea.appendChild(newdiv);
    var secinput = scriptJquery('#sec_new_input');
    secinput.focus();
  }
  
  // THIS FUNCTION RUNS THE APPROPRIATE SAVING ACTION
  function saveSection(sectionId)
  {
    var secInput = scriptJquery('#sec_' + sectionId + '_input');
  
    if(secInput.val() == "" && sectionId == "new") {
      refreshDiv();
    } else if(secInput.val() == "" && sectionId != "new") {
      deleteSection(sectionId);
    } else {
      var is_new_section = sectionId;
      if(sectionId == "new")
        is_new_section = 0;
       scriptJquery('#loading_image').html('<img class="pleft10" src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/loading.gif" />');
      var request = scriptJquery.ajax({    
        url : '<?php echo $baseurl ?>'+'/sitestoreproduct/index/sections',
        method: 'get',
        data : {
          format: 'html',
          store_id: '<?php echo $this->store_id; ?>',
          task:'save',
          sections: '<?php echo $this->sections_id ?>',
          section_title: secInput.val(),
          is_new_section: is_new_section,
          is_ajax: true,
        },    
        success : function(responseHTML) {
          scriptJquery('#show_tab_content').html(responseHTML);  
        }
      });  
      // request.send();
    }
  }

  // THIS FUNCTION PREVENTS THE ENTER KEY FROM SUBMITTING THE FORM
  function noenter_sec(secid, e) 
  { 
    if (window.event) keycode = window.event.keyCode;
    else if (e) keycode = e.which;
    if(keycode == 13) {
      var secinput = scriptJquery('#sec_'+secid+'_input'); 
      secinput.blur();
      return false;
    }
  }

  function editSection(secid,count)
  {
    var secspan = scriptJquery('#sec_'+secid+'_span'); 
    var sectitle = scriptJquery('#sec_'+secid+'_title');
    var replacedsectitle = sectitle.html().replace(/'/g, "&amp;#039;");
    var parsesectitle = replacedsectitle.replace(/"/g, "&amp;#039;");
    
    secspan.html('<input type="text" id="sec_'+secid+'_input" maxlength="100" onBlur="saveSection(\''+secid+'\')" onkeypress="return noenter_sec(\''+secid+'\', event)" >');
    secspan.html(secspan.html() + " [" + count + "] <span id ='loading_image'></span>");
    var secinput = scriptJquery('#sec_'+secid+'_input');
    secinput.value=sectitle.html();
    secinput.focus();			
  }
</script>  
