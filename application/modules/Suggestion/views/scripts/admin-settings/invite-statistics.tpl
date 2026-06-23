<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions 
 * @package    Suggestion
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2010-08-17 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php if (empty($this->searchAjax)) : ?>
  <h2><?php echo $this->translate('Suggestions / Recommendations Plugin') ?></h2>

  <?php if (engine_count($this->navigation)): ?>
    <div class='tabs'>
      <?php
      // Render the menu
      echo $this->navigation()->menu()->setContainer($this->navigation)->render()
      ?>
    </div>
  <?php endif; ?>

  <div class='tabs'>
    <ul class="navigation">
      <?php if ($this->category == 'listview') : ?> 
      <li class="active">
        <?php  else : ?>
      <li>
        <?php endif; ?> 
        <?php
          // Render the menu
          //->setUlClass()
          echo $this->htmlLink(array('route' => 'suggestion_admin_setting_invite_statistics', 'category' => 'listview'), $this->translate('List View'), array(
          ))
        ?>
      </li>
      <?php if ($this->category == 'graphview') : ?> 
      <li class="active">
        <?php else : ?>
      <li>
        <?php endif; ?> 
          <?php
            //$this->navigation = $this->navigation_sub;
            // Render the menu
            //->setUlClass()
            echo $this->htmlLink(array('route' => 'suggestion_admin_setting_invite_statistics', 'category' => 'graphview'), $this->translate('Graph View'), array(
            ))
          ?>
      </li>
    </ul>
  </div>

  <?php if ($this->category == 'listview'): ?>

    <div class='admin_search'>
    <?php echo $this->formFilter->render($this) ?>
    </div>

    <script type="text/javascript">
      var currentOrder = '<?php echo $this->order ?>';
      var currentOrderDirection = '<?php echo $this->order_direction ?>';
      var changeOrder = function(order, default_direction) {
        // Just change direction
        if (order == currentOrder) {
          scriptJquery('#order_direction').val((currentOrderDirection == 'ASC' ? 'DESC' : 'ASC'));
        } else {
          scriptJquery('#order').val(order);
          scriptJquery('#order_direction').val(default_direction);
        }
        scriptJquery('#filter_form').submit();
      }
      var searchMembers = function(thisobj) {
        scriptJquery('#statistics_info').html( "<center><img src='<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Seaocore/externals/images/loadings.gif' alt='' /></center>");


        currentSearchParams = scriptJquery('#search_inviters').parent('form').seaoSerializeObject();
        // var getallcomposer = composeInstance.plugins;
        var param = (currentSearchParams ? currentSearchParams + '&' : '') + 'searchAjax=1&format=html&method=post';
        en4.core.request.send(scriptJquery.ajax({
        
          'url' : "<?php echo $this->url(array('action'  => 'invite-statistics'));?>",

          data: param,
          success: function( responseHTML)
          {
            scriptJquery('#statistics_info').html( responseHTML );
          }
        }), {
          'force': true
        });

      }

    </script>



    <br />

    <div id="statistics_info">
  <?php endif; ?>
  <?php endif; ?>
  <?php if ($this->category == 'listview'): ?>
    <div class='admin_results'>
      <div>
  <?php $count = $this->paginator->getTotalItemCount() ?>
        <?php echo $this->translate(array("%s inviter found", "%s inviters found", $count), $this->locale()->toNumber($count))
        ?>
      </div>
      <div>
  <?php
  echo $this->paginationControl($this->paginator, null, null, array(
      'pageAsQuery' => true,
      'query' => $this->formValues,
          //'params' => $this->formValues,
  ));
  ?>
      </div>
    </div>

    <br />

    <div class="admin_table_form">
      <form id='multimodify_form' method="post" action="<?php echo $this->url(array('action' => 'multi-modify')); ?>" onSubmit="multiModify()">
        <table class='admin_table'>
          <thead>
            <tr>       
              <th style='width: 1%;'><a href="javascript:void(0);" onclick="javascript:changeOrder('user_id', 'DESC');"><?php echo $this->translate("ID") ?></a></th>
              <th><a href="javascript:void(0);" onclick="javascript:changeOrder('displayname', 'ASC');"><?php echo $this->translate("Display Name") ?></a></th>
              <th><a href="javascript:void(0);" onclick="javascript:changeOrder('username', 'ASC');"><?php echo $this->translate("Username") ?></a></th>
              <th style='width: 1%;'><a href="javascript:void(0);" onclick="javascript:changeOrder('email', 'ASC');"><?php echo $this->translate("Email") ?></a></th>   

              <th style='width: 1%;'><a href="javascript:void(0);" onclick="javascript:changeOrder('totalInvites', 'ASC');"><?php echo $this->translate("Total Sent Invites") ?></a></th>
              <th style='width: 1%;'><a href="javascript:void(0);" onclick="javascript:changeOrder('signedup', 'ASC');"><?php echo $this->translate("Total Referred Invites") ?></a></th>       
            </tr>
          </thead>
          <tbody>
            <?php if (engine_count($this->paginator)): ?>
              <?php
              foreach ($this->paginator as $item ) :
                $user = $this->item('user', $item['user_id']);
                ?>
                <tr>            
                  <td><?php echo $item['user_id'] ?></td>
                  <td class='admin_table_bold'>
                    <?php
                    echo $this->htmlLink($user->getHref(), $this->string()->truncate($user->getTitle(), 10), array('target' => '_blank'))
                    ?>
                  </td>
                  <td class='admin_table_user'><?php echo $this->htmlLink($user->getHref(), $user->username, array('target' => '_blank')) ?></td>
                  <td class='admin_table_email'>
                    <?php if (!$this->hideEmails): ?>
                      <a href="mailto:<?php echo $item['email'] ?>"><?php echo $item['email'] ?></a>
                    <?php else: ?>
                      (hidden)
      <?php endif; ?>
                  </td>
                  <td class='admin_table_user'>
                    <a href= "<?php echo $this->url(array( 'module' => 'suggestion', 'controller' => 'settings', 'action' => 'show-refered-user', 'user_id' => $item['user_id'], 'type_of_user' => '1' ), "admin_default" ); ?>" >
                      <?php echo $item['totalInvites']; ?> 
                    </a>
                  </td>
                  <td class='admin_table_user'>
                    <a href= "<?php echo $this->url(array( 'module' => 'suggestion', 'controller' => 'settings', 'action' => 'show-refered-user', 'user_id' => $item['user_id'], 'type_of_user' => '2' ), "admin_default" ); ?>" >
                        <?php echo $item['signedup']; ?> 
                    </a>
                  </td>

                </tr>
              <?php endforeach; ?>
  <?php endif; ?>
          </tbody>
        </table>
        <br /> 
      </form>
    </div>
  <?php if (empty($this->searchAjax)) : ?>
    </div>
  <?php endif; ?>
<?php endif; ?>

<?php // GRAPH VIEW  ?> 


<?php if ($this->category == 'graphview') : ?>
  <div style="clear:both;height:15px;"></div>
  <div class="cadmc_statistics">
    <div class="suggestion_invite_statistics" id ="suggestion_invite_statistics" >
      <p>
  <?php echo $this->translate("Use the below filter to observe various metrics of your invites over different time periods.") ?>
      </p>
      <div class="cadmc_statistics_search" >
  <?php echo $this->formFilterGraph->render($this) ?>
      </div>
      <br><br><br><br>
      <div class="cadmc_statistics_nav">
        <a id="admin_stats_offset_previous"  class='buttonlink icon_previous' onclick="processStatisticsPage(-1);" href="javascript:void(0);" style="float:left;"><?php echo $this->translate("Previous") ?></a>
        <a id="admin_stats_offset_next" class='buttonlink_right icon_next' onclick="processStatisticsPage(1);" href="javascript:void(0);" style="display:none;float:right;"><?php echo $this->translate("Next") ?></a>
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
          var earliest_date = '<?php echo $this->earliest_ad_date ?>';
            var startObject = '<?php echo $this->startObject ?>';

            if (args.offset < 0) {
              switch (args.period) {
                case 'ww':
                  startObject = startObject - (Math.abs(args.offset) * 7 * 86400);
                  break;

                case 'MM':
                  startObject = startObject - (Math.abs(args.offset) * 31 * 86400);
                  break;

                case 'y':
                  startObject = startObject - (Math.abs(args.offset) * 366 * 86400);
                  break;
              }
              scriptJquery('#admin_stats_offset_previous').css('display', (startObject > earliest_date ? '' : 'none'));
            }
            else if (args.offset > 0) {
              scriptJquery('#admin_stats_offset_previous').css('display', 'block');
            }
            else if (args.offset == 0) {
              switch (args.period) {
                case 'ww':
                  if (typeof args.prev_link != 'undefined') {
                    scriptJquery('#admin_stats_offset_previous').css('display', (args.prev_link >= 1 ? '' : 'none'));
                  }
                  else {
                    scriptJquery('#admin_stats_offset_previous').css('display', (startObject > earliest_date ? '' : 'none'));
                  }
                  break;

                case 'MM':
                  startObject = '<?php echo mktime(0, 0, 0, date('m', $this->startObject), 1, date('Y', $this->startObject)) ?>';
                  scriptJquery('#admin_stats_offset_previous').css('display', (startObject > earliest_date ? '' : 'none'));
                  break;

                case 'y':
                  startObject = '<?php echo mktime(0, 0, 0, 1, 1, date('Y', $this->startObject)) ?>';
                  scriptJquery('#admin_stats_offset_previous').css('display', (startObject > earliest_date ? '' : 'none'));
                  break;
              }
            }

            // currentArgs = args;
          currentArgs = args;
          scriptJquery('#admin_stats_offset_next').css('display', (args.offset < 0 ? '' : 'none'));
          var url = "<?php echo $this->layout()->staticBaseUrl ?>"+"seaocore/invite/chart-data";
          url = url + '?' + scriptJquery.param(args);
          while (scriptJquery('#my_chart').firstChild) {
            scriptJquery('#my_chart').removeChild(scriptJquery('#my_chart').firstChild);
          }
          scriptJquery('#loading').css('display', '').appendTo(document.getElementById('my_chart'));
          var req = scriptJquery.ajax({
            url : url.toString(),
            data : {
              format : 'json',
            },
            complete : function(responseJSON) {
              scriptJquery('#loading').css('display', 'none').appendTo(document.getElementById('suggestion_invite_statistics'));
              google.charts.setOnLoadCallback(drawChart(responseJSON.responseJSON));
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
            title: response.title,
            legend: { position: 'bottom' }
          };
          var chart = new google.charts.Line(document.getElementById('my_chart'));
          chart.draw(data, options);
        }
      </script>


      
    </div>	
  </div>

  <div>
    <form name="setSession_form" method="post" id="setSession_form" action="<?php echo $this->url(array('module' => 'communityad', 'controller' => 'index', 'action' => 'set-session'), 'default', true) ?>">
      <input type="hidden" name="ad_ids_session" id="ad_ids_session">
    </form>
  </div>

  <script type="text/javascript">
    function setSession(id) {
      document.getElementById("ad_ids_session").value = id;
      document.getElementById("setSession_form").submit();
    }
  </script>


<?php endif; ?>

  <script type="text/javascript">

    var optn1 = document.createElement("OPTION");
    optn1.text = '<?php echo $this->translate("By Week") ?>';
    optn1.value = '<?php echo Zend_Date::WEEK; ?>';
    var optn2 = document.createElement("OPTION");
    optn2.text = '<?php echo $this->translate("By Month") ?>';
    optn2.value = '<?php echo Zend_Date::MONTH; ?>';

    window.addEventListener('load',function(event) {
      filterDropdown(document.getElementById('period'))
    });

    scriptJquery('#period').on('change',function(event) {
      filterDropdown(this);
    });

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

  <style type="text/css">
    a.icon_next{
      padding-right: 20px;
      background-position: top right;
      background-repeat: no-repeat;
      font-weight: bold;
    } 
    .cadmc_statistics_search {
      margin-bottom: 30px;

    }
    .custom-divs {
      display: inline-block;
      padding-left: 17px;
      margin-top: 10px;
    }
    .custom-divs-first {
      display: inline-block;
      margin-top: 10px;
    }
      button#submit{
      margin-left: 10px;
      margin-top: 17px;
    }
    object{
          margin-top: 50px;
    }
    .label-field{
      margin-top: 5px; 
    }
    .my_chart {
    height: 450px;
    margin: 20px;
  }
  #loading {
    width: inherit;
    height: inherit;
    background-position: center 10%;
    background-repeat: no-repeat;
    background-image: url(application/modules/Core/externals/images/large-loading.gif);
  }
  </style>