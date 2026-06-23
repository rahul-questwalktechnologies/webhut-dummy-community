<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-item.tpl 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
  en4.core.runonce.add(function()	{
    scriptJquery('#coupon_title').selectize({
      maxItems: 1,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: false,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('module' => 'sitecoupon', 'controller' => 'manage', 'action' => 'getitem', 'name' => 'widget'), 'admin_default', true) ?>',
          data: { 
            text: query,               
          },
          success: function (transformed) {
            callback(transformed);
          },
          error: function () {
            callback([]);
          }
        });
      },
      render: {
        option: function(token, escape) {
          var choice = scriptJquery.crtEle('div', {'class': 'autocompleter-choices1', 'id':token.label}).html(token.photo);

          scriptJquery.crtEle('div', {'class': 'autocompleter-choice1'}).html(token.label).injectSeaoCustom(choice);

          choice.data('autocompleteChoice', token);

          return choice;
        }
      },
      onItemAdd: function(value, $item) {
        document.getElementById('coupon_id').value = this.options[value].id;           
      }
    });
  });
</script>

<div class="form-wrapper">
	<div class="form-label"></div>
	<div id="coupon_title-element" class="form-element">
	  <?php echo "Use the auto-suggest field to select a coupon."; ?>
		<input type="text" style="width:300px;" class="text" value="" id="coupon_title" name="coupon_title">
	</div>
</div>
