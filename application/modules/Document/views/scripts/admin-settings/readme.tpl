<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Document
 * @copyright  Copyright 2016-2017 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: readme.tpl 6590 2016-07-12 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2><?php echo $this->translate('Documents Sharing Plugin - Google Docs Viewer') ?></h2>
<div class="tabs">
    <ul class="navigation">
        <li class="active">
            <a href="<?php echo $this->baseUrl() . '/admin/document/settings/readme' ?>" ><?php echo $this->translate('Please go through these important points and proceed by clicking the button at the bottom of this page.') ?></a>
        </li>
    </ul>
</div>		

<script type="text/javascript">
    function faq_show(id) {
        if (scriptJquery( '#' + id).css( 'display' ) ==  'block') {
            scriptJquery( '#' + id).css( 'display', 'none' );
        } else {
            scriptJquery( '#' + id).css( 'display', 'block' );
        }
    }
</script>

<div class="admin_seaocore_files_wrapper">
    <ul class="admin_seaocore_files seaocore_faq">
        <li>
            <a href="javascript:void(0);" onClick="faq_show('faq_1');"><?php echo $this->translate("How do I generate my Google Drive API Key?"); ?></a>
            <?php if ($this->show): ?>
                <div class='faq' style='display: block;' id='faq_1'>
                <?php else: ?>
                    <div class='faq' style='display: none;' id='faq_1'>
                    <?php endif; ?>
                   <ul>
                        1. Go to <a href="https://code.google.com/apis/console/" target="_blank">https://code.google.com/apis/console/</a> sign in with your google account.<br />
                        2. Click on → Create Project. [Note: Don’t include space and special characters in the name of the project.]<br />
                        3. Enable ‘Drive API’ to activate Drive API Services.<br /> 
                        4. Go to ‘Credentials’ on the left panel of your screen.<br />
                        5. Now, click on ‘Create Credentials’ and select ‘OAuth client ID’.<br />
                        6. To create an OAuth client ID, we must first set a product name on the consent screen. To do so, click on ‘Configure Consent Screen’ and fill the required details. <br />
                        7. Select ‘Web Application’ in Application Type. Fill the required details like name of the web application and Authorized redirect URIs.<br />
                          Format for Authorized redirect URIs: http:/your-website/admin/document/settings<br />
                        8. Open the Web Application you have created to get the ‘Client ID’ and ‘Client Secret Key’.<br />
						9. After saving the ‘Client ID’ and ‘Client Secret Key’ in the global setting, you will be directed to a different URL. You will see a pop-up there, click on ‘Allow Access’ to authorize your product (created in step 5) to access your Google Drive.<br /><br />
                        <b>Note:</b> You can refer this video to know how to perform the above steps for Google Drive API configuration for your website:


                       <div class="faq"><iframe width="850" height="400" src="https://www.youtube.com/embed/YpdZB4F79mk" frameborder="0" allowfullscreen></iframe>
                        </div>
                   </ul>   
                </div>
        </li>	

        <li>
            <a href="javascript:void(0);" onClick="faq_show('faq_40');"><?php echo $this->translate("I have used my full quota of google drive. How can I increase google drive storage."); ?></a>
            <div class='faq' style='display: none;' id='faq_40'>
                <?php echo "Please <a class='' href='https://support.google.com/drive/answer/2375123?hl=en' target='_blank'>click here</a> to read tutorial for your google drive space limit."; ?>
            </div>
        </li>

        <li>
            <a href="javascript:void(0);" onClick="faq_show('faq_2');"><?php echo $this->translate("How can I change the maximum limit for the document file size ?"); ?></a>
            <div class='faq' style='display: none;' id='faq_2'>
                <?php echo $this->translate("Go to Member Level Settings and change the Maximum file size for the various member levels there."); ?>
            </div>
        </li>
        <li>
            <a href="javascript:void(0);" onClick="faq_show('faq_3');"><?php echo $this->translate("The CSS of this plugin is not coming on my site. What should I do ?"); ?></a>
            <div class='faq' style='display: none;' id='faq_3'>
                <?php echo $this->translate("Please enable the 'Development Mode' system mode for your site from the Admin homepage and then check the page which was not coming fine. It should now seem fine. Now you can again change the system mode to 'Production Mode'."); ?></a>
            </div>
        </li>   

        <li>
            <a href="javascript:void(0);" onClick="faq_show('faq_6');"><?php echo $this->translate("I want to change the text 'documents' to 'cardocuments' in the URLs of this plugin. How can I do so ?"); ?></a>
            <div class='faq' style='display: none;' id='faq_6'>
                <?php echo $this->translate('Ans: To do so, please go to the Global Settings section of this plugin. Now, search for the field : Documents pages URL alternate text for "documents"<br />Then, enter the text you want to display in place of \'documents\' in the text box there.'); ?>
            </div>
        </li>


        <li>
            <a href="javascript:void(0);" onClick="faq_show('faq_11');"><?php echo $this->translate("How can I monitor my current space usage of Google documents?"); ?></a>
            <div class='faq' style='display: none;' id='faq_11'>
                <?php echo $this->translate('Ans: Go to the “Global Settings” > “Account Information” section available in the admin panel of this plugin to monitor your current space usage of Google documents.'); ?></a>
            </div>
        </li>
        <li>
            <a href="javascript:void(0);" onClick="faq_show('faq_10');"><?php echo $this->translate("What is the Profile Document functionality? How can it be useful for my website?"); ?></a>
            <div class='faq' style='display: none;' id='faq_10'>
                <?php echo $this->translate("Ans: The Profile Document functionality enables users to showcase a document in a tab on their profile. This feature can have multiple applications for users like showcasing latest resume on profile, recent artwork design, etc. At any time only one document can be made as a Profile Document for a user. For this, you should have placed the 'Member’s Profile Document' widget on 'Member Profile' page. The settings for this functionality are available in Member Level Settings section."); ?></a>
            </div>
        </li>

        <li>
            <a href="javascript:void(0);" onClick="faq_show('faq_7');"><?php echo $this->translate("I am not able to find the Suggest to Friends feature for Documents. What can be the reason?"); ?></a>
            <div class='faq' style='display: none;' id='faq_7'>
                <?php echo $this->translate('Ans: The suggestions features are dependent on the %1$sSuggestions / Recommendations / People you may know & Inviter%2$s plugin and require that to be installed.', '<a href="http://www.socialengineaddons.com/socialengine-suggestions-recommendations-plugin" target="_blank">', '</a>'); ?></a>
            </div>
        </li>
    </ul>
</div>

<br />

<button onclick="form_submit();"><?php echo $this->translate('Proceed to enter License Key') ?> </button>

<script type="text/javascript" >
    function form_submit() {
        var url = '<?php echo $this->url(array('module' => 'document', 'controller' => 'settings'), 'admin_default', true) ?>';
        window.location.href = url;
    }
</script>
