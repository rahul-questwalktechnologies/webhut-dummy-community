<script type="text/javascript">
  en4.core.runonce.add(function () {
    console.log('sdsdsdsd');
    en4.advancedactivity.bindEditFeed(<?php echo $this->action->getIdentity() ?>, {
      lang: {
        'Post Something...': '<?php echo $this->string()->escapeJavascript($this->translate('Post Something...')) ?>'
      },
      allowEmptyWithoutAttachment: <?php echo!empty($this->action->attachment_count) ? 1 : 0 ?>,
      inPopup: <?php echo empty($this->options['inPopup']) ? '0' : '1'; ?>,
      allowEmotions: <?php echo engine_in_array("emotions", $composerOptions) ? 0 : 1 ?>
    });
    console.log(<?php echo $this->action->getIdentity() ?>,'Post Something...');
  });

  var toggleEditPrivacyPulldown = function (event, element) {
    event = new Event(event);
    event.preventDefault();
    scriptJquery('.advancedactivity_privacy_list').each(function (otherElement) {
      var pulldownElement = scriptJquery(this).find('aaf_privacy_pulldown_active');
      if (pulldownElement) {
        pulldownElement.addClass('aaf_privacy_pulldown').removeClass('aaf_privacy_pulldown_active');
      }
    });
    //  element.closest('.advancedactivity_privacy_list').addClass('')
    if (scriptJquery(element).hasClass('aaf_privacy_pulldown')) {
      scriptJquery(element).removeClass('aaf_privacy_pulldown').addClass('aaf_privacy_pulldown_active');
    } else {
      scriptJquery(element).addClass('aaf_privacy_pulldown').removeClass('aaf_privacy_pulldown_active');
    }
  }
  en4.core.runonce.add(function () {
      scriptJquery('.aaf_edit_schedule_time_schedule').on('click', function (e) {
        e.preventDefault();
        if (scriptJquery('#edit_schedule_time-date').val() === '' || scriptJquery('#edit_schedule_time-hour').val() === '' || scriptJquery('#edit_schedule_time-minute').val() === '') {
          return;
        }
        scriptJquery('#aaf_edit_schedule_time_<?php echo $formId ?>').addClass('dnone');
      });
      scriptJquery('.aaf_edit_schedule_time_cancel').on('click', function(){
            scriptJquery('#aaf_edit_schedule_time_<?php echo $formId ?>').addClass('dnone');
      });
    });
</script>