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
      searchboxcategory_id = scriptJquery('#ajaxcategory_id').value;
    }

    if(searchboxcategory_id != 0) {

      var categoriesArray = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'sitestoreproduct')->getCategoriesDetails($this->categoriesLevel)); ?>;

      document.getElementById('searchBox').getElementById('category_id').value = categoriesArray[searchboxcategory_id].category_id;
      document.getElementById('searchBox').getElementById('subcategory_id').value = categoriesArray[searchboxcategory_id].subcategory_id;
      document.getElementById('searchBox').getElementById('subsubcategory_id').value = categoriesArray[searchboxcategory_id].subsubcategory_id;
      document.getElementById('searchBox').getElementById('categoryname').value = encodeURIComponent(categoriesArray[searchboxcategory_id].categoryname);
      document.getElementById('searchBox').getElementById('subcategoryname').value = encodeURIComponent(categoriesArray[searchboxcategory_id].subcategoryname);
      document.getElementById('searchBox').getElementById('subsubcategoryname').value = encodeURIComponent(categoriesArray[searchboxcategory_id].subsubcategoryname);      
    } else {
      document.getElementById('searchBox').getElementById('category_id').value = '';
      document.getElementById('searchBox').getElementById('subcategory_id').value = '';
      document.getElementById('searchBox').getElementById('subsubcategory_id').value = '';
      document.getElementById('searchBox').getElementById('categoryname').value = '';
      document.getElementById('searchBox').getElementById('subcategoryname').value = '';
      document.getElementById('searchBox').getElementById('subsubcategoryname').value = '';
    }
    
    document.getElementById('searchBox').submit();
  }  
  
  en4.core.runonce.add(function()
  {
    var item_count = 0;
    scriptJquery('#titleAjax').selectize({
      maxItems: 1,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: false,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('action' => 'get-search-products'), "sitestoreproduct_general", true) ?>',
          data: { 
            text: query,
            format: 'json'               
          },
          success: function (transformed) {
            callback(transformed);
          },
          error: function () {
            callback([]);
          }
        });
      },
      render: {
        option: function(item, escape) {
          var choice = '';
          if(typeof item.label != 'undefined' ) {
            if (item.sitestoreproduct_url && item.sitestoreproduct_url != 'seeMoreLink') {
              choice = scriptJquery.crtEle('li', {'class': 'autocompleter-choices', 'html': item.photo, 'id':item.label, 'sitestoreproduct_url':item.sitestoreproduct_url, onclick:'javascript:getPageResults("'+item.sitestoreproduct_url+'")'});
              scriptJquery.crtEle('div', {'html': item.label,'class': 'autocompleter-choice'}).appendTo(choice);
              return choice;
            }
            if(item.sitestoreproduct_url == 'seeMoreLink') {
              var titleAjax = scriptJquery('titleAjax').val();
              choice = scriptJquery.crtEle('li', {'class': 'autocompleter-choices1', 'html': '', 'id':'stopevent', 'sitestoreproduct_url':''});
              scriptJquery('div', {'html': 'See More Results for '+titleAjax ,'class': 'autocompleter-choicess', onclick:'javascript:Seemore()'}).appendTo(choice);

            }
          }
          return choice;
        }
      },
      markQueryValueCustom: function (str) {
        return (!this.options.markQuery || !this.queryValue) ? str
        : str.replace(new RegExp('(' + ((this.options.filterSubset) ? '' : '^') + this.queryValue.escapeRegExp() + ')', (this.options.filterCase) ? '' : 'i'), '<b>$1</b>');
      },
      onItemAdd: function(value, $item) {
        // document.getElementById('user_id').value = this.options[value].id;
        window.addEventListener('keyup', function(e) {
          if(e.key == 'enter') {
            if($item.data('autocompleteChoice') != 'null' ) {
              var url = selected.data('autocompleteChoice').sitestoreproduct_url;
              if (url == 'seeMoreLink') {
                Seemore();
              }
              else {
                window.location.href=url;
              }
            }
          }
        });            
      }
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
