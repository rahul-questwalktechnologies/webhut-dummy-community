<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepwa
 * @copyright  Copyright 2018-2019 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: manifest.tpl 2018-11-20 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<h2><?php echo $this->translate("Mobile / Tablet Plugin - Progressive Web Apps") ?></h2>

<?php if( engine_count($this->navigation) ): ?>
  <div class='seaocore_admin_tabs tabs clr'>
    <?php
    // Render the menu
    //->setUlClass()
    echo $this->navigation()->menu()->setContainer($this->navigation)->render()
    ?>
  </div>
<?php endif; ?>

<div class='clear'>
  <div class='settings'>

    <?php echo $this->form->render($this); ?>

  </div>
</div>

<script>
  function updateTextFields(option) {
    if (option && document.getElementById('app_photo_preview-element')) {
      en4.core.request.send(scriptJquery.ajax({
          'format': 'json',
          'url' : '<?php echo $this->url(array('module' => 'sitepwa', 'controller' => 'settings', 'action' => 'get-image-src'), 'admin_default', true) ?>',
          'data' : {
            'format' : 'json',
            'image' : option,
          },  
          success: function(responseJSON) {
            scriptJquery('#app_photo_preview-wrapper').show();
            scriptJquery('#app_photo_preview-element').html("<div><img src='" + responseJSON.actualImageurl + "' width='128' height='128' ></div>");
          }     
      }))
    } else {
      scriptJquery('#app_photo_preview-wrapper').hide();
    }
  }
</script>
