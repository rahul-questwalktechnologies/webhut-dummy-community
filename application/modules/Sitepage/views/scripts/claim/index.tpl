<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepage
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: claim.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php 
  include APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/Adintegration.tpl';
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
              if (typeof item.photo != 'undefined') {
                content += `<span class="autocompleter-choice1">${item.photo}</span>`;  
              }
              content += `<span class="autocompleter-choice1">${item.label}</span></div>`;
              return content;
            }
          }
        },
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: "<?php echo $this->url(array('action' => 'get-pages'), 'sitepage_claimpages', true) ?>",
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
      let title = contentAutocomplete[0].selectize.getItem(contentAutocomplete[0].selectize.getValue()).text();
      document.getElementById('page_id').value = this.value;
    });
  
  });
</script>

<div class="layout_middle">
<div class="generic_layout_container">
<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/payment_navigation_views.tpl'; ?>
</div>
</div>

<?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('communityad') && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.communityads', 1) && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.adclaimview', 3)  && $page_communityad_integration ): ?>
  <div class="layout_right" id="communityad_claim">
  <div class="generic_layout_container">
    <?php echo $this->content()->renderWidget("communityad.ads", array( "itemCount"=>Engine_Api::_()->getApi('settings', 'core')->getSetting('sitepage.adclaimview', 3),"loaded_by_ajax"=>1,'widgetId'=>'page_claim'))?>
  </div>
  </div>
<?php endif; ?>
<div class="layout_middle claim-page-container">
  <?php if ($this->successmessage): ?>
    <ul class="form-notices" >
      <li>
        <?php echo $this->translate('Your request has been sent successfully. The site administrator will act on your request and you will receive an email correspondingly. You can also track your claims over %1$shere%2$s.', '<a href="' . $this->url(array('action' => 'my-pages'), 'sitepage_claimpages') . '">', '</a>'); ?>
      </li>
    </ul>
  <?php else: ?>
    <?php if ($this->showtip) : ?>
      <?php
      echo '<div class="tip"><span>' . sprintf(Zend_Registry::get('Zend_Translate')->_('There are no pages to be claimed yet.')) . '</span></div>';
      ?>
    <?php else: ?>
      <div>
      <?php echo $this->form->render($this); ?>
      </div>
      <?php endif; ?>
  <?php endif; ?>
</div>