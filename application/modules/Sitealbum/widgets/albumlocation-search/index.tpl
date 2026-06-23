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
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitealbum/externals/styles/style_sitealbum.css');

//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/core.js');
?>
<?php if ($this->form): ?>
  <div class="sitealbum_advanced_search sitealbum_advanced_member_search global_form_box">
    <?php echo $this->form->render($this) ?>
  </div>
  <div class="" id="sitealbumlocation_location_pops_loding_image" style="display: none;">
    <img src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' />
  </div>
<?php endif ?>

<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'fields', array()); ?>

<script type="text/javascript">

  en4.core.runonce.add(function() {
    scriptJquery('#filter_form input[type=text]').each(function(i, f) {
      if (f.value == '' && f.id.match(/\min$/)) {
        new OverText(f, {'textOverride': 'min', 'element': 'span'});
      }
      if (f.value == '' && f.id.match(/\max$/)) {
        new OverText(f, {'textOverride': 'max', 'element': 'span'});
      }
    });
  });

  scriptJquery(window).on('onChangeFields', function() {
    var firstSep = scriptJquery('li.browse-separator-wrapper');
    var lastSep;
    var nextEl = firstSep;
    var allHidden = true;
    do {
      nextEl = nextEl.next();
      if (nextEl.hasClass('browse-separator-wrapper')) {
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

  var flag = '<?php echo $this->advanced_search; ?>';
  var mapGetDirection;
  var myLatlng;
  window.addEventListener('DOMContentLoaded', function(){
    if (scriptJquery('#album_location').val() == '') {
      submiForm();
    }

    if (scriptJquery('.browse-separator-wrapper').length) {
      scriptJquery('.browse-separator-wrapper').css("display", 'none');
    }

    scriptJquery('#sitealbumlocation_location_pops_loding_image').appendTo(scriptJquery('#done-element'));

    locationAutoSuggest('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.countrycities'); ?>', 'album_location', 'album_city');

    var params = {
      'detactLocation': <?php echo $this->locationDetection; ?>,
      'fieldName': 'album_location',
      //'noSendReq':1,
      'locationmiles': <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationdefaultmiles', 1000); ?>,
    };
    params.callBack = function() {
      submiForm();
      advancedSearchEvents(flag);
    };
    en4.seaocore.locationBased.startReq(params);
  });

  function submiForm() {

    if (scriptJquery('#category_id').length) {
      if ( scriptJquery('#category_id').val() == 0 ) {
        scriptJquery('#category_id').val(0);
      }
    }
    var formElements = scriptJquery('#album_filter_form');
    
    <?php if (Engine_Api::_()->seaocore()->isSitePWAMode()): ?>
        var url = en4.core.baseUrl + 'sitepwa/widget/index/content_id/<?php echo sprintf('%d', $this->identity) ?>';
      <?php else: ?>
        var url = en4.core.baseUrl + 'widget/index/content_id/<?php echo sprintf('%d', $this->identity) ?>';
      <?php endif; ?>
    var parms = formElements.serialize();

    var param = (parms ? parms + '&' : '') + 'is_ajax=1&format=html';
    scriptJquery('#sitealbumlocation_location_pops_loding_image').css('display', '');
    en4.core.request.send(scriptJquery.ajax({
      format: {type:"html"},
      method: 'post',
      'url': url,
      'data': param,
      success: function(responseHTML) {
        scriptJquery('#sitealbumlocation_location_pops_loding_image').css('display', 'none');
        scriptJquery('#eventlocation_map_container_topbar').css( 'display','block' );
        scriptJquery('#albumlocation_location_map_anchor').parent().html( responseHTML );
        setMarker();
        en4.core.runonce.trigger();
        scriptJquery('#eventlocation_map_container').css("visibility", "visible");
        if (scriptJquery('#seaocore_browse_list').length) {
          var elementStartY = scriptJquery('#eventlooffsetWidthcation_map').seaogetPosition().x;
          var offsetWidth = scriptJquery('#eventlocation_map_container')[0].offsetWidth;
          var actualRightPostion = window.seaogetSize().x - (elementStartY + offsetWidth);
        }
      }
    }), {
      "force": true
    });
  }

  function locationAlbum() {
    var album_location = scriptJquery('#album_location');

    if (scriptJquery('#Latitude').val()) {
      scriptJquery('#Latitude').val(0);
    }

    if (scriptJquery('#Longitude').val()) {
      scriptJquery('#Longitude').val(0);
    }
  }

  function locationSearch() {

    var formElements = scriptJquery('#album_filter_form');
    formElements.on('submit', function(event) {
      event.preventDefault();
      submiForm();
    });
  }

  function advancedSearchEvents() {

    if (flag == 0) {
      if (scriptJquery('#fieldset-grp2').length)
        scriptJquery('#fieldset-grp2').css('display','none');
      if (scriptJquery('#fieldset-grp1').length)
        scriptJquery('#fieldset-grp1').css('display','none');
      flag = 1;
      scriptJquery('#advanced_search').val(0);
      if (scriptJquery('#album_street').length)
        scriptJquery('#album_street').val("");
      if (scriptJquery('#album_country').length)
        scriptJquery('#album_country').val('');
      if (scriptJquery('#album_state').length)
        scriptJquery('#album_state').val('');
      if (scriptJquery('#album_city').length)
        scriptJquery('#album_city').val('');
      if (scriptJquery('#profile_type').length)
        scriptJquery('#profile_type').val('');
      if (scriptJquery('#ordscriptJqueryerby').length)
        scriptJquery('#orderby').val('');
      if (scriptJquery('#category_id').length)
        scriptJquery('#category_id').val(0);
    } else {
      if (scriptJquery('#fieldset-grp2').length)
        scriptJquery('#fieldset-grp2').css('display','block');
      if (scriptJquery('#fieldset-grp1').length)
        scriptJquery('#fieldset-grp1').css('display','block');
      flag = 0;
      scriptJquery('#advanced_search').val(1);
    }
  }

  window.addEventListener('DOMContentLoaded', function(){
    var search_category_id = '<?php echo $this->category_id ?>';
    if (search_category_id != 0) {
      var search_subcategory_id = '<?php echo $this->subcategory_id ?>';
      subcategories(search_category_id, search_subcategory_id, 1);
    }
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
      changeFields(scriptJquery('#profile_type')[0]);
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

        addOption(scriptJquery('#subcategory_id')[0], " ", '0');
        for (i = 0; i < subcatss.length; i++) {
          addOption(scriptJquery('#subcategory_id')[0], subcatss[i]['category_name'], subcatss[i]['category_id']);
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
        scriptJquery('#subcategory_id-label').css('display','inline-block');
      selectbox.options.add(optn);
    } else {
      scriptJquery('#subcategory_id').css('display','none');
      if (scriptJquery('#subcategory_id-wrapper').length)
        scriptJquery('#subcategory_id-wrapper').css('display','none');
      if (scriptJquery('#subcategory_id-label').length)
        scriptJquery('#subcategory_id-label').css('display','none');
      selectbox.options.add(optn);
    }
  }
</script>

<div id="sitealbumlocation_location_map_none" style="display: none;"></div>
