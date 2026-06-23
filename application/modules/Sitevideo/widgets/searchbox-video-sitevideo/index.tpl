<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl .'application/modules/Sitevideo/externals/scripts/core.js'); ?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl .'application/modules/Seaocore/externals/scripts/core.js'); ?>
<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>
<?php
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<?php if ($this->loaded_by_ajax): ?>
    <script type="text/javascript">
        var params = {
            requestParams:<?php echo json_encode($this->params) ?>,
            responseContainer: scriptJquery('.layout_sitevideo_searchbox_video_sitevideo')
        }
        en4.sitevideo.ajaxTab.attachEvent('<?php echo $this->identity ?>', params);
    </script>
<?php endif; ?>

<?php $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitevideo/externals/styles/style_sitevideo.css'); ?>

<?php if ($this->showContent): ?>
<div class="sitevideo_form_quick_search">
    <?php echo $this->form->setAttrib('class', 'sitevideo-video-search-box')->render($this); ?>
</div>	
<?php endif; ?>
<script type="text/javascript">

    var doSearching = function(searchboxcategory_id) {

        var categoryElementExist = <?php echo $this->categoryElementExist; ?>;
        var searchboxcategory_id = 0;
        if (categoryElementExist == 1) {
            searchboxcategory_id = scriptJquery('#ajaxcategory_id').val();
        }

        if (searchboxcategory_id != 0) {

            var categoriesArray = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('videoCategories', 'sitevideo')->getCategoriesDetails($this->categoriesLevel,1)); ?>;
            scriptJquery('#searchBoxVideo').find('#category_id').val(categoriesArray[searchboxcategory_id].category_id);
            scriptJquery('#searchBoxVideo').find('#subcategory_id').val( categoriesArray[searchboxcategory_id].subcategory_id);
            scriptJquery('#searchBoxVideo').find('#subsubcategory_id').val( categoriesArray[searchboxcategory_id].subsubcategory_id);
            scriptJquery('#searchBoxVideo').find('#categoryname').val( encodeURIComponent(categoriesArray[searchboxcategory_id].categoryname));
            scriptJquery('#searchBoxVideo').find('#subcategoryname').val( encodeURIComponent(categoriesArray[searchboxcategory_id].subcategoryname));
            scriptJquery('#searchBoxVideo').find('#subsubcategoryname').val( encodeURIComponent(categoriesArray[searchboxcategory_id].subsubcategoryname));
        }

        scriptJquery('#searchBoxVideo').submit();
    }


    en4.core.runonce.add(function()
    {
        if(document.getElementById('titleAjax')) {
            var contentAutocomplete = scriptJquery('#titleAjax').selectize({
                maxItems: 1,
                valueField: 'id',
                labelField: 'label',
                searchField: 'label',
                render: {
                  option: function(item, escape) {
                    if (item.id == 'stopevent') {
                      return `<div id=${item.id} class="autocompleter-choicess" sitevideo_url=${item.sitevideo_url} onclick="javascript:SeeMore(${item.label})">See More Results for ${item.label}</div>`;
                    }
                    if (typeof item.label != undefined) {
                      return `<div id=${item.id} sitevideo_url=${item.sitevideo_url} onclick="javascript:getPageResults('${item.sitevideo_url}')" class="autocompleter-choices1">
                        <span class="autocompleter-choice1">${item.label}</span>
                      </div>`;
                    }
                  }
                },
                load: function(query, callback) {
                  if (!query.length) return callback();
                  scriptJquery.ajax({
                    url: '<?php echo $this->url(array('action' => 'get-search-videos'), "sitevideo_video_general", true) ?>',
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

            scriptJquery(contentAutocomplete).on('change', function(e) { 
                let selected_element = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue())[0];
                let title = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue()).text();
                document.getElementById('titleAjax').value = title;
                if (selected_element) {
                    let ele = document.getElementById(selected_element.getAttribute('data-value'));
                    if(selected_element && ele) {
                        var url = ele.getAttribute('sitevideo_url');
                        if (url == 'seeMoreLink') {
                            SeeMore(title);
                        }
                        else {
                            window.location.href=url;
                        }
                    }
                }
            });
        }

        if (scriptJquery('#locationSearch').length) {
            var locationSearchField = <?php echo isset($_GET['locationSearch']) ? 1 : 0; ?>;

            locationAutoSuggest('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.countrycities'); ?>', 'locationSearch', '');

            if (!locationSearchField) {

                var params = {
                    'detactLocation': <?php echo $this->locationDetection; ?>,
                    'fieldName': 'locationSearch',
                    'noSendReq': 1,
                    'locationmilesFieldName': 'locationmilesSearch',
                    'locationmiles': <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationdefaultmiles', 1000); ?>,
                    'reloadPage': 1,
                };

                en4.seaocore.locationBased.startReq(params);
            }
        }
    });

    function SeeMore(title = null) {
        scriptJquery('#stopevent').off('click');
        var url = '<?php echo $this->url(array('action' => 'browse'), "sitevideo_video_general", true); ?>';
        if (title) {
            window.location.href = url + "?search=" + encodeURIComponent(title);  
        } else {
            window.location.href = url + "?search=" + encodeURIComponent(scriptJquery('#titleAjax').val());
        }
    }

    function getPageResults(url) {
        if (url != 'null') {
            if (url == 'seeMoreLink') {
                SeeMore();
            }
            else {
                window.location.href = url;
            }
        }
    }
</script>