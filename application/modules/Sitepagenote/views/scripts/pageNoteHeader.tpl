<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagenote
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: pageNoteHeader.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php if(!empty($include_file)) :?> 
	<?php   
		$this->headLink()
	        ->appendStylesheet($this->layout()->staticBaseUrl
	                . 'application/modules/Sitepagenote/externals/styles/style_sitepagenote.css')
	?>
	<?php
		$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
		$headScript = new Zend_View_Helper_HeadScript();
		$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
	?>
	
	<script type="text/javascript">
	  en4.core.runonce.add(function()
	  {

      if(document.getElementById('tags')) {
      var contentAutocomplete = scriptJquery('#tags').selectize({
        maxItems: 10,
        valueField: 'label',
        labelField: 'label',
        searchField: 'label',
        create: true,
        render: {
          option: function(item, escape) {
            if (typeof item.label != undefined) {
              return `<div id=${item.id} class="autocompleter-choices1">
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
<?php endif;?>

<?php include APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/Adintegration.tpl';?>

<?php include_once APPLICATION_PATH . '/application/modules/Sitepage/views/scripts/payment_navigation_views.tpl'; ?>
<div class="sitepage_viewpages_head">
  <?php echo $this->htmlLink($this->sitepage->getHref(), $this->itemPhoto($this->sitepage, 'thumb.icon', '', array('align' => 'left'))) ?>
  <?php if(!empty($this->can_edit)):?>
		<div class="fright">
			<a href='<?php echo $this->url(array('page_id' => $this->sitepage->page_id), 'sitepage_edit', true) ?>' class='buttonlink icon_sitepages_dashboard'><?php echo $this->translate('Dashboard');?></a>
		</div>
	<?php endif;?>
  <h2>	
    <?php echo $this->sitepage->__toString(); ?>	
    <?php echo $this->translate('&raquo; '); ?>
    <?php //echo $this->htmlLink(array('route' => 'sitepage_entry_view', 'page_url' => Engine_Api::_()->sitepage()->getPageUrl($this->sitepage->page_id), 'tab' => $this->tab_selected_id), $this->translate('Notes')) ?>
    <?php echo $this->htmlLink($this->sitepage->getHref(array('tab'=>$this->tab_selected_id)), $this->translate('Notes')) ?>
  </h2>
</div>
