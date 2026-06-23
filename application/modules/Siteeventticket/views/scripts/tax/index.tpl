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
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."application/modules/Siteeventticket/externals/styles/style_siteeventticket.css");
?>
<?php include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/_DashboardNavigation.tpl'; ?>
<div class="siteevent_dashboard_content">
  <?php echo $this->partial('application/modules/Siteevent/views/scripts/dashboard/header.tpl', array('siteevent' => $this->siteevent)); ?>
  <div class="siteevent_event_form">
    <div class="siteeventticket_manage_event">

      <h3 class="mbot10"><?php echo $this->translate('Default Tax') ?></h3>
      <p>
        <?php echo $this->translate('Enter the default Tax for all Tickets.'); ?>
      </p>
      <br />

      <ul class="form-errors" id="vat_invalid_rate_message" style="display: none">
        <li>
          <?php echo $this->translate("Please enter the Rate(%) value between 0 to 100."); ?>
        </li>                                   
      </ul>

      <ul class="form-errors" id="vat_mandatory_rate_message" style="display: none">
        <li>
          <?php echo $this->translate("Tax is mandatory for ticket creation, please enter the Rate greater than 0."); ?>
        </li>                                   
      </ul>

      <ul class="form-errors" id="tin_mandatory_message" style="display: none">
        <li>
          <?php echo $this->translate("Taxpayer identification number is mandatory for ticket creation, please enter your valid Tax ID No."); ?>
        </li>                                   
      </ul>

      <ul class="form-notices" id="vat_creation_success_message" style="display: none">
        <li>
          <?php echo $this->translate("Changes Successfully Saved."); ?>
        </li>                                   
      </ul>

      <div>
        <?php echo $this->form->render($this); ?>
      </div>

      <script>
        en4.core.runonce.add(function () {

          scriptJquery("#event_tax_form").off('submit').on('submit', function (e) {
            e.stopPropagation();
            e.preventDefault();
            scriptJquery.ajax({
              'datatype':'json',
              'url': en4.core.baseUrl + 'siteeventticket/tax/save-vat-detail/event_id/<?php echo $this->event_id ?>',
              'method': 'POST',
              'data': {
                'format': 'json',
                'eventVatValues': scriptJquery("#event_tax_form").serialize(),
              },
              beforeSend: function () {
                scriptJquery('#tax_loading_image-wrapper').css('display','block');
                scriptJquery('#tax_loading_image-wrapper').css( 'clear', 'none' );
                scriptJquery("#vat_creation_success_message").css('display','none');
                scriptJquery("#vat_invalid_rate_message").css('display','none');
                scriptJquery("#vat_mandatory_rate_message").css('display','none');
                scriptJquery("#tin_mandatory_message").css('display','none');
              },
              success: function (responseJSON) {
                scriptJquery('#tax_loading_image-wrapper').css('display','none');

                if (responseJSON.VATinvalidRateMessage)
                  scriptJquery("#vat_invalid_rate_message").css('display','block');

                if (responseJSON.VATMandatoryMessage)
                  scriptJquery("#vat_mandatory_rate_message").css('display','block');

                if (responseJSON.TINMandatoryMessage)
                  scriptJquery("#tin_mandatory_message").css('display','block');

                if (responseJSON.VATSuccessMessage)
                  scriptJquery("#vat_creation_success_message").css('display','block');

              }
            })
          });
        });

        // DISPLAY OTHER ELEMENTS IF TAX ENABLED
        window.addEventListener('DOMContentLoaded', function(){
          showOtherElements();
        });

        function showOtherElements()
        {
          if (scriptJquery('#tax_rate-wrapper').length) {
            if (scriptJquery('#is_tax_allow').is(':checked')) {
              scriptJquery('#tax_rate-wrapper').css('display','block');
              scriptJquery('#tax_id_no-wrapper').css('display','block');
            } else {
              scriptJquery('#tax_rate-wrapper').css('display','none');
              scriptJquery('#tax_id_no-wrapper').css('display','none');
            }
          }
        }
      </script>
    </div>
  </div>	
</div>	
</div>