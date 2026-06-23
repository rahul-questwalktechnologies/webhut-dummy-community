<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: set-template.tpl 6590 2016-07-12 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2>
    <?php echo $this->translate('Documents Sharing Plugin - Google Docs Viewer'); ?>
</h2>

<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>


<div class='seaocore_settings_form document_global_settings'>
    <div class='settings'>
        <?php echo $this->form->render($this); ?>
    </div>
</div>
<script type="text/javascript">

    var formElements = document.getElementById('template');
    function confirmSubmit(event) {
        if (confirm('<?php echo $this->string()->escapeJavascript("Any previous changes will be lost if you change layout for selected pages. Are you sure that you want to change layout of selected pages?") ?>')) {
            formElements.submit();
        }
    }

    var formElements = document.getElementById('template');
    formElements.addEventListener('submit', function (event) {
        event.preventDefault();
        confirmSubmit(event);
    });

</script>
