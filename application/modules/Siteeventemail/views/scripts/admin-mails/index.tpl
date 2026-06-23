<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventemail
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<script type="text/javascript">

    window.addEventListener('DOMContentLoaded', function(){
        var e1 = scriptJquery('#siteeventemail_reminder-1');
        var e2 = scriptJquery('#siteeventemail_finish_event-1');
        var e3 = scriptJquery('#siteeventemail_reminder-0');
        var e4 = scriptJquery('#siteeventemail_finish_event-0');
        var e5 = scriptJquery('#siteeventemail_demo');
        scriptJquery('#siteeventemail_reminder_options-wrapper').css('display', (e1.is(':checked') ? 'block' : 'none'));
        scriptJquery('#siteeventemail_finish_event_options-wrapper').css('display', (e2.is(':checked') ? 'block' : 'none'));
        scriptJquery('#siteeventemail_demo-wrapper').css('display', (e1.is(':checked') || e2.is(':checked') ? 'block' : 'none'));

        scriptJquery('#siteeventemail_admin-wrapper').css('display', (e5.is(':checked') && (e1.is(':checked') || e2.is(':checked')) ? 'block' : 'none'));

        scriptJquery('#siteeventemail_finish_event-1').on('click', function() {
            scriptJquery('#siteeventemail_finish_event_options-wrapper').css('display', (scriptJquery(this).is(':checked') ? 'block' : 'none'));
            scriptJquery('#siteeventemail_demo-wrapper').css('display', (scriptJquery(this).is(':checked') || e1.is(':checked') ? 'block' : 'none'));
            scriptJquery('#siteeventemail_admin-wrapper').css('display', (e5.is(':checked') && scriptJquery(this).is(':checked') || e1.is(':checked') ? 'block' : 'none'));

        });

        scriptJquery('#siteeventemail_finish_event-0').on('click', function() {
            scriptJquery('#siteeventemail_finish_event_options-wrapper').css('display', (scriptJquery(this).is(':checked') ? 'none' : 'block'));
            scriptJquery('#siteeventemail_demo-wrapper').css('display', (scriptJquery(this).is(':checked') && e3.is(':checked') ? 'none' : 'block'));
            if (e5.is(':checked') == true) {
                scriptJquery('#siteeventemail_admin-wrapper').css('display', (scriptJquery(this).is(':checked') && e3.is(':checked') ? 'none' : 'block'));
            }
            else {
                scriptJquery('#siteeventemail_admin-wrapper').css('display', 'none');
            }

        });

        scriptJquery('#siteeventemail_reminder-1').on('click', function() {
            scriptJquery('#siteeventemail_reminder_options-wrapper').css('display', (scriptJquery(this).is(':checked') ? 'block' : 'none'));
            scriptJquery('#siteeventemail_demo-wrapper').css('display', (scriptJquery(this).is(':checked') || e2.is(':checked') ? 'block' : 'none'));
            scriptJquery('#siteeventemail_admin-wrapper').css('display', (e5.is(':checked') && (scriptJquery(this).is(':checked') || e2.is(':checked')) ? 'block' : 'none'));
        });

        scriptJquery('#siteeventemail_reminder-0').on('click', function() {
            scriptJquery('#siteeventemail_reminder_options-wrapper').css('display', (scriptJquery(this).is(':checked') ? 'none' : 'block'));
            scriptJquery('#siteeventemail_demo-wrapper').css('display', (scriptJquery(this).is(':checked') && e4.is(':checked') ? 'none' : 'block'));
            if (e5.is(':checked') == true) {
                scriptJquery('#siteeventemail_admin-wrapper').css('display', (scriptJquery(this).is(':checked') && e4.is(':checked') ? 'none' : 'block'));
            }
            else {
                scriptJquery('#siteeventemail_admin-wrapper').css('display', 'none');
            }
        });

        scriptJquery('#siteeventemail_demo').on('click', function() {
            scriptJquery('#siteeventemail_admin-wrapper').css('display', (scriptJquery(this).is(':checked') && (e1.is(':checked') || e2.is(':checked')) ? 'block' : 'none'));
        });

    });
</script>

<h2>
    <?php echo $this->translate('Advanced Events Plugin'); ?>
</h2>
<?php if (engine_count($this->navigationEvent)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigationEvent)->render() ?>
    </div>
<?php endif; ?>

<div class='clear siteevent_settings_form'>
    <div class='settings'>
        <?php echo $this->form->render($this) ?>
    </div>
</div>