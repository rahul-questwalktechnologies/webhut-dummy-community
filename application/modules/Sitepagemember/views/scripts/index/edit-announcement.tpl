<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagemember
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit-announcement.tpl 2013-03-18 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitepage/externals/styles/style_sitepage_dashboard.css'); ?>

<?php //if (empty($this->is_ajax)) : ?>
	<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/payment_navigation_views.tpl'; ?>
	<div class="layout_middle">
		<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/edit_tabs.tpl'; ?>
		<div class="sitepage_edit_content">
			<div class="sitepage_edit_header">
			
				<a href='<?php echo $this->url(array('page_url' => Engine_Api::_()->sitepage()->getPageUrl($this->page_id)), 'sitepage_entry_view', true) ?>'><?php echo $this->translate('View Page'); ?></a>
				
				<a style="margin-right:7px;" href='<?php echo $this->url(array('action' => 'announcements', 'page_id' => $this->page_id), 'sitepage_dashboard', true) ?>'><?php echo $this->translate('Back to Manage Announcements'); ?></a>
				
				<h3><?php echo $this->translate('Dashboard: ').$this->sitepage->title; ?></h3>
			</div>
			<div id="show_tab_content">
<?php //endif; ?>

			<div class="sitepage_post_announcement">
				<?php echo $this->form->render($this); ?>
			</div>
<br />	
<div id="show_tab_content_child">
</div>
<?php //if (empty($this->is_ajax)) : ?>
	</div>
</div>
</div>
<?php //endif; ?>

<script type="text/javascript">

	function updateTextFields(option) {
		if(option == 0) {
			if (scriptJquery('#expirydate-wrapper').length)
				scriptJquery('#expirydate-wrapper').css('display','none');
		}
		else {
			if (scriptJquery('#expirydate-wrapper').length)
				scriptJquery('#expirydate-wrapper').css('display','block');
		}
	}
</script>
<script type="text/javascript">

  en4.core.runonce.add(function()
  {
    en4.core.runonce.add(function init()
    {
      monthList = [];
      myCal = new Calendar({ 'start_cal[date]': 'M d Y', 'end_cal[date]' : 'M d Y' }, {
        classes: ['event_calendar'],
        pad: 0,
        direction: 0
      });
    });
  });


  en4.core.runonce.add(function(){

    // check end date and make it the same date if it's too
    cal_startdate.calendars[0].start = new Date( document.getElementById('startdate-date').value );
    // redraw calendar
    cal_startdate.navigate(cal_startdate.calendars[0], 'm', 1);
    cal_startdate.navigate(cal_startdate.calendars[0], 'm', -1);

    cal_startdate_onHideStart();
    // cal_endtime_onHideStart();
  });

  var cal_startdate_onHideStart = function() {
    // check end date and make it the same date if it's too
    cal_expirydate.calendars[0].start = new Date( scriptJquery('#startdate-date').val() );
    // redraw calendar
    cal_expirydate.navigate(cal_expirydate.calendars[0], 'm', 1);
    cal_expirydate.navigate(cal_expirydate.calendars[0], 'm', -1);
  }
  
  var cal_expirydate_onHideStart = function() {
    // check start date and make it the same date if it's too
    cal_startdate.calendars[0].end = new Date( scriptJquery('#expirydate-date').val() );
    // redraw calendar
    cal_startdate.navigate(cal_startdate.calendars[0], 'm', 1);
    cal_startdate.navigate(cal_startdate.calendars[0], 'm', -1);
  }

  window.addEventListener('DOMContentLoaded', function() {
    if(scriptJquery('#expirydate-minute').length) {
      scriptJquery('#expirydate-minute').css('display','none');
    }
    
    if(scriptJquery('#expirydate-ampm').length) {
      scriptJquery('#expirydate-ampm').css('display','none');
    }
    
    if(scriptJquery('#expirydate-hour').length) {
      scriptJquery('#expirydate-hour').css('display','none');
    }
    
    if(scriptJquery('#startdate-minute').length) {
      scriptJquery('#startdate-minute').css('display','none');
    }
    
    if(scriptJquery('#startdate-ampm').length) {
      scriptJquery('#startdate-ampm').css('display','none');
    }
    
    if(scriptJquery('#startdate-hour').length) {
      scriptJquery('#startdate-hour').css('display','none');
    }
  });
  
	if(scriptJquery('#expirydate-minute').length) {
		scriptJquery('#expirydate-minute').css('display','none');
	}
	
	if(scriptJquery('#expirydate-ampm').length) {
		scriptJquery('#expirydate-ampm').css('display','none');
	}
	
	if(scriptJquery('#expirydate-hour').length) {
		scriptJquery('#expirydate-hour').css('display','none');
	}
	
	if(scriptJquery('#startdate-minute').length) {
		scriptJquery('#startdate-minute').css('display','none');
	}
	
	if(scriptJquery('#startdate-ampm').length) {
		scriptJquery('#startdate-ampm').css('display','none');
	}
	
	if(scriptJquery('#startdate-hour').length) {
		scriptJquery('#startdate-hour').css('display','none');
	}
</script>
