<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitead
 * @copyright  Copyright 2009-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 2011-02-16 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php 
  $this->headLink()
  	->prependStylesheet($this->layout()->staticBaseUrl.'application/modules/Sitead/externals/styles/style_sitead.css');
?>
<?php
$this->headScript()
    ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitead/externals/scripts/bsn.DOM.js')
    ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitead/externals/scripts/ajaxupload.js');

  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');

 ?>

<?php if (!empty($this->enableCountry)): ?>
  <script type="text/javascript">
    var maxRecipients = 100;

    function removeToValue(id, toValueArray){
      for (var i = 0; i < toValueArray.length; i++){
        if (toValueArray[i]==id) toValueIndex =i;
      }

      toValueArray.splice(toValueIndex, 1);
      document.getElementById('toValues').value = toValueArray.join();
    }


  en4.core.runonce.add(function() {

    if(document.getElementById('country')) {
      var contentAutocomplete = scriptJquery('#country').selectize({
        maxItems: 1,
        valueField: 'id',
        labelField: 'label',
        searchField: 'label',
        render: {
          option: function(item, escape) {
            if (typeof item.label != undefined) {
              return `<div id=${item.id} class="autocompleter-choices1">
                <span class="autocompleter-choice1">${item.label}</span>
              </div>`;
            }
          }
        },
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: '<?php echo $this->url(array('module' => 'sitead', 'controller' => 'index', 'action' => 'country-sugget'), 'default', true) ?>',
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
    }
  
    scriptJquery(contentAutocomplete).on('change', function(e) { 
      document.getElementById('toValues').value = this.value;
      if( document.getElementById('toValues').value.split(',').length >= maxRecipients ){
        document.getElementById('country').disabled = true;
      }
    });

    <?php if( isset($this->toCountry)  ): ?>
      <?php foreach ($this->toCountry as $ck=>$cv):?>
        var toID = '<?php echo $this->toCountry[$ck]['key'] ?>';
        var name = '<?php echo $this->toCountry[$ck]['value'] ?>';
        var myElement = new Element("span");
        myElement.id = "tospan" + toID;
        myElement.setAttribute("class", "tag");
        myElement.innerHTML = name + " <a href='javascript:void(0);' onclick='this.parentNode.remove();removeFromToValue(\""+toID+"\");'>x</a>";
        document.getElementById('toValues-element').appendChild(myElement);
        document.getElementById('toValues-wrapper').style.height = 'auto';
      <?php endforeach;?>
    <?php endif; ?>
  
  });

  </script>
<?php endif; ?>

<script type="text/javascript">
 var showMarkerInDate="<?php echo $this->showMarkerInDate ?>";
 
  function enableEndDate() {
    var value=$m("enable_end_date").checked;
    if(document.getElementById('validation_cads_end_date-element')){
      document.getElementById("cads_end_date-element").removeChild(document.getElementById('validation_cads_end_date-element'));
    }
    if(value) {
      document.getElementById('cads_end_date-wrapper').style.display = 'none';
    } else {
      document.getElementById('cads_end_date-wrapper').style.display = 'block';
    }
  }

  var updateTextFields = function() {
    var adcampaign = document.getElementById("temp_campaign_id");
    var namewrapper = document.getElementById("temp_campaign_name-wrapper");
    var name = document.getElementById("temp_campaign_name");

    if (adcampaign.value == 0)
    {
      namewrapper.style.display = "block";        
    }
    else
    {
      namewrapper.style.display = "none";
      var camText='';
      for(var i=(adcampaign.options.length-1);i>=0;i--)
      {
        if(adcampaign.options[i].value==adcampaign.value){
          camText=adcampaign.options[i].text;
          break;
        }
      }

      name.value=camText;
    }
  }   
 en4.core.runonce.add(updateTextFields);

function profileFields(profile_id) {
    <?php foreach ($this->profileField as $key => $profilefield) { ?>
      var div_id=  'group_<?php echo $key ?>';
      var element_id = document.getElementById(div_id);
      if(element_id)
        element_id.style.display = "none";
    <?php } ?>

    var div_id=  'group_' + profile_id;
    var element_id = document.getElementById(div_id);
    if(element_id)
      element_id.style.display = "block";
  }
</script>
<?php if(!Engine_Api::_()->seaocore()->checkModuleNameAndNavigation()):?>
  <?php if (engine_count($this->navigation)): ?>
    <?php
      $this->navigation()->menu()->setContainer($this->navigation)->render();
    ?>
  <?php endif; ?>
<?php endif; ?> 
