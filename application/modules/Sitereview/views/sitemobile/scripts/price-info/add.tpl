<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitereview
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: add.tpl 6590 2013-04-01 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
 ?>

<script type="text/javascript">
  function otherWhereToBuy(value){
    if(value==1){
      scriptJquery('##title-wrapper').css('display', 'block');
      scriptJquery('##address-wrapper').css('display', 'block');
      scriptJquery('##contact-wrapper').css('display', 'block');
    }else{
     scriptJquery('##title-wrapper').css('display', 'none'); 
     scriptJquery('##address-wrapper').css('display', 'none');
     scriptJquery('##contact-wrapper').css('display', 'none');
    }
  }

  sm4.core.runonce.add(function() {  
     otherWhereToBuy(scriptJquery('##wheretobuy_id').val());
  });

</script>
 
<div>
  <?php echo $this->partial('application/modules/Sitereview/views/sitemobile/scripts/dashboard/header.tpl', array('sitereview' => $this->sitereview)); ?>
  <?php echo $this->form->render($this) ?>
</div>

