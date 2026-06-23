<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php if (!$this->gdseMedia || !$this->ebot): ?>

    <h2><?php echo $this->translate('Documents Sharing Plugin - Google Docs Viewer'); ?></h2>

    <?php if (engine_count($this->navigation)): ?>
        <div class='seaocore_admin_tabs'>
            <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
        </div>
    <?php endif; ?>
    <div class="tip">
        <span >
            <?php if (!$this->gdseMedia): ?>
                <?php echo "You have not configured the Google Drive Client Id. Please <a href='admin/document/settings/faq/show/1'>click here</a> to follow the steps to configure the Google Drive Client Id." ?>
            <?php else: ?>
                <?php echo $this->ebotError; ?>
            <?php endif; ?>
        </span>
    </div>

<?php else : ?>

    <?php
    $quataAvailable = true;
    if ($this->ebot)
        $quataAvailable = $this->ebot->getQuotaBytesTotal() - $this->ebot->getQuotaBytesUsed();
    ?>

    <?php if (!$quataAvailable): ?>
        <div class="tip">
            <span>
                <?php echo "You have used full 15 GB free quota provided by Google Drive. Now, you need to increase your Google Drive space limit to upload new documents. Please <a class='' href='https://support.google.com/drive/answer/2375123?hl=en' target='_blank'>click here</a> to read tutorial for your google drive space limit."; ?>
            </span>
        </div>
    <?php endif; ?>

    <h2><?php echo $this->translate('Documents Sharing Plugin - Google Docs Viewer'); ?></h2>

    <?php if (engine_count($this->navigation)): ?>
        <div class='seaocore_admin_tabs'>
            <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
        </div>
    <?php endif; ?>
    <div class='clear'>
        <div class='settings'>
            <form class="global_form">
                <div>
                    <h3><?php echo $this->translate('Account Information'); ?></h3>
                    <p class="description"> <?php echo $this->translate('These are your google account information.'); ?>
                    </p>
                    <table class="admin_table document_statistics_table">
                        <tbody>
                            <tr>
                                <td>Service Account Name</td><td>: </td>
                                <td title="The name of the current user."><?php echo $this->ebot->getName(); ?></td>
                            </tr>
                            <tr> 
                                <td>Total quota</td><td>: </td>
                                <td title="The total number of quota bytes."><?php echo Engine_Api::_()->document()->formatBytes($this->ebot->getQuotaBytesTotal(), 2) . ' (' . $this->ebot->getQuotaBytesTotal() . ' bytes)'; ?></td>
                            </tr>
                            <tr>
                                <td>Quota Used</td><td>: </td>
                                <td title="The number of quota bytes used by Google Drive."><?php echo Engine_Api::_()->document()->formatBytes($this->ebot->getQuotaBytesUsed(), 2) . ' (' . $this->ebot->getQuotaBytesUsed() . ' bytes)'; ?></td>
                            </tr>
                            <tr>
                                <td>Available Quota</td><td>: </td>
                                <td title="Remaining Quota"><?php
                                    $sisakuota = $this->ebot->getQuotaBytesTotal() - $this->ebot->getQuotaBytesUsed();
                                    echo Engine_Api::_()->document()->formatBytes($sisakuota, 2) . ' (' . $sisakuota . ' bytes)';
                                    ?></td>
                            </tr>
                            <tr>
                                <td>Quota used by all Google apps</td><td>: </td>
                                <td title="The number of quota bytes used by all Google apps (Drive, Picasa, etc.)."><?php echo Engine_Api::_()->document()->formatBytes($this->ebot->getQuotaBytesUsedAggregate(), 2) . ' (' . $this->ebot->getQuotaBytesUsedAggregate() . ' bytes)'; ?></td>
                            </tr>
                            <tr>
                                <td>Quota in Trash</td><td>: </td>
                                <td title="The number of quota bytes used by trashed items."><?php echo Engine_Api::_()->document()->formatBytes($this->ebot->getQuotaBytesUsedInTrash(), 2) . ' (' . $this->ebot->getQuotaBytesUsedInTrash() . ' bytes)'; ?></td>
                            </tr>
                            <tr>
                                <td>Quota type</td><td>: </td>
                                <td title="The type of the user's storage quota."><?php echo $this->ebot->quotaType; ?></td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </form>
        </div>
    </div>

    <style type="text/css">

        .document_statistics_table td{
            font-weight:bold;
        }
    </style>
<?php endif; ?>