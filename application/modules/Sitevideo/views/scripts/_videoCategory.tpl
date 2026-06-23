<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _videoCategory.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<div class="form-wrapper" id="subcategory_id-wrapper" style='display:none;'>
    <div class="form-label" id="subcategory_id-label">
        <label class="optional" for="subcategory_id"><?php echo $this->translate('Sub-Category'); ?></label>
    </div>
    <div class="form-element" id="subcategory_id-element">
        <select id="subcategory_id" name="subcategory_id" onchange='addVideoOptions(this.value, "subcat_dependency", "subsubcategory_id", 0);
                setVideoHiddenValues("subcategory_id");'></select>
    </div>
</div>

<div class="form-wrapper" id="subsubcategory_id-wrapper" style='display:none;'>
    <div class="form-label" id="subsubcategory_id-label">
        <label class="optional" for="subsubcategory_id"><?php echo $this->translate('3%s Level Category', "<sup>rd</sup>") ?></label>
    </div>
    <div class="form-element" id="subsubcategory_id-element">
        <select id="subsubcategory_id" name="subsubcategory_id" onchange='setVideoHiddenValues("subsubcategory_id")' ></select>
    </div>
</div>

<script type="text/javascript">

    function setVideoHiddenValues(element_id) {
        scriptJquery('#hidden_video_' + element_id).val(scriptJquery('#'+element_id).val());
    }

    function addVideoOptions(element_value, element_type, element_updated, domready) {

        var element = scriptJquery('#'+element_updated);
        if (domready == 0) {
            switch (element_type) {
                case 'cat_dependency':
                    scriptJquery('#subcategory_id' + '-wrapper').css('display','none');
                    clear(document.getElementById('subcategory_id'));
                    scriptJquery('#subcategory_id').val(0);
                    scriptJquery('#hidden_video_subcategory_id').val(0);
                case 'subcat_dependency':
                    scriptJquery('#subsubcategory_id' + '-wrapper').css('display','none');
                    clear(document.getElementById('subsubcategory_id'));
                    scriptJquery('#subsubcategory_id').val(0);
                    scriptJquery('#hidden_video_subsubcategory_id').val(0);
            }
        }

        if (element_value <= 0)
            return;

        var url = '<?php echo $this->url(array('module' => 'sitevideo', 'controller' => 'video', 'action' => 'get-video-categories'), "default", true); ?>';
        en4.core.request.send(scriptJquery.ajax({
            url: url,
            data: {
                format: 'json',
                element_value: element_value,
                element_type: element_type
            },
            success: function(responseJSON) {
                var categories = responseJSON.categories;
                var option = document.createElement("OPTION");
                option.text = "";
                option.value = 0;
                element.options.add(option);
                for (i = 0; i < categories.length; i++) {
                    var option = document.createElement("OPTION");
                    option.text = categories[i]['category_name'];
                    option.value = categories[i]['category_id'];
                    element.options.add(option);
                }

                if (categories.length > 0)
                    scriptJquery('#'+element_updated + '-wrapper')[0].style.display = 'block';
                else
                    scriptJquery('#'+element_updated + '-wrapper').css('display','none');
                if (categories.length <= 0)
                    scriptJquery('#hidden_video_' + element_updated)[0].value = 0;
                if (domready == 1 && scriptJquery('#hidden_video_' + element_updated)[0].value) {
                    scriptJquery('#'+element_updated)[0].value = scriptJquery('#hidden_video_' + element_updated)[0].value;
                }
            }

        }), {'force': true});
    }

    function clear(element)
    {
        for (var i = (element.options.length - 1); i >= 0; i--) {
            element.options[ i ] = null;
        }
    }

    window.addEventListener('DOMContentLoaded', function(){
        if(scriptJquery('#hidden_video_category_id-wrapper')[0])
        scriptJquery('#hidden_video_category_id-wrapper').css('display','none');
    if(scriptJquery('#hidden_video_subcategory_id-wrapper')[0])
        scriptJquery('#hidden_video_subcategory_id-wrapper').css('display','none');
    if(scriptJquery('#hidden_video_subsubcategory_id-wrapper')[0])
        scriptJquery('#hidden_video_subsubcategory_id-wrapper').css('display','none');

        if (scriptJquery("#hidden_video_category_id").val()) {
            addVideoOptions(scriptJquery("#hidden_video_category_id").val(), 'cat_dependency', 'subcategory_id', 1);

            if (scriptJquery("#hidden_video_subcategory_id").val()) {
                addVideoOptions(scriptJquery("#hidden_video_subcategory_id").val(), 'subcat_dependency', 'subsubcategory_id', 1);
              //  scriptJquery('#subsubcategory_id')[0].value = scriptJquery("#hidden_video_subcategory_id")[0].value;
            }
            
             if (scriptJquery("#hidden_video_subsubcategory_id").val()) {
               // addVideoOptions(scriptJquery("#hidden_video_subsubcategory_id")[0].value, 'subcat_dependency', 'subsubcategory_id', 1);
              scriptJquery('#subsubcategory_id').val(scriptJquery("#hidden_video_subsubcategory_id").val());
            }
        }
    });
</script>