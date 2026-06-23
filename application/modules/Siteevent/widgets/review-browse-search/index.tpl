<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()
        ->prependStylesheet($baseUrl . 'application/modules/Seaocore/externals/styles/styles.css');
?>
<script type="text/javascript">
    //<![CDATA[
    window.addEventListener('DOMContentLoaded', function() {
        if (scriptJquery('#type').length)
            addReviewTypeOptions(scriptJquery('#type').val());
        scriptJquery('#order').on('change', function() {
            scriptJquery('#'+this).parent('form').submit();
        });
    });
    //]]>
    var addReviewTypeOptions = function(value) {
        if (!scriptJquery('#recommend-wrapper').length)
            return;
        if (value == 'user') {
            scriptJquery('#recommend-wrapper').attr('style','display:block');
        } else {
            scriptJquery('#recommend-wrapper').attr('style','display:none');
        }
    }
</script>

<?php
//if(empty($this->siteevent_post)){return;}
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array(
        //'topLevelId' => (int) @$this->topLevelId,
        //'topLevelValue' => (int) @$this->topLevelValue
))
?>

<script type="text/javascript">

    var profile_type = 0;
    var previous_mapped_level = 0;
    var siteevent_categories_slug = <?php echo json_encode($this->categories_slug); ?>;
    function showFields(cat_value, cat_level) {

        if (cat_level == 1 || (previous_mapped_level >= cat_level && previous_mapped_level != 1) || (profile_type == null || profile_type == '' || profile_type == 0)) {
            profile_type = getProfileType(cat_value);
            if (profile_type == 0) {
                profile_type = '';
            } else {
                previous_mapped_level = cat_level;
            }
            scriptJquery('#profile_type').val(profile_type);
            changeFields(scriptJquery('#profile_type'));
        }
    }

    var getProfileType = function(category_id) {
        var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'siteevent')->getMapping('profile_type_review')); ?>;
        for (i = 0; i < mapping.length; i++) {
            if (mapping[i].category_id == category_id)
                return mapping[i].profile_type_review;
        }
        return 0;
    }

    function addOptions(element_value, element_type, element_updated, domready) {

        var element = scriptJquery('#'+element_updated);
        if (domready == 0) {
            switch (element_type) {
                case 'cat_dependency':
                    scriptJquery('#subcategory_id' + '-wrapper').attr('style','display:none');
                    clear(scriptJquery('#subcategory_id'));
                    scriptJquery('#subcategory_id').val(0);
                    scriptJquery('#categoryname').val(siteevent_categories_slug[element_value]);

                case 'subcat_dependency':
                    scriptJquery('#subsubcategory_id' + '-wrapper').attr('style','display:none');
                    clear(scriptJquery('#subsubcategory_id'));
                    scriptJquery('#subsubcategory_id').val(0);
                    scriptJquery('#subsubcategoryname').val('');
                    if (element_type == 'subcat_dependency')
                        scriptJquery('#subcategoryname').val(siteevent_categories_slug[element_value]);
                    else
                        scriptJquery('#subcategoryname').val('');
            }
        }

        if (element_value <= 0)
            return;

        var url = '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'review', 'action' => 'categories'), "default", true); ?>';
        en4.core.request.send(scriptJquery.ajax({
            'url': url,
            'dataType':'json',
            'data': {
                'format': 'json',
                'element_value': element_value,
                'element_type': element_type
            },
            success: function(responseJSON) {
                var categories = responseJSON.categories;
                var option = document.createElement("OPTION");
                option.text = "";
                option.value = 0;
                element[0].options.add(option);
                for (i = 0; i < categories.length; i++) {
                    var option = document.createElement("OPTION");
                    option.text = categories[i]['category_name'];
                    option.value = categories[i]['category_id'];
                    element[0].options.add(option);
                    siteevent_categories_slug[categories[i]['category_id']] = categories[i]['category_slug'];
                }

                if (categories.length > 0)
                    scriptJquery('#'+element_updated + '-wrapper').attr('style','display:block');
                else
                    scriptJquery('#'+element_updated + '-wrapper').attr('style','display:none');

                if (domready == 1) {
                    var value = 0;
                    if (element_updated == 'category_id') {
                        value = search_category_id;
                    } else if (element_updated == 'subcategory_id') {
                        value = search_subcategory_id;
                    } else {
                        value = search_subsubcategory_id;
                    }
                    scriptJquery('#'+element_updated).val(value);
                }
            }

        }), {'force': true});
    }

    function clear(element)
    {
        for (var i = (element.options.length - 1); i >= 0; i--) {
            element[0].options[ i ] = null;
        }
    }

    var search_category_id, search_subcategory_id, search_subsubcategory_id;
    window.addEventListener('DOMContentLoaded', function() {

        search_category_id = '<?php echo isset($this->requestParams['category_id']) && $this->requestParams['category_id'] ? $this->requestParams['category_id'] : 0 ?>';

        if (search_category_id != 0) {
            search_subcategory_id = '<?php echo isset($this->requestParams['subcategory_id']) && $this->requestParams['subcategory_id'] ? $this->requestParams['subcategory_id'] : 0 ?>';

            addOptions(search_category_id, 'cat_dependency', 'subcategory_id', 1);

            if (search_subcategory_id != 0) {
                search_subsubcategory_id = '<?php echo isset($this->requestParams['subsubcategory_id']) && $this->requestParams['subsubcategory_id'] ? $this->requestParams['subsubcategory_id'] : 0 ?>';
                addOptions(search_subcategory_id, 'subcat_dependency', 'subsubcategory_id', 1);
            }
        }
    });
</script>
<div class="seaocore_searchform_criteria">
    <?php echo $this->searchForm->render($this) ?>
</div>