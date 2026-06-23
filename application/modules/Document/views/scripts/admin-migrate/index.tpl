<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-07-12 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php if (!$this->gdseMedia): ?>

    <h2><?php echo $this->translate('Documents Sharing Plugin - Google Docs Viewer'); ?></h2>

    <?php if (engine_count($this->navigation)): ?>
        <div class='seaocore_admin_tabs'>
            <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
        </div>
    <?php endif; ?>
    <div class="tip">

        <span >

            <?php echo "You can not migrate documents into the Google Drive, because you have not configured the Google Drive Client Id. Please <a href='admin/document/settings/faq/show/1'>click here</a> to follow the steps to configure the Google Drive Client Id." ?>

        </span>

    </div>

<?php else : ?>

    <h2><?php echo $this->translate('Documents Sharing Plugin - Google Docs Viewer'); ?></h2>

    <?php if (engine_count($this->navigation)): ?>
        <div class='seaocore_admin_tabs clr'>
            <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
        </div>
    <?php endif; ?>

    <?php if (engine_count($this->subNavigation)): ?>
        <div class='seaocore_admin_tabs clr'>
            <?php echo $this->navigation()->menu()->setContainer($this->subNavigation)->render() ?>
        </div>
    <?php endif; ?>
    <p><?php echo "Here, you can migrate your existing documents into the Google drive."; ?></p>
    <br />
    <?php if ($this->documentCount > 0): ?>
        <div class="seaocore_settings_form">
            <div class="tip">
                <?php if ($this->autoMigration) : ?>
                    <span>
                        <?php echo 'Migration process is started. Remaining ' . $this->documentCount . ' documents need to migration on your site.<br />To stop migration process please <a onclick="stopMigrationDocuments()" href="javascript:void(0);">click here</a> &nbsp;&nbsp;<img src="application/modules/Seaocore/externals/images/core/loading.gif" ></img>.'; ?>
                    </span>
                <?php else : ?>
                    <span>
                        <?php echo "You have $this->documentCount documents need to be migrated."; ?>
                        <?php if ($this->documentCount > 0) : ?>
                            <?php echo ' Thus, <a onclick="migrationDocuments(1)" href="javascript:void(0);">click here</a> to start the migration process.' ?>
                        <?php endif; ?>
                    </span>

                <?php endif; ?>
            </div>
        </div>
    <?php else: ?>
        <div class="seaocore_settings_form">
            <div class="tip">
                <span>
                    <?php echo "Currently, you do not have any documents to be migrated from your site to ‘Documents Sharing Plugin - Google Docs Viewer’ plugin."; ?>
                </span>
            </div>
        </div>
    <?php endif; ?>
    <script>
        var autoMigration = <?php echo $this->autoMigration; ?>;
        function migrationDocuments(askConfirmation)
        {
            var isStart = 1;
            if (askConfirmation == 1)
                isStart = confirm("Do you want to start the migration process?");
            if (isStart)
            {
                url = '<?php echo $this->url(array('start' => 1)); ?>';
                window.location = url;
            }
        }
        if (autoMigration == 1)
            migrationDocuments(0);

        function stopMigrationDocuments()
        {
            url = '<?php echo $this->url(array()); ?>';
            window.location = url;
        }
    </script>

<?php endif; ?>