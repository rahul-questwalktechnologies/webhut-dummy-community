<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: notification-settings.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<script type="text/javascript">
    var notification = 1;
    var email = 1;
    en4.core.runonce.add(function () {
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

    window.addEventListener('DOMContentLoaded', function(){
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
        if (document.getElementById('notification').checked == true) {
            notificationSettings('block');
            if (scriptJquery('#action_notification-posted').length)
                scriptJquery('#action_notification-posted').attr('checked', true);
            if (scriptJquery('#action_notification-created').length)
                scriptJquery('#action_notification-created').attr('checked', true);
            if (scriptJquery('#action_notification-like').length)
                scriptJquery('#action_notification-like').attr('checked', true);
            if (scriptJquery('#action_notification-comment').length)
                scriptJquery('#action_notification-comment').attr('checked', true);
            if (scriptJquery('#action_notification-discussion').length)
                scriptJquery('#action_notification-discussion').attr('checked', true);
        } else {
            notificationSettings('none');
            if (scriptJquery('#action_notification-posted').length)
                scriptJquery('#action_notification-posted').attr('checked', false);
            if (scriptJquery('#action_notification-created').length)
                scriptJquery('#action_notification-created').attr('checked', false);
            if (scriptJquery('#action_notification-like').length)
                scriptJquery('#action_notification-like').attr('checked', false);
            if (scriptJquery('#action_notification-comment').length)
                scriptJquery('#action_notification-comment').attr('checked', false);
            if (scriptJquery('#action_notification-discussion').length)
                scriptJquery('#action_notification-discussion').attr('checked', false);
        }
    }

    function showEmailAction() {
        if (document.getElementById('email').checked == true) {
            emailSettings('block');
            if (scriptJquery('#action_email-posted').length)
                scriptJquery('#action_email-posted').attr('checked', true);

        } else {
            emailSettings('none');
            if (scriptJquery('#action_email-posted').length)
                scriptJquery('#action_email-posted').attr('checked', false);
        }
    }

    function notificationSettings(option) {
        setTimeout(function () {
            if (scriptJquery('#action_notification-wrapper').length) {
                if (option == 'block') {
                    scriptJquery('#action_notification-wrapper')[0].style.display = 'block';
                } else if (option == 'none') {
                    scriptJquery('#action_notification-wrapper')[0].style.display = 'none';
                }
            }
        }, '50');
    }

    function emailSettings(option) {
        setTimeout(function () {
            if (scriptJquery('#action_email-wrapper').length) {
                if (option == 'block') {
                    scriptJquery('#action_email-wrapper')[0].style.display = 'block';
                } else if (option == 'none') {
                    scriptJquery('#action_email-wrapper')[0].style.display = 'none';
                }
            }
        }, '50');
    }

</script>

<script type="text/javascript" >
    var submitformajax = 1;
    //var manage_admin_formsubmit = 1;
</script>

<div class="global_form_popup">
<?php echo $this->form->render($this); ?>

</div>