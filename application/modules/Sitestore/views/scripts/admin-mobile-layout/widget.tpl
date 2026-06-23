<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitebusiness
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: widget.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<div style="padding: 10px;">

  <?php if( $this->form ): ?>

    <script type="text/javascript">
      window.addEventListener('DOMContentLoaded', function() {
        var params = parent.pullWidgetParams();
        var info = parent.pullWidgetTypeInfo();
        $H(params).each(function(value, key) {
          if( $type(value) == 'array' ) {
            value.each(function(svalue){
              if( scriptJquery('#' + key + '-' + svalue).length ) {
                scriptJquery('#' + key + '-' + svalue).prop('checked', true);
              }
            });
          } else if( scriptJquery('#' + key).length ) {
            scriptJquery('#' + key).val(value);
          } else if( scriptJquery('#' + key + '-' + value).length ) {
            scriptJquery('#' + key + '-' + value).prop('checked', true);
          }
        });
        scriptJquery('.form-description').attr('html', info.description);
      })
    </script>

    <?php echo $this->form->render($this) ?>

  <?php elseif( $this->values ): ?>

    <script type="text/javascript">
      parent.setWidgetParams(<?php echo Zend_Json::encode($this->values) ?>);
      parent.Smoothbox.close();
    </script>
  <?php else: ?>
    <?php echo $this->translate("Error: no values") ?>
  <?php endif; ?>
</div>
