<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-store.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
  en4.core.runonce.add(function()
  {
    scriptJquery('#title').selectize({
      maxItems: 1,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: false,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('module' => 'sitestore', 'controller' => 'items', 'action' => 'getsitestoreitem'), 'admin_default', true) ?>',
          data: { 
            text: query,               
          },
          success: function (transformed) {
            callback(transformed);
          },
          error: function () {
            callback([]);
          }
        });
      },
      render: {
        option: function(item, escape) {
          return '<ul class="selective-dropdown-list">'
          + '<li>'+item.photo+'<span class="selective-dropdown-list-title">'+ item.label + '</span>'+'</li> '
          + '</ul>';
        }
      },
      onChange: function(value) {
        scriptJquery('#store_id').val(this.options[value].id);            
      }
    });
  });
</script>
<script type="text/javascript">

  en4.core.runonce.add(function(){

  window.addEventListener('DOMContentLoaded', function() {
    const CALENDER_DATE_FORMAT = "mm/dd/yy";
    const startDateEl = scriptJquery('#starttime-date');
    const endDateEl = scriptJquery('#endtime-date');

    startDateEl.attr('type', 'text').datepicker({
      dateFormat: CALENDER_DATE_FORMAT,
      minDate: startDateEl.val()
    }).on('change', function(ev) {
      endDateEl.datepicker('option', 'minDate', startDateEl.val());
    });

    endDateEl.attr('type', 'text').datepicker({
      dateFormat: CALENDER_DATE_FORMAT,
      minDate: endDateEl.val()
    }).on('change', function(ev) {
      startDateEl.datepicker('option', 'maxDate', endDateEl.val());
    });

    if(document.getElementById('starttime-minute')) {
      document.getElementById('starttime-minute').style.display= 'none';
    }
    if(document.getElementById('starttime-ampm')) {
      document.getElementById('starttime-ampm').style.display= 'none';
    }
    if(document.getElementById('starttime-hour')) {
      document.getElementById('starttime-hour').style.display= 'none';
    }

    //End date work
    if(document.getElementById('endtime-minute')) {
      document.getElementById('endtime-minute').style.display= 'none';
    }
    if(document.getElementById('endtime-ampm')) {
      document.getElementById('endtime-ampm').style.display= 'none';
    }
    if(document.getElementById('endtime-hour')) {
      document.getElementById('endtime-hour').style.display= 'none';
    }
  });
</script>
<div class="settings global_form_popup">
  <?php echo $this->form->setAttrib('class', 'global_form')->render($this) ?>
</div>
