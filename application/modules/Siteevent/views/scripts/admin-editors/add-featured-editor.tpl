<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-featured-editor.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
    en4.core.runonce.add(function() {

        var contentAutocomplete =scriptJquery('#editor_title').selectize({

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
                else current_values += "," + this.options[value].id;
                scriptJquery('#user_id').val(current_values);
                if (scriptJquery('#user_id').val().split(',').length >= 10) {
                    scriptJquery('#editor_title').prop('disabled', true);
                }
          },
              load: function(query, callback) {
                if (!query.length) return callback();
                scriptJquery.ajax({
                  url: '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'admin-editors', 'action' => 'get-member', 'featured_editor' => 1), 'default', true) ?>',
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
    });
</script>

<div class="form-wrapper">
    <div class="form-label"></div>
    <div id="editor_title-element" class="form-element">
        <?php echo $this->translate("Use the auto-suggest field to select Featured Editor."); ?>
        <input type="text" style="width:300px;" class="text" value="" id="editor_title" name="editor_title">
    </div>
</div>
