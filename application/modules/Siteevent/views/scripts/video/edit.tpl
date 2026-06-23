<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headLink()
    ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent.css');
?>
<?php
    include_once APPLICATION_PATH . '/application/modules/Siteevent/views/scripts/Adintegration.tpl';
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<div class="siteevent_view_top">
    <?php echo $this->htmlLink($this->siteevent->getHref(), $this->itemPhoto($this->siteevent, 'thumb.icon', '', array('align' => 'left'))) ?>
    <h2>	
        <?php echo $this->siteevent->__toString() ?>	
        <?php echo $this->translate('&raquo; '); ?>
        <?php echo $this->htmlLink($this->siteevent->getHref(array('tab' => $this->tab_selected_id)), $this->translate('Videos')) ?>
    </h2>
</div>

<script type="text/javascript">
  en4.core.runonce.add(function() {

    if(document.getElementById('tags')) {
      var contentAutocomplete = scriptJquery('#tags').selectize({
        valueField: 'label',
        labelField: 'label',
        searchField: 'label',
        create: true,
        render: {
          option: function(item, escape) {
            if (typeof item.label != 'undefined') {
              return `<div class="autocompleter-choices1">
                <span class="autocompleter-choice1">${item.label}</span>
              </div>`;
            }
          }
        },
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: '<?php echo $this->url(array('controller' => 'tag', 'action' => 'suggest'), 'default', true) ?>',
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
</script>

<?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('communityad') && Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.communityads', 1) && Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.advideoedit', 3) && $event_communityad_integration): ?>
    <div class="layout_right" id="communityad_videoedit">
			<?php echo $this->content()->renderWidget("communityad.ads", array( "itemCount"=>Engine_Api::_()->getApi('settings', 'core')->getSetting('siteevent.advideoedit', 3),"loaded_by_ajax" => 0,'widgetId'=>'event_advideoedit'));?>
    </div>
<?php endif; ?>

<div class="layout_middle">
    <?php
    echo $this->form->render();
    ?>
</div>