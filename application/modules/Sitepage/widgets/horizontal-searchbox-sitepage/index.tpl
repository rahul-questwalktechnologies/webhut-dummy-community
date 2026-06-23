<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl .'application/modules/Sitepage/externals/scripts/core.js'); ?>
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
            responseContainer: scriptJquery('.layout_sitepage_horizontal_searchbox_sitepage')
        }
        en4.sitepage.ajaxTab.attachEvent('<?php echo $this->identity ?>', params);
    </script>
<?php endif; ?>

<?php $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitepage/externals/styles/style_sitepage.css'); ?>

<?php if ($this->showContent): ?>
<div class="sitepage_form_quick_search">
    <?php echo $this->form->setAttrib('class', 'sitepage-search-box')->render($this) ?>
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

            var categoriesArray = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'sitepage')->getCategoriesDetails($this->categoriesLevel)); ?>;

            scriptJquery('#searchBox').find('#category_id').val(categoriesArray[searchboxcategory_id].category_id);
            scriptJquery('#searchBox').find('#subcategory_id').val(categoriesArray[searchboxcategory_id].subcategory_id);
            scriptJquery('#searchBox').find('#subsubcategory_id').val(categoriesArray[searchboxcategory_id].subsubcategory_id);
            scriptJquery('#searchBox').find('#categoryname').val(encodeURIComponent(categoriesArray[searchboxcategory_id].categoryname));
            scriptJquery('#searchBox').find('#subcategoryname').val(encodeURIComponent(categoriesArray[searchboxcategory_id].subcategoryname));
            scriptJquery('#searchBox').find('#subsubcategoryname').val(encodeURIComponent(categoriesArray[searchboxcategory_id].subsubcategoryname));
        }

        scriptJquery('#searchBox').submit();
    }


    en4.core.runonce.add(function()
    {
        var item_count = 0;

        if(document.getElementById('titleAjax')) {
            var contentAutocomplete = scriptJquery('#titleAjax').selectize({
            maxItems: 1,
            valueField: 'id',
            labelField: 'label',
            searchField: 'label',
            render: {
              option: function(item, escape) {
                if (item.id == 'stopevent') {
                  return `<div id=${item.id} class="autocompleter-choicess" page_url=${item.page_url} onclick="javascript:Seemore()">See More Results for ${item.label}</div>`;
                }
                if (typeof item.label != undefined) {
                  return `<div id=${item.id} page_url=${item.page_url} class="autocompleter-choices1">
                    <span class="autocompleter-choice1">${item.photo}</span>
                    <span class="autocompleter-choice1">${item.label}</span>
                  </div>`;
                }
              }
            },
            load: function(query, callback) {
                if (!query.length) return callback();
                    scriptJquery.ajax({
                        url: "<?php echo $this->url(array('action' => 'get-search-pages'), "sitepage_general", true) ?>",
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
              let titleAjax = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue()).text();
              document.getElementById('titleAjax').value = titleAjax;
              let selected_element = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue())[0];
              if (selected_element) {
                let ele = document.getElementById(selected_element.getAttribute('data-value'));
                if(selected_element && ele) {
                  var url = ele.getAttribute('page_url');
                  if (url == 'seeMoreLink') {
                    Seemore();
                  }
                }
              }
            });
        }
  
        if (document.getElementById('locationSearch')) {
        var locationSearchField = <?php echo isset($_GET['locationSearch']) ? 1 : 0; ?>;
//        var autocomplete = new google.maps.places.Autocomplete(document.getElementById('locationSearch'));
//        google.maps.event.addListener(autocomplete, 'place_changed', function() {
//            var place = autocomplete.getPlace();
//            if (!place.geometry) {
//                return;
//            }
//
//            var myLocationDetails = {'latitude': place.geometry.location.lat(), 'longitude': place.geometry.location.lng(), 'location': document.getElementById('locationSearch').value, 'locationmiles': document.getElementById('locationmilesSearch').value};
//
//            en4.seaocore.locationBased.setLocationCookies(myLocationDetails);
//
//        });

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

    function Seemore() {
        scriptJquery('#stopevent').off('click');
        var url = '<?php echo $this->url(array('action' => 'index'), "sitepage_general", true); ?>';
        window.location.href = url + "?search=" + encodeURIComponent(document.getElementById('titleAjax').value);
    }

    function getPageResults(url) {
        if (url != 'null') {
            if (url == 'seeMoreLink') {
                Seemore();
            }
            else {
                window.location.href = url;
            }
        }
    }
</script>