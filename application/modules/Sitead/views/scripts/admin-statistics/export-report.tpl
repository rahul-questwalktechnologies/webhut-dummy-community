<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Sitead
 * @copyright  Copyright 2009-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: export-report.tpl 2011-02-16 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<style type="text/css">
.settings .form-element
{
	max-width:400px;
}
</style>
<?php
  $this->headScript()
    ->appendFile($this->layout()->staticBaseUrl.'application/modules/Core/externals/scripts/composer.js');
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
  var maxRecipients = 10;

  function removeFromToValue(id)
  {
    // code to change the values in the hidden field to have updated values
    // when recipients are removed.
    var toValues = document.getElementById('toValues').value;
    var toValueArray = toValues.split(",");
    var toValueIndex = "";

    var checkMulti = id.search(/,/);

    // check if we are removing multiple recipients
    if (checkMulti!=-1){
      var recipientsArray = id.split(",");
      for (var i = 0; i < recipientsArray.length; i++){
        removeToValue(recipientsArray[i], toValueArray);
      }
    }
    else{
      removeToValue(id, toValueArray);
    }

    // hide the wrapper for usernames if it is empty
    if (document.getElementById('toValues').value==""){
      document.getElementById('toValues-wrapper').style.display = 'none';
    }
    else {
      document.getElementById('toValues-wrapper').style.display = 'block';
    }

    document.getElementById('to').disabled = false;
  }

  function removeToValue(id, toValueArray){
    for (var i = 0; i < toValueArray.length; i++){
      if (toValueArray[i]==id) toValueIndex =i;
    }

    toValueArray.splice(toValueIndex, 1);
    document.getElementById('toValues').value = toValueArray.join();
  }

  en4.core.runonce.add(function() {
      if (document.getElementById('toValues').value==""){
				document.getElementById('toValues-wrapper').style.display = 'none';
      }

    // document.getElementById('to').addEventListener('keyup', ()=>{ 
    if(document.getElementById('to')) {
      var contentAutocomplete = scriptJquery('#to').selectize({
        maxItems: 10,
        valueField: 'id',
        labelField: 'label',
        searchField: 'label',
        render: {
          option: function(item, escape) {
            if (typeof item.label != 'undefined') {
              let content = `<div id=${item.id} class="autocompleter-choices1">`
              if (typeof item.photo != 'undefined') {
                content += `<span class="autocompleter-choice">${item.photo}</span>`;
              }
              content += `<span class="autocompleter-choice1">${item.label}</span></div>`;
              return content;
            }
          }
        },
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: "<?php echo $this->url(array('module' => 'sitead', 'controller' => 'statistics', 'action' => 'suggestusers'), 'admin_default', true) ?>",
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
        document.getElementById('to').disabled = true;
      }
      if (document.getElementById('toValues').value==""){
        scriptJquery('#toValues-wrapper').css('display', 'none');
      }
      else {
        scriptJquery('#toValues-wrapper').css('display', 'block');
      }
    });

  // });
  

    });

</script>

<script type="text/javascript">

  window.addEventListener('DOMContentLoaded', function() { 
     if(document.getElementById('start_cal-minute') && document.getElementById('end_cal-minute')) {
      document.getElementById('start_cal-minute').style.display= 'none';
      document.getElementById('end_cal-minute').style.display= 'none';
    }
    if(document.getElementById('start_cal-ampm') && document.getElementById('end_cal-ampm')) {
      document.getElementById('start_cal-ampm').style.display= 'none';
      document.getElementById('end_cal-ampm').style.display= 'none';
    }
    if(document.getElementById('start_cal-hour') && document.getElementById('end_cal-hour')) {
      document.getElementById('start_cal-hour').style.display= 'none';
      document.getElementById('end_cal-hour').style.display= 'none';
    }

    var empty = '<?php echo $this->empty ?>';
    var no_ads = '<?php echo $this->no_ads ?>';
   
    form = document.getElementById('adminreport_form');
    form.setAttribute("method","get");
    var e3 = document.getElementById('ads-wrapper');
    e3.style.display = 'none';

    onsubjectChange(document.getElementById('ad_subject'));
    onChangeTime(document.getElementById('time_summary'));
    onchangeFormat(document.getElementById('format_report'));

    // display message tip
    if(empty == 1) {
      if(no_ads == 1) {
	      document.getElementById('tip2').style.display= 'block';
      } else {
        document.getElementById('tip').style.display= 'block';
      }
    }
    
  });

  function onsubjectChange(formElement) {
    var e1 = formElement.value;
    if(e1 == 'ad') {
      document.getElementById('ads-wrapper').style.display = 'block';
      document.getElementById('campaigns-wrapper').style.display = 'none';
    }
    else if(e1 == 'campaign') {
      document.getElementById('campaigns-wrapper').style.display = 'block';
      document.getElementById('ads-wrapper').style.display = 'none';
    }
  }

  function onChangeTime(formElement) {

    if(formElement.value == 'Monthly') {
      document.getElementById('start_group').style.display = 'block';
      document.getElementById('end_group').style.display = 'block';
      document.getElementById('time_group2').style.display = 'none';
    }
    else if(formElement.value == 'Daily') {
      document.getElementById('start_group').style.display = 'none';
      document.getElementById('end_group').style.display = 'none';
      document.getElementById('time_group2').style.display = 'block';
    }
    
  }
  
  function onchangeFormat(formElement) {

    form = document.getElementById('adminreport_form');
		if(formElement.value == 1) {
      document.getElementById('tip').style.display= 'none';
    }
  }
    
</script>

<h2><?php echo $this->translate("Advertisements, Community Ads & Marketing Campaigns Plugin") ?></h2>

<?php if( engine_count($this->navigation) ): ?>
<div class='sitead_admin_tabs'>
  <?php
  // Render the menu
  //->setUlClass()
  echo $this->navigation()->menu()->setContainer($this->navigation)->render()
  ?>
</div>
<?php endif; ?>
<div class="tip" id = 'tip' style='display:none;'>
	<span>
		<?php echo $this->translate("There are no activities found in the selected date range.") ?>
	</span>
</div>
<div class="tip" id ='tip2' style='display:none;'>
	<span>
		<?php echo $this->translate("No ads have been created on your site yet.") ?>
	</span>
</div>
<br />
<div class="seaocore_settings_form">
	<div class="settings">
		<?php echo $this->reportform->render($this) ?>
	</div>
</div>	