<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: create.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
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

        var contentAutocomplete =scriptJquery('#title').selectize({

        maxItems: 1,
        valueField: 'label',
        labelField: 'label',
        searchField: 'label',
        create: true,
            render: {
            option: function(token, escape) {
                         var content = '';
                                content = content + `
                           <li class="selectize-search" >
                           ${token.photo}
                           <div>
                           ${token.label}
                           </div>
                           <input type="hidden" value="${token}"/>
                           </li>
                            `;
                        return content;
                }
           },
           onItemAdd: function(value, $item) {
                    var current_values = scriptJquery('#user_id').val();
                    if(!current_values) current_values = this.options[value].id;
                    else current_values = this.options[value].id;
                    scriptJquery('#user_id').val(current_values);
                },
          load: function(query, callback) {
            if (!query.length) return callback();
            scriptJquery.ajax({
              url: '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'admin-editors', 'action' => 'get-member', 0), 'default', true) ?>',
              data: { text: query },
              success: function (token) {
                callback(token);
              },
              error: function () {
                callback([]);
              }
            });
          }
    

        });

        contentAutocomplete.on('onSelection', function(element, selected, value, input) {
            document.getElementById('user_id').value = selected.retrieve('autocompleteChoice').id;
        });

    });
</script>

<h2>
    <?php echo $this->translate('Advanced Events Plugin'); ?>
</h2>

<?php if (engine_count($this->navigation)): ?>
    <div class='seaocore_admin_tabs'>
        <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
    </div>
<?php endif; ?>

<img src="<?php echo $this->layout()->staticBaseUrl ?>application/modules/Siteevent/externals/images/back.png" class="icon" />
<?php echo $this->htmlLink(array('route' => 'admin_default', 'module' => 'siteevent', 'controller' => 'editors', 'action' => 'manage'), $this->translate('Back to Manage Editors'), array('class' => 'buttonlink', 'style' => 'padding-left:0px;')) ?>
<br /><br />

<div class='seaocore_settings_form'>
    <div class='settings'> <?php echo $this->form->render($this) ?> </div>
</div>