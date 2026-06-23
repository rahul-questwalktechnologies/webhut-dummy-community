<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitealbum
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()->prependStylesheet($baseUrl . 'application/modules/Sitealbum/externals/styles/style_sitealbum.css');
  echo $this->partial('_jsSwitch.tpl', 'seaocore', array( 
  ));
?>

<div class="sitealbum_form_quick_search">
  <?php echo $this->form->setAttrib('class', 'sitealbum-search-box')->render($this) ?>
</div>  

<script type="text/javascript">

  var doSearching = function(searchboxcategory_id) {

    var categoryElementExist = <?php echo $this->categoryElementExist; ?>;
    var searchboxcategory_id = 0;
    if (categoryElementExist == 1) {
      searchboxcategory_id = scriptJquery('#category_id').val();
    }

    if (searchboxcategory_id != 0) {

      var categoriesArray = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'sitealbum')->getCategoriesDetails($this->categoriesLevel)); ?>;
      scriptJquery('#searchBox').find('#category_id').val(categoriesArray[searchboxcategory_id].category_id);
    }
    scriptJquery('#searchBox').submit();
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

function Seemore() {
  scriptJquery('#stopevent').off('click');
  var url = '<?php echo $this->url(array('action' => 'browse'), "sitealbum_general", true); ?>';
  window.location.href = url + "?search=" + encodeURIComponent(scriptJquery('#search').value);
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

var profile_type = 0;
var previous_mapped_level = 0;
var sitealbum_categories_slug = <?php echo json_encode($this->categories_slug); ?>;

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
  var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('categories', 'sitealbum')->getMapping(array('category_id', 'profile_type'))); ?>;
  for (i = 0; i < mapping.length; i++) {
    if (mapping[i].category_id == category_id)
      return mapping[i].profile_type;
  }
  return 0;
}

var subcategories = function(category_id, subcategory_id, domready)
{
  if (domready == 0) {
    scriptJquery('#subcategory_id' + '-wrapper').css('display','none');
    clear('subcategory_id');
    scriptJquery('#subcategory_id').val(0);
    scriptJquery('#categoryname').val(sitealbum_categories_slug[category_id]);
  }

  if (category_id <= 0)
    return;

  var url = '<?php echo $this->url(array('module' => 'sitealbum', 'controller' => 'index', 'action' => 'sub-category', 'showAllCategories' => $this->showAllCategories), "default", true); ?>';

  en4.core.request.send(scriptJquery.ajax({
    url: url,
    data: {
      format: 'json',
      category_id_temp: category_id,
    },
    success: function(responseJSON) {
      clear('subcategory_id');
      var subcatss = responseJSON.subcats;

      addOption(scriptJquery('#subcategory_id'), " ", '0');
      for (i = 0; i < subcatss.length; i++) {
        addOption(scriptJquery('#subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
        scriptJquery('#subcategory_id').val(subcategory_id);
        sitealbum_categories_slug[subcatss[i]['category_id']] = subcatss[i]['category_slug'];
      }

      if (category_id == 0) {
        clear('subcategory_id');
        scriptJquery('#subcategory_id').css('display','none');
        if (scriptJquery('#subcategory_id-label').length)
          scriptJquery('#subcategory_id-label').css('display','none');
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
    scriptJquery('#subcategory_id').css('display','inline-block');
    if (scriptJquery('#subcategory_id-wrapper').length)
      scriptJquery('#subcategory_id-wrapper').css('display','inline-block');
    if (scriptJquery('#subcategory_id-label').length)
      scriptJquery('#subcategory_id-label').css('display','none');
    selectbox[0].add(optn);
  } else {
    scriptJquery('#subcategory_id').css('display','none');
    if (scriptJquery('#subcategory_id-wrapper').length)
      scriptJquery('#subcategory_id-wrapper').css('display','none');
    if (scriptJquery('#subcategory_id-label').length)
      scriptJquery('#subcategory_id-label').css('display','none');
    selectbox[0].add(optn);
  }
}
</script>
<script>
  window.addEventListener('DOMContentLoaded', function(){
    var search_category_id = '<?php echo $this->category_id ?>';
    if (search_category_id != 0) {
      var search_subcategory_id = '<?php echo $this->subcategory_id ?>';
      subcategories(search_category_id, search_subcategory_id, 1);
    }
  });

</script>
