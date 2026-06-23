<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Advancedactivity
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: home-feed-settings.tpl 6590 2012-26-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<!-- UPGRADE_MODIFICATIONS_START -->
<script type="text/javascript">

    window.addEventListener('DOMContentLoaded', function () {
        showiconOptions('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('advancedactivity.tabtype', 3)?>');
        switchContentField('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('advancedactivity.scroll.autoload', 1)?>', 'advancedactivity_maxautoload');
    });
    function switchContentField(value, id) {
        if (scriptJquery( '#' + id + '-wrapper').length) {
            if (value == 0) {
                scriptJquery( '#' + id + '-wrapper').css( 'display', 'none' );
            } else {
                scriptJquery( '#' + id + '-wrapper').css( 'display', 'block' );
            }
        }
    }
    function showiconOptions(option) {
        if (scriptJquery('#advancedactivity_tabtype-wrapper').length) {
            if (option == 2) {
                scriptJquery('#advancedactivity_icon-wrapper').css( 'display', 'none' );
                scriptJquery('#logo_photo_preview-wrapper').css( 'display', 'none' );
                scriptJquery('#advancedactivity_icon1-wrapper').css( 'display', 'none' );
                scriptJquery('#logo_photo_preview1-wrapper').css( 'display', 'none' );


            } else {
                scriptJquery('#advancedactivity_icon-wrapper').css( 'display', 'block' );
                scriptJquery('#logo_photo_preview-wrapper').css( 'display', 'block' );
                scriptJquery('#advancedactivity_icon1-wrapper').css( 'display', 'block' );
                scriptJquery('#logo_photo_preview1-wrapper').css( 'display', 'block' );
            }
        }
    }


    function updateTextFields(option) {
        if (scriptJquery('#logo_photo_preview').length) {
            scriptJquery('#logo_photo_preview').value = option;
        }
        if (scriptJquery('#logo_photo_preview-element').length) {
            scriptJquery('#logo_photo_preview-element').html( "<img src='" + option + "' width='20' height='20' >" );
        }
    }


    function updateTextFields1(option1) {
        if (scriptJquery('#advancedactivity_icon1-wrapper').length) {
            scriptJquery('#advancedactivity_icon1-wrapper').value = option1;
        }
        if (scriptJquery('#logo_photo_preview1-element').length) {
            scriptJquery('#logo_photo_preview1-element').html( "<img src='" + option1 + "' width='16' height='16' >" );
        }
    }

    window.addEventListener('DOMContentLoaded', function () {
        updateTextFields1('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting(
        'advancedactivity.icon1');?>');

    });

</script>
<!-- UPGRADE_MODIFICATIONS_ENDS -->
<h2>
<?php echo $this->translate("ADVANCED_ACTIVITY_PLUGIN_NAME") . " " . $this->translate("Plugin") ?>
</h2>

    <?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php
        // Render the menu
        //->setUlClass()
        echo $this->navigation()->menu()->setContainer($this->navigation)->render()
        ?>
    </div>
<?php endif; ?>
 <?php 
 $this->navigationAAF = $navigationAAF = Engine_Api::_()->getApi('menus', 'core')->getNavigation('advancedactivity_admin_main_settings', array(), 'advancedactivity_admin_main_settings_home_feed');
   
 ?> 

<?php if (engine_count($this->navigationAAF)): ?>
  <div class='seaocore_admin_tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigationAAF)->render() ?>
  </div>
<?php endif; ?>
<div class="seaocore_settings_form">
    <div class='settings'>
<?php echo $this->form->render($this); ?>
    </div>
</div>	
 