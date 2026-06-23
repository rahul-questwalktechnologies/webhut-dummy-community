<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<?php $this->tinyMCESEAO()->addJS();?>

<script type="text/javascript">
  en4.core.runonce.add(function()
  {
    checkDraft();
    var contentAutocomplete =scriptJquery('#tags').selectize({
    maxItems: 10,
    valueField: 'label',
    labelField: 'label',
    searchField: 'label',
    create: true,
        render: {
        option: function(token, escape) {
                     var content = '';
                      content = content + `
                       <li class="selectize-search" >
                       ${token.photo}
                       <div>
                       ${token.label}
                       </div>
                       <input type="hidden" value="${token}"/>
                       </li>
                        `;
                    return content;
            }
       },
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          // url: '<?php echo $this->url(array('module' => 'seaocore', 'controller' => 'index', 'action' => 'tag-suggest', 'resourceType' => 'sitereview_listing'), 'default', true) ?>',
          url: '<?php echo $this->url(array('controller' => 'tag', 'action' => 'suggest'), 'default', true) ?>',
          data: { text: query },
          success: function (token) {
            callback(token);
          },
          error: function () {
            callback([]);
          }
        });
      }
    });
  });
  
  function checkDraft(){
    if(scriptJquery('#draft').length){
      if(scriptJquery('#draft').val()==1) {
        document.getElementById("search-wrapper").style.display="none";
        scriptJquery("#search").prop('checked', false);
        
        if(scriptJquery("#creation_date-wrapper").length) {
            document.getElementById("creation_date-wrapper").style.display="none";   
        }            
        
      } else{
        document.getElementById("search-wrapper").style.display="block";
        scriptJquery("#search").prop('checked', true);
        
        if(scriptJquery("#creation_date-wrapper").length) {
            document.getElementById("creation_date-wrapper").style.display="block";   
        }            
        
      }
    }
  }

  var updateTextFields = function(endsettings)
  {
    var endtime_element = document.getElementById("end_date-wrapper");
    endtime_element.style.display = "none";
    if (endsettings.value == 0)
    {
      endtime_element.style.display = "none";
      return;
    }

    if (endsettings.value == 1)
    {
      endtime_element.style.display = "block";
      return;
    }
  }
  en4.core.runonce.add(function(){
    var endtime_element = document.getElementById("end_date-wrapper");
    if('<?php echo $this->expiry_setting; ?>' !='1'){
      document.getElementById("end_date_enable-wrapper").style.display = "none";
      endtime_element.style.display = "none";
    }else{
      if(scriptJquery("#end_date_enable-1").is(':checked')){
        endtime_element.style.display = "block";
      }else{
        endtime_element.style.display = "none";
      }
    }
    if(scriptJquery('#end_date-date').length){
      // check end date and make it the same date if it's too
      cal_end_date.calendars[0].start = new Date( "<?php echo (string) date('Y-m-d').' 00:00:00'; ?>" );
      // redraw calendar
      cal_end_date.navigate(cal_end_date.calendars[0], 'm', 1);
      cal_end_date.navigate(cal_end_date.calendars[0], 'm', -1);
    }
  });
 
</script>

<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array(
        //'topLevelId' => (int) @$this->topLevelId,
        //'topLevelValue' => (int) @$this->topLevelValue
))
?>

<?php include_once APPLICATION_PATH . '/application/modules/Sitereview/views/scripts/_DashboardNavigation.tpl'; ?>
<div class="sr_dashboard_content">

	<?php echo $this->partial('application/modules/Sitereview/views/scripts/dashboard/header.tpl', array('sitereview'=>$this->sitereview));?>
	<div class="sr_create_list_form">
  	<?php echo $this->form->render(); ?>
  </div>	
</div>
</div>
<script type="text/javascript">
  
var category_edit = '<?php echo $this->category_edit ?>';  

var prefieldForm = function() {
<?php
  $defaultProfileId = "0_0_" . $this->defaultProfileId;
  foreach ($this->form->getSubForms() as $subForm) {
    foreach ($subForm->getElements() as $element) {

      $elementGetName = $element->getName();
      $elementGetValue = $element->getValue();
      $elementGetType = $element->getType();

      if ($elementGetName != $defaultProfileId && $elementGetName != '' && $elementGetName != null && $elementGetValue != '' && $elementGetValue != null) {

      if (!is_array($elementGetValue) && $elementGetType == 'Engine_Form_Element_Radio') {
        ?>
                        scriptJquery('#<?php echo $elementGetName . "-" . $elementGetValue ?>').prop('checked', 1); 
      <?php } elseif (!is_array($elementGetValue) && $elementGetType == 'Engine_Form_Element_Checkbox') { ?>
                        scriptJquery('#<?php echo $elementGetName ?>').prop('checked',  <?php echo $elementGetValue ?>);
          <?php
          } elseif (is_array($elementGetValue) && ($elementGetType == 'Engine_Form_Element_MultiCheckbox' || $elementGetType == 'Fields_Form_Element_Ethnicity' || $elementGetType == 'Fields_Form_Element_LookingFor' || $elementGetType == Fields_Form_Element_PartnerGender)) {
            foreach ($elementGetValue as $key => $value) {
              ?>
                                scriptJquery('#<?php echo $elementGetName . "-" . $value ?>').prop('checked', 1);
            <?php
            }
          } elseif (is_array($elementGetValue) && $elementGetType == 'Engine_Form_Element_Multiselect') {
            foreach ($elementGetValue as $key => $value) {
              $key_temp = array_search($value, array_keys($element->options));
              if ($key !== FALSE) {
                ?>
                                    scriptJquery('#<?php echo $elementGetName ?>').options['<?php echo $key_temp ?>'].selected = 1;
              <?php
              }
            }
          } elseif (!is_array($elementGetValue) && ($elementGetType == 'Engine_Form_Element_Text' || $elementGetType == 'Engine_Form_Element_Textarea' || $elementGetType == 'Fields_Form_Element_AboutMe' || $elementGetType == 'Fields_Form_Element_Aim' || $elementGetType == 'Fields_Form_Element_City' || $elementGetType == 'Fields_Form_Element_Facebook' || $elementGetType == 'Fields_Form_Element_FirstName' || $elementGetType == 'Fields_Form_Element_Interests' || $elementGetType == 'Fields_Form_Element_LastName' || $elementGetType == 'Fields_Form_Element_Location' || $elementGetType == 'Fields_Form_Element_Twitter' || $elementGetType == 'Fields_Form_Element_Website' || $elementGetType == 'Fields_Form_Element_ZipCode')) {
            ?>
                            scriptJquery('#<?php echo $elementGetName ?>').val("<?php echo $this->string()->escapeJavascript($elementGetValue, false) ?>");
          <?php } elseif (!is_array($elementGetValue) && $elementGetType != 'Engine_Form_Element_Date' && $elementGetType != 'Fields_Form_Element_Birthdate' && $elementGetType != 'Engine_Form_Element_Heading') { ?>
                            scriptJquery('#<?php echo $elementGetName ?>').val("<?php echo $this->string()->escapeJavascript($elementGetValue, false) ?>");
          <?php
          }
        }
      }
    }
?>
  }

    window.addEventListener('DOMContentLoaded', function() {
      <?php if ($this->profileType): ?>			
        scriptJquery('#<?php echo '0_0_' . $this->defaultProfileId ?>').val(<?php echo $this->profileType ?>);
        changeFields(scriptJquery('#<?php echo '0_0_' . $this->defaultProfileId ?>'));
      <?php endif; ?>
    });

    var getProfileType = function(category_id) { 

      var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'sitereview')->getMapping($this->listingtype_id, 'profile_type')); ?>;
      for(i = 0; i < mapping.length; i++) {
        if(mapping[i].category_id == category_id)
          return mapping[i].profile_type;
      }
      return 0;
    }

    var defaultProfileId = '<?php echo '0_0_' . $this->defaultProfileId ?>'+'-wrapper';
    if($type(scriptJquery( '#' + defaultProfileId)) && typeof scriptJquery( '#' + defaultProfileId) != 'undefined') {
      scriptJquery( '#' + defaultProfileId).css('display', 'none');
    }

    if(category_edit == 1) {
    if(scriptJquery('#subcategory_id-wrapper').length)
      scriptJquery('#subcategory_id-wrapper').css( 'display', 'block' );
    if(scriptJquery('#subcategory_id-label').length)
      scriptJquery('#subcategory_id-label').css( 'display', 'block' );
    if(scriptJquery('#subsubcategory_id-wrapper').length)
      scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'block' );
    if(scriptJquery('#subsubcategory_id-label').length)
      scriptJquery('#subsubcategory_id-label').css( 'display', 'block' );

    var subcatid = '<?php echo $this->sitereview->subcategory_id; ?>';

    var show_subcat = 1;

    var subcategory = function(category_id, subcatid, subcatname,subsubcatid)
    {
      changesubcategory(subcatid, subsubcatid);
      if(scriptJquery('#buttons-wrapper').length) {
        scriptJquery('#buttons-wrapper').css( 'display', 'none' );
      }
      if(subcatid == '')
        if(scriptJquery('#subcategory_id-wrapper').length)
          scriptJquery('#subcategory_id-wrapper').css( 'display', 'block' );

      var url = '<?php echo $this->url(array('action' => 'sub-category'), "sitereview_general_listtype_$this->listingtype_id", true); ?>';
      en4.core.request.send(scriptJquery.ajax({    
      dataType:'json',  	
        url : url,
        data : {
          format : 'json',
          category_id_temp : category_id
        },
        success : function(responseJSON) { 
          if(scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper').css( 'display', 'block' );
          }
          clear(document.getElementById('subcategory_id'));
          var  subcatss = responseJSON.subcats;
          addOption(document.getElementById('subcategory_id')," ", '0');
          for (i=0; i< subcatss.length; i++) {
            addOption(document.getElementById('subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
            if(show_subcat == 0) {
              if(scriptJquery('#subcategory_id').length)
                scriptJquery('#subcategory_id').attr('disabled','disabled');
              if(scriptJquery('#subsubcategory_id').length)
                scriptJquery('#subsubcategory_id').attr('disabled','disabled');
            }
            if(scriptJquery('#subcategory_id').length) {
              scriptJquery('#subcategory_id').val(subcatid);
            }
          }

          if(category_id == 0) {
            clear(document.getElementById('subcategory_id'));
            if(scriptJquery('#subcategory_id').length)
              scriptJquery('#subcategory_id').css( 'display', 'none' );
            if(scriptJquery('#subcategory_id-label').length)
              scriptJquery('#subcategory_id-label').css( 'display', 'none' );
          }
        }
      }), {
          "force":true
        });
    };

    var changesubcategory = function(subcatid, subsubcatid)
    {

      scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'none' );
      if(cateDependencyArray.indexOf(subcatid) == -1 || subsubcatid == 0)
        return;

      if(scriptJquery('#buttons-wrapper').length) {
        scriptJquery('#buttons-wrapper').css( 'display', 'none' );
      }
      scriptJquery('#subsubcategory_backgroundimage').html( '<div class="form-label"></div><div  class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl ; ?>application/modules/Seaocore/externals/images/core/loading.gif" /></center></div>');

      scriptJquery('#subsubcategory_backgroundimage').css( 'display', 'block' );
      if(subsubcatid == '') {
        if(scriptJquery('#subsubcategory_id-wrapper').length)
          scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'none' );
      }
      var url = '<?php echo $this->url(array('action' => 'subsub-category'), "sitereview_general_listtype_$this->listingtype_id", true); ?>';
      var request = scriptJquery.ajax({
        dataType:'json',
        url : url,
        data : {
          format : 'json',
          subcategory_id_temp : subcatid
        },
        success : function(responseJSON) {
          scriptJquery('#subsubcategory_backgroundimage').css( 'display', 'none' );
          if(scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper').css( 'display', 'block' );
          }
          clear(document.getElementById('subsubcategory_id'));
          var  subsubcatss = responseJSON.subsubcats;          
          addSubOption(scriptJquery('#subsubcategory_id')," ", '0');
          for (i=0; i< subsubcatss.length; i++) {

            addSubOption(scriptJquery('#subsubcategory_id'), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
            if(scriptJquery('#subsubcategory_id').length) {
              scriptJquery('#subsubcategory_id').val(subsubcatid);
            }
          }
        }
      });
      // request.send();
    };

    var cat = '<?php echo $this->sitereview->category_id ?>';
    if(cat != '') {
      subsubcatid = '<?php echo $this->sitereview->subsubcategory_id; ?>';
      var subcatname = '<?php echo $this->subcategory_name; ?>';			 
      subcategory(cat, subcatid, subcatname,subsubcatid);
    }
  }
  
  var show_editor = '<?php echo $this->show_editor;?>';
  if(scriptJquery('#body-wrapper').length && show_editor == 1) {
		<?php
  echo $this->tinyMCESEAO()->render(array('element_id'=>'"body"',
      'language' => $this->language,
      'upload_url' => $this->upload_url,
      'directionality' => $this->directionality));
  ?>
	}
</script>