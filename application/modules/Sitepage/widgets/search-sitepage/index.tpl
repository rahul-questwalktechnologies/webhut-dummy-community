<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
//GET API KEY
$apiKey = Engine_Api::_()->seaocore()->getGoogleMapApiKey();
$this->headScript()->appendFile("https://maps.googleapis.com/maps/api/js?libraries=places&key=$apiKey");
?>
<script type="text/javascript">

  en4.core.runonce.add(function() {
      if(document.getElementById('sitepage_location')) {
    new google.maps.places.Autocomplete(document.getElementById('sitepage_location'));
      }
  });
</script>


<?php
$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/styles/styles.css');
$this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/scripts/core.js');
?>
<script type="text/javascript">
  var pageAction = function(page) {
    document.getElementById('page').value = page;
    document.getElementById('filter_form').submit();
  }
  var searchSitepages = function() {

    var formElements = Array.from(document.getElementById('filter_form').getElementsByTagName('li'));

    formElements.forEach(function(el) {
      var field_style = el.style.display;
      if (field_style == 'none') {
        scriptJquery(el).remove();
      }
    });

    if (document.getElementById("tag"))
      document.getElementById("tag").value = '';

    document.getElementById('filter_form').submit();

  }
//  en4.core.runonce.add(function(){
//    $$('#filter_form input[type=text]').each(function(f) {
//      if (f.value == '' && f.id.match(/\min$/)) {
//        new OverText(f, {'textOverride':'min','element':'span'});
//        //f.set('class', 'integer_field_unselected');
//      }
//      if (f.value == '' && f.id.match(/\max$/)) {
//        new OverText(f, {'textOverride':'max','element':'span'});
//        //f.set('class', 'integer_field_unselected');
//      }
//    });
//  });
  window.addEventListener('onChange', function() {
    var firstSep = scriptJquery('li.browse-separator-wrapper')[0];
    var lastSep;
    var nextEl = firstSep;
    var allHidden = true;
    do {
      nextEl = nextEl.getNext();
      if (nextEl.getAttribute('class') == 'browse-separator-wrapper') {
        lastSep = nextEl;
        nextEl = false;
      } else {
        allHidden = allHidden && (nextEl.style.display == 'none');
      }
    } while (nextEl);
    if (lastSep) {
      lastSep.style.display = allHidden ? 'none' : '';
    }
  });
</script>
<?php
/* Include the common user-end field switching javascript */
echo $this->partial('_jsSwitch.tpl', 'seaocore', array(
        //'topLevelId' => (int) @$this->topLevelId,
        //'topLevelValue' => (int) @$this->topLevelValue
))
?>

<div class="seaocore_searchform_criteria <?php if ($this->viewType == 'horizontal'): ?>seaocore_searchform_criteria_horizontal<?php endif; ?>">
  <?php
    echo $this->form->render($this);
  ?>
</div>

<?php
$row = Engine_Api::_()->getDbTable('searchformsetting', 'seaocore')->getFieldsOptions('sitepage', 'category_id');
if (!empty($row->display)):
  ?>
  <script type="text/javascript">

    var getProfileType = function(category_id) {
      var mapping = <?php echo Zend_Json_Encoder::encode(Engine_Api::_()->getDbTable('profilemaps', 'sitepage')->getMapping()); ?>;
      for (i = 0; i < mapping.length; i++) {
        if (mapping[i].category_id == category_id)
          return mapping[i].profile_type;
      }
      return 0;
    }

    var form;

    var subcategoryies = function(category_id, sub, subcatname, subsubcat)
    {
      if (document.getElementById('filter_form')) {
        form = document.getElementById('filter_form');
      } else if (document.getElementById('filter_form_category')) {
        form = document.getElementById('filter_form_category');
      }

      if (document.getElementById('category_id') && form.elements['category_id']) {
        form.elements['category_id'].value = '<?php echo $this->category_id; ?>';
      }
      if (document.getElementById('subcategory_id') && form.elements['subcategory_id']) {
        form.elements['subcategory_id'].value = '<?php echo $this->subcategory_id; ?>';
      }
      if (document.getElementById('subsubcategory_id') && form.elements['subsubcategory_id']) {
        form.elements['subsubcategory_id'].value = '<?php echo $this->subsubcategory_id; ?>';
      }
      if (category_id != '' && form.elements['category_id']) {
        form.elements['category_id'].value = category_id;
      } else {
        form.elements['category_id'].value = '';
      }
      if (category_id != 0) {
        if (sub == '') {
          sub = 0;
          subsubcat = 0;
        }
        changesubcategory(sub, subsubcat, subcatname);
      }

      var url = '<?php echo $this->url(array('action' => 'subcategory'), 'sitepage_general', true); ?>';
      en4.core.request.send(scriptJquery.ajax({
        url: url,
        dataType: 'json',
        data: {
          format: 'json',
          category_id_temp: category_id
        },
        success: function(responseJSON) {
          clear('subcategory_id');
          var subcatss = responseJSON.subcats;
          addOption(document.getElementById('subcategory_id'), " ", '0');
          for (i = 0; i < subcatss.length; i++) {
            addOption(document.getElementById('subcategory_id'), subcatss[i]['category_name'], subcatss[i]['category_id']);
            //document.getElementById('subcategory_id').value = sub;
            //form.elements['subcategory'].value = sub;
            form.elements['categoryname'].value = subcatss[i]['categoryname_temp'];
            form.elements['category'].value = category_id;
            form.elements['subcategory_id'].value = sub;
            //form.elements['subcategory'].value = sub;
  //           if(form.elements['subsubcategory'])
  //           form.elements['subsubcategory'].value = subsubcat;
  //           if(form.elements['subsubcategory_id'])
  //           form.elements['subsubcategory_id'].value = subsubcat;
          }

          if (subcatss.length == 0) {
            form.elements['categoryname'].value = 0;
          }

          if (category_id == 0) {
            clear('subcategory_id');
            clear('subsubcategory_id');
            document.getElementById('subcategory_id').style.display = 'none';
            document.getElementById('subcategory_id-label').style.display = 'none';
            document.getElementById('subsubcategory_id').style.display = 'none';
            document.getElementById('subsubcategory_id-label').style.display = 'none';
          }
        }
      }));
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
        document.getElementById('subcategory_id').style.display = 'inline-block';
        document.getElementById('subcategory_id-label').style.display = 'inline-block';
        selectbox.options.add(optn);
      }
      else {
        document.getElementById('subcategory_id').style.display = 'none';
        document.getElementById('subcategory_id-label').style.display = 'none';
        selectbox.options.add(optn);
      }
    }

    var changesubcategory = function(subcatid, subsubcat, subcatname)
    {
      var url = '<?php echo $this->url(array('action' => 'subsubcategory'), 'sitepage_general', true); ?>';
      var request = scriptJquery.ajax({
        url: url,
        dataType: 'json',
        data: {
          format: 'json',
          subcategory_id_temp: subcatid
        },
        success: function(responseJSON) {
          clear('subsubcategory_id');
          var subsubcatss = responseJSON.subsubcats;
          addSubOption(document.getElementById('subsubcategory_id'), " ", '0');
          for (i = 0; i < subsubcatss.length; i++) {
            addSubOption(document.getElementById('subsubcategory_id'), subsubcatss[i]['category_name'], subsubcatss[i]['category_id']);
            if (form.elements['subsubcategory_id'])
              form.elements['subsubcategory_id'].value = subsubcat;
            if (form.elements['subsubcategory'])
              form.elements['subsubcategory'].value = subsubcat;
            if (document.getElementById('subsubcategory_id')) {
              document.getElementById('subsubcategory_id').value = subsubcat;
            }
          }
          form.elements['subcategory'].value = subcatid;
          form.elements['subcategoryname'].value = subcatname;

          if (subcatid == 0) {
            clear('subsubcategory_id');
            if (document.getElementById('subsubcategory_id-label'))
              document.getElementById('subsubcategory_id-label').style.display = 'none';
          }
        }
      }, { 
                'force':true
            });
      en4.core.request.send(request);
    };

    function addSubOption(selectbox, text, value)
    {
      var optn = document.createElement("OPTION");
      optn.text = text;
      optn.value = value;
      if (optn.text != '' && optn.value != '') {
        document.getElementById('subsubcategory_id').style.display = 'block';
        if (document.getElementById('subsubcategory_id-wrapper'))
          document.getElementById('subsubcategory_id-wrapper').style.display = 'inline-block';
        if (document.getElementById('subsubcategory_id-label'))
          document.getElementById('subsubcategory_id-label').style.display = 'inline-block';
        selectbox.options.add(optn);
      } else {
        document.getElementById('subsubcategory_id').style.display = 'none';
        if (document.getElementById('subsubcategory_id-wrapper'))
          document.getElementById('subsubcategory_id-wrapper').style.display = 'none';
        if (document.getElementById('subsubcategory_id-label'))
          document.getElementById('subsubcategory_id-label').style.display = 'none';
        selectbox.options.add(optn);
      }
    }

    var cat = '<?php echo $this->category_id ?>';

    en4.core.runonce.add(function() {
      if (cat != '' && cat != 0) {
        var sub = '<?php echo $this->subcategory_id; ?>';
        var subcatname = '<?php echo $this->subcategory_name; ?>';
        var subsubcat = '<?php echo $this->subsubcategory_id; ?>';

        subcategoryies(cat, sub, subcatname, subsubcat);
      }
    });

    function show_subcat(cat_id)
    {
      if (document.getElementById('subcat_' + cat_id)) {
        if (document.getElementById('subcat_' + cat_id).style.display == 'block') {
          document.getElementById('subcat_' + cat_id).style.display = 'none';
          document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/icons/plus16.gif';
        }
        else if (document.getElementById('subcat_' + cat_id).style.display == '') {
          document.getElementById('subcat_' + cat_id).style.display = 'none';
          document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/icons/plus16.gif';
        }
        else {
          document.getElementById('subcat_' + cat_id).style.display = 'block';
          document.getElementById('img_' + cat_id).src = '<?php echo $this->layout()->staticBaseUrl ?>application/modules/Sitepage/externals/images/icons/minus16.gif';
        }
      }
    }

  </script>

<?php endif; ?>

<script>
  en4.core.runonce.add(function() {
    if (document.getElementById('sitepage_location')) {
      var params = {
        'detactLocation': <?php echo $this->locationDetection; ?>,
        'fieldName': 'sitepage_location',
        'noSendReq': 1,
        'locationmilesFieldName': 'locationmiles',
        'locationmiles': <?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.locationdefaultmiles', 1000); ?>,
        'reloadPage': 1,
      };
      en4.seaocore.locationBased.startReq(params);
    }
  });

  locationAutoSuggest('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('seaocore.countrycities'); ?>', 'sitepage_location', 'sitepage_city');
  
  
    window.addEventListener('DOMContentLoaded', function() {
        var profile_category_id = '<?php echo (Zend_Controller_Front::getInstance()->getRequest()->getParam('category_id', 0)) ? Zend_Controller_Front::getInstance()->getRequest()->getParam('category_id', 0): Zend_Controller_Front::getInstance()->getRequest()->getParam('category', 0);?>';

        if(profile_category_id != '' && profile_category_id != '0') {
            var new_profile_type = getProfileType(profile_category_id);
            if(document.getElementById('profile_type')) {
                document.getElementById('profile_type').value = new_profile_type;
                changeFields(document.getElementById('profile_type'));
            }
        }
    });  
</script>
