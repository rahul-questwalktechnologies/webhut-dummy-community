<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add-featured.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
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

        if(document.getElementById('title')) {
          var contentAutocomplete = scriptJquery('#title').selectize({
            maxItems: 1,
            valueField: 'id',
            labelField: 'label',
            searchField: 'label',
            render: {
              option: function(item, escape) {
                if (typeof item.label != 'undefined') {
                  let content = `<div id=${item.id} class="autocompleter-choices1">`;
                  if (typeof item.video != 'undefined') {
                    content += `<span class="autocompleter-choice1">${item.video}</span>`;  
                  }
                  content += `<span class="autocompleter-choice1">${item.label}</span></div>`;
                  return content;
                }
              }
            },
            load: function(query, callback) {
              if (!query.length) return callback();
              scriptJquery.ajax({
                url: '<?php echo $this->url(array('module' => 'sitevideo', 'controller' => 'video', 'action' => 'get-video', 'featured' => 1), 'admin_default', true) ?>',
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
        }
      
        scriptJquery(contentAutocomplete).on('change', function(e) {
          document.getElementById('resource_id').value = this.value;
        });
  
    });

</script>

<div class="settings global_form_popup">
    <?php echo $this->form->setAttrib('class', 'global_form')->render($this) ?>
</div>