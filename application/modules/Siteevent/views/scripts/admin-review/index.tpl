<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<h2>
    <?php echo $this->translate('Advanced Events Plugin'); ?>
</h2>

<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>

<?php if (engine_count($this->subNavigation)): ?>
    <div class='tabs'>
        <?php
        echo $this->navigation()->menu()->setContainer($this->subNavigation)->render()
        ?>
    </div>
<?php endif; ?>

<div class='seaocore_settings_form'>
    <div class='settings'>
        <?php echo $this->form->render($this); ?>
    </div>
</div>

<script type="text/javascript">

    window.addEventListener('DOMContentLoaded', function() {
        prosconsInReviews('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.proscons', 1); ?>');
        hideOwnerReviews('<?php echo Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.reviews', 2); ?>');
    });

    function prosconsInReviews(option) {
        if (scriptJquery('#siteevent_proncons-wrapper').length) {
            if (option == 1) {
                scriptJquery('#siteevent_proncons-wrapper').attr('style','display:block');
                scriptJquery('#siteevent_limit_proscons-wrapper').attr('style','display:block');
            } else {
                scriptJquery('#siteevent_proncons-wrapper').attr('style','display:none');
                scriptJquery('#siteevent_limit_proscons-wrapper').attr('style','display:none');
            }
        }
    }

    function hideOwnerReviews(option) {
        if (scriptJquery('#siteevent_allowownerreview-wrapper').length) {
            if (option == 2 || option == 3) {
                scriptJquery('#siteevent_allowownerreview-wrapper').attr('style','display:block');
                scriptJquery('#siteevent_allowreview-wrapper').attr('style','display:block');
            } else {
                scriptJquery('#siteevent_allowownerreview-wrapper').attr('style','display:none');
                scriptJquery('#siteevent_allowreview-wrapper').attr('style','display:none');
            }
        }
    }

</script>