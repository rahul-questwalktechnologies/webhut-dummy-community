<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepwa
 * @copyright  Copyright 2018-2019 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2018-11-20 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php $filter = 'filter' ?>
<!--	DISPLAY LINKS TO TOGGLE ADVANCED SEARCH (HIDE / SHOW)-->


<a href="javascript:void(0)" id="hide_advanced_search_<?php echo $this->identity ?>_<?php echo $filter ?>" class="sitepwa_search_from_hide_link"><?php echo $this->translate("Collapsed"); ?></a>
<div class="search-field" id="simple_search_<?php echo $this->identity ?>_<?php echo $filter ?>">         
  <form class="global_form_box filter_form pwa-search-form" >
    <div class="_input_search">
      <a href="javascript:void(0)" id="show_advanced_search_<?php echo $this->identity ?>_<?php echo $filter ?>" class="sitepwa_search_from_show_link">
      </a>
      <input placeholder="<?php echo $this->translate("Search"); ?>" type="text" data-type="search"  id="" name="" value=""  class="_search"/>
    </div>
    <?php if( $this->pageName == 'sitereview_review_browse' && isset($this->params['listingtype_id']) && $this->params['listingtype_id'] > 0 ): ?>
      <input type="hidden" name="listingtype_id" value='<?php echo $this->params['listingtype_id'] ?>' />
    <?php elseif( $this->pageName == 'forum_index_index' ): ?>
      <input type="hidden" name="type" value="forum_topic" />
    <?php endif; ?>
    <?php if( $this->widgetParams['search'] == 2 ): ?>
      <input type="hidden" name="quickSearch" value="true" />
    <?php endif; ?>
  </form>
</div>
<script type="text/javascript">
  en4.core.runonce.add(function () {

    scriptJquery('#simple_search_<?php echo $this->identity ?>_<?php echo $filter ?>').parent('.sitepwa_layout_widget').hide();
    scriptJquery('#global_wrapper').find('form').each(function ( index, el) {
      el = scriptJquery(el);
      if ((el.attr('id') != 'filter_form' && !el.hasClass('field_search_criteria')) || el.hasClass('sitenews_advanced_search_form') || el.parent('.sitepwa_layout_widget').find('.sitepwa_search_from_hide_link')) {
        return;
      }
      console.error( el[0] );
      var form = scriptJquery('#simple_search_<?php echo $this->identity ?>_<?php echo $filter ?>').find('form');
      form.set('action', el.attr('action'));
      form.set('method', el.attr('method'));
      orgText = el.find('input[type="text"]');
      advText = (form.find('input[data-type="search"]'));
      advText.set('name', orgText.attr('name'));
      advText.set('value', orgText.attr('value'));
      scriptJquery('#hide_advanced_search_<?php echo $this->identity ?>_<?php echo $filter ?>').injectSeaoCustom(el, 'before');
      var hideAdvForm, showAdvForm;
      if (el.getParent('.sitepwa_layout_widget').hasClass('layout_core_content')) {
        form.getParent('.sitepwa_layout_widget').injectSeaoCustom(el.getParent('div').addClass('sitepwa_layout_widget'), 'before');
        
      } else {
        form.getParent('.sitepwa_layout_widget').injectSeaoCustom(el.getParent('.sitepwa_layout_widget'), 'before');
      }
      hideAdvForm = function () {
          el.getParent('.sitepwa_layout_widget').hide();
          form.getParent('.sitepwa_layout_widget').show();
        };
        showAdvForm = function () {
          form.getParent('.sitepwa_layout_widget').hide();
          el.getParent('.sitepwa_layout_widget').show();
        };
      //hideAdvForm();
      scriptJquery("#hide_advanced_search_<?php echo $this->identity ?>_<?php echo $filter ?>").on('click', function () {
        el.getParent('.sitepwa_layout_widget').hide();
        form.getParent('.sitepwa_layout_widget').show();
      });
      scriptJquery("#show_advanced_search_<?php echo $this->identity ?>_<?php echo $filter ?>").on('click', showAdvForm);
    });
  });
</script>