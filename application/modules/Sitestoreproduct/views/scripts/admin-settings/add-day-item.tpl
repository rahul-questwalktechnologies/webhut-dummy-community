<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-day-item.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php
//
?>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">

	function getUrlParam(name) {
    var regexS;
    var regexl;
    var results;

    name = name.replace(/[\[]/,"\\\[").replace(/[\]]/,"\\\]");
    regexS = "[\\?&]"+name+"=([^&#]*)";
    regex = new RegExp(regexS);
    results = regex.exec (parent.window.location.href);

    if ( results == null ) {
        return "";
    } else {
        return results[1];
    }
	}

  en4.core.runonce.add(function()	{
    scriptJquery('#product_id-wrapper').css( 'display', 'none' );
		var storeId = getUrlParam('page');

    scriptJquery('#product_title').selectize({
      maxItems: maxRecipients,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: false,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('module' => 'sitestoreproduct', 'controller' => 'admin-settings', 'action' => 'get-products'), 'default', true) ?>/store_id/'+storeId,
          data: {
            text : query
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
        option: function(item, escape) {
          return `
          <ul class="selective-dropdown-list">
          <li>
          ${item.photo}
          <span class="selective-dropdown-list-title">'+ ${item.label}</span>
          </li> 
          </ul>
          `;
        }
      },
      onItemAdd: function(value, $item) {
          document.getElementById('product_id').value = this.options[value];        
      }
    });
  });
</script>

<div class="form-wrapper">
	<div class="form-label"></div>
	<div id="product_title-element" class="form-element">
	  <?php echo "Start typing the name of the Product."; ?>
		<input type="text" style="width:300px;" class="text" value="" id="product_title" name="product_title">
	</div>
</div>
