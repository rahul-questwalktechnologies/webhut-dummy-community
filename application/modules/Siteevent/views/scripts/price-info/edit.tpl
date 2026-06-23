<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent.css'); ?>

<div class="siteevent_form_popup">
    <?php echo $this->form->render($this) ?>
</div>

<?php if ($this->responseHTML): ?>

    <script type="text/javascript">
        window.addEventListener('DOMContentLoaded', function() {
            parent.scriptJquery('#priceinfo_content').html("<?php echo $this->string()->escapeJavascript($this->responseHTML, false) ?>");

            en4.core.runonce.trigger();
            parent.Smoothbox.bind(parent.scriptJquery('#priceinfo_content'));
            parent.Smoothbox.close();

        });
    </script>

<?php else: ?>

    <script type="text/javascript">
        function otherWhereToBuy(value) {
            if (value == 1) {
                scriptJquery('#title-wrapper').attr('style','display:block');
                scriptJquery('#address-wrapper').attr('style','display:block');
                scriptJquery('#contact-wrapper').attr('style','display:block');
            } else {
                scriptJquery('#title-wrapper').attr('style','display:none');
                scriptJquery('#address-wrapper').attr('style','display:none');
                scriptJquery('#contact-wrapper').attr('style','display:none');
            }
        }
        window.addEventListener('DOMContentLoaded', function() {
            otherWhereToBuy(scriptJquery('#wheretobuy_id').val());
        });
    </script>

<?php endif; ?>
