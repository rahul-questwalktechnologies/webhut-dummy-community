<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitestore
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: sendupdate.tpl 2013-09-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php if(empty($this->sitestore->like_count)): ?>
	<div class="global_form_popup">	
		<div class="tip">
			<span>
				<?php echo $this->translate('No one has liked this Store yet.'); ?>
			</span>
		</div>
		<button onclick='javascript:parent.Smoothbox.close()'><?php echo $this->translate("Close");?></button>
	</div>
	<?php return; ?>
<?php elseif($this->sitestore->like_count == 1 && $this->self_liked == 1):?>
	<div class="global_form_popup">	
		<div class="tip">
			<span>
				<?php echo $this->translate('No one has liked this store other than you.'); ?>
			</span>
		</div>
		<button onclick='javascript:parent.Smoothbox.close()'><?php echo $this->translate("Close");?></button>
	</div>
	<?php return; ?>
<?php endif;?>

<?php
?>

<script type="text/javascript">
//  var maxRecipients = 10;
//  
//  function removeFromToValue(id)
//  {
//    // code to change the values in the hidden field to have updated values
//    // when recipients are removed.
//    var toValues = scriptJquery('#toValues').value;
//    var toValueArray = toValues.split(",");
//    var toValueIndex = "";
//
//    var checkMulti = id.search(/,/);
//
//    // check if we are removing multiple recipients
//    if (checkMulti!=-1){
//      var recipientsArray = id.split(",");
//      for (var i = 0; i < recipientsArray.length; i++){
//        removeToValue(recipientsArray[i], toValueArray);
//      }
//    }
//    else{
//      removeToValue(id, toValueArray);
//    }
//
//    // hide the wrapper for usernames if it is empty
//    if (scriptJquery('#toValues').value==""){
//      scriptJquery('#toValues-wrapper').css('height', '0');
//    }
//
//    scriptJquery('#to').disabled = false;
//  }
//
//  function removeToValue(id, toValueArray){
//    for (var i = 0; i < toValueArray.length; i++){
//      if (toValueArray[i]==id) toValueIndex =i;
//    }
//
//    toValueArray.splice(toValueIndex, 1);
//    scriptJquery('#toValues').value = toValueArray.join();
//  }
//
//
//
//  sm4.core.runonce.add(function(){
//    new OverText(scriptJquery('#to'), {
//      'textOverride' : '<?php echo $this->translate('Start typing...') ?>',
//      'element' : 'label',
//      'positionOptions' : {
//        position: ( sm4.orientation == 'rtl' ? 'upperRight' : 'upperLeft' ),
//        edge: ( sm4.orientation == 'rtl' ? 'upperRight' : 'upperLeft' ),
//        offset: {
//          x: ( sm4.orientation == 'rtl' ? -4 : 4 ),
//          y: 2
//        }
//      }
//    });
//  });
</script>

<?php
//    $this->headScript()
//      ->appendFile($this->layout()->staticBaseUrl.'application/modules/Core/externals/scripts/composer.js');
?>

<script type="text/javascript">
//  var composeInstance;
//  sm4.core.runonce.add(function() {
//    var tel = scriptJquery.crtEle('div', {
//      'id' : 'compose-tray',
//      'styles' : {
//        'display' : 'none'
//      }
//    }).injectSeaoCustom(scriptJquery('#submit'), 'before');
//
//    var mel = scriptJquery.crtEle('div', {
//      'id' : 'compose-menu'
//    }).injectSeaoCustom(scriptJquery('#submit'), 'after');
//    
//    composeInstance = new Composer('body', {
//      overText : false,
//      menuElement : mel,
//      trayElement: tel,
//      baseHref : '<?php echo $this->layout()->staticBaseUrl ?>',
//      hideSubmitOnBlur : false,
//      allowEmptyWithAttachment : false,
//      submitElement: 'submit',
//      type: 'message'
//    });
//  });
</script>
<?php foreach( $this->composePartials as $partial ): ?>
  <?php echo $this->partial($partial[0], $partial[1]) ?>
<?php endforeach; ?>

<div class="global_form_popup">
	<?php echo $this->form->render($this) ?>
</div>
<style type="text/css">
.global_form div.form-label {
	width: 50px;
}
#messages_compose .compose-content {
	min-height: 4em;
	width: 300px;
}
ul.message-autosuggest{display:none;}
#compose-menu{width:350px;}
</style>

<?php if (@$this->closeSmoothbox): ?>
        <script type="text/javascript">
          TB_close();
        </script>
<?php endif; ?>
