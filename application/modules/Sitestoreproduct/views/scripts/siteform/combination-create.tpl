<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestoreproduct
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: combination-create.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$baseUrl = $this->layout()->staticBaseUrl;
$this->headLink()
        ->appendStylesheet($this->layout()->staticBaseUrl
                . 'application/modules/Sitestoreproduct/externals/styles/style_sitestoreproductform.css')
?>
<?php if(!empty($this->error_message)) :?>
<div class="tip">
  <span>
    <?php echo $this->error_message ;?>
    </span>
  </div>
<?php else: ?>
<div class="clr">
  <?php echo $this->form->render($this) ?>
</div>
<?php foreach ($this->field_ids as $field_id) : ?>
  <span id="attribute_price_<?php echo $field_id; ?>" style="display: none;"></span>
<?php endforeach; ?>

<script type="text/javascript">

  window.addEventListener('DOMContentLoaded', function() {
<?php foreach ($this->field_ids as $field_id) : ?>
      var is_post = '<?php echo $this->post ; ?>';
      var price_field_id = 'price_' + '<?php echo $field_id; ?>';
      var price_incr_field_id = 'price_increment_' + '<?php echo $field_id; ?>';
      var select_id = 'select_' + '<?php echo $field_id ;?>';
      if (is_post != 1) {
        if (scriptJquery(price_field_id + '-wrapper').length) {
          scriptJquery(price_field_id + '-wrapper').css('display', 'none');
        }
        if (scriptJquery(price_incr_field_id + '-wrapper').length) {
          scriptJquery(price_incr_field_id + '-wrapper').css('display', 'none');
        }
      }
      else{
        if(scriptJquery(select_id).val() == 0){
            scriptJquery(price_field_id + '-wrapper').css('display', 'none');
            scriptJquery(price_incr_field_id + '-wrapper').css('display', 'none');
        }else if(scriptJquery('#existed_' + '<?php echo $field_id; ?>').val() == 1){
            scriptJquery('#attribute_price_' + '<?php echo $field_id; ?>').html(scriptJquery('#select_response_' + '<?php echo $field_id; ?>').val());
            scriptJquery('#attribute_price_' + '<?php echo $field_id; ?>').css('display', 'block');
            scriptJquery('#attribute_price_' + '<?php echo $field_id; ?>').insertAfter(scriptJquery('#select_' + '<?php echo $field_id; ?>' + '-wrapper'));
            scriptJquery("#" + price_field_id + '-wrapper').css('display', 'none');
            scriptJquery("#" + price_incr_field_id + '-wrapper').css('display', 'none');
        }else{
            scriptJquery("#" + price_field_id + '-wrapper').css('display', 'block');
            scriptJquery("#" + price_incr_field_id + '-wrapper').css('display', 'block');
        }
      }
<?php endforeach; ?>
  });

  function showPrice(element, field_id, product_id)
  {
    if (element.val() != null) {
      var url = en4.core.baseUrl + 'sitestoreproduct/siteform/get-attribute-price';
      scriptJquery('#attribute_price_' + field_id).html('<img src="<?php echo $this->layout()->staticBaseUrl; ?>application/modules/Sitestoreproduct/externals/images/loading.gif" />');
      scriptJquery('#attribute_price_' + field_id).insertAfter(scriptJquery('#select_' + field_id + '-wrapper'));
      scriptJquery('#attribute_price_' + field_id).css('display', 'block');
      temp = scriptJquery.ajax({
        method: 'post',
        'url': url,
        'data': {
          'format': 'json',
          'combination_attribute_id': element.val(),
          'field_id': field_id,
          'product_id': product_id,
        },
        success: function(responseJSON) {
          if (responseJSON != null && responseJSON != '') {
            scriptJquery('#attribute_price_' + field_id).html(responseJSON);
            scriptJquery('#attribute_price_' + field_id).css('display', 'block');
            scriptJquery('#attribute_price_' + field_id).insertAfter(scriptJquery('#select_' + field_id + '-wrapper'));
            scriptJquery('#price_' + field_id).val() = 1;
            scriptJquery('#select_response_' + field_id).val(responseJSON);
            scriptJquery('#existed_' + field_id).val(1);
            if (scriptJquery('#price_' + field_id + '-wrapper').length)
              scriptJquery('#price_' + field_id + '-wrapper').css('display', 'none');
            if (scriptJquery('#price_increment_' + field_id + '-wrapper').length)
              scriptJquery('#price_increment_' + field_id + '-wrapper').css('display', 'none');
          }
          else {
            if (scriptJquery('#attribute_price_' + field_id).length)                                                 
              scriptJquery('#attribute_price_' + field_id).css('display', 'none');
            scriptJquery('#select_response_' + field_id).val(0);
            scriptJquery('#existed_' + field_id).val(0);
            scriptJquery('#price_' + field_id).val(parseFloat("0.00").toFixed(2));
            scriptJquery('#price_' + field_id + '-wrapper').css('display', 'block');
            scriptJquery('#price_increment_' + field_id + '-wrapper').css('display', 'block');
          }
        }
      });
      // temp.send();
    }
  }

</script>

<?php endif; ?>
