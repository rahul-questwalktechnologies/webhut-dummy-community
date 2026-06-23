<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitepagemember
 * @copyright  Copyright 2012-2013 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: compose.tpl 2013-03-18 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
	$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl . 'application/modules/Sitepagemember/externals/styles/style_sitepagemember.css')?>
<?php
$this->headScript()->appendFile($this->layout()->staticBaseUrl.'application/modules/Core/externals/scripts/composer.js');
?>

<?php
  $this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
  $headScript = new Zend_View_Helper_HeadScript();
  $headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
  var show_profietype =  '<?php echo $this->show_profietype;?>';

	window.addEventListener('DOMContentLoaded', function() {
	  scriptJquery('#toValues-wrapper').css('display','none');
		showprofileOption(0);
	});

  function showprofileOption(options) {
		if(options == 0) {
			scriptJquery('#user_ids-wrapper').css('display','none');
      scriptJquery('#roles_id-wrapper').css('display','none');
		}
		else if(options == 1) {
			scriptJquery('#user_ids-wrapper').css('display','block');
      scriptJquery('#roles_id-wrapper').css('display','none');
		}
    else if(options == 2) {
			scriptJquery('#roles_id-wrapper').css('display','block');
      scriptJquery('#user_ids-wrapper').css('display','none');
		}
  }

  // Populate data
  var maxRecipients = <?php echo sprintf("%d", $this->maxRecipients) ?> || 10;
  var to = {
    id : false,
    type : false,
    guid : false,
    title : false
  };
  var isPopulated = false;

  <?php if( !empty($this->isPopulated) && !empty($this->toObject) ): ?>
    isPopulated = true;
    to = {
      id : <?php echo sprintf("%d", $this->toObject->getIdentity()) ?>,
      type : '<?php echo $this->toObject->getType() ?>',
      guid : '<?php echo $this->toObject->getGuid() ?>',
      title : '<?php echo $this->string()->escapeJavascript($this->toObject->getTitle()) ?>'
    };
  <?php endif; ?>
 
  function removeFromToValue(id) {
    // code to change the values in the hidden field to have updated values
    // when recipients are removed.
    var toValues = scriptJquery('#toValues').val();
    var toValueArray = toValues.split(",");
    var toValueIndex = "";

    var checkMulti = id.search(/,/);
    if(toValueArray.length == 1) {
      scriptJquery('#toValues-wrapper').css('display','none');
    }
    // check if we are removing multiple recipients
    if (checkMulti!=-1){
      var recipientsArray = id.split(",");
      for (var i = 0; i < recipientsArray.length; i++){
        removeToValue(recipientsArray[i], toValueArray);
      }
    }
    else{
      removeToValue(id, toValueArray);
    }

    // hide the wrapper for usernames if it is empty
    if (scriptJquery('#toValues').val()==""){
      scriptJquery('#toValues-wrapper').css('height', '0');
    }

    document.getElementById('user_ids').disabled = false;
  }
 
  function removeToValue(id, toValueArray){
    for (var i = 0; i < toValueArray.length; i++){
      if (toValueArray[i]==id) toValueIndex =i;
    }

    toValueArray.splice(toValueIndex, 1);
    scriptJquery('#toValues').val(toValueArray.join());
  }

  en4.core.runonce.add(function() {

    if(document.getElementById('user_ids')) {
      var contentAutocomplete = scriptJquery('#user_ids').selectize({
        maxItems: 10,
        valueField: 'id',
        labelField: 'label',
        searchField: 'label',
        render: {
          option: function(item, escape) {
            if (typeof item.label != undefined) {
              return `<div id=${item.id} class="autocompleter-choices1">
                <span class="autocompleter-choice1">${item.photo}</span>
                <span class="autocompleter-choice1">${item.label}</span>
              </div>`;
            }
          }
        },
        load: function(query, callback) {
          if (!query.length) return callback();
          scriptJquery.ajax({
            url: "<?php echo $this->url(array('module' => 'sitepagemember', 'controller' => 'index', 'action' => 'getusers', 'page_id' => $this->resource_id), 'default', true) ?>",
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
      if (scriptJquery('#toValues-wrapper').length) {
        scriptJquery('#toValues-wrapper').css('display','block');
      }
      if( document.getElementById('toValues').value.split(',').length >= maxRecipients ){
        document.getElementById('user_ids').disabled = true;
      }
    });
  
  });
</script>


<script type="text/javascript">
  var composeInstance;
  en4.core.runonce.add(function() {
    var tel = document.createElement('div');
    tel.id = 'compose-tray';
    tel.style.display = 'none';
    tel = document.getElementById('submit').parentNode.insertBefore(tel, document.getElementById('submit').nextSibling);

    var mel = document.createElement('div');
    mel.id = 'compose-menu';
    mel = document.getElementById('submit').parentNode.insertBefore(mel, document.getElementById('submit').nextSibling);

    // @todo integrate this into the composer
    if ( '<?php 
         $id = Engine_Api::_()->user()->getViewer()->level_id;
         echo Engine_Api::_()->getDbtable('permissions', 'authorization')->getAllowed('messages', $id, 'editor');
         ?>' == 'plaintext' ) {
      if(!Browser.Engine.trident && !DetectMobileQuick() && !DetectIpad() ) {
        composeInstance = new Composer('body', {
          overText : false,
          menuElement : mel,
          trayElement: tel,
          baseHref : '<?php echo $this->baseUrl() ?>',
          hideSubmitOnBlur : false,
          allowEmptyWithAttachment : false,
          submitElement: 'submit',
          type: 'message'
        });
      }
    }
  });
</script>
<?php foreach( $this->composePartials as $partial ): ?>
  <?php echo $this->partial($partial[0], $partial[1]) ?>
<?php endforeach; ?>

<div class="global_form_popup sitepagemember_message_popup">
	<?php echo $this->form->render($this) ?>
</div>
