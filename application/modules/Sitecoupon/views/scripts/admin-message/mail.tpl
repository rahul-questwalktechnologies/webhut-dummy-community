<?php

/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitecoupon
 * @copyright  Copyright 2011-2012 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: mail.tpl 6590 2012-06-24 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<h2><?php echo $this->translate("Discount Coupons Plugin") ?></h2>

<?php if (engine_count($this->navigation)): ?>
  <div class='tabs'>
    <?php echo $this->navigation()->menu()->setContainer($this->navigation)->render() ?>
  </div>
<?php endif; ?>

<?php if (empty($this->moduleEnabled)) : ?>
	<div class="tip">
		<span><?php echo $this->translate('You can send rich, branded, professional and impact-ful emails by using our <a href="http://www.socialengineaddons.com/socialengine-email-templates-plugin" target="_blank">Email Templates Plugin</a>. To see details, please <a href="http://www.socialengineaddons.com/socialengine-email-templates-plugin" target="_blank">visit here</a>.') ?></span>
	</div>
<?php endif; ?>

<?php if( $this->form ): ?>
  <div class="clear seaocore_settings_form">
    <div class="settings">
      <?php echo $this->form->render($this) ?>
    </div>
  </div>
<?php else: ?>
  <div class="tip">
    Your message has been queued for sending.
  </div>
<?php endif; ?>

<?php
?>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">

  en4.core.runonce.add(function()	{
    scriptJquery('#coupon_code').selectize({
      maxItems: 1,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: true,
      render: {
        option: function(item) {

          var content = '';
          content = content + `
          <li class="" item_url= "${item.item_url}" >
          ${item.photo}
          <div>
          ${item.label}
          <div>
          ${item.type}
          </div>
          </div>
          <input type="hidden" value="${JSON.stringify(item.label)}"/>
          </li>
          `;
          return content;
        }
      },
     //onItemAdd: function(value, $item) {
      //if (scriptJquery('#coupon_id'))
      //scriptJquery('#coupon_id').val(selected.retrieve('autocompleteChoice').id);
    //})
    //},
    load: function(query, callback) {
      if (!query.length) return callback();
      scriptJquery.ajax({
        url: '<?php echo $this->url(array('module' => 'sitecoupon', 'controller' => 'manage', 'action' => 'getitem', 'name' => 'mail'), 'admin_default', true) ?>',
        data: { text: query },
        success: function (token) {
          callback(token);
        },
        error: function () {
          callback([]);
        }
      });
    },
  });
  });    
  
  function getCouponId() {
    return {
      'couponId' :scriptJquery('#coupon_id').val()
    };
  }
</script>

<script type="text/javascript">
  var show_profietype =  '<?php echo $this->show_profietype;?>';
  window.addEventListener('DOMContentLoaded', function(){
   scriptJquery('#toValues-wrapper').css('display','none');
   <?php if (!empty($this->restriction_type)) { $temp = $this->restriction_type; } else { $temp = 0; } ?>
   showprofileOption('<?php echo $temp ?>');
 });

  function showprofileOption(options) {
    if(options == 0) {
     scriptJquery('#user_ids-wrapper').css('display','none');
     scriptJquery('#recipients-wrapper').css('display','none');
   }
   else if(options == 1) {
     scriptJquery('#user_ids-wrapper').css('display','block');
     scriptJquery('#recipients-wrapper').css('display','none');
   }
   else if(options == 2) {
     scriptJquery('#recipients-wrapper').css('display','block');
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

    scriptJquery('#user_ids')[0].disabled = false;
  }

  function removeToValue(id, toValueArray){
    for (var i = 0; i < toValueArray.length; i++){
      if (toValueArray[i]==id) toValueIndex =i;
    }

    toValueArray.splice(toValueIndex, 1);
    scriptJquery('#toValues').val(toValueArray.join());
  }

  en4.core.runonce.add(function() {
   // if( !isPopulated ) { // NOT POPULATED
    scriptJquery('#user_ids').selectize({
      maxItems: maxRecipients,
      valueField: 'label',
      labelField: 'label',
      searchField: 'label',
      create: false,
      load: function(query, callback) {
        if (!query.length) return callback();
        scriptJquery.ajax({
          url: '<?php echo $this->url(array('module' => 'sitecoupon', 'controller' => 'manage', 'action' => 'getusers', 'name' => 'username', 'couponId' => $this->couponId), 'admin_default', true) ?>',
          data: { 
            user_ids: query, 
            'couponId' : scriptJquery('#coupon_id').val()              
          },
          success: function (transformed) {
            callback(transformed);
          },
          error: function () {
            callback([]);
          }
        });
      },
      render: {
        option: function(token, escape) {
            var choice = scriptJquery.crtEle('div', {
              'class': 'autocompleter-choices',
              'id':token.label
            }).html(token.photo);

            scriptJquery.crtEle('div', {
              'class': 'autocompleter-choice'
            }).html(token.label).injectSeaoCustom(choice);

            choice.data('autocompleteChoice', token);

            return choice;
        }
      },
      onItemAdd: function(value, $value) {
        if(value in this.options) {
          if(document.getElementById('toValues').value ==''){
            document.getElementById('toValues').value =  this.options[value].id;
          }else{
              document.getElementById('toValues').value += ',' +  this.options[value].id;   
          }

        }
      },
      onItemRemove: function(value) {
        if(value in this.options) {
          let newStr = document.getElementById('toValues').value.split(',')
          if(newStr.indexOf(value) !=-1){
            let updated_newStr= newStr.filter(
              user_id => user_id != value,
              );
            document.getElementById('toValues').value = updated_newStr.join(" , ");
          }

        }
      }
    });
    new Composer.OverText(scriptJquery('#user_ids'), {
      'textOverride' : '<?php echo $this->translate('Start typing...') ?>',
      'element' : 'label',
      'isPlainText' : true,
      'positionOptions' : {
        position: ( en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft' ),
        edge: ( en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft' ),
        offset: {
          x: ( en4.orientation == 'rtl' ? -4 : 4 ),
          y: 2
        }
      }
    });
  });
</script>
