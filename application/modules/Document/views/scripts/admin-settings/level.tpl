<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: level.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<script type="text/javascript">
    var fetchLevelSettings = function (level_id) {
        window.location.href = en4.core.baseUrl + 'admin/document/settings/level/id/' + level_id;
    }
</script>

<h2><?php echo $this->translate('Documents Sharing Plugin - Google Docs Viewer'); ?></h2>

<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>

<div class='clear seaocore_settings_form'>
    <div class='settings'>
        <?php echo $this->form->render($this) ?>
    </div>
</div>

<script type="text/javascript">

    if (scriptJquery('#email_allow-wrapper').length) {
        scriptJquery('#email_allow-1').on('click', function () {
            scriptJquery('#email_show-wrapper').css('display', (this.value == '1' ? 'block' : 'none'));
        });

        scriptJquery('#email_allow-0').on('click', function () {
            scriptJquery('#email_show-wrapper').css('display', (this.value == '0' ? 'none' : 'block'));
        });
    }

    if (scriptJquery('#download_allow-wrapper').length) {
        scriptJquery('#download_allow-1').on('click', function () {
            scriptJquery('#download_show-wrapper').css('display', (this.value == '1' ? 'block' : 'none'));
        });

        scriptJquery('#download_allow-0').on('click', function () {
            scriptJquery('#download_show-wrapper').css('display', (this.value == '0' ? 'none' : 'block'));
        });
    }

    if (scriptJquery('#profile_doc-wrapper').length) {
        scriptJquery('#profile_doc-1').on('click', function () {
            scriptJquery('#profile_doc_show-wrapper').css('display', (this.value == '1' ? 'block' : 'none'));
        });

        scriptJquery('#profile_doc-0').on('click', function () {
            scriptJquery('#profile_doc_show-wrapper').css('display', (this.value == '0' ? 'none' : 'block'));
        });
    }

    window.addEventListener('DOMContentLoaded', function () {

        if (scriptJquery('#email_show-wrapper').length && scriptJquery('#email_allow-wrapper').length)
            scriptJquery('#email_show-wrapper').css('display', (document.getElementById('email_allow-1').checked ? 'block' : 'none'));

        if (scriptJquery('#download_show-wrapper').length && scriptJquery('#download_allow-wrapper').length)
            scriptJquery('#download_show-wrapper').css('display', (document.getElementById('download_allow-1').checked ? 'block' : 'none'));

        if (scriptJquery('#profile_doc-wrapper').length) {
            scriptJquery('#profile_doc_show-wrapper').css('display', (document.getElementById('profile_doc-1').checked ? 'block' : 'none'));
        }
    });
</script>
