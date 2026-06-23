<div id="statusBoxDesign-wrapper" class="form-wrapper"><div id="statusBoxDesign-label" class="form-label"><label for="statusBoxDesign" class="optional">Choose the Status (Post) Box design.</label></div>
  <div id="statusBoxDesign-element" class="form-element">
    <select name="statusBoxDesign" id="statusBoxDesign" onchange="showHideAttachmentOption()" >
      <option value="activator_icon">All Attachments Link Icon</option>
      <option value="activator_buttons">All Attachments Links in Buttons with Popup</option>
      <option value="activator_buttons activator_inline_buttons">All Attachement Links Inside the Status Box with Popup</option>
      <option value="activator_top">All Attachments Links on Top of box</option>
    </select></div></div>
<script type="text/javascript">
  en4.core.runonce.add(function () {
    (function () {
      showHideAttachmentOption();
      showHideAafFeedPhotoBlocks();
    }).delay(300);
  });
  var defalutshowTabsValue;
  function showHideAttachmentOption() {
    if (scriptJquery('#statusBoxDesign')[0].value == 'activator_icon' || scriptJquery('#statusBoxDesign')[0].value == 'activator_buttons activator_inline_buttons') {
      scriptJquery('#maxAllowActivator-wrapper').css( 'display', 'none' );
    } else {
      scriptJquery('#maxAllowActivator-wrapper').css( 'display', 'block' );
    }
    if(scriptJquery('#statusBoxDesign')[0].value == 'activator_buttons activator_inline_buttons') {
     scriptJquery('#showTabs-wrapper').css( 'display', 'none' );
     defalutshowTabsValue = scriptJquery('#showTabs')[0].value;
     scriptJquery('#showTabs').val(0);
    } else {
     defalutshowTabsValue = scriptJquery('#showTabs')[0].value;
      scriptJquery('#showTabs-wrapper').css( 'display', 'block' );
      scriptJquery('#showTabs').val(defalutshowTabsValue);
    }
  }
  function showHideAafFeedPhotoBlocks() {
    if (scriptJquery('#customPhotoBlock').val() == 0) {
      scriptJquery('.aaf_feed_photo_blocks').css('display', 'none');
    } else {
      scriptJquery('.aaf_feed_photo_blocks').css('display', 'block');
    }
  }
</script>
