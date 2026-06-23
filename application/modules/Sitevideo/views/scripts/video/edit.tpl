<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array(
        //'topLevelId' => (int) @$this->topLevelId,
        //'topLevelValue' => (int) @$this->topLevelValue
))
?>
<?php 
$cateDependencyArray = Engine_Api::_()->getDbTable('videoCategories', 'sitevideo')->getCatDependancyArray();
$subCateDependencyArray = Engine_Api::_()->getDbTable('videoCategories', 'sitevideo')->getSubCatDependancyArray();
?>

<?php if ($this->parentTypeItem): ?>
    <div class="sitevideo_view_head">
        <?php echo $this->htmlLink($this->parentTypeItem->getHref(), $this->itemPhoto($this->parentTypeItem, 'thumb.icon', '', array('align' => 'left'))) ?>
        <h2>	
            <?php echo $this->parentTypeItem->__toString(); ?>	
            <?php echo $this->translate('&raquo; '); ?>
            <?php echo $this->htmlLink($this->parentTypeItem->getHref(array('tab' => $this->tab_selected_id)), $this->translate('Videos')) ?>
        </h2>
    </div>
<?php endif; ?>

<div class="generic_layout_container layout_middle">
	<div class="generic_layout_container">
		<?php echo $this->form->render($this); ?>
  </div>
</div>
  

<script type="text/javascript">
    var getProfileType = function (category_id) {
        var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbtable('videoCategories', 'sitevideo')->getMapping(array('category_id', 'profile_type'))); ?>;
        for (i = 0; i < mapping.length; i++) {
            if (mapping[i].category_id == category_id)
                return mapping[i].profile_type;
        }
        return 0;
    }
    en4.core.runonce.add(function () {
        var defaultProfileId = '<?php echo '0_0_' . $this->defaultProfileId ?>' + '-wrapper';
        if ( scriptJquery( '#' + defaultProfileId ).length > 0 ) {
            scriptJquery( '#' + defaultProfileId ).css( 'display', 'none' );
        }
    });
    
    
    var subcatid = '<?php echo $this->subcategory_id; ?>';

    var cateDependencyArray = '<?php echo json_encode($cateDependencyArray); ?>';
    window.addEventListener('DOMContentLoaded', function(){
<?php if ($this->profileType): ?>
            scriptJquery('#<?php echo '0_0_' . $this->defaultProfileId ?>')[0].value = <?php echo $this->profileType ?>;
            changeFields(scriptJquery('#<?php echo '0_0_' . $this->defaultProfileId ?>'));
<?php endif; ?>
    });
    var submitformajax = 0;
    var show_subcat = 1;
    var cateDependencyArray = new Array();
    var subCateDependencyArray = new Array();
    <?php foreach ($cateDependencyArray as $cat) : ?>
        cateDependencyArray.push(<?php echo $cat ?>);
    <?php endforeach; ?>
    <?php foreach ($subCateDependencyArray as $cat) : ?>
        subCateDependencyArray.push(<?php echo $cat ?>);
    <?php endforeach; ?>
  var subcategories = function(category_id, subcatid, subcatname, subsubcatid)
    {
        if (subcatid > 0) {
            changesubcategory(subcatid, subsubcatid);
        }
        if (!engine_in_array(cateDependencyArray, category_id)) {
            if (scriptJquery('#subcategory_id-wrapper').length)
                scriptJquery('#subcategory_id-wrapper')[0].style.display = 'none';
            if (scriptJquery('#subcategory_id-label').length)
                scriptJquery('#subcategory_id-label')[0].style.display = 'none';
            if (scriptJquery('#subsubcategory_id').length)
                scriptJquery('#subsubcategory_id')[0].style.display = 'none';
            if (scriptJquery('#subsubcategory_id-label').length)
                scriptJquery('#subsubcategory_id-label')[0].style.display = 'none';
            if (scriptJquery('#buttons-wrapper').length) {
                scriptJquery('#buttons-wrapper')[0].style.display = 'block';
            }
            return;
        }
        if (scriptJquery('#subsubcategory_backgroundimage').length)
            scriptJquery('#subcategory_backgroundimage')[0].style.display = 'block';
        if (scriptJquery('#subcategory_id').length)
            scriptJquery('#subcategory_id')[0].style.display = 'none';
        if (scriptJquery('#subsubcategory_id').length)
            scriptJquery('#subsubcategory_id')[0].style.display = 'none';
        if (scriptJquery('#subcategory_id-label').length)
            scriptJquery('#subcategory_id-label')[0].style.display = 'none';
        if (scriptJquery('#subcategory_backgroundimage').length)
            scriptJquery('#subcategory_backgroundimage')[0].innerHTML = '<div class="form-label"></div><div  class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitevideo/externals/images/loading.gif" /></center></div>';

        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper')[0].style.display = 'none';
        }
        if (scriptJquery('#subsubcategory_id-wrapper').length)
            scriptJquery('#subsubcategory_id-wrapper')[0].style.display = 'none';
        if (scriptJquery('#subsubcategory_id-label').length)
            scriptJquery('#subsubcategory_id-label')[0].style.display = 'none';
        var url = '<?php echo $this->url(array('action' => 'sub-category'), 'sitevideo_video_general', true); ?>';
        en4.core.request.send(scriptJquery.ajax({
            url: url,
            dataType: 'json',
            data: {
                format: 'json',
                category_id_temp: category_id,
                showAllCategories:0
            },
            success: function(responseJSON) {
                if (scriptJquery('#buttons-wrapper').length) {
                    scriptJquery('#buttons-wrapper')[0].style.display = 'block';
                }
                if (scriptJquery('#subcategory_backgroundimage').length)
                    scriptJquery('#subcategory_backgroundimage')[0].style.display = 'none';

                clear('subcategory_id');
                var subcatss = responseJSON.subcats;
                addOption(document.getElementById('subcategory_id'), " ", '0');
                for (i = 0; i < subcatss.length; i++) {
                    addOption(document.getElementById('subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
                    if (show_subcat == 0) {
                        if (scriptJquery('#subcategory_id').length)
                            scriptJquery('#subcategory_id')[0].disabled = 'disabled';
                        if (scriptJquery('#subsubcategory_id').length)
                            scriptJquery('#subsubcategory_id')[0].disabled = 'disabled';
                    }
                    if (scriptJquery('#subcategory_id').length) {
                        scriptJquery('#subcategory_id')[0].value = '<?php echo $this->video->subcategory_id; ?>';
                    }
                }

                if (category_id == 0) {
                    clear('subcategory_id');
                    if (scriptJquery('#subcategory_id').length)
                        scriptJquery('#subcategory_id')[0].style.display = 'none';
                    if (scriptJquery('#subcategory_id-label').length)
                        scriptJquery('#subcategory_id-label')[0].style.display = 'none';
                }
            }
        }), {
            "force": true
        });
    };
    function engine_in_array(ArrayofCategories, value) {
        for (var i = 0; i < ArrayofCategories.length; i++) {
            if (ArrayofCategories[i] == value) {
                return true;
            }
        }
        return false;
    }
    
    var changesubcategory = function(subcatid, subsubcatid)
    {
        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper')[0].style.display = 'none';
        }

        if (!engine_in_array(subCateDependencyArray, subcatid)) {
            if (scriptJquery('#subsubcategory_id-wrapper').length)
                scriptJquery('#subsubcategory_id-wrapper')[0].style.display = 'none';
            if (scriptJquery('#subsubcategory_id-label').length)
                scriptJquery('#subsubcategory_id-label')[0].style.display = 'none';
            if (scriptJquery('#buttons-wrapper').length) {
                scriptJquery('#buttons-wrapper')[0].style.display = 'block';
            }
            return;
        }
        if (scriptJquery('#subsubcategory_backgroundimage').length)
            scriptJquery('#subsubcategory_backgroundimage')[0].style.display = 'block';
        if (scriptJquery('#subsubcategory_id').length)
            scriptJquery('#subsubcategory_id')[0].style.display = 'none';
        if (scriptJquery('#subsubcategory_id-label').length)
            scriptJquery('#subsubcategory_id-label')[0].style.display = 'none';
        if (scriptJquery('#subsubcategory_backgroundimage').length)
            scriptJquery('#subsubcategory_backgroundimage')[0].innerHTML = '<div class="form-label"></div><div  class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitevideo/externals/images/loading.gif" /></center></div>';


        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper')[0].style.display = 'none';
        }
        var url = '<?php echo $this->url(array('action' => 'subsub-category'), 'sitevideo_video_general', true); ?>';
        var request = scriptJquery.ajax({
            url: url,
            data: {
                format: 'json',
                subcategory_id_temp: subcatid,
                showAllCategories:0
            },
            success: function(responseJSON) {
                if (scriptJquery('#buttons-wrapper').length) {
                    scriptJquery('#buttons-wrapper')[0].style.display = 'block';
                }
                if (scriptJquery('#subsubcategory_backgroundimage').length)
                    scriptJquery('#subsubcategory_backgroundimage')[0].style.display = 'none';

                clear('subsubcategory_id');
                var subsubcatss = responseJSON.subsubcats;
                if (scriptJquery('#subsubcategory_id').length) {
                    addSubOption(document.getElementById('subsubcategory_id'), " ", '0');
                    for (i = 0; i < subsubcatss.length; i++) {
                        addSubOption(document.getElementById('subsubcategory_id'), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
                        if (scriptJquery('#subsubcategory_id').length) {
                            scriptJquery('#subsubcategory_id')[0].value = '<?php echo $this->video->subsubcategory_id; ?>';
                        }
                    }
                }
            }
        });
        en4.core.request.send(request);
        
    };

    function clear(ddName)
    {
        if (document.getElementById(ddName)) {
            for (var i = (document.getElementById(ddName).options.length - 1); i >= 0; i--)
            {
                document.getElementById(ddName).options[ i ] = null;
            }
        }
    }
    function addOption(selectbox, text, value)
    {
        if (scriptJquery('#subcategory_id').length) {
            var optn = document.createElement("OPTION");
            optn.text = text;
            optn.value = value;

            if (optn.text != '' && optn.value != '') {
                if (scriptJquery('#subcategory_id').length)
                    scriptJquery('#subcategory_id')[0].style.display = 'block';
                if (scriptJquery('#subcategory_id-wrapper').length)
                    scriptJquery('#subcategory_id-wrapper')[0].style.display = 'block';
                if (scriptJquery('#subcategory_id-label').length)
                    scriptJquery('#subcategory_id-label')[0].style.display = 'block';
                selectbox.options.add(optn);
            } else {
                if (scriptJquery('#subcategory_id').length)
                    scriptJquery('#subcategory_id')[0].style.display = 'none';
                if (scriptJquery('#subcategory_id-wrapper').length)
                    scriptJquery('#subcategory_id-wrapper')[0].style.display = 'none';
                if (scriptJquery('#subcategory_id-label').length)
                    scriptJquery('#subcategory_id-label')[0].style.display = 'none';
                selectbox.options.add(optn);
            }
        }
    }

    var cat = '<?php echo $this->category_id ?>';
    if (cat != '') {
        subcatid = '<?php echo $this->subcategory_id; ?>';
        subsubcatid = '<?php echo $this->subsubcategory_id; ?>';
        var subcatname = '<?php echo $this->subcategory_name; ?>';
        subcategories(cat, subcatid, subcatname, subsubcatid);
    }
    function addSubOption(selectbox, text, value)
    {
        if (scriptJquery('#subsubcategory_id').length) {
            var optn = document.createElement("OPTION");
            optn.text = text;
            optn.value = value;
            if (optn.text != '' && optn.value != '') {
                if (scriptJquery('#subsubcategory_id').length)
                    scriptJquery('#subsubcategory_id')[0].style.display = 'block';
                if (scriptJquery('#subsubcategory_id-wrapper').length)
                    scriptJquery('#subsubcategory_id-wrapper')[0].style.display = 'block';
                if (scriptJquery('#subsubcategory_id-label').length)
                    scriptJquery('#subsubcategory_id-label')[0].style.display = 'block';
                selectbox.options.add(optn);
            } else {
                if (scriptJquery('#subsubcategory_id').length)
                    scriptJquery('#subsubcategory_id')[0].style.display = 'none';
                if (scriptJquery('#subsubcategory_id-wrapper').length)
                    scriptJquery('#subsubcategory_id-wrapper')[0].style.display = 'none';
                if (scriptJquery('#subsubcategory_id-label').length)
                    scriptJquery('#subsubcategory_id-label')[0].style.display = 'none';
                selectbox.options.add(optn);
            }
        }
    }
    
    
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
              document.getElementById('<?php echo $elementGetName . "-" . $elementGetValue ?>').checked = 1;
            <?php } elseif (!is_array($elementGetValue) && $elementGetType == 'Engine_Form_Element_Checkbox') { ?>
                document.getElementById('<?php echo $elementGetName ?>').checked = <?php echo $elementGetValue ?>;
                <?php
            } elseif (is_array($elementGetValue) && ($elementGetType == 'Engine_Form_Element_MultiCheckbox' || $elementGetType == 'Fields_Form_Element_Ethnicity' || $elementGetType == 'Fields_Form_Element_LookingFor' || $elementGetType == 'Fields_Form_Element_PartnerGender')) {
                foreach ($elementGetValue as $key => $value) {
                    ?>
                      document.getElementById('<?php echo $elementGetName . "-" . $value ?>').checked = 1;
                    <?php
                }
            } elseif (is_array($elementGetValue) && $elementGetType == 'Engine_Form_Element_Multiselect') {
                foreach ($elementGetValue as $key => $value) {
                    $key_temp = array_search($value, array_keys($element->options));
                    if ($key !== FALSE) {
                        ?>
                          document.getElementById('<?php echo $elementGetName ?>').options['<?php echo $key_temp ?>'].selected = 1;
                        <?php
                    }
                }
            } elseif (!is_array($elementGetValue) && ($elementGetType == 'Engine_Form_Element_Text' || $elementGetType == 'Engine_Form_Element_Textarea' || $elementGetType == 'Fields_Form_Element_AboutMe' || $elementGetType == 'Fields_Form_Element_Aim' || $elementGetType == 'Fields_Form_Element_City' || $elementGetType == 'Fields_Form_Element_Facebook' || $elementGetType == 'Fields_Form_Element_FirstName' || $elementGetType == 'Fields_Form_Element_Interests' || $elementGetType == 'Fields_Form_Element_LastName' || $elementGetType == 'Fields_Form_Element_Location' || $elementGetType == 'Fields_Form_Element_Twitter' || $elementGetType == 'Fields_Form_Element_Website' || $elementGetType == 'Fields_Form_Element_ZipCode')) {
                ?>
                        document.getElementById('<?php echo $elementGetName ?>').value = "<?php echo $this->string()->escapeJavascript($elementGetValue, false) ?>";
            <?php } elseif (!is_array($elementGetValue) && $elementGetType != 'Engine_Form_Element_Date' && $elementGetType != 'Fields_Form_Element_Birthdate' && $elementGetType != 'Engine_Form_Element_Heading') { ?>
                document.getElementById('<?php echo $elementGetName ?>').value = "<?php echo $this->string()->escapeJavascript($elementGetValue, false) ?>";
                <?php
            }
        }
    }
}
?>
    };
</script>


<style type="text/css">
    .sitevideo_view_head{
        padding-bottom:5px;
        overflow:auto;
        margin-bottom:10px;
    }
    .sitevideo_view_head h2{
        font-size: 17px;
        letter-spacing: normal;
        overflow: hidden;
        margin-bottom:3px;
    }
    .sitevideo_view_head > a{
        float:left;
    }
    .sitevideo_view_head img{
        float:left;
        margin-right:5px;
    }
</style>