<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2010-2011 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: index.tpl 2011-05-05 9:40:21Z SocialEngineAddOns $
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
        create: true,
        render: {
          option: function(token, escape) {
            var content = '';
            content = content + `
             <li class="selectize-search" z>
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
                    var current_values = scriptJquery('#listing_id').val();
                    if(!current_values) current_values = this.options[value].id;
                    else current_values = this.options[value].id;
                    scriptJquery('#listing_id').val(current_values);
                },
                
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: '<?php echo $this->url(array('action' => 'get-listings'), 'sitereview_claim_listtype_'.$this->listingtype_id, true) ?>',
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

    // contentAutocomplete.on('onSelection', function(element, selected, value, input) {
    //   scriptJquery('#listing_id').value = selected.retrieve('autocompleteChoice').id;
    // });

  });
</script>

<div class="layout_middle">
  <?php if ($this->successmessage): ?>
    <ul class="form-notices" >
      <li>
        <?php echo $this->translate('Your request has been sent successfully. The site administrator will act on your request and you will receive an email correspondingly. You can also track your claims over %1$shere%2$s.', '<a href="' . $this->url(array('action' => 'my-listings'), 'sitereview_claim_listtype_'.$this->listingtype_id) . '">', '</a>'); ?>
      </li>
    </ul>
  <?php else: ?>
    <?php if ($this->showtip) : ?>
      <?php
      echo '<div class="tip"><span>' . sprintf(Zend_Registry::get('Zend_Translate')->_("There are no $this->listing_plural_lc to be claimed yet.")) . '</span></div>';
      ?>
    <?php else: ?>
      <div>
        <?php echo $this->form->render($this); ?>
      </div>
    <?php endif; ?>
  <?php endif; ?>
</div>
