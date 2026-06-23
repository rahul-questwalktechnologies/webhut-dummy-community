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
<?php $this->headScript()->appendFile($this->layout()->staticBaseUrl .'application/modules/Siteevent/externals/scripts/core.js'); ?>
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
            responseContainer: scriptJquery('.layout_siteevent_searchbox_siteevent')
        }
        en4.siteevent.ajaxTab.attachEvent('<?php echo $this->identity ?>', params);
    </script>
<?php endif; ?>

<?php $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent.css'); ?>

<?php if ($this->showContent): ?>
<div class="siteevent_form_quick_search">
    <?php echo $this->form->setAttrib('class', 'siteevent-search-box')->render($this) ?>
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

            var categoriesArray = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'siteevent')->getCategoriesDetails($this->categoriesLevel)); ?>;

            scriptJquery('#searchBox').find('#category_id').val(categoriesArray[category_id]);
            scriptJquery('#searchBox').find('#subcategory_id').val(categoriesArray[subcategory_id]);
            scriptJquery('#searchBox').find('#subsubcategory_id').val(categoriesArray[subsubcategory_id]);
            scriptJquery('#searchBox').find('#categoryname').val(categoriesArray[categoryname]);
            scriptJquery('#searchBox').find('#subcategoryname').val(categoriesArray[subcategoryname]);
            scriptJquery('#searchBox').find('#subsubcategoryname').val(categoriesArray[subsubcategoryname]);
        }

        scriptJquery('#searchBox').submit();
    }


    en4.core.runonce.add(function()
    {
        var item_count = 0;
        if(scriptJquery('#titleAjax').length) {

       var contentAutocomplete =scriptJquery('#titleAjax').selectize({

        maxItems: 1,
        valueField: 'label',
        labelField: 'label',
        searchField: 'label',
        create: true,
            render: {
            option: function(token, escape) {
                if (typeof token.label != 'undefined') {

                    var content = '';
                    var seeMoreText = '<?php echo $this->string()->escapeJavascript($this->translate('See more results for') . ' '); ?>';

                    if (token.siteevent_url != 'seeMoreLink') {

                            content = content + `
                       <li class="" siteevent_url= "${token.siteevent_url}" onMouseDown="javascript:getPageResults('${token.siteevent_url}')">
                       ${token.photo}
                       <div>
                       ${token.label}
                       </div>
                       <input type="hidden" value="${token}"/>
                       </li>
                        `;
                    }
                    if (token.siteevent_url == 'seeMoreLink') {
 
                          var titleAjax1 = scriptJquery('#titleAjax').val();
                          content = content +`<li id='stopevent'>
                          <div class="options-choices" onclick="javascript:Seemore()">${seeMoreText + '"' + titleAjax1 + '"'}</div></li>`;
            
                    }
                    return content;
                }
            }
       },
      markQueryValueCustom: function (str) {
            return (!this.options.markQuery || !this.queryValue) ? str
                    : str.replace(new RegExp('(' + ((this.options.filterSubset) ? '' : '^') + this.queryValue.escapeRegExp() + ')', (this.options.filterCase) ? '' : 'i'), '<b>$1</b>');
        },
        onShow: function () {
            scriptJquery('#'+'<?php echo $loadingImageId; ?>').attr('style','display:none');
        },
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('action' => 'get-search-events'), "siteevent_general", true) ?>',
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


        contentAutocomplete.on('onSelection', function(element, selected, value, input) {
            window.addEventListener('keyup', function(e) {
                if (e.key == 'enter') {
                    if (selected.retrieve('autocompleteChoice') != 'null') {
                        var url = selected.retrieve('autocompleteChoice').siteevent_url;
                        if (url == 'seeMoreLink') {
                            Seemore();
                        }
                        else {
                            window.location.href = url;
                        }
                    }
                }
            });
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

    function Seemore() {
        scriptJquery('#stopevent').off('click');
        var url = '<?php echo $this->url(array('action' => 'index'), "siteevent_general", true); ?>';
        window.location.href = url + "?titleAjax=" + encodeURIComponent(scriptJquery('#titleAjax').val());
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