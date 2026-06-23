<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: change-owner.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<script type="text/javascript">
  function check_submit()
  { 
    if(document.getElementById('user_id').value == '' ) 
    {
      return false;
    }
    else 
    {
      return true;
    }
  }
</script>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<div class="sitereview_admin_popup">
  <div>
    <?php echo $this->form->setAttrib('class', 'global_form_popup')->render($this) ?>
  </div>
</div>

<script type="text/javascript">
    //en4.core.runonce.add(function()
    //{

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
              url: '<?php echo $this->url(array('module' => 'sitereview', 'controller' => 'general', 'action' => 'get-owner', 'listing_id' => $this->listing_id), 'admin_default', true) ?>',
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

    //});

</script>