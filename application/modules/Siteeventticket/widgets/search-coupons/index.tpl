<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventticket
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<div class="seaocore_search_criteria">
    <?php echo $this->form->render($this); ?>
</div>

<script type="text/javascript">
    var siteevent_categories_slug = <?php echo json_encode($this->categories_slug); ?>;
    function addOptions(element_value, element_type, element_updated, domready) {

        var element = scriptJquery('#'+element_updated);
        if (domready == 0) {
            switch (element_type) {
                case 'cat_dependency':
                    scriptJquery('#subcategory_id' + '-wrapper').css('display','none');
                    clear(scriptJquery('#subcategory_id'));
                    scriptJquery('#subcategory_id').val(0);
                    scriptJquery('#categoryname').val(siteevent_categories_slug[element_value]);

                case 'subcat_dependency':
                    scriptJquery('#subsubcategory_id' + '-wrapper').css('display','none');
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

        var url = '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'review', 'action' => 'categories', 'showAllCategories' => 1), "default", true); ?>';
        en4.core.request.send(scriptJquery.ajax({
            'dataType': 'json',
            'url': url,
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
                element.options.add(option);
                for (i = 0; i < categories.length; i++) {
                    var option = document.createElement("OPTION");
                    option.text = categories[i]['category_name'];
                    option.value = categories[i]['category_id'];
                    element.options.add(option);
                    siteevent_categories_slug[categories[i]['category_id']] = categories[i]['category_slug'];
                }

                if (categories.length > 0)
                    scriptJquery('#'+element_updated + '-wrapper').css('display','inline-block');
                else
                    scriptJquery('#'+element_updated + '-wrapper').css('display','none');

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
            element.options[ i ] = null;
        }
    }

    var search_category_id, search_subcategory_id, search_subsubcategory_id;
    en4.core.runonce.add(function() {

         search_category_id = '<?php echo $this->category_id ?>';

         if (search_category_id != 0) {

             addOptions(search_category_id, 'cat_dependency', 'subcategory_id', 1);

             search_subcategory_id = '<?php echo $this->subcategory_id ?>';

             if (search_subcategory_id != 0) {
                 search_subsubcategory_id = '<?php echo $this->subsubcategory_id ?>';
                 addOptions(search_subcategory_id, 'subcat_dependency', 'subsubcategory_id', 1);
             }
         }
     });

    function show_subcat(cat_id)
    {
        if (scriptJquery('#subcat_' + cat_id).length) {
            if (scriptJquery('#subcat_' + cat_id).css('display') == 'block') {
                scriptJquery('#subcat_' + cat_id).css('display','none');
                scriptJquery('#img_' + cat_id).attr('src', '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Siteevent/externals/images/bullet-right.png');
            }
            else if (scriptJquery('#subcat_' + cat_id).css('display') == '') {
                scriptJquery('#subcat_' + cat_id).css('display','none');
                scriptJquery('#img_' + cat_id).attr('src', '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Siteevent/externals/images/bullet-right.png');
            }
            else {
                scriptJquery('#subcat_' + cat_id).css('display','block');
                scriptJquery('#img_' + cat_id).attr('src', '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Siteevent/externals/images/bullet-bottom.png');
            }
        }
    }

</script>
