<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: listclaimmember.tpl 6590 2014-05-19 00:00:00Z SocialEngineAddOns $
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
        create: false,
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
                scriptJquery('#title').prop('disabled', true);
            }
      },
          load: function(query, callback) {
            if (!query.length) return callback();
            scriptJquery.ajax({
              url: '<?php echo $this->url(array('module' => 'sitereview', 'controller' => 'admin-claim', 'action' => 'getmember', 'listingtype_id' => $this->listingtype_id), 'default', true) ?>',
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
<div class="sitereview_admin_popup">
	 <div>
    <?php echo $this->form->setAttrib('class', 'global_form_popup')->render($this) ?>
	 </div>
</div>
