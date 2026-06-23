<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-08-026 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h2>
    <?php echo $this->translate("Documents Sharing Plugin - Google Docs Viewer") ?>
</h2>

<?php if (engine_count($this->navigation)): ?>

    <div class='seaocore_admin_tabs clr'>

        <?php
        // Render the menu
        //->setUlClass()
        echo $this->navigation()->menu()->setContainer($this->navigation)->render()
        ?>
    </div>
<?php endif; ?>

<div>
    <ul class="admin_seaocore_files seaocore_faq mtop15">	
        <li>
            <p class="bold">How can I configure “Documents Sharing Plugin - Google Docs Viewer”?</p>
            <div class="faq">After plugin installation, configure the Global Settings of this plugin:<br />
                - Enter the license key of the plugin.<br />
                - Enter the Google Email, Client ID, Service Account Name, Private Key URL Path of the Google account which you want to use with this plugin.<br />
                [Note: Refer below video to generate Google Client ID, Service Account Name and Private Key URL:]
                <div class="faq"><iframe width="850" height="400" src="https://www.youtube.com/embed/P0w9Wnnqk0M" frameborder="0" allowfullscreen></iframe>
                </div>
                <br />
                - Configure Member Level Settings for members on per member level basis.<br />
                - You can now start uploading documents on your website.<br />
            </div>
        </li>


        <li>
            <p class="bold">How can I migrate documents from ‘Documents / Scribd iPaper Plugin’ to ‘Documents Sharing Plugin - Google Docs Viewer’?</p>
            <div class="faq">
                - Go to ‘Import Documents’ tab in the admin panel of this plugin.<br />
                - Here, you will see the message along with count of the documents that are present for migration process.<br />
                - You can start the import process and all your Documents / Scribd iPaper Plugin’s document will move into this plugin.<br />
                You can also refer below video for the migration process of documents of Documents / Scribd iPaper Plugin:
                <iframe width="854" height="480" src="https://www.youtube.com/embed/JhPu4mdsA44" frameborder="0" allowfullscreen></iframe>

            </div>
        </li>


        <li>
            <p class="bold">Will I be able to import documents created in different extensions to ‘Documents Sharing Plugin - Google Docs Viewer’?</p>
            <div class="faq">
                Yes, you can import documents created in different extensions to ‘Documents Sharing Plugin - Google Docs Viewer’. First, you need to install and configure “Documents Sharing - Pages, Businesses, Groups, Multiple Listing Types, Events, Stores, etc Extension” then you will be able to import documents created in following plugins:<br />
                - Directory / Pages - Documents Extension<br />
                - Groups / Communities - Documents Extension<br />
                - Directory / Businesses - Documents Extension<br />
                - Advanced Events - Documents Extension<br />
                - Groups - Documents Extension Plugin<br />
                - Events - Documents Extension Plugin<br />
            </div>
        </li>

        <li>
            <p class="bold">How can I integrate different plugins with “Documents Sharing Plugin - Google Docs Viewer” and how can I import the documents of the integrable plugins into this plugin?</p>
            <div class="faq">
                Following are the plugins which are integrable with this plugin:<br />
                - Directory / Pages Plugin<br />
                - Directory / Businesses Plugin<br />
                - Stores / Marketplace - Ecommerce Plugin<br />
                - Advanced Events Plugin<br />
                - Groups / Communities Plugin<br />
                - Multiple Listing Types Plugin<br />


                Follow below steps for the integration of the above plugins and importing their documents into this plugin:<br />
                - Install and configure the plugins which you want to integrate with this plugin.<br />
                - Enable the plugin from ‘Manage Modules’ tab in the admin panel of this plugin.<br />
                - Go to ‘Import Documents’ tab in the admin panel of this plugin.<br />
                - You can start the import process and all your Documents / Scribd iPaper Plugin’s document will move into this plugin.<br />

                You can also refer below video for the integration process of different plugins and importing of their documents:
                <iframe width="854" height="480" src="https://www.youtube.com/embed/JhPu4mdsA44" frameborder="0" allowfullscreen></iframe>

            </div>
        </li>

        <li>
            <p class="bold">From where I can get answers to some other questions related to this plugin?</p>
            <div class="faq">
                Go to “FAQ” section available in the admin panel of this plugin to get all the information related to this plugin.
            </div>
        </li>

        <li>
            <p class="bold">I want detailed information about different features and functionality of “Documents Sharing Plugin - Google Docs Viewer” and it’s extension, from where I can get the same?</p>
            <div class="faq">
                To get detailed information about Documents Sharing Plugin - Google Docs Viewer, go to : <a target="_blank" href="https://www.socialapps.tech/socialengine-documents-sharing-plugin-google-docs-viewer">https://www.socialapps.tech/socialengine-documents-sharing-plugin-google-docs-viewer</a>
                And for extension, go to : <a target="_blank" href="https://www.socialapps.tech/documentextensions/socialengine-documents-sharing-pages-businesses-groups-listings-events-stores-extension">https://www.socialapps.tech/documentextensions/socialengine-documents-sharing-pages-businesses-groups-listings-events-stores-extension</a>
            </div>
        </li>

        <li>
            <p class="bold">Do you want us to help you out with the configuration of this plugin with the Google drive?</p>
            <div class="faq">
                If yes, then please send us following details (from "Support" section of your Client Area on SocialApps.tech ) : <br /><br />


                1) Admin details:<br />
                - URL :<br />
                - Username :<br />
                - Password :<br /><br />

                2) FTP information: (Please get this from your hosting provider if you do not already have this.)<br /><br />
                - FTP Host :<br />
                - FTP Port :<br />
                - FTP Username :<br />
                - FTP Password :<br /><br />
                3) Cpanel URL:<br />
                - Username :<br />
                - Password :<br /><br />

                4) Google Account Details:<br />
                - Username :<br />
                - Password :<br /><br />

                [Note: Please disable the 2nd level of verification on the Google Account that you are sharing here, so that we can login and can generate the required credentials for the Google Drive API integration. Please refer <a href="http://mobiledemo.socialengineaddons.com/application/modules/Siteandroidapp/externals/images/2-Step-Verification-Turn-Off.png" target="_blank">this image</a> to know how to disable the 2nd level verification on your Google Account.]
            </div>
        </li>

        <li>
            <p class="bold">My queries has not been resolved by above questions, what should I do?</p>
            <div class="faq">
                If you still have any other queries left, please file a support ticket from the "Support" section of your Client Area on SocialApps.tech <a target="_blank" href="http://www.socialApps.tech/user/login">http://www.socialApps.tech/user/login</a> so that our support team could look into this. Purchase of this Software, entitles the Licensee of 60 days technical support from SocialApps.tech. If your support duration has expired, then please subscribe to our "Basic" or "Plus" Subscription Plans.
            </div>
        </li>


    </ul>

</div>