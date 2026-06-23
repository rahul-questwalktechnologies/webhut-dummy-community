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
$cateDependencyArray = Engine_Api::_()->getDbTable('channelCategories', 'sitevideo')->getCatDependancyArray();
$subCateDependencyArray = Engine_Api::_()->getDbTable('channelCategories', 'sitevideo')->getSubCatDependancyArray();
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<!--WE ARE NOT USING STATIC BASE URL BECAUSE SOCIAL ENGINE ALSO NOT USE FOR THIS JS-->
<!--CHECK HERE Engine_View_Helper_TinyMce => protected function _renderScript()-->
<?php $this->tinyMCESEAO()->addJS(); ?>
<?php if (Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.channel.edit.url', 0)): ?>
    <script type="text/javascript">

        window.addEventListener('DOMContentLoaded', function(){
            var e4 = scriptJquery('#channel_url_msg-wrapper');
            scriptJquery('#channel_url_msg-wrapper').css('display', 'none');
            var channelurlcontainer = scriptJquery('#channel_url-element');
            var language = '<?php echo $this->string()->escapeJavascript($this->translate('Check Availability')) ?>';
            var newdiv = document.createElement('div');
            newdiv.id = 'url_varify';
            newdiv.innerHTML = "<a href='javascript:void(0);'  name='check_availability' id='check_availability' onclick='ChannelUrlBlur();return false;' class='check_availability_button'>" + language + "</a> <br />";
            scriptJquery(newdiv).insertBefore(channelurlcontainer[0].childNodes[2]);
        });

        function ChannelUrlBlur(channel_id) {
            if (scriptJquery('#channel_url_alert') == null) {
                var channelurlcontainer = scriptJquery('#channel_url-element');
                var newdiv = document.createElement('span');
                newdiv.id = 'channel_url_alert';
                newdiv.innerHTML = '<img src="' + en4.core.staticBaseUrl + 'application/modules/Sitevideo/externals/images/loading.gif" />';
                scriptJquery(newdiv).insertBefore(channelurlcontainer[0].childNodes[3]);
            }
            else {
                scriptJquery('#channel_url_alert')[0].innerHTML = '<img src="' + en4.core.staticBaseUrl + 'application/modules/Sitevideo/externals/images/loading.gif" />';
            }
            var channel_url = scriptJquery('#channel_url')[0].value;
            en4.core.request.send(scriptJquery.ajax({
                url: en4.core.baseUrl + 'sitevideo/index/channelurlvalidation',
                method: 'get',
                data: {
                    channel_url: channel_url, check_url: 1,
                    channel_id: channel_id,
                    format: 'html'
                },
                success: function (responseJSON) {
                    if (responseJSON.success == 0) {
                        scriptJquery('#channel_url_alert')[0].innerHTML = responseJSON.error_msg;
                        if (scriptJquery('#channel_url_alert').length) {
                            scriptJquery('#channel_url_alert')[0].innerHTML = responseJSON.error_msg;
                        }
                    }
                    else {
                        scriptJquery('#channel_url_alert')[0].innerHTML = responseJSON.success_msg;
                        if (scriptJquery('#channel_url_alert').length) {
                            scriptJquery('#channel_url_alert')[0].innerHTML = responseJSON.success_msg;
                        }
                    }
                }
            }));
        }

    </script>
<?php endif; ?>
<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array(
        //'topLevelId' => (int) @$this->topLevelId,
        //'topLevelValue' => (int) @$this->topLevelValue
))
?>

<?php include_once APPLICATION_PATH . '/application/modules/Sitevideo/views/scripts/_DashboardNavigation.tpl'; ?>
<div class="sitevideo_dashboard_content">

    <?php echo $this->partial('application/modules/Sitevideo/views/scripts/dashboard/header.tpl', array('channel' => $this->channel)); ?>
    <div class="sitevideo_video_form">
        <?php echo $this->form->render(); ?>
    </div>	
</div>

</div>

<script>
    var subcatid = '<?php echo $this->channel->subcategory_id; ?>';

    var cateDependencyArray = '<?php echo json_encode($cateDependencyArray); ?>';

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


    window.addEventListener('DOMContentLoaded', function(){
<?php if ($this->profileType): ?>
            scriptJquery('#<?php echo '0_0_' . $this->defaultProfileId ?>').val(<?php echo $this->profileType ?>);
            changeFields(document.getElementById('<?php echo '0_0_' . $this->defaultProfileId ?>'));
<?php endif; ?>
    });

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
                        scriptJquery('#<?php echo $elementGetName . "-" . $elementGetValue ?>')[0].checked = 1;
            <?php } elseif (!is_array($elementGetValue) && $elementGetType == 'Engine_Form_Element_Checkbox') { ?>
                        scriptJquery('#<?php echo $elementGetName ?>')[0].checked = <?php echo $elementGetValue ?>;
                <?php
            } elseif (is_array($elementGetValue) && ($elementGetType == 'Engine_Form_Element_MultiCheckbox' || $elementGetType == 'Fields_Form_Element_Ethnicity' || $elementGetType == 'Fields_Form_Element_LookingFor' || $elementGetType == 'Fields_Form_Element_PartnerGender')) {
                foreach ($elementGetValue as $key => $value) {
                    ?>
                            scriptJquery('#<?php echo $elementGetName . "-" . $value ?>')[0].checked = 1;
                    <?php
                }
            } elseif (is_array($elementGetValue) && $elementGetType == 'Engine_Form_Element_Multiselect') {
                foreach ($elementGetValue as $key => $value) {
                    $key_temp = array_search($value, array_keys($element->options));
                    if ($key !== FALSE) {
                        ?>
                                scriptJquery('#<?php echo $elementGetName ?>')[0].options['<?php echo $key_temp ?>'].selected = 1;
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
    };
<?php if (Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.tags.enabled', 1)): ?>
        en4.core.runonce.add(function ()
        {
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
                    url: '<?php echo $this->url(array('module' => 'seaocore', 'controller' => 'index', 'action' => 'tag-suggest', 'resourceType' => 'sitevideo_channel'), 'default', true) ?>',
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
<?php endif; ?>

    var getProfileType = function (category_id) {
        var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbtable('channelCategories', 'sitevideo')->getMapping(array('category_id', 'profile_type'))); ?>;
        for (i = 0; i < mapping.length; i++) {
            if (mapping[i].category_id == category_id)
                return mapping[i].profile_type;
        }
        return 0;
    };
    en4.core.runonce.add(function () {
        var defaultProfileId = '<?php echo '0_0_' . $this->defaultProfileId ?>' + '-wrapper';
        if ( scriptJquery( '#' + defaultProfileId ).length > 0 ) {
            scriptJquery( '#' + defaultProfileId ).css( 'display', 'none' );
        }
    });

    var subcategories = function (category_id, subcatid, subcatname, subsubcatid)
    {
        if (subcatid > 0) {
            changesubcategory(subcatid, subsubcatid);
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
            scriptJquery('#subcategory_backgroundimage')[0].innerHTML = '<div class="form-label"></div><div  class="form-element"><center><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitevideo/externals/images/loading.gif" /></center></div>';

        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper')[0].style.display = 'none';
        }
        if (scriptJquery('#subsubcategory_id-wrapper').length)
            scriptJquery('#subsubcategory_id-wrapper')[0].style.display = 'none';
        if (scriptJquery('#subsubcategory_id-label').length)
            scriptJquery('#subsubcategory_id-label')[0].style.display = 'none';
        var url = '<?php echo $this->url(array('action' => 'sub-category'), 'sitevideo_general', true); ?>';
        en4.core.request.send(scriptJquery.ajax({
            url: url,
            data: {
                format: 'json',
                category_id_temp: category_id,
                showAllCategories: 0
            },
            success: function (responseJSON) {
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
                        scriptJquery('#subcategory_id').val('<?php echo $this->channel->subcategory_id; ?>');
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

    var changesubcategory = function (subcatid, subsubcatid)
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
            scriptJquery('#subsubcategory_backgroundimage')[0].innerHTML = '<div class="form-label"></div><div  class="form-element"><center><img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitevideo/externals/images/loading.gif" /></center></div>';


        if (scriptJquery('#buttons-wrapper').length) {
            scriptJquery('#buttons-wrapper')[0].style.display = 'none';
        }
        var url = '<?php echo $this->url(array('action' => 'subsub-category'), 'sitevideo_general', true); ?>';
        var request = scriptJquery.ajax({
            url: url,
            data: {
                format: 'json',
                subcategory_id_temp: subcatid,
                showAllCategories: 0
            },
            success: function (responseJSON) {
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
                            scriptJquery('#subsubcategory_id')[0].value = '<?php echo $this->channel->subsubcategory_id; ?>';
                        }
                    }
                }
            }
        });
        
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

    var cat = '<?php echo $this->channel->category_id ?>';
    if (cat != '') {
        subcatid = '<?php echo $this->channel->subcategory_id; ?>';
        subsubcatid = '<?php echo $this->channel->subsubcategory_id; ?>';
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
</script>
