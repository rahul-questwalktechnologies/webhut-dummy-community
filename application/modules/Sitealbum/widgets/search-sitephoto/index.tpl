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
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/core.js');
$this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/styles.css');
?>

<script type="text/javascript">

  var pageAction = function(page) {
    scriptJquery('#page').val(page);
    scriptJquery('#filter_form').submit();
  };

  var searchSitealbums = function() {

    var formElements = scriptJquery('#filter_form').find('li');
    formElements.each(function(temp,el) {
      var field_style = scriptJquery(this).css('display');
      if (field_style == 'none') {
        scriptJquery(this).empty();
      }
    });
      scriptJquery('#filter_form').submit();
  };

  en4.core.runonce.add(function() {
    scriptJquery('#filter_form input[type=text]').each(function(temp,f) {
      if (f.value == '' && f.id.match(/\min$/)) {
        new OverText(f, {'textOverride': 'min', 'element': 'span'});
        //f.attr('class', 'integer_field_unselected');
      }
      if (f.value == '' && f.id.match(/\max$/)) {
        new OverText(f, {'textOverride': 'max', 'element': 'span'});
        //f.attr('class', 'integer_field_unselected');
      }
    });
  });
  window.addEventListener('onChangeFields', function() {

    if ( scriptJquery('li.browse-separator-wrapper').length < 1 ) {
      return;
    }
    var firstSep = scriptJquery(scriptJquery('li.browse-separator-wrapper')[0])
    var lastSep;
    var nextEl = firstSep;
    var allHidden = true;
    do {
      nextEl = nextEl.next();
      if (nextEl.attr('class') == 'browse-separator-wrapper') {
        lastSep = nextEl;
        nextEl = false;
      } else {
        allHidden = allHidden && (nextEl.css('display') == 'none');
      }
    } while (nextEl);
    if (lastSep) {
      lastSep.css('display', (allHidden ? 'none' : ''));
    }
  });

</script>

<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array()); ?>

<?php if ($this->viewType == 'horizontal'): ?>
  <div class="seaocore_searchform_criteria <?php
  if ($this->whatWhereWithinmile): echo "seaocore_searchform_criteria_advanced";
  endif;
  if ($this->viewType == 'horizontal'): echo " seaocore_search_horizontal";
  endif;
  ?>">
         <?php echo $this->form->render($this); ?>
  </div>
<?php else: ?>
  <div class="seaocore_searchform_criteria">
    <?php echo $this->form->render($this); ?>
  </div>
<?php endif; ?>

<script>
  window.addEventListener('DOMContentLoaded', function(){
    var search_category_id = '<?php echo $this->category_id ?>';
    if (search_category_id != 0) {
      var search_subcategory_id = '<?php echo $this->subcategory_id ?>';
      subcategories(search_category_id, search_subcategory_id, 1);
    }
  });

  var viewType = '<?php echo $this->viewType; ?>';
  var whatWhereWithinmile = <?php echo $this->whatWhereWithinmile; ?>;

<?php if (isset($_GET['search']) || isset($_GET['location'])): ?>
    var advancedSearch = 1;
<?php else: ?>
    var advancedSearch = <?php echo $this->advancedSearch; ?>;
<?php endif; ?>

  if (viewType == 'horizontal' && whatWhereWithinmile == 1) {

    function advancedSearchLists(showFields, domeReady) {

      var fieldElements = new Array('album_street', 'album_city', 'album_state', 'album_country', 'orderby', 'category_id', 'view_view');
      var fieldsStatus = 'none';

      if (showFields == 1) {
        var fieldsStatus = 'block';
      }

      for (i = 0; i < fieldElements.length; i++) {
        if (scriptJquery('#' + fieldElements[i] + '-label').length) {
          if (domeReady == 1) {
            scriptJquery('#' + fieldElements[i] + '-label').parent().css( 'display', fieldsStatus );
          }
          else {
            scriptJquery('#' + fieldElements[i] + '-label').parent().toggle();
          }
        }
        
        if((fieldElements[i] == 'subcategory_id') &&  (scriptJquery('#subcategory_id-wrapper').length) && domeReady != 1 && scriptJquery('#category_id').val().length != 0) {
            scriptJquery('#' + fieldElements[i] + '-wrapper').toggle();
        }

        if((fieldElements[i] == 'subsubcategory_id') &&  (scriptJquery('#subsubcategory_id-wrapper').length) && domeReady != 1 && scriptJquery('#subcategory_id').val().length != 0) {
            scriptJquery('#'  + fieldElements[i] + '-wrapper').toggle();
        }        
        
      }
    }
    
            if (showFields == 1) {
                scriptJquery("filter_form").find(".field_toggle").each(function(temp,el){
                  el = scriptJquery(el);
                    if(el.parent('li')) {
                         el.parent('li').removeClass('dnone');
                    }
                 });
            }else{
                scriptJquery("filter_form").find(".field_toggle").each(function(temp,el){
                  el = scriptJquery(el);
                    if(el.parent('li')) {
                        el.parent('li').removeClass('dnone').addClass('dnone');
                    }
                 });
            }     
    
    advancedSearchLists(advancedSearch, 1);
  }

  var module = '<?php echo Zend_Controller_Front::getInstance()->getRequest()->getModuleName()?>';
  if (module != 'siteadvsearch') {
    var globalContentElement = en4.seaocore.getDomElements('content');
    scriptJquery('#' + globalContentElement).find('.browsesitealbums_criteria').on('keypress', function(e) {
    if (e.key != 'Enter')
    return;
    searchSitealbums();
    });
 }

  en4.core.runonce.add(function()
  {
    var item_count = 0;

    var contentAutocomplete = scriptJquery('#search').selectize({
      maxItems: 10,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: true,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('action' => 'get-search-albums'), "sitealbum_general", true) ?>',
          data: { value: query },
          success: function (token) {
            if (typeof token.label != 'undefined') {
              if (token.sitealbum_url != 'seeMoreLink') {
                var choice = scriptJquery.crtEle('li', {'class': 'autocompleter-choices','id': token.label, 'sitealbum_url': token.sitealbum_url, onclick: 'javascript:getPageResults("' + token.sitealbum_url + '")'}).html(token.photo);
                scriptJquery.crtEle('div', {'class': 'autocompleter-choice'}).html(token.label).appendTo(choice);
                choice.data('autocompleteChoice', token);
                choice.appendTo(this.choices);
              }
              if (token.sitealbum_url == 'seeMoreLink') {
                var search = scriptJquery('#search').val();
                var choice = scriptJquery.crtEle('li', {'class': 'autocompleter-choices1', 'id': 'stopevent', 'sitealbum_url': ''}).html();
                scriptJquery.crtEle('div', {'class': 'autocompleter-choicess', onclick: 'javascript:Seemore()'}).html('See More Results for ' + search).appendTo(choice);
                choice.data('autocompleteChoice', token);
                choice.appendTo(this.choices);
              }
            }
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
            var url = selected.retrieve('autocompleteChoice').sitealbum_url;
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
    var url = '<?php echo $this->url(array('action' => 'browse'), "sitealbum_general", true); ?>';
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

  en4.core.runonce.add(function(){
    if (scriptJquery('#location').length) {
      var params = {
        'detactLocation': <?php echo $this->locationDetection; ?>,
        'fieldName': 'location',
        'noSendReq': 1,
        'locationmilesFieldName': 'locationmiles',
        'locationmiles': <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationdefaultmiles', 1000); ?>,
        'reloadPage': 1
      };
      en4.seaocore.locationBased.startReq(params);
    }
    
    locationAutoSuggest('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.countrycities'); ?>', 'location', 'album_city');
  });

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
          scriptJquery('#subcategory_id').css('display', 'none');
          if (scriptJquery('#subcategory_id-label').length)
            scriptJquery('#subcategory_id-label').css('display', 'none');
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
        scriptJquery('#subcategory_id-label').css('display','inline-block');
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
