<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventticket
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2>
    <?php echo 'Advanced Events Plugin'; ?>
</h2>
<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>

<?php if (engine_count($this->navigationGeneral)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigationGeneral)->render() ?>
    </div>
<?php endif; ?>

<div class='seaocore_settings_form'>
    <div class='settings'>
        <?php echo $this->form->render($this); ?>
    </div>
</div>

<script type="text/javascript">
    if (scriptJquery('#siteeventticketcoupon_isprivate-1').length) {

        scriptJquery('#siteeventticketcoupon_isprivate-1').on('click', function () {
            scriptJquery('#siteeventticketcoupon_coupon_show_menu-wrapper').css('display', (scriptJquery(this).val() == '1' ? 'none' : 'block'));
            scriptJquery('#siteeventticketcoupon_order-wrapper').css('display', (scriptJquery(this).val() == '1' ? 'none' : 'block'));
            scriptJquery('#siteeventticketcoupon_truncation_limit-wrapper').css('display', (scriptJquery(this).val() == '1' ? 'none' : 'block'));
        });

        scriptJquery('#siteeventticketcoupon_isprivate-0').on('click', function () {
            scriptJquery('#siteeventticketcoupon_coupon_show_menu-wrapper').css('display', (scriptJquery(this).val() == '0' ? 'block' : 'none'));
            scriptJquery('#siteeventticketcoupon_order-wrapper').css('display', (scriptJquery(this).val() == '0' ? 'block' : 'none'));
            scriptJquery('#siteeventticketcoupon_truncation_limit-wrapper').css('display', (scriptJquery(this).val() == '0' ? 'block' : 'none'));
        });

        window.addEventListener('DOMContentLoaded', function(){
            scriptJquery('#siteeventticketcoupon_coupon_show_menu-wrapper').css('display', (scriptJquery('#siteeventticketcoupon_isprivate-0').is(':checked') ? 'block' : 'none'));
            scriptJquery('#siteeventticketcoupon_order-wrapper').css('display', (scriptJquery('#siteeventticketcoupon_isprivate-0').is(':checked') ? 'block' : 'none'));
            scriptJquery('#siteeventticketcoupon_truncation_limit-wrapper').css('display', (scriptJquery('#siteeventticketcoupon_isprivate-0').is(':checked') ? 'block' : 'none'));
        });
    }
</script>