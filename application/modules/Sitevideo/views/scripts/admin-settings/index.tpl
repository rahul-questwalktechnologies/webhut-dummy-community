<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
    $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<?php

if (!empty($this->isModsSupport)):
    foreach ($this->isModsSupport as $modName) {
        echo "<div class='tip' style='position:relative;'><span>" . $this->translate("Note: You do not have the latest version of the '%s'. Please upgrade it to the latest version to enable its integration with Advanced Videos / Channels / Playlists Plugin.", ucfirst($modName)) . "</span></div>";
    }
endif;
?>

<h2>
    <?php echo $this->translate("Advanced Videos / Channels / Playlists Plugin") ?>
</h2>

<?php if (engine_count($this->navigation)): ?>

    <div class='seaocore_admin_tabs clr'>

        <?php
        // Render the menu
        //->setUlClass()
        echo $this->navigation()->menu()->setContainer($this->navigation)->render()
        ?>
    </div>
    <?php if (engine_count($this->navigationGeneral)): ?>
        <div class='seaocore_admin_tabs'>
            <?php echo $this->navigation()->menu()->setContainer($this->navigationGeneral)->render() ?>
        </div>
    <?php endif; ?>
<?php endif; ?>

<?php $coreSettings = Engine_Api::_()->getApi('settings', 'core'); ?>

<?php if ($coreSettings->getSetting('sitevideo.isActivate')) : ?>
    <script type="text/javascript">
        function dismissmessage(modName) {
            var d = new Date();
            // Expire after 1 Year.
            d.setTime(d.getTime() + (365 * 24 * 60 * 60 * 1000));
            var expires = "expires=" + d.toGMTString();
            document.cookie = modName + "_dismiss" + "=" + 1 + "; " + expires;
            scriptJquery('#sitevideo_dismiss_modules')[0].style.display = 'none';
        }
    </script>

    <?php
    $moduleName = 'sitevideo';
    if (!isset($_COOKIE[$moduleName . '_dismiss'])):
        ?>
        <div id="sitevideo_dismiss_modules">
            <div class="seaocore-notice">
                <div class="seaocore-notice-icon">
                    <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/notice.png" alt="Notice" />
                </div>
                <div style="float:right;">
                    <button onclick="dismissmessage('<?php echo $moduleName; ?>');"><?php echo $this->translate('Dismiss'); ?></button>
                </div>
                <div class="seaocore-notice-text ">
                    <?php echo 'To change the layout of pages like: Videos Home, Browse Videos, Browse Channels, etc. please visit <a href="admin/sitevideo/settings/set-template">Layout Templates</a> tab of this plugin, select the desired pages and change the layout with a new and attractive user interface.'; ?>
                </div>	
            </div>
        </div>
    <?php endif; ?>
<?php endif; ?>

<?php $key = $coreSettings->getSetting('sitevideo.youtube.apikey', $coreSettings->getSetting('video.youtube.apikey')); ?>
<?php if ($coreSettings->getSetting('sitevideo.isActivate') && !$key) : ?>
    <script type="text/javascript">
        function dismissyoutubemessage(modName) {
            var d = new Date();
            // Expire after 1 Year.
            d.setTime(d.getTime() + (365 * 24 * 60 * 60 * 1000));
            var expires = "expires=" + d.toGMTString();
            document.cookie = modName + "_dismiss" + "=" + 1 + "; " + expires;
            scriptJquery('#sitevideo_youtube_dismiss_modules')[0].style.display = 'none';
        }
    </script>

    <?php
    $moduleName = 'sitevideo_youtube';
    if (!isset($_COOKIE[$moduleName . '_dismiss'])):
        ?>
        <div id="sitevideo_youtube_dismiss_modules">
            <div class="seaocore-notice">
                <div class="seaocore-notice-icon">
                    <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/notice.png" alt="Notice" />
                </div>
                <div style="float:right;">
                    <button onclick="dismissyoutubemessage('<?php echo $moduleName; ?>');"><?php echo $this->translate('Dismiss'); ?></button>
                </div>
                <div class="seaocore-notice-text ">
                    <?php echo 'Please configure the YouTube API key to enable the YouTube video upload option on your site. Please <a href="admin/sitevideo/settings/video-settings">click here</a> to enter the YouTube API key.'; ?>
                </div>	
            </div>
        </div>
    <?php endif; ?>
<?php endif; ?>    

<?php
$moduleName = 'sitevideointegration';
if (!isset($_COOKIE[$moduleName . '_dismiss'])):
    ?>
    <?php if (!Engine_Api::_()->hasModuleBootstrap('sitevideointegration') && Engine_Api::_()->sitevideo()->isModulesEnabled()): ?>
        <div id="dismiss_modules">
            <div class="seaocore-notice">
                <div class="seaocore-notice-icon">
                    <img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Seaocore/externals/images/notice.png" alt="Notice" />
                </div>
                <div style="float:right;">
                    <button onclick="dismissintegration('<?php echo $moduleName; ?>');"><?php echo $this->translate('Dismiss'); ?></button>
                </div>
                <div class="seaocore-notice-text ">
                    <?php echo 'To display videos at one place on your website and provide quick video uploading via lightbox along with other useful features, you may purchase <a href="https://www.socialengineaddons.com/videoextensions/socialengine-advanced-videos-pages-businesses-groups-listings-events-stores-extension" target="_blank">"Advanced Videos - Pages, Businesses, Groups, Multiple Listing Types, Events, Stores, etc Extension"</a>.'; ?>
                </div>	
            </div>
        </div>
    <?php endif; ?>
<?php endif; ?>    


<div class="clear seaocore_settings_form">
    <div class='settings'>
        <?php echo $this->form->render($this); ?>
    </div>
</div>

<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function(){
        showads('<?php echo Engine_Api::_()->sitevideo()->showLightBoxVideo() ?>');
    });

    function showlightboxads(option) {
        if (scriptJquery('#sitevideo_adtype-wrapper').length) {
            if (option == 0) {
                scriptJquery('#sitevideo_adtype-wrapper')[0].style.display = 'none';
            }
            else {
                scriptJquery('#sitevideo_adtype-wrapper')[0].style.display = 'block';

            }
        }
    }

    function showads(option) {
        if (option == 1) {
            if (scriptJquery('#sitevideo_lightboxads-wrapper').length) {
                scriptJquery('#sitevideo_lightboxads-wrapper')[0].style.display = 'block';
                showlightboxads(scriptJquery('#sitevideo_lightboxads-1')[0].checked);
            }
        }
        else {
            if (scriptJquery('#sitevideo_lightboxads-wrapper').length) {
                scriptJquery('#sitevideo_lightboxads-wrapper')[0].style.display = 'none';
                showlightboxads(0);
            }
        }
    }

    function showwarning(option)
    {
        if (option == 1) {
            Smoothbox.open('<div style="padding: 5px;margin-right:px;"><?php echo $this->string()->escapeJavascript($this->translate('If you have previously made any changes mentioned in \'FAQ\' > \'Customize\' section in FAQ 1 or 2, then please remove the changes done in code as mentioned in Step 3 there. Please click ')) . $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitevideo', 'controller' => 'settings', 'action' => 'faq', 'faq_type' => 'customize'), $this->translate('here'), array('target' => "blank", "style" => "color:#5F93B4;")) . $this->string()->escapeJavascript($this->translate(' to follow further process.')) ?></div>');
        } else {
            Smoothbox.open('<div style="padding: 5px; margin-right:5px;"><?php echo $this->string()->escapeJavascript($this->translate('If you do not want to show these channels on Browse Channels Page and Member Profile Page also, then please click ')) . $this->htmlLink(array('route' => 'admin_default', 'module' => 'sitevideo', 'controller' => 'settings', 'action' => 'faq', 'faq_type' => 'customize'), $this->translate('here'), array('target' => "blank", "style" => "color:#5F93B4;")) . $this->string()->escapeJavascript($this->translate(' to follow further process.')) ?></div>');
        }
    }

    window.addEventListener('DOMContentLoaded', function(){
        showUpdateratingSetting('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.rating', 1) ?>');

    });
    function showUpdateratingSetting(options) {
        if (options == 0) {
            if (scriptJquery('#sitevideorating_update-wrapper').length)
                scriptJquery('#sitevideorating_update-wrapper')[0].style.display = 'none';
        }
        else {
            if (scriptJquery('#sitevideorating_update-wrapper').length)
                scriptJquery('#sitevideorating_update-wrapper')[0].style.display = 'block';
        }
    }

</script>


<div style="padding: 5px;  "></div>
<div id="light" class="sitevideo_white_content">
    <?php echo $this->translate('Default installation work is going on during the Plugin Activate. Please wait...'); ?>
    <img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Seaocore/externals/images/core/loading.gif" alt="" />
</div>

<div id="fade" class="sitevideo_black_overlay"></div>

<script type="text/javascript">

    function showlightbox() {
        document.getElementById('light').style.display = 'block';
        document.getElementById('fade').style.display = 'block';
    }
    function selectAutoUpload(value) {
        if (scriptJquery('#sitevideo_automatic_videouploadallow-1')[0].checked) {
            scriptJquery('#sitevideo_automatic_uploadvideoscount-wrapper').show();
            scriptJquery('#sitevideo_automatic_uploadvideoindays-wrapper').show();
        } else {
            scriptJquery('#sitevideo_automatic_uploadvideoscount-wrapper').hide();
            scriptJquery('#sitevideo_automatic_uploadvideoindays-wrapper').hide();
        }
    }
    window.addEventListener('DOMContentLoaded', function(){
        selectAutoUpload();
    });



</script>

<style type="text/css">
    .sitevideo_white_content{
        display: none;	
        position: fixed;
        left: 40%;
        width: 30%;
        top:25%;
        padding:30px 16px;
        border:4px solid #525252;
        background-color: #fff;	
        z-index:1002;	
        overflow: auto;	
        text-align:center;
    }
    .sitevideo_black_overlay{	
        display: none;
        position: fixed;
        top: 0%;
        left: 0%;
        width: 100%;
        height: 100%;
        background-color: black;
        z-index:1001;
        -moz-opacity: 0.8;
        opacity:.50;
        filter: alpha(opacity=50);
    }
</style>


<script type="text/javascript">
    function dismissintegration(modName) {
        var d = new Date();
        // Expire after 1 Year.
        d.setTime(d.getTime() + (365 * 24 * 60 * 60 * 1000));
        var expires = "expires=" + d.toGMTString();
        document.cookie = modName + "_dismiss" + "=" + 1 + "; " + expires;
        scriptJquery('#dismissintegration_modules')[0].style.display = 'none';
    }
<?php if (strlen($this->route) > 0) : ?>
        Smoothbox.open(en4.core.baseUrl + 'admin/sitevideo/settings/template');
<?php endif; ?>
</script>