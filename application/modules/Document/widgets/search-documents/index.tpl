<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$defaultProfileFieldId = Engine_Api::_()->getDbTable('metas', 'document')->defaultProfileId();
$defaultProfileFieldId = "0_0_$defaultProfileFieldId";
?>

<?php $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Document/externals/styles/style_document.css'); ?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl
        . 'application/modules/Seaocore/externals/styles/styles.css');
?>
<script type="text/javascript">

    var defaultProfileFieldId = '<?php echo $defaultProfileFieldId; ?>';

    var pageAction = function (page) {
        document.getElementById('page').value = page;
        scriptJquery('#filter_form').submit();
    }

    var searchDocuments = function () {

        var formElements = scriptJquery('#filter_form').find('li');
        formElements.each(function (i, el) {
            var field_style = el.style.display;
            if (field_style == 'none') {
                el.remove();
            }
        });

        document.getElementById('filter_form').submit();
    }

    en4.core.runonce.add(function () {
        scriptJquery('#filter_form input[type=text]').each(function (i, f) {
            if (f.value == '' && f.id.match(/\min$/)) {
                new OverText(f, {'textOverride': 'min', 'element': 'span'});
                //f.set('class', 'integer_field_unselected');
            }
            if (f.value == '' && f.id.match(/\max$/)) {
                new OverText(f, {'textOverride': 'max', 'element': 'span'});
                //f.set('class', 'integer_field_unselected');
            }
        });
    });
    window.addEventListener('onChangeFields', function () {
        var firstSep = scriptJquery('li.browse-separator-wrapper')[0];
        var lastSep;
        var nextEl = firstSep;
        var allHidden = true;
        do {
            nextEl = nextEl.nextAll()[0];
            if (nextEl.setAttribute('class') == 'browse-separator-wrapper') {
                lastSep = nextEl;
                nextEl = false;
            } else {
                allHidden = allHidden && (nextEl.style.display == 'none');
            }
        } while (nextEl);
        if (lastSep) {
            lastSep.style.display =  (allHidden ? 'none' : '');
        }
    });
</script>

<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array(
//         'topLevelId' => (int) @$this->topLevelId,
//         'topLevelValue' => (int) @$this->topLevelValue
))
?>

<?php if ($this->viewType == 'horizontal'): ?>
    <div class="seaocore_searchform_criteria_horizontal">
             <?php
              echo $this->form->render($this);
             ?>
    </div>
    <?php else: ?>
    <div class="seaocore_search_criteria">
       <?php echo $this->form->render($this) ?>
    </div>
<?php endif; ?>
<?php
$row = Engine_Api::_()->getDbTable('searchformsetting', 'seaocore')->getFieldsOptions('document', 'category_id');
if (!empty($row->display)):
    ?>

    <script type="text/javascript">

        window.addEventListener('DOMContentLoaded', function () {
    <?php if ($this->profileType): ?>
                document.getElementById('profile_type').value = <?php echo $this->profileType ?>;
                changeFields(document.getElementById('profile_type'));
    <?php endif; ?>
        });

        var getProfileType = function (category_id) {
            var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'document')->getMapping('profile_type')); ?>;
            for (i = 0; i < mapping.length; i++) {
                if (mapping[i].category_id == category_id)
                    return mapping[i].profile_type;
            }
            return 0;
        }

        var form;

        if (scriptJquery('#filter_form').length) {
            var form = document.getElementById('filter_form');
        } else if (scriptJquery('#filter_form_category').length) {
            var form = document.getElementById('filter_form_category');
        }

        var subcategories = function (category_id, sub, subcatname, subsubcat)
        {
           
            if(typeof form == 'undefined')
                return false;
           
            if (scriptJquery('#category_id').length && form.elements['category_id']) {
                form.elements['category_id'].value = '<?php echo $this->category_id ?>';
            }
            if (scriptJquery('#subcategory_id').length && form.elements['subcategory_id']) {
                form.elements['subcategory_id'].value = '<?php echo $this->subcategory_id ?>';
            }
            if (scriptJquery('#subsubcategory_id').length && form.elements['subsubcategory_id']) {
                form.elements['subsubcategory_id'].value = '<?php echo $this->subsubcategory_id ?>';
            }
            
            if (category_id != '' && form.elements['category_id']) {
                form.elements['category_id'].value = category_id;
            }
            
            if (category_id != 0) {
                if (sub == '')
                    subsubcat = 0;
                changesubcategory(sub, subsubcat);
            }

            var url = '<?php echo $this->url(array('action' => 'sub-category'), 'document_general', true); ?>';
            en4.core.request.send(scriptJquery.ajax({
                url: url,
                dataType: 'json',
                data: {
                    format: 'json',
                    category_id_temp: category_id
                },
                success: function (responseJSON) {
                    clear('subcategory_id');
                    var subcatss = responseJSON.subcats;
                    addOption(document.getElementById('subcategory_id'), " ", '0');
                    for (i = 0; i < subcatss.length; i++) {
                        addOption(document.getElementById('subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
                        document.getElementById('subcategory_id').value = sub;
                        form.elements['subcategory'].value = document.getElementById('subcategory_id').value;
                        form.elements['categoryname'].value = subcatss[i]['categoryname_temp'];
                        form.elements['category'].value = category_id;
                        form.elements['subcategory_id'].value = document.getElementById('subcategory_id').value;
                        if (form.elements['subsubcategory'])
                            form.elements['subsubcategory'].value = subsubcat;
                        if (form.elements['subsubcategory_id'])
                            form.elements['subsubcategory_id'].value = subsubcat;
                    }

                    if (subcatss.length == 0) {
                        form.elements['categoryname'].value = 0;
                    }

                    if (category_id == 0) {
                        clear('subcategory_id');
                        clear('subsubcategory_id');
                        scriptJquery('#subcategory_id').css( 'display', 'none' );
                        scriptJquery('#subcategory_id-label').css( 'display', 'none' );
                        scriptJquery('#subsubcategory_id').css( 'display', 'none' );
                        scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
                    }
                }
            }),{'force':true});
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
                scriptJquery('#subcategory_id').css( 'display', 'inline-block' );
                scriptJquery('#subcategory_id-label').css( 'display', 'inline-block' );
                selectbox.options.add(optn);
            } else {
                scriptJquery('#subcategory_id').css( 'display', 'none' );
                scriptJquery('#subcategory_id-label').css( 'display', 'none' );
                selectbox.options.add(optn);
            }
        }

        var changesubcategory = function (subcatid, subsubcat)
        {
            var url = '<?php echo $this->url(array('action' => 'subsub-category'), 'document_general', true); ?>';
            var request = scriptJquery.ajax({
                url: url,
                dataType: 'json',
                data: {
                    format: 'json',
                    subcategory_id_temp: subcatid
                },
                success: function (responseJSON) {
                    clear('subsubcategory_id');
                    var subsubcatss = responseJSON.subsubcats;
                    addSubOption(document.getElementById('subsubcategory_id'), " ", '0');
                    for (i = 0; i < subsubcatss.length; i++) {
                        addSubOption(document.getElementById('subsubcategory_id'), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
                        document.getElementById('subsubcategory_id').value = subsubcat;
                        if (form.elements[' subsubcategory_id'])
                            form.elements[' subsubcategory_id'].value = document.getElementById('subsubcategory_id').value;
                        if (form.elements[' subsubcategory'])
                            form.elements['subsubcategory'].value = document.getElementById('subsubcategory_id').value;
                        if (scriptJquery('#subsubcategory_id').length) {
                            document.getElementById('subsubcategory_id').value = subsubcat;
                        }
                    }

                    if (subcatid == 0) {
                        clear('subsubcategory_id');
                        if (scriptJquery('#subsubcategory_id-label').length)
                            scriptJquery('#subsubcategory_id-label').css( 'display', 'none' );
                    }
                }
            },{'force':true});
            en4.core.request.send(request);
        };

        function addSubOption(selectbox, text, value)
        {
            var optn = document.createElement("OPTION");
            optn.text = text;
            optn.value = value;
            if (optn.text != '' && optn.value != '') {
                scriptJquery('#subsubcategory_id').css( 'display', 'inline-block' );
                if (scriptJquery('#subsubcategory_id-wrapper').length)
                    scriptJquery('#subsubcategory_id-wrapper').css( 'display', 'inline-block' );
                if (scriptJquery('#subsubcategory_id-label').length)
                    scriptJquery('#subsubcategory_id-label').css( 'display', 'inline-block' );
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
            var sub = '<?php echo $this->subcategory_id; ?>';
            var subcatname = '<?php echo $this->subcategory_name; ?>';
            var subsubcat = '<?php echo $this->subsubcategory_id; ?>';
            subcategories(cat, sub, subcatname, subsubcat);
        }
        var profile_type = 0;
        var previous_mapped_level = 0;
        function showFields(cat_value, cat_level) {

            if (cat_level == 1 || (previous_mapped_level >= cat_level && previous_mapped_level != 1) || (profile_type == null || profile_type == '' || profile_type == 0)) {
                profile_type = getProfileType(cat_value);
                if (profile_type == 0) {
                    profile_type = '';
                } else {
                    previous_mapped_level = cat_level;
                }
                document.getElementById('profile_type').value = profile_type;
                changeFields(document.getElementById('profile_type'));
            }
        }
    </script>
<?php endif; ?>