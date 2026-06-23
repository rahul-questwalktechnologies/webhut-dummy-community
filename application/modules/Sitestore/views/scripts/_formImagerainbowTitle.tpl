<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _formImagerainbowTitle.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<script type="text/javascript">
  window.addEventListener('DOMContentLoaded', function() { 
    scriptJquery('#myRainbow2').minicolors({
      format:'hex',
      defaultValue:'rgb(58, 142, 246)',
      change: function() {
        scriptJquery('#sitestore_title_color').val(this.value);
      }
    });
  });
</script>

<?php

echo '
 	<div id="sitestore_title_color-wrapper" class="form-wrapper">
 		<div id="sitestore_title_color-label" class="form-label">
 			<label for="sitestore_title_color" class="optional">
 				' . $this->translate('Email Template Header Title Text Color') . '
 			</label>
 		</div>
 		<div id="sitestore_title_color-element" class="form-element">
 			<p class="description">' . $this->translate('Select the color of the header title text of email template. (Click on the rainbow below to choose your color.)') . '</p>
 			<input name="sitestore_title_color" id="sitestore_title_color" value=' . Engine_Api::_()->getApi('settings', 'core')->getSetting('sitestore.title.color', '#ffffff') . ' type="text">
 			<input name="myRainbow2" id="myRainbow2" link="true" type="image">
 		</div>
 	</div>
 '
?>
