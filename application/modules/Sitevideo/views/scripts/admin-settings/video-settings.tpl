<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: video-settings.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
    $this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.js');
    $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Seaocore/externals/Mini_Color_Picker/jquery.minicolors.css');
?>
<h2>
    <?php echo $this->translate('Advanced Videos / Channels / Playlists Plugin'); ?>
</h2>

<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs clr'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>
<?php if (engine_count($this->navigationGeneral)): ?>
    <div class='seaocore_admin_tabs clr'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigationGeneral)->render() ?>
    </div>
<?php endif; ?>
<div class="clear seaocore_settings_form">
    <div class='settings'>
        <?php echo $this->form->render($this); ?>
    </div>
</div>
<script type="text/javascript">
    window.addEventListener('DOMContentLoaded', function(){
        showProximitySearchSetting('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.video.location',0) ?>');
    });
    function showProximitySearchSetting(options) {
        if (options == 0) {
            if (scriptJquery('#sitevideo_video_proximity_search_kilometer-wrapper').length)
                scriptJquery('#sitevideo_video_proximity_search_kilometer-wrapper')[0].style.display = 'none';
        }
        else {
            if (scriptJquery('#sitevideo_video_proximity_search_kilometer-wrapper').length)
                scriptJquery('#sitevideo_video_proximity_search_kilometer-wrapper')[0].style.display = 'block';
        }
    }
    
</script>

<script type="text/javascript">

    window.addEventListener('DOMContentLoaded', function(){
        showDefaultNetwork('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.video.network', 0) ?>');
    });

    function showDefaultNetwork(option) {
        if (scriptJquery('#sitevideo_video_default_show-wrapper').length) {
            if (option == 0) {
                scriptJquery('#sitevideo_video_default_show-wrapper')[0].style.display = 'block';
                showDefaultNetworkType(scriptJquery('#sitevideo_video_default_show-1')[0].checked);
                scriptJquery('#sitevideo_video_networkprofile_privacy-wrapper')[0].style.display = 'none';
            } else {
                showDefaultNetworkType(1);
                scriptJquery('#sitevideo_video_default_show-wrapper')[0].style.display = 'none';
                scriptJquery('#sitevideo_video_networkprofile_privacy-wrapper')[0].style.display = 'block';
            }
        }
    }

    function showDefaultNetworkType(option) {
        if (scriptJquery('#sitevideo_video_networks_type-wrapper').length) {
            if (option == 1) {
                scriptJquery('#sitevideo_video_networks_type-wrapper')[0].style.display = 'flex';
            } else {
                scriptJquery('#sitevideo_video_networks_type-wrapper')[0].style.display = 'none';
            }
        }
    }

</script>