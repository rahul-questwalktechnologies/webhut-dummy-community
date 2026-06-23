<?php
/**
 * SocialEngine
 *
 * @category   Application_Core
 * @package    Fields
 * @copyright  Copyright 2006-2010 Webligo Developments
 * @license    http://www.socialengine.com/license/
 * @version    $Id: _jsSwitch.tpl 9747 2012-07-26 02:08:08Z john $
 * @author     John
 */
?>

<script type="text/javascript">

en4.core.runonce.add(function() {
  
  var topLevelId = '<?php echo sprintf('%d', (int) @$this->topLevelId) ?>';
  var topLevelValue = '<?php echo sprintf('%d', (int) @$this->topLevelValue) ?>';
  var elementCache = {};

  function getFieldsElements(selector) {
    if( selector in elementCache || $type(elementCache[selector]) ) {
      return elementCache[selector];
    } else {
      return elementCache[selector] = scriptJquery(selector);
    }
  }
  
  function updateFieldValue(element, value) {
    if( element.prop('tagName').toLowerCase() == 'option' ) {
      element = element.closest('select');
    } else if( element.attr('type') == 'checkbox' || element.attr('type') == 'radio' ) {
      element.attr('checked', Boolean(value));
      return;
    }
    if (element.prop('tagName').toLowerCase() == 'select') {
      if (element.attr('multiple')) {
        element.find('option').each(function(i, subEl){
          subEl.setAttribute('selected', false);
        });
      }
    }
    if( element ) {
      element.attr('value', value);
    }
  }

  var changeFields = window.changeFields = function(element, force, isLoad) { 
    element = scriptJquery(element);

    // We can call this without an argument to start with the top level fields
    if( !$type(element) ) {
      getFieldsElements('.parent_' + topLevelId).each(function(i, element) {
        changeFields(element, force, isLoad);
      });
      return;
    }

// 		var sSupersetString = element.name; 
// 		var sSubsetString="location"; 
// 		var lPosition=sSupersetString.indexOf(sSubsetString);
// 		if(lPosition >= 0){
// 			element.getParent('li').destroy();
// 			return;
// 		}
	
    // If this cannot have dependents, skip
    if( !$type(element) || !$type(element.onchange) ) {
      return;
    }

    // Get the input and params
    var field_id = element.attr('class').match(/field_([\d]+)/i)[1];
    var parent_field_id = element.attr('class').match(/parent_([\d]+)/i)[1];
    var parent_option_id = element.attr('class').match(/option_([\d]+)/i)[1];

    //console.log(field_id, parent_field_id, parent_option_id);

    if( !field_id || !parent_option_id || !parent_field_id ) {
      return;
    }

    force = ( $type(force) ? force : false );

    // Now look and see
    // Check for multi values
    var option_id = [];
    if( $type(element.name) && element.name.indexOf('[]') > 0 ) {
      if( element.type == 'checkbox' ) { // MultiCheckbox
        getFieldsElements('.field_' + field_id).each(function(i, multiEl) {
          if( multiEl.checked ) {
            option_id.push(multiEl.value);
          }
        });
      } else if( element.prop('tagName').toLowerCase() == 'select' && element.multiple ) { // Multiselect
        element.children().each(function(i, multiEl) {
          if( multiEl.selected ) {
            option_id.push(multiEl.value);
          }
        });
      }
    } else if( element.attr('type') == 'radio' ) {
      if( element[0].checked ) {
        option_id = [element.val()];
      }
    } else {
      option_id = [element.val()];
    }

    // Iterate over children
    getFieldsElements('.parent_' + field_id).each(function(i, childElement) {
      childElement = scriptJquery(childElement);
      var childContainer;
      if( childElement.closest('form').attr('class') == 'field_search_criteria' ) {
        childContainer = childElement.closest('li').closest('li');
      }
      if( !childContainer.length ) {
        childContainer = childElement.closest('div.form-wrapper');
      }
      if( !childContainer.length ) {
        childContainer = childElement.closest('div.form-wrapper-heading');
      }
      if( !childContainer.length ) {
        childContainer = childElement.closest('li');
      }
      //var childLabel = childContainer.getElement('label');
      var childOptions = childElement.attr('class').match(/option_([\d]+)/gi);
      for(var i = 0; i < childOptions.length; i++) {
        for(var j = 0; j < option_id.length; j++) {
          if(childOptions[i] == "option_" + option_id[j]) {
            var childOptionId = option_id[j];
            break;
          }
        }
      }

      //var childOptionId = childElement.get('class').match(/option_([\d]+)/i)[1];
      var childIsVisible = ( 'none' != childContainer.css('display') );
      var skipPropagation = false;
      //var childFieldId = childElement.get('class').match(/field_([\d]+)/i)[1];

      // Forcing hide
      var nextForce;
      if( force == 'hide' && !option_id.contains(childOptionId)) {
        if( !childElement.hasClass('field_toggle_nohide') ) {
          childContainer.css('display', 'none');
          if( !isLoad ) {
            updateFieldValue(childElement, null);
          }
        }
        nextForce = force;
      } else if( force == 'show' ) {
        childContainer.css('display', '');
        nextForce = force;
      } else if( !$type(option_id) == 'array' || !option_id.contains(childOptionId) ) {
        // Hide fields not tied to the current option (but propogate hiding)
        if( !childElement.hasClass('field_toggle_nohide') ) {
          childContainer.css('display', 'none');
          if( !isLoad ) {
            updateFieldValue(childElement, null);
          }
        }
        nextForce = 'hide';
        if( !childIsVisible ) {
          skipPropagation = true;
        }
      } else {
        // Otherwise show field and propogate (nothing, show?)
        childContainer.css('display', '');
        nextForce = undefined;
        //if( childIsVisible ) {
        //  skipPropagation = true;
        //}
      }

      if( !skipPropagation ) {
        changeFields(childElement, nextForce, isLoad);
      }
    });

    scriptJquery(window).trigger('onChangeFields');
  }
  
  changeFields(null, null, true);
});

</script>