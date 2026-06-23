<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: listclaimmember.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
	en4.core.runonce.add(function()
	{
		scriptJquery('#title').selectize({
			maxItems: 1,
			valueField: 'label',
			labelField: 'label',
			searchField: 'label',
			create: false,
			load: function(query, callback) {
				if (!query.length) return callback();
				scriptJquery.ajax({
					url: '<?php echo $this->url(array('module' => 'sitestore', 'controller' => 'admin-claim', 'action' => 'getmember'), 'default', true) ?>',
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
				option: function(item, escape) {
					return '<ul class="selective-dropdown-list">'
					+ '<li>'+item.photo+'<span class="selective-dropdown-list-title">'+ item.label + '</span>'+'</li> '
					+ '</ul>';
				}
			},
			onItemAdd: function(value, $item) {
				scriptJquery('#user_id').val(this.options[value].id);       			
			}
		});
	});
</script>
<div class="sitestore_admin_popup">
	<div>
		<?php echo $this->form->setAttrib('class', 'global_form_popup')->render($this) ?>
	</div>
</div>

<script>
  parent.Smoothbox.instance.content.css('min-height', '400px');
</script>
