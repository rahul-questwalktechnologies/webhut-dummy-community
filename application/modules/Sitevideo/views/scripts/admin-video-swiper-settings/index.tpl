<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitevideo
 * @copyright  Copyright 2015-2016 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 6590 2016-3-3 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<h2>
    <?php echo $this->translate("Advanced Videos / Channels / Playlists Plugin") ?>
</h2>

<?php if (engine_count($this->navigation)): ?>

    <div class='seaocore_admin_tabs clr'>

        <?php
        // Render the menu
        echo $this->navigation()->menu()->setContainer($this->navigation)->render()
        ?>
    </div>
<?php endif; ?>

<div class="clear seaocore_settings_form">
    <div class='settings'>
        <?php echo $this->form->render($this); ?>
    </div>
</div>

<script>
    var autocompleterObj = null;
    function getDestination(value) {
        if(value=='video'){
            scriptJquery('#model').val('');
            scriptJquery('#toValues').val('');
            scriptJquery('#model-wrapper').hide();
            return;
        }else{
            scriptJquery('#model-wrapper').show();
        }
        if (autocompleterObj) {
            autocompleterObj.remove();
            scriptJquery('#model').val('');
            scriptJquery('#toValues').val('');
        }
        createAutocompleter(value);
    }
    window.addEventListener('DOMContentLoaded', function(){
        getDestination(scriptJquery('#sitevideo_videoswipper_destination').val());
    });

    function createAutocompleter(value) {
        if (value == 'channel') {
            url = '<?php echo $this->url(array('module' => 'sitevideo', 'controller' => 'admin-settings', 'action' => 'get-channels'), 'default', true) ?>';
        } else if (value == 'event') {
            url = '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'admin-settings', 'action' => 'get-events'), 'default', true) ?>';
        } else {
            return false;
        }


        en4.core.runonce.add(function() {

            if(document.getElementById('model')) {
              var contentAutocomplete = scriptJquery('#model').selectize({
                maxItems: 1,
                valueField: 'label',
                labelField: 'label',
                searchField: 'label',
                render: {
                  option: function(item, escape) {
                    if (typeof item.label != 'undefined') {
                      let content = '<div id=${item.id} class="autocompleter-choices1">';
                      if (typeof item.photo != 'undefined') {
                        content += `<span class="autocompleter-choice1">${item.photo}</span>`;  
                      }
                      content += `<span class="autocompleter-choice1">${item.label}</span></div>`;
                      return content;
                    }
                  }
                },
                onItemAdd: function(value, $item) {
                    scriptJquery('#toValues').val(this.options[value].id);
                },
                load: function(query, callback) {
                  if (!query.length) return callback();
                  scriptJquery.ajax({
                    url: url,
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
      
        });

    }

</script>
