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

<?php $this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitereview/externals/styles/style_sitereview.css');?>

<div class="sr_form_popup">
  <?php echo $this->form->render($this) ?>
</div>

<?php if($this->responseHTML): ?>

  <script type="text/javascript">
   window.addEventListener('DOMContentLoaded', function() {
     parent.scriptJquery('#priceinfo_content').html("<?php echo $this->string()->escapeJavascript($this->responseHTML , false) ?>");

     en4.core.runonce.trigger();
     parent.Smoothbox.bind(parent.scriptJquery('#priceinfo_content'));
     parent.Smoothbox.close();
     
   });
  </script>
  
<?php else:?>
  
  <script type="text/javascript">
    function otherWhereToBuy(value){
      if(value==1){
        document.getElementById('title-wrapper').style.display="block";
        document.getElementById('address-wrapper').style.display="block";
        document.getElementById('contact-wrapper').style.display="block";
      }else{
       document.getElementById('title-wrapper').style.display="none"; 
       document.getElementById('address-wrapper').style.display="none";
       document.getElementById('contact-wrapper').style.display="none";
      }
    }
    window.addEventListener('DOMContentLoaded', function() {
     otherWhereToBuy(document.getElementById('wheretobuy_id').value);  
    });
 </script>
 
<?php endif; ?>
