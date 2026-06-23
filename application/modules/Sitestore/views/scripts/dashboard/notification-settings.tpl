<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: contact.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript" >
	var submitformajax = 1;
  //var manage_admin_formsubmit = 1;

  var maxRecipients = 10;
  var storeAdminNamesAutocomplete;
  function removeFromToValue(id)
  {
    // code to change the values in the hidden field to have updated values
    // when recipients are removed.
    var toValues = scriptJquery('#toValues').val();
    var toValueArray = toValues.split(",");
    var toValueIndex = "";

    var checkMulti = id.search(/,/);

    // check if we are removing multiple recipients
    if (checkMulti!=-1){
    	var recipientsArray = id.split(",");
    	for (var i = 0; i < recipientsArray.length; i++){
    		removeToValue(recipientsArray[i], toValueArray);
    	}
    }
    else{
    	removeToValue(id, toValueArray);
    }

    // hide the wrapper for usernames if it is empty
    if (scriptJquery('#toValues').val()==""){
    	scriptJquery('#toValues-wrapper').css('display', 'none');
    }
    else {
    	scriptJquery('#toValues-wrapper').css('display', 'block');
    }
    scriptJquery('#to')[0].disabled = false;
  }

  function removeToValue(id, toValueArray){
  	for (var i = 0; i < toValueArray.length; i++){
  		if (toValueArray[i]==id) toValueIndex =i;
  	}

  	toValueArray.splice(toValueIndex, 1);
  	scriptJquery('#toValues').val(toValueArray.join());
  }
  
//  var packageRequest;

en4.core.runonce.add(function() {

	if (scriptJquery('#toValues').val()==""){
		scriptJquery('#toValues-wrapper').css('display', 'none');
	}

	scriptJquery('#to').selectize({
		maxItems: 1,
		valueField: 'label',
		labelField: 'label',
		searchField: 'label',
		create: false,
		load: function(query, callback) {
			if (!query.length) return callback();
			scriptJquery.ajax({
				url: '<?php echo $this->url(array('module' => 'sitestore', 'controller' => 'dashboard', 'action' => 'suggest-store-admin-names', 'store_id' => $this->store_id), 'default', true) ?>',
				data: { 
					text: query,
					store_admin_ids: scriptJquery('#toValues').val()             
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
			if( scriptJquery('#toValues').val().split(',').length >= maxRecipients ){
				scriptJquery('#to')[0].disabled = true;
			}
			if (scriptJquery('#toValues').val() == ""){
				scriptJquery('#toValues-wrapper').css('display', 'none');
			}
			else {
				scriptJquery('#toValues-wrapper').css('display', 'block');
			}          
    }
  });
})

</script>

<?php if (empty($this->is_ajax)) : ?>
	<?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/payment_navigation_views.tpl'; ?>
	<div class="layout_middle">
		<?php include_once APPLICATION_PATH . '/application/modules/Sitestore/views/scripts/edit_tabs.tpl'; ?>
		<div class="sitestore_edit_content">
			<div class="sitestore_edit_header">
				<?php echo $this->htmlLink(Engine_Api::_()->sitestore()->getHref($this->sitestore->store_id, $this->sitestore->owner_id, $this->sitestore->getSlug()),$this->translate('VIEW_STORE')) ?>
				<h3><?php echo $this->translate('Dashboard: ') . $this->sitestore->title; ?></h3>
			</div>

			<div id="show_tab_content">
			<?php endif; ?>
			<h3> <?php echo $this->translate('Manage Notifications'); ?> </h3>
			<p class="form-description"><?php echo $this->translate("Below you can manage settings for receiving notifications for people's various activities in your store.") ?></p>
			<?php
			echo $this->form->render($this);
			?>
			<br />
			<div id="show_tab_content_child">
			</div>

			<?php if (empty($this->is_ajax)) : ?>
			</div>
		</div>
	</div>
<?php endif; ?>
<script type="text/javascript">
	en4.core.runonce.add(function() {
		<?php if (!empty($this->notification)) : ?>
			notificationEmail('block');
		<?php else : ?>
			notificationEmail('none');
		<?php endif; ?>
		
	});
	window.addEventListener('DOMContentLoaded', function() {
		<?php if (!empty($this->notification)) : ?>
			notificationEmail('block');
		<?php else : ?>
			notificationEmail('none');
		<?php endif; ?>
		//en4.core.runonce.trigger();
	});


	function showNotificationAction() {
		if(scriptJquery('#notification')[0].checked == true) {
			notificationEmail('block');
			scriptJquery('#action_notification-posted')[0].checked = true;
			scriptJquery('#action_notification-created')[0].checked = true;
			scriptJquery('#action_notification-follow')[0].checked = true;
			scriptJquery('#action_notification-like')[0].checked = true;
			scriptJquery('#action_notification-comment')[0].checked = true;
		} else {
			notificationEmail('none');
			scriptJquery('#action_notification-posted')[0].checked = false;
			scriptJquery('#action_notification-created')[0].checked = false;
			scriptJquery('#action_notification-follow')[0].checked = false;
			scriptJquery('#action_notification-like')[0].checked = false;
			scriptJquery('#action_notification-comment')[0].checked = false;
		}
	}

	function notificationEmail(display) {
		if(scriptJquery('#action_notification-wrapper')[0]) {
			scriptJquery('#action_notification-wrapper')[0].style.display=display;
		} 
		
		/*else {
			//scriptJquery('#action_notification-wrapper').css( 'display', 'none' );                                             
			//}*/
		}
	</script>
