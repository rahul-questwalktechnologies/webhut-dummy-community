<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: channel-settings.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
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
        showDefaultNetwork('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('sitevideo.network', 0) ?>');
    });

    function showDefaultNetwork(option) {
        if (scriptJquery('#sitevideo_default_show-wrapper').length) {
            if (option == 0) {
                scriptJquery('#sitevideo_default_show-wrapper')[0].style.display = 'block';
                showDefaultNetworkType(scriptJquery('#sitevideo_default_show-1')[0].checked);
                // scriptJquery('#sitevideo_privacybase-wrapper')[0].style.display = 'block';
                scriptJquery('#sitevideo_networkprofile_privacy-wrapper')[0].style.display = 'none';
            } else {
                showDefaultNetworkType(1);
                scriptJquery('#sitevideo_default_show-wrapper')[0].style.display = 'none';
                //   scriptJquery('#sitevideo_privacybase-wrapper')[0].style.display = 'none';
                scriptJquery('#sitevideo_networkprofile_privacy-wrapper')[0].style.display = 'block';
            }
        }
    }

    function showDefaultNetworkType(option) {
        if (scriptJquery('#sitevideo_networks_type-wrapper').length) {
            if (option == 1) {
                scriptJquery('#sitevideo_networks_type-wrapper')[0].style.display = 'block';
            } else {
                scriptJquery('#sitevideo_networks_type-wrapper')[0].style.display = 'none';
            }
        }
    }
    function addVideoOption()
    {
        scriptJquery('#sitevideo_add_videos_options-wrapper')[0].style.display = 'block';
        if (scriptJquery('#sitevideo_channel_addvideo_other_channel-1')[0].checked && scriptJquery('#sitevideo_channel_add_othermember_video-1')[0].checked)
        {
            scriptJquery('#sitevideo_add_videos_options-4').parent().css('display', 'block');
            scriptJquery('#sitevideo_add_videos_options-1').parent().css('display', 'block');
            scriptJquery('#sitevideo_add_videos_options-2').parent().css('display', 'block');
            scriptJquery('#sitevideo_add_videos_options-3').parent().css('display', 'block');
        }
        else if (scriptJquery('#sitevideo_channel_addvideo_other_channel-1')[0].checked && !(scriptJquery('#sitevideo_channel_add_othermember_video-1')[0].checked))
        {
           
            scriptJquery('#sitevideo_add_videos_options-1').parent().css('display', 'block');
            scriptJquery('#sitevideo_add_videos_options-2').parent().css('display', 'none');
            scriptJquery('#sitevideo_add_videos_options-3').parent().css('display', 'none');
            scriptJquery('#sitevideo_add_videos_options-4').parent().css('display', 'none');
            scriptJquery('#sitevideo_add_videos_options-2').attr('checked',false);
            scriptJquery('#sitevideo_add_videos_options-3').attr('checked',false);
            scriptJquery('#sitevideo_add_videos_options-4').attr('checked',false);
        }
        else if (!(scriptJquery('#sitevideo_channel_addvideo_other_channel-1')[0].checked) && scriptJquery('#sitevideo_channel_add_othermember_video-1')[0].checked)
        {
            
            scriptJquery('#sitevideo_add_videos_options-1').parent().css('display', 'none');
            scriptJquery('#sitevideo_add_videos_options-2').parent().css('display', 'block');
            scriptJquery('#sitevideo_add_videos_options-3').parent().css('display', 'block');
            scriptJquery('#sitevideo_add_videos_options-4').parent().css('display', 'block');
            scriptJquery('#sitevideo_add_videos_options-1').attr('checked',false);
        }
        else
        {
            scriptJquery('#sitevideo_add_videos_options-wrapper')[0].style.display = 'none';
        }
    }
    addVideoOption();
</script>