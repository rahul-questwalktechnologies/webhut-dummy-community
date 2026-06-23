<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent_dashboard.css');
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/scripts/core.js');
?>
<?php include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/_DashboardNavigation.tpl'; ?>
<div class="siteevent_dashboard_content">
<?php echo $this->partial('application/modules/Siteevent/views/scripts/dashboard/header.tpl', array('siteevent' => $this->siteevent)); ?>
<div class="layout_middle">
    <?php //include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/edit_tabs.tpl';  ?>
    <div class="siteevent_event_form">

        <div id="show_tab_content">
            <?php //endif;  ?>
            <div class="siteevent_post_announcement">
                <?php echo $this->form->render($this); ?>
            </div>
            <br />	
            <div id="show_tab_content_child">
            </div>

        </div>
    </div>
</div>
    </div>
<?php //endif;  ?>
<?php
$dateFormat = $this->locale()->useDateLocaleFormat();
$calendarFormatString = trim(preg_replace('/\w/', '$0/', $dateFormat), '/');
$calendarFormatString = str_replace('y', 'Y', $calendarFormatString);
?>
<script type="text/javascript">
    seao_dateFormat = '<?php echo $this->locale()->useDateLocaleFormat(); ?>';
    function updateTextFields(option) {
        if (option == 0) {
            if (scriptJquery('#expirydate-wrapper').length)
                scriptJquery('#expirydate-wrapper').attr('style','display:none');
        }
        else {
            if (scriptJquery('#expirydate-wrapper').length)
                scriptJquery('#expirydate-wrapper').attr('style','display:block');
        }
    }
</script>
<script type="text/javascript">

    en4.core.runonce.add(function()
    {
        en4.core.runonce.add(function init()
        {
            monthList = [];
            myCal = new Calendar({'start_cal[date]': '<?php echo $calendarFormatString; ?>', 'end_cal[date]': '<?php echo $calendarFormatString; ?>'}, {
                classes: ['event_calendar'],
                pad: 0,
                direction: 0
            });
        });
    });


    window.addEventListener('DOMContentLoaded', function() {
        if (scriptJquery('#expirydate-minute').length) {
            scriptJquery('#expirydate-minute').attr('style','display:none');
        }

        if (scriptJquery('#expirydate-ampm').length) {
            scriptJquery('#expirydate-ampm').attr('style','display:none');
        }

        if (scriptJquery('#expirydate-hour').length) {
            scriptJquery('#expirydate-hour').attr('style','display:none');
        }

        if (scriptJquery('#startdate-minute').length) {
            scriptJquery('#startdate-minute').attr('style','display:none');
        }

        if (scriptJquery('#startdate-ampm').length) {
            scriptJquery('#startdate-ampm').attr('style','display:none');
        }

        if (scriptJquery('#startdate-hour').length) {
            scriptJquery('#startdate-hour').attr('style','display:none');
        }
    });

    if (scriptJquery('#expirydate-minute').length) {
        scriptJquery('#expirydate-minute').attr('style','display:none');
    }

    if (scriptJquery('#expirydate-ampm').length) {
        scriptJquery('#expirydate-ampm').attr('style','display:none');
    }

    if (scriptJquery('#expirydate-hour').length) {
        scriptJquery('#expirydate-hour').attr('style','display:none');
    }

    if (scriptJquery('#startdate-minute').length) {
        scriptJquery('#startdate-minute').attr('style','display:none');
    }

    if (scriptJquery('#startdate-ampm').length) {
        scriptJquery('#startdate-ampm').attr('style','display:none');
    }

    if (scriptJquery('#startdate-hour').length) {
        scriptJquery('#startdate-hour').attr('style','display:none');
    }
</script>