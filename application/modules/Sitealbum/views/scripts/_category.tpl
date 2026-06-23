<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitealbum
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _category.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<div class="form-wrapper" id="subcategory_id-wrapper" style='display:none;'>
    <div class="form-label" id="subcategory_id-label">
        <label class="optional" for="subcategory_id"><?php echo $this->translate('Sub-Category'); ?></label>
    </div>
    <div class="form-element" id="subcategory_id-element">
        <select id="subcategory_id" name="subcategory_id" onchange='setHiddenValues("subcategory_id");'></select>
    </div>
</div>

<script type="text/javascript">

    function setHiddenValues(element_id) {
        scriptJquery('#hidden_' + element_id).val(scriptJquery('#'+element_id).val());
    }

    var subcategories = function (category_id, subcategory_id, domready)
    {
        if (domready == 0) {
            scriptJquery('#subcategory_id' + '-wrapper').css("display","none");
            clear('subcategory_id');
            scriptJquery('#subcategory_id').val(0);
            scriptJquery('#hidden_subcategory_id').val(0);
        }

        if (category_id <= 0)
            return;

        var url = '<?php echo $this->url(array('module' => 'sitealbum', 'controller' => 'index', 'action' => 'sub-category', 'showAllCategories' => $this->showAllCategories), "default", true); ?>';

        en4.core.request.send(scriptJquery.ajax({
            dataType:'json',
            url: url,
            data: {
                format: 'json',
                category_id_temp: category_id,
            },
            success: function (responseJSON) {
                clear('subcategory_id');
                var subcatss = responseJSON.subcats;

                addOption(scriptJquery('#subcategory_id'), " ", '0');
                for (i = 0; i < subcatss.length; i++) {
                    addOption(scriptJquery('#subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
                    scriptJquery('#subcategory_id').val(subcategory_id);
                }

                if (category_id == 0) {
                    clear('subcategory_id');
                    scriptJquery('#subcategory_id').css("display","none");
                    if (scriptJquery('#subcategory_id-label').length)
                        scriptJquery('#subcategory_id-label').css("display","none");
                }
            }
        }), {'force': true});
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
            scriptJquery('#subcategory_id').css("display","inline-block");
            if (scriptJquery('#subcategory_id-wrapper').length)
                scriptJquery('#subcategory_id-wrapper').css("display","inline-block");
            if (scriptJquery('#subcategory_id-label').length)
                scriptJquery('#subcategory_id-label').css("display","inline-block");
            selectbox[0].add(optn);
        } else {
            scriptJquery('#subcategory_id').css("display","none");
            if (scriptJquery('#subcategory_id-wrapper').length)
                scriptJquery('#subcategory_id-wrapper').css("display","none");
            if (scriptJquery('#subcategory_id-label').length)
                scriptJquery('#subcategory_id-label').css("display","none");
            selectbox[0].add(optn);
        }
    }

    window.addEventListener('DOMContentLoaded', function(){
        if (scriptJquery('#hidden_category_id-wrapper').length) {
            scriptJquery('#hidden_category_id-wrapper').css("display","none");
            if (scriptJquery('#hidden_subcategory_id-wrapper').length)
                scriptJquery('#hidden_subcategory_id-wrapper').css("display","none");

            if (scriptJquery("#hidden_category_id").val()) {
                subcategories(scriptJquery("#hidden_category_id").val(), scriptJquery("#hidden_subcategory_id").val(), 1);
            }
        }
    });

</script>
