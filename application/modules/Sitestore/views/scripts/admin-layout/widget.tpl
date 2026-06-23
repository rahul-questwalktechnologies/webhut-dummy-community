<?php
/**
 * SocialEngine
 *
 * @category   Application_Core
 * @package    Core
 * @copyright  Copyright 2006-2010 Webligo Developments
 * @license    http://www.socialengine.net/license/
 * @version    $Id: widget.tpl 7481 2010-09-27 08:41:01Z john $
 * @author     John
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
        scriptJquery('.form-description').html(info.description);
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
