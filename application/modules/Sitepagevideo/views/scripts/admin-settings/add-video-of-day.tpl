<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagevideo
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-video-of-day.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

?>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<?php
// $this->headScript()
//         ->appendFile($this->layout()->staticBaseUrl .'externals/calendar/calendar.compat.js');
// $this->headLink()
//         ->appendStylesheet($this->layout()->staticBaseUrl .'externals/calendar/styles.css');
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
          url: '<?php echo $this->url(array('module' => 'sitepagevideo', 'controller' => 'settings', 'action' => 'get-video'), 'admin_default', true) ?>',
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
        option: function(token, escape) {
          var choice = scriptJquery.crtEle('div', {'class': 'autocompleter-choices1', 'id':token.label}).html(token.photo);

          scriptJquery.crtEle('div', {'class': 'autocompleter-choice1'}).html(token.label).injectSeaoCustom(choice);

          choice.data('autocompleteChoice', token);

          return choice;
        }
      },
      onItemAdd: function(value, $item) {
        document.getElementById('resource_id').value = this.options[value].id;           
      }
    });


  });
</script>
<script type="text/javascript">

  window.addEventListener('DOMContentLoaded', function() {
    if(scriptJquery('#starttime-minute')) {
      scriptJquery('#starttime-minute').css('display','none');
    }
    if(scriptJquery('#starttime-ampm')) {
      scriptJquery('#starttime-ampm').css('display','none');
    }
    if(scriptJquery('#starttime-hour')) {
      scriptJquery('#starttime-hour').css('display','none');
    }

    //End date work
    if(scriptJquery('#endtime-minute')) {
      scriptJquery('#endtime-minute').css('display','none');
    }
    if(scriptJquery('#endtime-ampm')) {
      scriptJquery('#endtime-ampm').css('display','none');
    }
    if(scriptJquery('#endtime-hour')) {
      scriptJquery('#endtime-hour').css('display','none');
    }
    ///// End End date work

  });
</script>
<div class="settings global_form_popup">
  <?php echo $this->form->setAttrib('class', 'global_form')->render($this) ?>
  <?php //echo $this->form->render($this) ?>
</div>
