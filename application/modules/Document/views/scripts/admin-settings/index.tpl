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

<?php if(!Engine_Api::_()->getApi('settings', 'core')->getSetting('document.hide.old.fields', 0)): ?>
<?php
echo '<div class="tip"><span> ' . $this->translate("We have changed the method of configuring the Google drive API key. So, to configure it by using new method please <a target='_blank' href='admin/document/settings/faq/show/1'>click here</a>. To know about the complete details of this changes please visit our blog post <a href='https://www.socialengineaddons.com/content/enhancement-documents-sharing-plugin-google-docs-viewer' target='_blank'>here.</a>") . '</span></div>';
?>
<?php endif; ?>

<?php
$quataAvailable = true;
if ($this->ebot)
    $quataAvailable = $this->ebot->getQuotaBytesTotal() - $this->ebot->getQuotaBytesUsed();
?>

<?php
if (!empty($this->isModsSupport)):
    foreach ($this->isModsSupport as $modName) {
        echo "<div class='tip'><span>" . $this->translate("Note: You do not have the latest version of the '%s'. Please upgrade it to the latest version to enable its integration with Documents Sharing Plugin - Google Docs Viewer.", ucfirst($modName)) . "</span></div>";
    }
endif;
?>

<?php if (!$quataAvailable): ?>
    <div class="tip">
        <span>
            <?php echo "You have used full 15 GB free quota provided by Google Drive. Now, you need to increase your Google Drive space limit to upload new documents. Please <a class='' href='https://support.google.com/drive/answer/2375123?hl=en' target='_blank'>click here</a> to read tutorial for your google drive space limit."; ?>
        </span>
    </div>
<?php endif; ?>


<h2><?php echo $this->translate('Documents Sharing Plugin - Google Docs Viewer') ?></h2>

<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>
<?php include APPLICATION_PATH . '/application/modules/Seaocore/views/scripts/_upgrade_messages.tpl'; ?>

<script type="text/javascript">
    function dismissWidget(modName) {
        document.cookie = modName + "_dismissWidget" + "=" + 1;
        scriptJquery('#dismissWidget_modules').css( 'display', 'none' );
    }
</script>

<?php $moduleName = Zend_Controller_Front::getInstance()->getRequest()->getModuleName(); ?>

<div class='clear seaocore_settings_form'>
    <a href="<?php echo $this->url(array('module' => 'document', 'controller' => 'settings', 'action' => 'faq', 'show' => 1), 'admin_default', true) ?>"
       class="buttonlink" style="background-image:url(<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Document/externals/images/help16.gif);padding-left:23px;"><?php
           echo $this->translate("How do I generate my Google Drive API Key?")
           ?>
    </a>

    <div class='settings' style="margin-top:15px;">
        <?php echo $this->form->render($this) ?>
    </div>
</div>

<script type="text/javascript">

<?php $settings = Engine_Api::_()->getApi('settings', 'core'); ?>

    window.addEventListener('DOMContentLoaded', function () {
        showDefaultNetwork('<?php echo $settings->getSetting('document.network', 0) ?>');
        showDocumentExtension('<?php echo $settings->getSetting('document.uploaded.extension', 0) ?>');
    });

    function showDefaultNetwork(option) {
        if (scriptJquery('#document_default_show-wrapper').length) {
            if (option == 0) {
                scriptJquery('#document_default_show-wrapper').css( 'display', 'block' );
                showDefaultNetworkType(document.getElementById('document_default_show-1').checked);
                scriptJquery('#document_networkprofile_privacy-wrapper').css( 'display', 'none' );
            } else {
                showDefaultNetworkType(1);
                scriptJquery('#document_default_show-wrapper').css( 'display', 'none' );
                scriptJquery('#document_networkprofile_privacy-wrapper').css( 'display', 'block' );
            }
        }
    }
    function showDefaultNetworkType(option) {
        if (scriptJquery('#document_networks_type-wrapper').length) {
            if (option == 1) {
                scriptJquery('#document_networks_type-wrapper').css( 'display', 'block' );
            } else {
                scriptJquery('#document_networks_type-wrapper').css( 'display', 'none' );
            }
        }
    }

    function showDocumentExtension(option) {
        if (scriptJquery('#document_extension_type-wrapper').length) {
            if (option == 0) {
                scriptJquery('#document_extension_type-wrapper').css( 'display', 'block' );
            } else {
                scriptJquery('#document_extension_type-wrapper').css( 'display', 'none' );
            }
        }
    }

<?php if (strlen($this->route) > 0) : ?>
        Smoothbox.open(en4.core.baseUrl + 'admin/document/settings/template');
<?php endif; ?>

</script>
