<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagemember
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 2013-03-18 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<div class="settings sr_parameters_popup">
  <?php echo $this->form->setAttrib('class', 'global_form')->render($this) ?>
  <a href="javascript: void(0);" onclick="return addAnotherOption();" id="addOptionLink"><?php echo $this->translate("Add More Roles") ?></a>
  <script type="text/javascript">
    //<!--
    en4.core.runonce.add(function() {
      var maxOptions = 100;
      var options = <?php echo Zend_Json::encode($this->options) ?>;
      var optionParent = scriptJquery('#options').parent();
      var totalOptions = '<?php echo $this->totalOptions; ?>';

      var addAnotherOption = window.addAnotherOption = function (dontFocus, label) {
        if (maxOptions && scriptJquery('input.ratingOptionInput').length >= maxOptions) {
          return !alert(new String('<?php echo $this->string()->escapeJavascript($this->translate("A maximum of %s parameters are permitted.")) ?>').replace(/%s/, maxOptions));
          return false;
        }

        var optionElement = scriptJquery.crtEle('input', {
          'type': 'text',
          'name': 'optionsArray[]',
          'class': 'ratingOptionInput',
          // 'value': label,
        });
        
        if( dontFocus ) {
          optionElement.injectSeaoCustom(optionParent);
        } else {
          optionElement.injectSeaoCustom(optionParent).focus();
        }

        scriptJquery('#addOptionLink').injectSeaoCustom(optionParent);

        if( maxOptions && scriptJquery('input.ratingOptionInput').length >= maxOptions ) {
          scriptJquery('#addOptionLink').remove();
        }
      }
      
      // Do stuff
      if( $type(options) == 'array' && options.length > 0 ) {
        options.forEach(function(label) {
          addAnotherOption(true, label);
        });
        if( options.length == 1 ) {
          addAnotherOption(true);
        }
      } else {
        // display two boxes to start with
        addAnotherOption(true);
        //addAnotherOption(true);
      }
      
      for(var i = 0 ; i < optionsCount; i++) {
        addAnotherOption(true);
      }
      
    });
    // -->
  </script>  
</div>

<?php if (@$this->closeSmoothbox): ?>
  <script type="text/javascript">
    TB_close();
  </script>
<?php endif; ?>
