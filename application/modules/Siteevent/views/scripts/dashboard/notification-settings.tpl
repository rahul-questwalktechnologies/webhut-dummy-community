<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: notification-settings.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<script type="text/javascript">
    var notification = '<?php echo $this->notification; ?>';
    var email = '<?php echo $this->email; ?>';
    en4.core.runonce.add(function() {
        if (notification == 1) {
            notificationSettings('block');
        } else if (notification == '' || notification == 0) {
            notificationSettings('none');
        }

        if (email == 1) {
            emailSettings('block');
        } else if (email == '' || email == 0) {
            emailSettings('none');
        }
    });

    window.addEventListener('DOMContentLoaded', function() {
        if (notification == 1) {
            notificationSettings('block');
        } else if (notification == '' || notification == 0) {
            notificationSettings('none');
        }

        if (email == 1) {
            emailSettings('block');
        } else if (email == '' || email == 0) {
            emailSettings('none');
        }
    });

    function showNotificationAction() {
        if (scriptJquery('#notification').prop('checked') == true) {
            notificationSettings('block');
             if(scriptJquery('#action_notification-posted').length)
            scriptJquery('#action_notification-posted').prop('checked',true);
             if(scriptJquery('#action_notification-created').length)
            scriptJquery('#action_notification-created').prop('checked',true);
            if(scriptJquery('#action_notification-follow').length)
            scriptJquery('#action_notification-follow').prop('checked',true);
            if(scriptJquery('#action_notification-like').length)
            scriptJquery('#action_notification-like').prop('checked',true);
            if(scriptJquery('#action_notification-comment').length)
            scriptJquery('#action_notification-comment').prop('checked',true);
            if(scriptJquery('#action_notification-joined').length)
            scriptJquery('#action_notification-joined').prop('checked',true);
            if(scriptJquery('#action_notification-rsvp').length)
            scriptJquery('#action_notification-rsvp').prop('checked',true);
        
            if(scriptJquery('#action_notification-title').length)
            scriptJquery('#action_notification-title').prop('checked',true);            
            if(scriptJquery('#action_notification-location').length)
            scriptJquery('#action_notification-location').prop('checked',true);            
            if(scriptJquery('#action_notification-venue').length)
            scriptJquery('#action_notification-venue').prop('checked',true);            
            if(scriptJquery('#action_notification-time').length)
            scriptJquery('#action_notification-time').prop('checked',true);
        
        } else {
            notificationSettings('none');
            if(scriptJquery('#action_notification-posted').length)
            scriptJquery('#action_notification-posted').prop('checked',false);
            if(scriptJquery('#action_notification-created').length)
            scriptJquery('#action_notification-created').prop('checked',false);
            if(scriptJquery('#action_notification-follow').length)
            scriptJquery('#action_notification-follow').prop('checked',false);
            if(scriptJquery('#action_notification-like').length)
            scriptJquery('#action_notification-like').prop('checked',false);
            if(scriptJquery('#action_notification-comment').length)
            scriptJquery('#action_notification-comment').prop('checked',false);
            if(scriptJquery('#action_notification-joined').length)
            scriptJquery('#action_notification-joined').prop('checked',false);
            if(scriptJquery('#action_notification-rsvp').length)
            scriptJquery('#action_notification-rsvp').prop('checked',false);
            if(scriptJquery('#action_notification-title').length)
            scriptJquery('#action_notification-title').prop('checked',false);            
            if(scriptJquery('#action_notification-location').length)
            scriptJquery('#action_notification-location').prop('checked',false);            
            if(scriptJquery('#action_notification-venue').length)
            scriptJquery('#action_notification-venue').prop('checked',false);            
            if(scriptJquery('#action_notification-time').length)
            scriptJquery('#action_notification-time').prop('checked',false);
        }
    }

    function showEmailAction() {
        if (scriptJquery('#email').prop('checked') == true) {
            emailSettings('block');
            if(scriptJquery('#action_email-posted').length)
            scriptJquery('#action_email-posted').prop('checked',true);
            if(scriptJquery('#action_email-created').length)
            scriptJquery('#action_email-created').prop('checked',true);
            if(scriptJquery('#action_email-joined').length)
            scriptJquery('#action_email-joined').prop('checked',true);
            if(scriptJquery('#action_email-rsvp').length)
            scriptJquery('#action_email-rsvp').prop('checked',true);
        } else {
            emailSettings('none');
            if(scriptJquery('#action_email-posted').length)
            scriptJquery('#action_email-posted').prop('checked',false);
            if(scriptJquery('#action_email-created').length)
            scriptJquery('#action_email-created').prop('checked',false);
            if(scriptJquery('#action_email-joined').length)
            scriptJquery('#action_email-joined').prop('checked',false);
            if(scriptJquery('#action_email-rsvp').length)
            scriptJquery('#action_email-rsvp').prop('checked',false);
        }
    }

    function notificationSettings(option) {
        setTimeout(function() {
            if (scriptJquery('#action_notification-wrapper').length) {
                if (option == 'block') {
                    scriptJquery('#action_notification-wrapper').attr('style','display:block');
                } else if (option == 'none') {
                    scriptJquery('#action_notification-wrapper').attr('style','display:none');
                }
            }
        }, '50');
    }

    function emailSettings(option) {
        setTimeout(function() {
            if (scriptJquery('#action_email-wrapper').length) {
                if (option == 'block') {
                    scriptJquery('#action_email-wrapper').attr('style','display:block');
                } else if (option == 'none') {
                    scriptJquery('#action_email-wrapper').attr('style','display:none');
                }
            }
        }, '50');
    }

</script>

<script type="text/javascript" >
    var submitformajax = 1;
    //var manage_admin_formsubmit = 1;
</script>

<?php include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/_DashboardNavigation.tpl'; ?>

<div class="siteevent_dashboard_content">
    <?php echo $this->partial('application/modules/Siteevent/views/scripts/dashboard/header.tpl', array('siteevent' => $this->siteevent)); ?>
    <div class="siteevent_event_form">
        <?php echo $this->form->render($this); ?>
    </div>
    <div id="show_tab_content_child"></div>
</div>
</div>