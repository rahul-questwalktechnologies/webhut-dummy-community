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
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>
<script type="text/javascript">

// filter the dropdown of form used to filter graphical stats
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

	// add an option to the dropdown
  function addOption(option,value )
  {
    var addoption = false;
		for (var i = (document.getElementById('chunk').options.length-1); i >= 0; i--) {
			var val = document.getElementById('chunk').options[ i ].value; 
			if (val == value) {
				addoption = true;
				break; 
			}
		}
		if(!addoption) {
			document.getElementById('chunk').options.add(option);
		}
  }

	// remove an option from the dropdown
	function removeOption(value) 
  {
    for (var i = (document.getElementById('chunk').options.length-1); i >= 0; i--) 
    { 
      var val = document.getElementById('chunk').options[ i ].value; 
      if (val == value) {
				document.getElementById('chunk').options[i] = null;
				break; 
      }
    } 
  }
</script>
<div class="generic_layout_container layout_middle">
	<div class="generic_layout_container layout_core_content">
	<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/payment_navigation_views.tpl'; ?>

		<div class="layout_middle">
			<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/edit_tabs.tpl'; ?>
			<div class="sitepage_edit_content">
					<div class="sitepage_edit_header">
						<?php echo $this->htmlLink(Engine_Api::_()->sitepage()->getHref($this->sitepage->page_id, $this->sitepage->owner_id, $this->sitepage->getSlug()),$this->translate('VIEW_PAGE')) ?>
						<?php if($this->sitepage->draft == 0) echo $this->htmlLink(array('route' => 'sitepage_publish', 'page_id' => $this->sitepage->page_id), $this->translate('Mark As Live'), array('class'=>'smoothbox')) ?>
						<h3><?php echo $this->translate('Dashboard: ').$this->sitepage->title; ?></h3>
					</div>
					<div id="show_tab_content">
						<div class="sitepage_edit_insights_table">
						    <table>
								<thead>
									<tr>
									  	<th><?php echo $this->translate('Total Views') ?></th>
										  <th><?php echo $this->translate('Total Likes') ?></th>
											<?php if(!empty($this->show_comments)) : ?>
												<th><?php echo $this->translate('Total Comments') ?></th>
											<?php endif; ?>
										<th><?php echo $this->translate('Monthly Active Users') ?></th>
									</tr>
								</thead>
						      <tbody>
									<tr>
										<td><?php echo number_format($this->total_views); ?></td>
										<td><?php echo number_format($this->total_likes); ?></td>
											<?php if(!empty($this->show_comments)) : ?>
												<td><?php echo number_format($this->total_comments); ?></td>
											<?php endif; ?>
										<td><?php echo number_format($this->total_users); ?></td>
									</tr>
						      </tbody>
						    </table>
						</div>
						<div class="sitepage_edit_insights">
							<div>
							    <h4><?php echo $this->translate("Page Insights") ?></h4>
							    <p>
							      <?php echo $this->translate("Use the below filter to observe various metrics of your page over different time periods.") ?>
							    </p>
								<div class="sitepage_edit_insights_search">
									<?php echo $this->filterForm->render($this) ?>
								</div>
							    <div class="sitepage_statistics" id ="sitepage_statistics">
							    	<div class="sitepage_edit_insights_nav">
										<a id="admin_stats_offset_previous"  class='icon_previous' onclick="processStatisticsPage(-1);"><?php echo $this->translate("Previous") ?></a>
										<a id="admin_stats_offset_next"   class='icon_next' onclick="processStatisticsPage(1);" style="display: none;"><?php echo $this->translate("Next") ?></a>
									</div>
									<div id="my_chart" class="my_chart"></div>
									<div id="loading" style="display: none"></div>
									<script type="text/javascript" src="https://www.gstatic.com/charts/loader.js"></script>
									  <script type="text/javascript">
									    var currentArgs = {};
									    var processStatisticsFilter = function(formElement) {
									    	var data = {};
										    var vals = scriptJquery(formElement).serializeArray().forEach((item)=>{
									        data[item.name] = item.value;
										    });
									      data['offset'] = 0;
									      buildChart(data);
									      return false;
									    }
									    var processStatisticsPage = function(count) {
									      var args = Object.assign(currentArgs);
									      args.offset += count;
									      buildChart(args);
									    }
									    var buildChart = function(args) {
									      currentArgs = args;
									      scriptJquery('#admin_stats_offset_next').css('display', (args.offset < 0 ? '' : 'none'));
									      
									      var url = '<?php echo $this->url(array('action' => 'chart-data')) ?>';
												url = url + '?' + scriptJquery.param(args);

									      while (document.getElementById('my_chart').firstChild) {
									        document.getElementById('my_chart').removeChild(document.getElementById('my_chart').firstChild);
									      }
									      scriptJquery('#loading').css('display', '').appendTo(scriptJquery('#my_chart'));
									      var req = scriptJquery.ajax({
									        url : url.toString(),
									        dataType : 'json',
									        data : {
									          format : 'json',
									        },
									        complete : function(responseJSON) {
									          scriptJquery('#loading').css('display', 'none').appendTo(scriptJquery('#sitepage_statistics'));
									          google.charts.setOnLoadCallback(drawChart(responseJSON));
									        }
									      });
									      setTimeout(function() {
									        en4.core.request.send(req);
									      }, 1000);
									    }
									      buildChart({
									        'type' : 'all',
									        'mode' : 'normal',
									        'chunk' : 'dd',
									        'period' : 'ww',
									        'start' : 0,
									        'offset' : 0
									    });
									    google.charts.load(48, {'packages':['line']});
									    function drawChart(response) {
  									    if(response.responseJSON.case == "all") {
										    	var data = google.visualization.arrayToDataTable(response.responseJSON.data);
										    } else {
									    		var data = google.visualization.arrayToDataTable(Object.entries(response.responseJSON.data));
									    	}
		
									      var options = {
									        chart: {
						                title: response.title,
							            }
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
		</div>
    </div>  
</div>