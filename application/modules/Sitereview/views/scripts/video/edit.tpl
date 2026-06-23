<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: edit.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<?php 
	$this->headLink()
        ->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitereview/externals/styles/style_sitereview.css');
?>
<?php 
  include_once APPLICATION_PATH . '/application/modules/Sitereview/views/scripts/Adintegration.tpl';
?>

<div class="sr_view_top">
  <?php echo $this->htmlLink($this->sitereview->getHref(array('profile_link' => 1)), $this->itemPhoto($this->sitereview, 'thumb.icon', '', array('align' => 'left'))) ?>
  <h2>	
    <?php echo $this->sitereview->__toString() ?>	
    <?php echo $this->translate('&raquo; '); ?>
     <?php echo $this->htmlLink($this->sitereview->getHref(array('tab'=>$this->tab_selected_id)), $this->translate('Videos')) ?>
  </h2>
</div>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
  en4.core.runonce.add(function()
  {
    var contentAutocomplete =scriptJquery('#tags').selectize({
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
           ${token.id}
           <div>
           ${token.label}
           </div>
           <input type="hidden" value="${token}"/>
           </li>
            `;
          return content;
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
  });
</script>

<?php if (Engine_Api::_()->getDbtable('modules', 'core')->isModuleEnabled('communityad') && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereview.communityads', 1) && Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereview.advideoedit', 3) && $review_communityad_integration): ?>
  <div class="layout_right" id="communityad_videoedit">
		<?php echo $this->content()->renderWidget("communityad.ads", array( "itemCount"=>Engine_Api::_()->getApi('settings', 'core')->getSetting('sitereview.advideoedit', 3),"loaded_by_ajax"=>1,'widgetId'=>'review_videoedit'))?>
  </div>
<?php endif; ?>

<div class="layout_middle">
  <?php
  echo $this->form->render();
  ?>
</div>