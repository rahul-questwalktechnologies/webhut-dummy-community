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

<script type="text/javascript">
  var showMarkerInDate="<?php echo $this->showMarkerInDate ?>";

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
    var prefield = '<?php echo $this->prefield ?>';

    form = document.getElementById('report_form');
    form.setAttribute("method","get");
  
    if(prefield == 1) {
      onsubjectChange(document.getElementById('ad_subject'));
      document.getElementById('filter').value = '<?php  echo $this->filter_value ?>';
      addList(document.getElementById('filter')); 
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
    }
	});


  function addList(formElement) {
    var e1 = formElement.value;
    var e2 = document.getElementById('campaign_list-wrapper');
    var e3 = document.getElementById('ad_list-wrapper');

    switch(e1) {
      case 'no':
			e2.style.display = 'none';
			e3.style.display = 'none';
      break;

      case 'campaign':
			e2.style.display = 'block';
			e3.style.display = 'none';
      break;

      case 'ad':
			e2.style.display = 'none';
			e3.style.display = 'block';
      break;
    }
  }

  function onsubjectChange(formElement) {
    var e1 = formElement.value;
    if(e1 == 'ad') {
      addOption('<?php echo $this->translate("Ads") ?>', 'ad' );
    }
    else if(e1 == 'campaign') {
      removeOption('ad' );
			if(document.getElementById('ad_list-wrapper').style.display == 'block') {
				document.getElementById('ad_list-wrapper').style.display = 'none'; 
			}
		}
  }

  function addOption(text,value )
  {
    var addoption = false;
    for (var i = (document.getElementById('filter').options.length-1); i >= 0; i--) 
      { 
				var val = document.getElementById('filter').options[ i ].value; 
				if (val == value) {
					addoption = true;
					break; 
				}
      } 
    if(!addoption) {
      var optn = document.createElement("OPTION");
      optn.text = text;
      optn.value = value;
      document.getElementById('filter').options.add(optn);
    }
  }
  
  function removeOption(value) 
  {
    for (var i = (document.getElementById('filter').options.length-1); i >= 0; i--) 
    { 
      var val = document.getElementById('filter').options[ i ].value; 
      if (val == value) {
				document.getElementById('filter').options[i] = null;
				break; 
      }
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
    form = document.getElementById('report_form');
		if(formElement.value == 1) {
      document.getElementById('tip').style.display= 'none';
    }
  }
    
</script>
<style type="text/css">
.global_form div.form-element
{
	max-width:400px;
}
.global_form input + label
{
	max-width:380px;
}
#start_cal-wrapper select,
#end_cal-wrapper select {
	margin-left:5px;
} 
</style>
<?php if(!Engine_Api::_()->seaocore()->checkModuleNameAndNavigation()):?>
          <?php if (engine_count($this->navigation)): ?>
         <?php $this->navigation()->menu()->setContainer($this->navigation)->render();?>
        <?php endif; ?>
      <?php endif; ?> 
<div class="layout_middle">
	<div class="tip" id ='tip' style='display:none;'>
		<span>
			<?php echo $this->translate("There are no activities found in the selected date range.") ?>
		</span>
	</div> 
	<div class="tip" id ='tip2' style='display:none;'>
		<?php $site_title = Engine_Api::_()->getApi('settings', 'core')->getSetting('core.general.site.title')?>
		<span>
			<?php if (Engine_Api::_()->sitead()->enableCreateLink()): ?>
						<?php echo $this->translate('You have not created any Ad yet. %1$sCreate an ad%2$s to advertise on %3$s.', '<a href="'.$this->url(array(), 'sitead_listpackage', true). '">', '</a>', $site_title); ?>
					<?php endif; ?>
			
		</span>
	</div>
  <h3><?php echo $this->translate('Advertising Performance Reports') ?></h3>
  <p><?php echo $this->translate('You can view performance reports of your campaigns and ads over different time intervals.The generated reports include statistics like views, clicks and click through rate (CTR). You can also export and save the reports.') ?></p>
	<?php echo $this->reportform->render($this) ?>
</div>

<script type="text/javascript">
		var e2 = document.getElementById('campaign_list-wrapper');
    var e3 = document.getElementById('ad_list-wrapper');
    e2.style.display = 'none';
    e3.style.display = 'none';
</script>