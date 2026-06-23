<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: _jsSwitch.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<script type="text/javascript">

	var topLevelId = '<?php echo sprintf('%d', (int) @$this->topLevelId) ?>';
	var topLevelValue = '<?php echo sprintf('%d', (int) @$this->topLevelValue) ?>';
	var elementCache = {};

	function getFieldsElements(selector)
	{
		if( selector in elementCache || $type(elementCache[selector]) ) {
			return elementCache[selector];
		} else {
			return elementCache[selector] = scriptJquery(selector);
		}
	}

	function changeFields(element, force)
	{
		element = scriptJquery(element);
		
		// We can call this without an argument to start with the top level fields
		if( !$type(element) ) {
			getFieldsElements('.parent_' + topLevelId).each(function(element) {
				changeFields(element);
			});
			return;
		}

		// If this cannot have dependents, skip
		if( !$type(element) || !$type(element.onchange) ) {
			return;
		}

		// Get the input and params
		var field_id = element.attr('class                                         ').match(/field_([\d]+)/i)[1];
		var parent_field_id = element.attr('class                                         ').match(/parent_([\d]+)/i)[1];
		var parent_option_id = element.attr('class                                         ').match(/option_([\d]+)/i)[1];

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
				getFieldsElements('.field_' + field_id).each(function(multiEl) {
					if( multiEl.checked ) {
						option_id.push(multiEl.value);
					}
				});
			} else if( element.prop("tagName").toLowerCase() == 'select' && element.multiple ) { // Multiselect
				element.children().each(function(multiEl) {
					if( multiEl.selected ) {
						option_id.push(multiEl.value);
					}
				});
			}
		} else if( element.type == 'radio' ) {
			if( element.checked ) {
				option_id = [element.value];
			}
		} else {
			option_id = [element.value];
		}

		//console.log(option_id, scriptJquery('.parent_'+field_id));

		// Iterate over children
		getFieldsElements('.parent_' + field_id).each(function(childElement) {
			//console.log(childElement);
			var childContainer;
			if( childElement.parents('form').attr('class                                         ') == 'field_search_criteria' ) {
				childContainer = $try(function(){ return childElement.parents('li').parents('li'); });
			}
			if( !childContainer ) {
				childContainer = childElement.parents('div.form-wrapper');
			}
			if( !childContainer ) {
				childContainer = childElement.parents('div.form-wrapper-heading');
			}
			if( !childContainer ) {
				childContainer = childElement.parents('li');
			}
			
			//var childLabel = childContainer.find('label');
			var childOptionId = childElement.attr('class                                         ').match(/option_([\d]+)/i)[1];
			var childIsVisible = ( 'none' != childContainer.css('display') );
			var skipPropagation = false;
			//var childFieldId = childElement.attr('class                                         ').match(/field_([\d]+)/i)[1];
			
			// Forcing hide
			var nextForce;
			if( force == 'hide' ) {
				if( !childElement.hasClass('field_toggle_nohide') ) {
					childContainer.css('display', 'none');
				}
				nextForce = force;
			} else if( force == 'show' ) {
				childContainer.css('display', '');
				nextForce = force;
			} else if( !$type(option_id) == 'array' || !option_id.contains(childOptionId) ) {
				// Hide fields not tied to the current option (but propogate hiding)
				if( !childElement.hasClass('field_toggle_nohide') ) {
					childContainer.css('display', 'none');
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
				changeFields(childElement, nextForce);
			}
		});

		window.fireEvent('onChangeFields');
	}

	window.addEventListener('load', function()
	{
		changeFields();
	});

</script>
