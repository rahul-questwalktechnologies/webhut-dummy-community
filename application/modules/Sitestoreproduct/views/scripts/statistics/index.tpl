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

<?php
  $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Sitestoreproduct/externals/scripts/core.js');
?>

<?php 
  include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl';
  include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/edit_tabs.tpl';
?>


	<div class="layout_middle">
		<?php
		?>
		<?php
			/* Include the common user-end field switching javascript */
			echo $this->partial('_jsSwitch.tpl', 'fields', array())
		?>

		<div class="sitestore_edit_content">
			<div class="sitestore_edit_header">
				<a href='<?php echo $this->url(array('store_url' => $this->siteStoreUrl), 'sitestore_entry_view', true) ?>' class="sitestoreproduct_buttonlink"><?php echo $this->translate('View Store'); ?></a>
				<h3><?php echo $this->translate('Dashboard: ').$this->sitestore->title; ?></h3>
			</div>
			<div id="show_tab_content">
        <div class="sitestoreproduct_manage_store sitestoreproduct_statistics_graph_search">
          <div>
            <p>
              <?php echo $this->translate("Use the below filters to graphically observe various metrics of your store over different time periods.") ?>
            </p>
            <div class="sitestoreproduct_statistics_search">
              <?php echo $this->formFilter->render($this) ?>
            </div>
            <div class="sitestoreproduct_statistics_paging clr">
              <a id="admin_stats_offset_previous"  class='buttonlink icon_previous' onclick="processStatisticsPage(-1);" href="javascript:void(0);" style="float:left;"><?php echo $this->translate("Previous") ?></a>
              <a id="admin_stats_offset_next" class='buttonlink_right icon_next' onclick="processStatisticsPage(1);" href="javascript:void(0);" style="display:none;float:right;"><?php echo $this->translate("Next") ?></a>
            </div>
            <script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>
              <div id='sitestoreproduct_statistics_graph' class="sitestoreproduct_statistics_graph b_medium">
            <img id="loading" src='<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/core/loading.gif' style='margin:10px 0;' />
            <div id="my_chart"></div>
          </div>
		  
      <script type="text/javascript">
    function filterDropdown(element) {
    var optn1 = document.createElement("OPTION");
		optn1.text = '<?php echo $this->translate("By Week") ?>';
		optn1.value = '<?php echo Zend_Date::WEEK; ?>';
    var optn2 = document.createElement("OPTION");
		optn2.text = '<?php echo $this->translate("By Month") ?>';
		optn2.value = '<?php echo Zend_Date::MONTH; ?>';

    switch(element.value) {
      case 'ww':
			removeOption('ww');
			removeOption('MM');
      break;

      case 'MM':
			addOption(optn1,'ww' );
			removeOption('MM');
      break;

      case 'y':
			addOption(optn1,'ww' );
			addOption(optn2,'MM' );
      break;
    }
  }

  function addOption(option,value )
  {
    var addoption = false;
		for (var i = (scriptJquery('#chunk').get(0).options.length-1); i >= 0; i--) {
			var val = scriptJquery('#chunk').get(0).options[ i ].value; 
			if (val == value) {
				addoption = true;
				break; 
			}
		}
		if(!addoption) {
			scriptJquery('#chunk').get(0).options.add(option);
		}
  }

   function removeOption(value) 
  {
    for (var i = (scriptJquery('#chunk').get(0).options.length-1); i >= 0; i--) 
    { 
      var val = scriptJquery('#chunk').get(0).options[ i ].value; 
      if (val == value) {
				scriptJquery('#chunk').get(0).options[i] = null;
				break; 
      }
    } 
  }  
    </script>
      
      	<script type="text/javascript">
		    var prev = '<?php echo $this->prev_link ?>';
        	var storeId = '<?php echo $this->store_id ?>';
		    var currentArgs = {};
		    var processStatisticsFilter = function(formElement) {
		      var vals = formElement.seaoSerializeObject();
		      vals.offset = 0;
		      buildChart(vals);
		      return false;
		    }
		    var processStatisticsPage = function(count) {
		      var args = scriptJquery.extend                                                   (currentArgs);
		      args.offset += count;
		      buildChart(args);
		    }
        	var buildChart = function(args) {
                        currentArgs = args;
                        scriptJquery('#admin_stats_offset_next').css('display', (args.offset < 0 ? '' : 'none'));
                        var url = new URL('<?php echo (_ENGINE_SSL ? 'https://' : 'http://') . $_SERVER['HTTP_HOST'] . $this->url(array('module' => 'sitestoreproduct', 'controller' => 'statistics', 'action' => 'chart-data'), 'default', true) ?>');
                        for(let key in args)
                          url.searchParams.append(key, args[key]);
                        // while (scriptJquery('#my_chart').children().first().length) {
                        //   scriptJquery('#my_chart').remove(scriptJquery('#my_chart').children().first());
                        // }
                        scriptJquery('#loading').css('display', 'block').injectSeaoCustom(scriptJquery('#my_chart'));
                        scriptJquery.ajax({
                          url : url.toString(),
                          dataType : 'json',
                          data : {
                            format : 'json',
                          },
                          success : function(responseJSON) {
                            scriptJquery('#loading').css('display', 'none').injectSeaoCustom(scriptJquery('#sitestoreproduct_statistics_graph'));
                            google.charts.setOnLoadCallback(drawChart(responseJSON));
                          }
                        });
                      }

                  

                  google.charts.load(46, {'packages':['line']});
                      function drawChart(response) {
                      if(response.case == "all") {
                        var data = google.visualization.arrayToDataTable(response.data);
                      }
                      else {
                        var data = [];
                        for (var key in response.data) {
                          if (response.data.hasOwnProperty(key)) {
                            data.push([key, response.data[key]]);
                          }
                      }
                        var data = google.visualization.arrayToDataTable(data);
                      }
                        var options = {
                          chart: {
                            title: response.title,
                          },
                          colors: response.color,
                          lineWidth: response.width,
                        };
                        var chart = new google.charts.Line(document.getElementById('my_chart'));
                        chart.draw(data, options);
                      }
		    	    
		</script>
            
        </div>
      </div>
    </div>
	</div>	
</div>
<script type="text/javascript">
  window.addEventListener('load', function() {
    buildChart({
        'type' : 'all',
        'mode' : 'normal',
        'chunk' : 'dd',
        'period' : 'ww',
        'start' : 0,
        'offset' : 0,
        'store_id' : storeId,
        'prev_link' : prev
    });
  });
</script>
