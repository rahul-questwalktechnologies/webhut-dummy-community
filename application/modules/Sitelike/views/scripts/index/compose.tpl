<?php
 /**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Sitelike
 * @copyright  Copyright 2009-2010 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: compose.tpl 6590 2010-11-04 9:40:21Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>

<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>

<script type="text/javascript">
  var maxRecipients = 10;
  
  function removeFromToValue(id)
  {
    // code to change the values in the hidden field to have updated values
    // when recipients are removed.
    var toValues = scriptJquery('#toValues').val();
    var toValueArray = toValues.split(",");
    var toValueIndex = "";

    var checkMulti = id.search(/,/);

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

    scriptJquery('#to').prop('disabled', false);
  }

  function removeToValue(id, toValueArray){
    for (var i = 0; i < toValueArray.length; i++){
      if (toValueArray[i]==id) toValueIndex =i;
    }

    toValueArray.splice(toValueIndex, 1);
    scriptJquery('#toValues').val(toValueArray.join());
  }

  en4.core.runonce.add(function() {
      //var tokens = <?php echo $this->friends ?>;
      scriptJquery('#to').selectize({
            maxItems: maxRecipients,
            valueField: 'label',
            labelField: 'label',
            searchField: 'label',
            create: false,
            load: function(query, callback) {
              if (!query.length) return callback();
              scriptJquery.ajax({
                url: '<?php echo $this->url(array('module' => 'user', 'controller' => 'friends', 'action' => 'suggest'), 'default', true) ?>',
                data: { 
                  search: query,               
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
                var choice = '';
               if(token.type == 'user'){
                  choice = scriptJquery.crtEle('div', {'class': 'autocompleter-choices', 'id':token.label}).html(token.photo);
                  scriptJquery.crtEle('div', {'class': 'autocompleter-choice'}).html(token.label).injectSeaoCustom(choice);

                  choice.data('autocompleteChoice', token);
                }
                else {
                  choice = scriptJquery.crtEle('div', {'class': 'autocompleter-choices friendlist', 'id':token.label});
                  scriptJquery.crtEle('div', {'class': 'autocompleter-choice'}).html(token.label).injectSeaoCustom(choice);

                  choice.data('autocompleteChoice', token);
                }

                return choice;
              }
            },
            onItemAdd: function(value, $item) {         
            }
          });

      <?php if( isset($this->toUser) && $this->toUser->getIdentity() ): ?>

      var toID = <?php echo $this->toUser->getIdentity() ?>;
      var name = '<?php echo $this->toUser->getTitle() ?>';
      var myElement = scriptJquery.crtEle("span");
      myElement.attr("id", "tospan" + toID);
      myElement.attr("class", "tag");
      myElement.html(name + " <a href='javascript:void(0);' onclick='this.parentNode.destroy();removeFromToValue(\""+toID+"\");'>x</a>");
      scriptJquery('#toValues-element').append(myElement);
      scriptJquery('#toValues-wrapper').css('height', 'auto');
      
      <?php endif; ?>

      <?php if( isset($this->multi)): ?>

      var multi_type = '<?php echo $this->multi; ?>';
      var toIDs = '<?php echo $this->multi_ids; ?>';
      var name = '<?php echo $this->multi_name; ?>';
      var myElement = scriptJquery.crtEle("span");
      myElement.attr("id", "tospan_"+name+"_"+toIDs);
      myElement.attr("class", "tag tag_likes");
      myElement.html(name + " <a href='javascript:void(0);' onclick='this.parentNode.destroy();removeFromToValue(\""+toIDs+"\");'>x</a>");
      scriptJquery('#toValues-element').append(myElement);
      scriptJquery('#toValues-wrapper').css('height', 'auto');

      <?php endif; ?>

    });


  en4.core.runonce.add(function(){
    new OverText(scriptJquery('#to'), {
      'textOverride' : '<?php echo $this->translate('Start typing...') ?>',
      'element' : 'label',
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

<?php
    $this->headScript()
      ->appendFile($this->layout()->staticBaseUrl.'application/modules/Core/externals/scripts/composer.js');
?>

<script type="text/javascript">
  var composeInstance;
  en4.core.runonce.add(function() {
    var tel = scriptJquery.crtEle('div', {
      'id' : 'compose-tray'
    }).css({
        'display' : 'none'
      }).injectSeaoCustom(scriptJquery('#submit'), 'before');

    var mel = scriptJquery.crtEle('div', {
      'id' : 'compose-menu'
    }).injectSeaoCustom(scriptJquery('#submit'), 'after');
    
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
  });
</script>
<?php foreach( $this->composePartials as $partial ): ?>
  <?php echo $this->partial($partial[0], $partial[1]) ?>
<?php endforeach; ?>

<div class="sitelike_message_popup">
	<?php echo $this->form->render($this) ?>
</div>
<style type="text/css">
.sitelike_message_popup .global_form > div > div{width:100%;/*padding:15px 0 0 15px; box-sizing: border-box;*/}
/*.sitelike_message_popup .global_form div.form-label {width:50px;}*/
.sitelike_message_popup #messages_compose .compose-content{width:300px;height:100px;overflow:auto;}
#global_page_sitelike-index-compose ul.message-autosuggest{display:none;}
</style>
