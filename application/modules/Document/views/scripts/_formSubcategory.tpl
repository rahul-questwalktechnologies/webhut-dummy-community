<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formSubcategory.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$defaultProfileFieldId = Engine_Api::_()->getDbTable('metas', 'document')->defaultProfileId();
$defaultProfileFieldId = "0_0_$defaultProfileFieldId";
$document_id = Zend_Controller_Front::getInstance()->getRequest()->getParam('document_id', 0);
$profile_type = 0;
if (!empty($document_id)) {
    $document = Engine_Api::_()->getItem('document', $document_id);
    $profile_type = Engine_Api::_()->getDbTable('categories', 'document')->getProfileType(null, $document->category_id, 'profile_type');
}
?>

<?php
echo "
    <div id='subcategory_backgroundimage' class='form-wrapper'></div>
    <div id='subcategory_id-wrapper' class='form-wrapper' style='display:none;'>
        <div id='subcategory_id-label' class='form-label'>
            <label for='subcategory_id' class='optional'>" . $this->translate('Subcategory') . "</label>
        </div>
        <div id='subcategory_id-element' class='form-element'>
            <select name='subcategory_id' id='subcategory_id' onchange='changesubcategory(this.value);showFields(this.value, 2);'>
            </select>
        </div>
    </div>";
?>
<?php
echo "
    <div id='subsubcategory_backgroundimage' class='form-wrapper'> </div>
    <div id='subsubcategory_id-wrapper' class='form-wrapper' style='display:none;'>
        <div id='subsubcategory_id-label' class='form-label'>
            <label for='subsubcategory_id' class='optional'>" . $this->translate('3%s Level Category', "<sup>rd</sup>") . "</label>
        </div>
        <div id='subsubcategory_id-element' class='form-element'>
            <select name='subsubcategory_id' id='subsubcategory_id' onchange='showFields(this.value, 3);'>
            </select>
        </div>
    </div>";
?>
<script type="text/javascript">

    var sub = '';
    var subcatname = '';
    var show_subcat = 1;
<?php if (!empty($this->document->category_id)) : ?>
        show_subcat = 0;
<?php endif; ?>

    var subcategories = function (category_id, sub, subcatname)
    {
        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper').css( 'display', 'none' );
        }
        var url = '<?php echo $this->url(array('action' => 'sub-category'), 'document_general', true); ?>';

        scriptJquery('#subcategory_backgroundimage').css( 'display', 'block' );
        scriptJquery('#subcategory_id').css( 'display', 'none' );
        scriptJquery('#subsubcategory_id').css( 'display', 'none' );
        if (scriptJquery('#subcategory_id-label').length)
            scriptJquery('#subcategory_id-label').css( 'display', 'none' );
        scriptJquery('#subcategory_backgroundimage').html('<div class="form-label"></div><div class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl;?>application/modules/Seaocore/externals/images/core/loading.gif" alt="" /></div>');
        if (scriptJquery('#subsubcategory_id-label').length)
            scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );

        en4.core.request.send(scriptJquery.ajax({
            url: url,
            dataType: 'json',
            data: {
                format: 'json',
                category_id_temp: category_id
            },
            success: function (responseJSON) {
                if (scriptJquery('#buttons-wrapper').length) {
                    scriptJquery('#buttons-wrapper').css( 'display', 'block' );
                }
                scriptJquery('#subcategory_backgroundimage').css( 'display', 'none' );
                clear('subcategory_id');
                var subcatss = responseJSON.subcats;

                addOption(document.getElementById('subcategory_id'), " ", '0');
                for (i = 0; i < subcatss.length; i++) {
                    addOption(document.getElementById('subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
                    if (show_subcat == 0) {
                        document.getElementById('subcategory_id').disabled = 'disabled';
                        if (scriptJquery('#subsubcategory_id').length)
                            document.getElementById('subsubcategory_id').disabled = 'disabled';
                    }
                    document.getElementById('subcategory_id').value = sub;
                }

                if (category_id == 0) {
                    clear('subcategory_id');
                    scriptJquery('#subcategory_id').css( 'display', 'none' );
                    if (scriptJquery('#subcategory_id-label').length)
                        scriptJquery('#subcategory_id-label').css( 'display', 'none' );
                    if (scriptJquery('#subsubcategory_id-label').length)
                        scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
                }
            }
        }));
    };

    function clear(ddName)
    {
        for (var i = (document.getElementById(ddName).options.length - 1); i >= 0; i--)
        {
            document.getElementById(ddName).options[ i ] = null;
        }
    }

    function addOption(selectbox, text, value)
    {
        var optn = document.createElement("OPTION");
        optn.text = text;
        optn.value = value;

        if (optn.text != '' && optn.value != '') {
            scriptJquery('#subcategory_id').css( 'display', 'block' );
            if (scriptJquery('#subcategory_id-wrapper').length)
                scriptJquery('#subcategory_id-wrapper').css( 'display', 'block' );
            if (scriptJquery('#subcategory_id-label').length)
                scriptJquery('#subcategory_id-label').css( 'display', 'block' );
            selectbox.options.add(optn);
        } else {
            scriptJquery('#subcategory_id').css( 'display', 'none' );
            if (scriptJquery('#subcategory_id-wrapper').length)
                scriptJquery('#subcategory_id-wrapper').css( 'display', 'none' );
            if (scriptJquery('#subcategory_id-label').length)
                scriptJquery('#subcategory_id-label').css( 'display', 'none' );
            selectbox.options.add(optn);
        }
    }

    function addSubOption(selectbox, text, value)
    {
        var optn = document.createElement("OPTION");
        optn.text = text;
        optn.value = value;
        if (optn.text != '' && optn.value != '') {
            scriptJquery('#subsubcategory_id').css( 'display', 'block' );
            if (scriptJquery('#subsubcategory_id-wrapper').length)
                scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'block' );
            if (scriptJquery('#subsubcategory_id-label').length)
                scriptJquery('#subsubcategory_id-label').css( 'display', 'block' );
            selectbox.options.add(optn);
        } else {
            scriptJquery('#subsubcategory_id').css( 'display', 'none' );
            if (scriptJquery('#subsubcategory_id-wrapper').length)
                scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'none' );
            if (scriptJquery('#subsubcategory_id-label').length)
                scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
            selectbox.options.add(optn);
        }
    }

    var cat = '<?php echo $this->category_id ?>';
    if (cat != '') {
        sub = '<?php echo $this->subcategory_id; ?>';
        subcatname = '<?php echo $this->subcategory_name; ?>';
        subcategories(cat, sub, subcatname);
    }

    function changesubcategory(subcatid) {
        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper').css( 'display', 'none' );
        }
        var url = '<?php echo $this->url(array('action' => 'subsub-category'), 'document_general', true); ?>';
        scriptJquery('#subsubcategory_backgroundimage').css( 'display', 'block' );
        scriptJquery('#subsubcategory_id').css( 'display', 'none' );
        if (scriptJquery('#subsubcategory_id-label').length)
            scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
        scriptJquery('#subsubcategory_backgroundimage').html( '<div class="form-label"></div><div  class="form-element"><img src="<?php echo $this->layout()->staticBaseUrl;?>application/modules/Seaocore/externals/images/core/loading.gif" /></center></div>');
        en4.core.request.send(scriptJquery.ajax({
            url: url,
            dataType: 'json',
            data: {
                format: 'json',
                subcategory_id_temp: subcatid
            },
            success: function (responseJSON) {
                if (scriptJquery('#buttons-wrapper').length) {
                    scriptJquery('#buttons-wrapper').css( 'display', 'block' );
                }
                scriptJquery('#subsubcategory_backgroundimage').css( 'display', 'none' );
                clear('subsubcategory_id');
                var subsubcatss = responseJSON.subsubcats;

                addSubOption(document.getElementById('subsubcategory_id'), " ", '0');
                for (i = 0; i < subsubcatss.length; i++) {
                    addSubOption(document.getElementById('subsubcategory_id'), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
                }
            }
        }));
    }

    var defaultProfileFieldId = '<?php echo $defaultProfileFieldId; ?>';
    var actionType = '<?php echo $document_id; ?>';
    var profile_type = '<?php echo $profile_type ?>';
    var previous_mapped_level = 0;

    function showFields(cat_value, cat_level) {
        if (cat_level == 1 || (previous_mapped_level >= cat_level && previous_mapped_level != 1) || (profile_type == null || profile_type == '' || profile_type == 0)) {
            profile_type = getProfileType(cat_value);
            if (profile_type == 0) {
                profile_type = '';
            } else {
                previous_mapped_level = cat_level;
            }
            document.getElementById(defaultProfileFieldId).value = profile_type;
            changeFields(document.getElementById(defaultProfileFieldId));
        }

        if (actionType != 0) {
            prefieldForm();
        }
    }
</script>