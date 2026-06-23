<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagemember
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create-announcement.tpl 2013-03-18 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitepage/externals/styles/style_sitepage_dashboard.css');
?>

		<?php //if (empty($this->is_ajax)) : ?>
			<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/payment_navigation_views.tpl'; ?>
			<div class="layout_middle">
				<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/edit_tabs.tpl'; ?>
				<div class="sitepage_edit_content">
					<div class="sitepage_edit_header">
						<a href='<?php echo $this->url(array('page_url' => Engine_Api::_()->sitepage()->getPageUrl($this->page_id)), 'sitepage_entry_view', true) ?>'>
							<?php echo $this->translate('View Page'); ?>
						</a>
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
