<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php $this->tinyMCESEAO()->addJS(); ?>

<h2>
    <?php echo $this->translate('Advanced Events Plugin'); ?>
</h2>
<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>

<?php if (engine_count($this->navigationGeneral)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigationGeneral)->render() ?>
    </div>
<?php endif; ?>

<div class='seaocore_settings_form'>
    <div class='settings'>
        <?php
        echo $this->form->render($this);
        ?>
    </div>
</div>

<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function() {

        showAnnouncements('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.announcementeditor', 1) ?>');
        showDescription('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.bodyallow', 1); ?>');
        hideHostInfo('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.host', 1); ?>');
        showInviteRSVP('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.invite.rsvp.option', 1) ?>');
        showInviteOtherGuest('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.invite.other.guests', 1) ?>');

    });

    function showAnnouncements(option) {
        if (scriptJquery('#siteevent_announcementeditor-wrapper').length) {
            if (option == 1) {
                scriptJquery('#siteevent_announcementeditor-wrapper').attr('style','display:block');
            } else {
                scriptJquery('#siteevent_announcementeditor-wrapper').attr('style','display:none');
            }
        }
    }

    function showInviteRSVP(option) {
        if (scriptJquery('#siteevent_invite_rsvp_automatically-wrapper').length) {
            if (option == 1) {
                scriptJquery('#siteevent_invite_rsvp_automatically-wrapper').attr('style','display:none');
            } else {
                scriptJquery('#siteevent_invite_rsvp_automatically-wrapper').attr('style','display:block');
            }
        }
    }

    function showInviteOtherGuest(option) {
        if (scriptJquery('#siteevent_invite_other_automatically-wrapper').length) {
            if (option == 1) {
                scriptJquery('#siteevent_invite_other_automatically-wrapper').attr('style','display:none');
            } else {
                scriptJquery('#siteevent_invite_other_automatically-wrapper').attr('style','display:block');
            }
        }
    }

    function hideHostInfo(value) {
        if (value == 1) {
            scriptJquery('#siteevent_hostinfo-wrapper').attr('style','display:block');
            scriptJquery('#siteevent_hostOptions-wrapper').attr('style','display:block');
        } else {
            scriptJquery('#siteevent_hostinfo-wrapper').attr('style','display:none');
            scriptJquery('#siteevent_hostOptions-wrapper').attr('style','display:none');
        }
    }

    function showDescription(option) {
        if (scriptJquery('#siteevent_bodyrequired-wrapper').length) {
            if (option == 1) {
                scriptJquery('#siteevent_bodyrequired-wrapper').attr('style','display:block');
                scriptJquery('#siteevent_hostOptions-wrapper').attr('style','display:block');
            } else {
                scriptJquery('#siteevent_bodyrequired-wrapper').attr('style','display:none');
                scriptJquery('#siteevent_hostOptions-wrapper').attr('style','display:none');
            }
        }
    }

    var makeRichTextarea = function(element_id) {
        <?php
        echo $this->tinyMCESEAO()->render(array('element_id' => 'element_id',
            'language' => $this->language,
            'directionality' => $this->directionality,
            'upload_url' => $this->upload_url));
        ?>
    }

    
</script>