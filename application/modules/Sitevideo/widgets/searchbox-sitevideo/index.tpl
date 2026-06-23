<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()->prependStylesheet($baseUrl . 'application/modules/Sitevideo/externals/styles/style_sitevideo.css');
?>
<div class="sitevideo_form_quick_search">
    <?php echo $this->form->setAttrib('class', 'sitevideo-search-box')->render($this) ?>
</div>	

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<?php
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<script type="text/javascript">

    var doSearching = function (searchboxcategory_id) {
      var categoryElementExist = <?php echo $this->categoryElementExist; ?>;
      var searchboxcategory_id = 0;
      if (categoryElementExist == 1) {
          searchboxcategory_id = scriptJquery('#ajaxcategory_id').val();
      }

      if (searchboxcategory_id != 0) {

        var categoriesArray = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbtable('channelCategories', 'sitevideo')->getCategories()); ?>;
        
        Object.entries(categoriesArray).forEach(([key, value]) => {
          if (value.category_id == searchboxcategory_id) {
            categoriesArray = value;
            return value;
          }
        });

        scriptJquery('#searchBox').find('#category_id')[0].value = '';
        if (categoriesArray.category_id)
          scriptJquery('#searchBox').find('#category_id')[0].value = categoriesArray.category_id;
      } else {
        scriptJquery('#searchBox').find('#category_id')[0].value = 0;
      }
      scriptJquery('#searchBox').submit();
    }

    en4.core.runonce.add(function()
    {
        if(document.getElementById('search')) {
            var contentAutocomplete = scriptJquery('#search').selectize({
                maxItems: 1,
                valueField: 'id',
                labelField: 'label',
                searchField: 'label',
                render: {
                  option: function(item, escape) {
                    if (item.id == 'stopevent') {
                      return `<div id=${item.id} class="autocompleter-choicess" sitevideo_url=${item.sitevideo_url} onclick="javascript:Seemore(${item.label})">See More Results for ${item.label}</div>`;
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
                    url: '<?php echo $this->url(array('action' => 'get-search-channels'), "sitevideo_general", true) ?>',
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
                document.getElementById('search').value = title;
                if (selected_element) {
                    let ele = document.getElementById(selected_element.getAttribute('data-value'));
                    if(selected_element && ele) {
                        var url = ele.getAttribute('sitevideo_url');
                        if (url == 'seeMoreLink') {
                            Seemore(title);
                        }
                        else {
                            window.location.href=url;
                        }
                    }
                }
            });
        }

    });

    function Seemore() {
        scriptJquery('#stopevent').off('click');
        var url = '<?php echo $this->url(array('action' => 'browse'), "sitevideo_general", true); ?>';
        window.location.href = url + "?search=" + encodeURIComponent(scriptJquery('#search').val());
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