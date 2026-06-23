<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: adsettings.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2>
    <?php echo $this->translate('Advanced Events Plugin'); ?>
</h2>
<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>

<div class='seaocore_settings_form'>
    <div class='settings'>
        <?php echo $this->form->render($this); ?>
    </div>
</div>
<script type="text/javascript">

    window.addEventListener('DOMContentLoaded', function() {
        showads('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.communityads', 1); ?>');
    });

    function showads(option) {
        if (option == 1) {
            if (scriptJquery('#siteevent_adalbumcreate-wrapper').length)
                scriptJquery('#siteevent_adalbumcreate-wrapper').attr('style','display:block');
            if (scriptJquery('#siteevent_addiscussionview-wrapper').length)
                scriptJquery('#siteevent_addiscussionview-wrapper').attr('style','display:block');
            if (scriptJquery('#siteevent_addiscussioncreate-wrapper').length)
                scriptJquery('#siteevent_addiscussioncreate-wrapper').attr('style','display:block');
            if (scriptJquery('#siteevent_addiscussionreply-wrapper').length)
                scriptJquery('#siteevent_addiscussionreply-wrapper').attr('style','display:block');
            if (scriptJquery('#siteevent_adtopicview-wrapper').length)
                scriptJquery('#siteevent_adtopicview-wrapper').attr('style','display:block');
            if (scriptJquery('#siteevent_advideocreate-wrapper').length)
                scriptJquery('#siteevent_advideocreate-wrapper').attr('style','display:block');
            if (scriptJquery('#siteevent_advideoedit-wrapper').length)
                scriptJquery('#siteevent_advideoedit-wrapper').attr('style','display:block');
            if (scriptJquery('#siteevent_advideodelete-wrapper').length)
                scriptJquery('#siteevent_advideodelete-wrapper').attr('style','display:block');
            if (scriptJquery('#siteevent_adtagview-wrapper').length)
                scriptJquery('#siteevent_adtagview-wrapper').attr('style','display:block');
        }
        else {
            if (scriptJquery('#siteevent_adalbumcreate-wrapper').length)
                scriptJquery('#siteevent_adalbumcreate-wrapper').attr('style','display:none');
            if (scriptJquery('#siteevent_addiscussionview-wrapper').length)
                scriptJquery('#siteevent_addiscussionview-wrapper').attr('style','display:none');
            if (scriptJquery('#siteevent_addiscussioncreate-wrapper').length)
                scriptJquery('#siteevent_addiscussioncreate-wrapper').attr('style','display:none');
            if (scriptJquery('#siteevent_addiscussionreply-wrapper').length)
                scriptJquery('#siteevent_addiscussionreply-wrapper').attr('style','display:none');
            if (scriptJquery('#siteevent_adtopicview-wrapper').length)
                scriptJquery('#siteevent_adtopicview-wrapper').attr('style','display:none');
            if (scriptJquery('#siteevent_advideocreate-wrapper').length)
                scriptJquery('#siteevent_advideocreate-wrapper').attr('style','display:none');
            if (scriptJquery('#siteevent_advideoedit-wrapper').length)
                scriptJquery('#siteevent_advideoedit-wrapper').attr('style','display:none');
            if (scriptJquery('#siteevent_advideodelete-wrapper').length)
                scriptJquery('#siteevent_advideodelete-wrapper').attr('style','display:none');
            if (scriptJquery('#siteevent_adtagview-wrapper').length)
                scriptJquery('#siteevent_adtagview-wrapper').attr('style','display:none');
        }
    }
</script>