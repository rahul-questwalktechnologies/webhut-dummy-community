<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitealbum
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-album-of-day.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */

?>
<?php
$this->headScript()
->appendFile($this->layout()->staticBaseUrl .'externals/calendar/calendar.compat.js');
$this->headLink()
->appendStylesheet($this->layout()->staticBaseUrl .'externals/calendar/styles.css');

 $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
	en4.core.runonce.add(function() {

   var contentAutocomplete = scriptJquery('#title').selectize({
      maxItems: 1,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: true,
      render: {
        option: function(item, escape) {
         return `<div>
         <span class="option-image">${item.photo}</span>
         <span class="option-label">${item.label}</span>
         </div>`;
       }
     },
     onItemAdd: function(value, $item) {
      if(value in this.options) {
        document.getElementById('resource_id').value = this.options[value].id;
      }
    },
    load: function(query, callback) {
      if (!query.length) return callback();
      scriptJquery.ajax({
        url: '<?php echo $this->url(array('module' => 'sitealbum', 'controller' => 'album', 'action' => 'get-album'), 'admin_default', true) ?>',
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
   // scriptJquery('#title').selectize({
   //  	maxItems: 10,
   //  	valueField: 'label',
   //  	labelField: 'label',
   //  	searchField: 'label',
   //  	create: true,
   //  	load: function(query, callback) {
   //  		if (!query.length) return callback();
   //  		scriptJquery.ajax({
   //  			url: '<?php //echo $this->url(array('module' => 'sitealbum', 'controller' => 'album', 'action' => 'get-album'), 'admin_default', true) ?>',
   //  			data: { value: query },
   //  			success: function (token) {
   //  				//callback(transformed);
   //  				var choice = scriptJquery.crtEle('li', {
   //  					'class': 'autocompleter-choices1',
   //  					'id':token.label,
   //  					'tabindex' : "-1"
   //  					}).html(token.photo);
   //  				scriptJquery.crtEle('div', {
   //  					'class': 'autocompleter-choice1'
   //  				}).html(token.label).appendTo(choice);

   //  				choice.data('autocompleteChoice', token);
   //          choice.appendTo(self.choices);
   //  			},
   //  			error: function () {
   //  				callback([]);
   //  			}
   //  		});
   //  	}
   //  });

    contentAutocomplete.on('onSelection', function(element, selected, value, input) {
      document.getElementById('resource_id').value = selected.data('autocompleteChoice').id;
    });
  });


</script>

<div class="settings global_form_popup">
	<?php echo $this->form->setAttrib('class', 'global_form')->render($this) ?>
	<?php //echo $this->form->render($this) ?>
</div>
<?php
$starttime = time();
$endtime= time();
$oldTz = date_default_timezone_get();
date_default_timezone_set($this->viewer()->timezone);
$start_date = date('m/d/Y',$starttime);
$end_date = date('m/d/Y',strtotime('+1 Days' ,$endtime));
date_default_timezone_set($oldTz);
?>
<script type="text/javascript">
	scriptJquery(document).ready(function() {
		isOnline(0);
	});
	function isOnline(value) {
		if(value == 1) {
			scriptJquery('#website-wrapper').show();
			scriptJquery('#location-wrapper').hide();
			scriptJquery('#location').val('');
		} else {
			scriptJquery('#website-wrapper').hide();
			scriptJquery('#location-wrapper').show();
			scriptJquery('#website').val('');
		}
	}

  function setEndMinDate( element, date ) {
    scriptJquery('#end_date-date').datepicker( 'option', 'minDate', date );
  }
</script>
