<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteeventticket
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 2015-05-11 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
    $this->headLink()
            ->appendStylesheet($this->layout()->staticBaseUrl
                    . 'application/modules/Siteeventticket/externals/styles/style_siteeventcoupon.css');

    $this->headScript()
        ->appendFile($this->layout()->staticBaseUrl . 'application/modules/Core/externals/scripts/composer.js');
?>

<div class="siteevent_viewevents_head">
    <?php echo $this->htmlLink($this->siteevent->getHref(), $this->itemPhoto($this->siteevent, 'thumb.icon', '', array('align' => 'left'))) ?>

    <div class="fright">
        <a href='<?php echo $this->url(array('action' => 'manage', 'event_id' => $this->siteevent->event_id), 'siteeventticket_coupon', true) ?>' class='buttonlink siteevent_icon_edit'><?php echo $this->translate('Dashboard');?></a>
    </div>

    <h2>	
        <?php echo $this->siteevent->__toString() ?>	
        <?php echo $this->translate('&raquo; '); ?>
        <?php echo $this->htmlLink($this->siteevent->getHref(array('tab' => $this->eventProfileCouponTabId)), $this->translate('Coupons')) ?>
    </h2>
</div>

<div class="clr siteevent_event_form">
  <?php echo $this->form->render($this) ?>
</div>

<?php
	$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'externals/calendar/calendar.compat.js');
    
	$this->headLink()
        ->appendStylesheet($this->layout()->staticBaseUrl . 'externals/calendar/styles.css');
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>
<script type="text/javascript">
    
    var seao_dateFormat = '<?php echo Engine_Api::_()->seaocore()->getLocaleDateFormat(); ?>';

    //START CALENDAR WORK FOR COUPON START- END DATE
    en4.core.runonce.add(function()
    {
        var showCurrentTime = false;
        var currentTime = "<?php echo date('m/d/Y', time()); ?>";

        <?php if(strtotime($this->siteeventticketcoupon->start_time) > time() ) : ?>
            showCurrentTime = true;
        <?php endif; ?>

        initializeCalendarDate(seao_dateFormat, cal_start_date, cal_end_date, 'start_date', 'end_date', showCurrentTime, currentTime);
        //cal_start_date_onHideStart();
    });

//    var cal_start_time_onHideStart = function(){
//        cal_starttimeDate_onHideStart(seao_dateFormat, cal_start_time, cal_end_time, 'start_time', 'end_time');
//    };
    //END CALENDAR WORK FOR COUPON START- END DATE

    if(scriptJquery('#discount_type').length) {
        scriptJquery('#discount_type').on('change', function(){
            if(scriptJquery('#discount_type').val() == 1)
            {
                scriptJquery('#price-wrapper').css('display','block');
                scriptJquery('#rate-wrapper').css('display','none');
            }
            else{
                scriptJquery('#price-wrapper').css('display','none');
                scriptJquery('#rate-wrapper').css('display','block');
            }
        });

        window.addEventListener('DOMContentLoaded', function(){
            if(scriptJquery('#discount_type').val() == 1)
            {
                scriptJquery('#price-wrapper').css('display','block');
                scriptJquery('#rate-wrapper').css('display','none');
            }
            else{
                scriptJquery('#price-wrapper').css('display','none');
                scriptJquery('#rate-wrapper').css('display','block');
            }
        });
    }
    
    en4.core.runonce.add(function(){
        const CALENDER_DATE_FORMAT = "dd/mm/yy";
        const startDateEl = scriptJquery('#start_time-date');
        const endDateEl = scriptJquery('#end_time-date');

        startDateEl.attr('type', 'text').datepicker({
        dateFormat: CALENDER_DATE_FORMAT,
        minDate: startDateEl.val()
        }).on('change', function(ev) {
        endDateEl.datepicker('option', 'minDate', startDateEl.val());
        });

        endDateEl.attr('type', 'text').datepicker({
        dateFormat: CALENDER_DATE_FORMAT,
        minDate: endDateEl.val()
        }).on('change', function(ev) {
        startDateEl.datepicker('option', 'maxDate', endDateEl.val());
        });

    });

    var myCalStart = false;
    var myCalEnd = false;

    var endsettingss = '<?php echo $this->siteeventticketcoupon->end_settings;?>';

    function updateTextFields(value) {
      if (value == 0 && scriptJquery("#end_time-wrapper").length) {
          scriptJquery("#end_time-wrapper").css('display','none');
      } else if (value == 1 && scriptJquery("#end_time-wrapper").length) { 
          scriptJquery("#end_time-wrapper").css('display','block');
      }
    }

    en4.core.runonce.add(updateTextFields(endsettingss));

</script>