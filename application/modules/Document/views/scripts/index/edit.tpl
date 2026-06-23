<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
    en4.core.runonce.add(function() {

        if(document.getElementById('tags')) {
          var contentAutocomplete = scriptJquery('#tags').selectize({
            maxItems: 10,
            valueField: 'label',
            labelField: 'label',
            searchField: 'label',
            create: true,
            render: {
              option: function(item, escape) {
                if (typeof item.label != 'undefined') {
                  return `<div id=${item.id} class="autocompleter-choices1">
                    <span class="autocompleter-choice1">${item.label}</span>
                  </div>`;
                }
              }
            },
            load: function(query, callback) {
              if (!query.length) return callback();
              scriptJquery.ajax({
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
        }
      
        scriptJquery(contentAutocomplete).on('change', function(e) {
          document.getElementById('tags').value = this.value;
        });
      
    });


    function hidebutton() {
        if (document.getElementById('submit_button'))
            document.getElementById('submit_button').style.display = 'none';
        if (document.getElementById('loading_img'))
            document.getElementById('loading_img').style.display = 'block';
    }

    function showlightbox() {
        document.getElementById('light').style.display = 'block';
        document.getElementById('fade').style.display = 'block';
    }

  </script>

<?php if ($this->parentTypeItem): ?>
    <div class="document_view_head">
        <?php echo $this->htmlLink($this->parentTypeItem->getHref(), $this->itemPhoto($this->parentTypeItem, 'thumb.icon', '', array('align' => 'left'))) ?>
        <h2>    
            <?php echo $this->parentTypeItem->__toString(); ?>  
            <?php echo $this->translate('&raquo; '); ?>
            <?php echo $this->htmlLink($this->parentTypeItem->getHref(array('tab' => $this->tab_selected_id)), $this->translate('Documents')) ?>
        </h2>
    </div>
<?php endif; ?>

<?php echo $this->form->render($this) ?>

<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'seaocore', array(
        //      'topLevelId' => (int) @$this->topLevelId,
        //      'topLevelValue' => (int) @$this->topLevelValue
))
?>

<div id="light" class="document_uploading_white_content">
    <?php echo $this->translate('Uploading'); ?>
    <img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Document/externals/images/document-uploading.gif" class="doc_img" alt="" />
</div>

<div id="fade" class="document_uploading_black_overlay"></div>

<script type="text/javascript">

    var prefieldForm = function () {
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
                        scriptJquery('#<?php echo $elementGetName . "-" . $elementGetValue ?>').checked = 1;
            <?php } elseif (!is_array($elementGetValue) && $elementGetType == 'Engine_Form_Element_Checkbox') {
                ?>
                        scriptJquery('#<?php echo $elementGetName ?>').checked = <?php echo $elementGetValue ?>;
                <?php
            } elseif (is_array($elementGetValue) && ($elementGetType == 'Engine_Form_Element_MultiCheckbox' || $elementGetType == 'Fields_Form_Element_Ethnicity' || $elementGetType == 'Fields_Form_Element_LookingFor' || $elementGetType == Fields_Form_Element_PartnerGender)) {
                foreach ($elementGetValue as $key => $value) {
                    ?>
                            scriptJquery('#<?php echo $elementGetName . "-" . $value ?>').checked = 1;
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
                        document.getElementById('<?php echo $elementGetName ?>').value = "<?php echo $this->string()->escapeJavascript($elementGetValue, false) ?>";
            <?php } elseif (!is_array($elementGetValue) && $elementGetType != 'Engine_Form_Element_Date' && $elementGetType != 'Fields_Form_Element_Birthdate' && $elementGetType != 'Engine_Form_Element_Heading') {
                ?>
                        document.getElementById('<?php echo $elementGetName ?>').value = "<?php echo $this->string()->escapeJavascript($elementGetValue, false) ?>";
                <?php
            }
        }
    }
}
?>
    };

    window.addEventListener('DOMContentLoaded', function () {
        <?php if ($this->profileType): ?>
            document.getElementById('<?php echo '0_0_' . $this->defaultProfileId ?>').value = <?php echo $this->profileType ?>;
            changeFields(scriptJquery('#<?php echo '0_0_' . $this->defaultProfileId ?>'));
        <?php endif; ?>
        if (document.getElementById('subcategory_id-wrapper') && document.getElementById('subcategory_id').value == '') {
            document.getElementById('subcategory_id-wrapper').style.display = 'none';
        }
        // setTimeout(() => {
        //     document.getElementById('category_id').onchange();
        // }, 1000);
    });

    var getProfileType = function (category_id) {
        var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'document')->getMapping('profile_type')); ?>;
        for (i = 0; i < mapping.length; i++) {
            if (mapping[i].category_id == category_id)
                return mapping[i].profile_type;
        }
        return 0;
    }

    var defaultProfileId = '<?php echo '0_0_' . $this->defaultProfileId ?>' + '-wrapper';
    if (typeof (document.getElementById(defaultProfileId)) && typeof document.getElementById(defaultProfileId) != undefined) {
        scriptJquery( '#' + defaultProfileId).css('display', 'none');
    }

    if (scriptJquery('#subcategory_id-wrapper').length)
        scriptJquery('#subcategory_id-wrapper').css( 'display', 'block' );
    if (scriptJquery('#subcategory_id-label').length)
        scriptJquery('#subcategory_id-label').css( 'display', 'block' );
    if (scriptJquery('#subsubcategory_id-wrapper').length)
        scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'block' );
    if (scriptJquery('#subsubcategory_id-label').length)
        scriptJquery('#subsubcategory_id-label').css( 'display', 'block' );

    var subcatid = '<?php echo $this->document->subcategory_id; ?>';

    var show_subcat = 1;

    var subcategory = function (category_id, subcatid, subcatname, subsubcatid)
    {
        changesubcategory(subcatid, subsubcatid);

        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper').css( 'display', 'none' );
        }
        if (subcatid == '')
            if (scriptJquery('#subcategory_id-wrapper').length)
                scriptJquery('#subcategory_id-wrapper').css( 'display', 'block' );

        var url = '<?php echo $this->url(array('action' => 'sub-category'), 'document_general', true); ?>';
        en4.core.request.send(scriptJquery.ajax({
            url: url,
            data: {
                format: 'json',
                category_id_temp: category_id
            },
            success: function (responseJSON) {
                if (scriptJquery('#buttons-wrapper').length) {
                    scriptJquery('#buttons-wrapper').css( 'display', 'block' );
                }
                clear('subcategory_id');
                var subcatss = responseJSON.subcats;
                addOption(document.getElementById('subcategory_id'), " ", '0');
                for (i = 0; i < subcatss.length; i++) {
                    addOption(document.getElementById('subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
                    if (show_subcat == 0) {
                        if (scriptJquery('#subcategory_id').length)
                            scriptJquery('#subcategory_id').disabled = 'disabled';
                        if (scriptJquery('#subsubcategory_id').length)
                            scriptJquery('#subsubcategory_id').disabled = 'disabled';
                    }
                    if (scriptJquery('#subcategory_id').length) {
                        document.getElementById('subcategory_id').value = subcatid;
                    }
                }

                if (category_id == 0) {
                    clear('subcategory_id');
                    if (scriptJquery('#subcategory_id').length)
                        scriptJquery('#subcategory_id').css( 'display', 'none' );
                    if (scriptJquery('#subcategory_id-label').length)
                        scriptJquery('#subcategory_id-label').css( 'display', 'none' );
                }
            }
        }));


    };

    var changesubcategory = function (subcatid, subsubcatid)
    {
        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper').css( 'display', 'none' );
        }
        if (subsubcatid == '')
            if (scriptJquery('#subsubcategory_id-wrapper').length)
                scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'block' );
        var url = '<?php echo $this->url(array('action' => 'subsub-category'), 'document_general', true); ?>';
        var request = scriptJquery.ajax({
            url: url,
            data: {
                format: 'json',
                subcategory_id_temp: subcatid
            },
            success: function (responseJSON) {
                if (scriptJquery('#buttons-wrapper').length) {
                    scriptJquery('#buttons-wrapper').css( 'display', 'block' );
                }
                clear('subsubcategory_id');
                var subsubcatss = responseJSON.subsubcats;
                addSubOption(document.getElementById('subsubcategory_id'), " ", '0');
                for (i = 0; i < subsubcatss.length; i++) {
                    addSubOption(document.getElementById('subsubcategory_id'), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
                    if (scriptJquery('#subsubcategory_id').length) {
                        document.getElementById('subsubcategory_id').value = subsubcatid;
                    }
                }
            }
        });
        en4.core.request.send(request);
    };

    var cat = '<?php echo $this->document->category_id ?>';
    if (cat != '') {
        subsubcatid = '<?php echo $this->document->subsubcategory_id; ?>';
        var subcatname = '<?php echo $this->subcategory_name; ?>';
        subcategory(cat, subcatid, subcatname, subsubcatid);
    }

</script>

<style type="text/css">
    .document_view_head{
        padding-bottom:5px;
        overflow:auto;
        margin-bottom:10px;
    }
    .document_view_head h2{
        font-size: 17px;
        letter-spacing: normal;
        overflow: hidden;
        margin-bottom:3px;
    }
    .document_view_head > a{
        float:left;
    }
    .document_view_head img{
        float:left;
        margin-right:5px;
    }
</style>