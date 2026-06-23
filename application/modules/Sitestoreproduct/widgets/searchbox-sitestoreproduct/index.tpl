<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php $this->headLink()	->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitestoreproduct/externals/styles/style_sitestoreproduct.css'); ?>
<div class="sitestore_quick_search">
  <?php echo $this->form->setAttrib('class', 'sitestoreproduct-search-box')->render($this) ?>
</div>	

<?php
?>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">

  var doSearching =function(searchboxcategory_id){

    var categoryElementExist = <?php echo $this->categoryElementExist; ?>;
    var searchboxcategory_id = 0;
    if(categoryElementExist == 1) {
      searchboxcategory_id = scriptJquery('#ajaxcategory_id').val();
    }

    if(searchboxcategory_id != 0) {

      var categoriesArray = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'sitestoreproduct')->getCategoriesDetails($this->categoriesLevel)); ?>;

      scriptJquery('#searchBox').find('#category_id').val(categoriesArray[searchboxcategory_id].category_id);
      scriptJquery('#searchBox').find('#subcategory_id').val(categoriesArray[searchboxcategory_id].subcategory_id);
      scriptJquery('#searchBox').find('#subsubcategory_id').val(categoriesArray[searchboxcategory_id].subsubcategory_id);
      scriptJquery('#searchBox').find('#categoryname').val(encodeURIComponent(categoriesArray[searchboxcategory_id].categoryname));
      scriptJquery('#searchBox').find('#subcategoryname').val(encodeURIComponent(categoriesArray[searchboxcategory_id].subcategoryname));
      scriptJquery('#searchBox').find('#subsubcategoryname').val(encodeURIComponent(categoriesArray[searchboxcategory_id].subsubcategoryname));      
    } else {
      scriptJquery('#searchBox').find('#category_id').val('');
      scriptJquery('#searchBox').find('#subcategory_id').val('');
      scriptJquery('#searchBox').find('#subsubcategory_id').val('');
      scriptJquery('#searchBox').find('#categoryname').val('');
      scriptJquery('#searchBox').find('#subcategoryname').val('');
      scriptJquery('#searchBox').find('#subsubcategoryname').val('');
    }
    
    scriptJquery('#searchBox').submit();
  }  
  
  en4.core.runonce.add(function()
  {
    var item_count = 0;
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
                     //  if (token.type == 'no_resuld_found') {
                     //   content = `<li class="option-listing" id="sitecoretheme_search_${token.type}"> <div class="option-choices">${token.label} </div></li>`;
                     // }

                    if (token.sitestoreproduct_url != 'seeMoreLink') {

                            content = content + `
                       <li class="" sitestoreproduct_url= "${token.sitestoreproduct_url}" onMouseDown="javascript:getPageResults('${token.sitestoreproduct_url}')">
                       ${token.photo}
                       <div>
                       ${token.label}
                       </div>
                       <input type="hidden" value="${token}"/>
                       </li>
                        `;
                    }
                    if (token.sitestoreproduct_url == 'seeMoreLink') {
 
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
          url: '<?php echo $this->url(array('action' => 'get-search-products'), "sitestoreproduct_general", true) ?>',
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
                        var url = selected.retrieve('autocompleteChoice').sitestoreproduct_url;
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
  });

function Seemore() {
  scriptJquery('#stopevent').off('click');
  var url = '<?php echo $this->url(array('action' => 'index'), "sitestoreproduct_general", true); ?>';
  window.location.href= url + "?titleAjax=" + encodeURIComponent(scriptJquery('#titleAjax').val());
}

function getPageResults(url) {
  if(url != 'null' ) {
    if (url == 'seeMoreLink') {
      Seemore();
    }
    else {
      window.location.href=url;
    }
  }
}
</script>
