<?php
/**
 * SocialEngine
 *
 * @category   Application_Extensions
 * @package    Siteevent
 * @copyright  Copyright 2013-2014 BigStep Technologies Pvt. Ltd.
 * @license    http://www.socialengineaddons.com/license/
 * @version    $Id: compose.tpl 6590 2014-01-02 00:00:00Z SocialEngineAddOns $
 * @author     SocialEngineAddOns
 */
?>
<?php
$this->headLink()->appendStylesheet($this->layout()->staticBaseUrl."externals/selectize/css/normalize.css");
$headScript = new Zend_View_Helper_HeadScript();
$headScript->appendFile($this->layout()->staticBaseUrl.'externals/selectize/js/selectize.js');
?>
<?php
$this->headLink()->prependStylesheet($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/styles/style_siteevent.css');
?>
<?php

$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Core/externals/scripts/composer.js');
$this->headScript()->appendFile($this->layout()->staticBaseUrl . 'application/modules/Siteevent/externals/scripts/core.js');
?>

<script type="text/javascript">

    en4.core.runonce.add(function() {
        scriptJquery('#toValues-wrapper').attr('style','display:none');
        selectGuestsType(0);
    });

    function selectGuestsType(options) { 
       if(scriptJquery('#searchGuests-wrapper').length) { 
        if (options == 4) {
             scriptJquery('#searchGuests-wrapper').attr('style','display:block');
         }
         else {
             scriptJquery('#searchGuests-wrapper').attr('style','display:none');
         }
       }
    }

    // Populate data
    var maxRecipients = <?php echo sprintf("%d", $this->maxRecipients) ?> || 10;
    var to = {
        id: false,
        type: false,
        guid: false,
        title: false
    };
    var isPopulated = false;

    <?php if (!empty($this->isPopulated) && !empty($this->toObject)): ?>
        isPopulated = true;
        to = {
            id: <?php echo sprintf("%d", $this->toObject->getIdentity()) ?>,
            type: '<?php echo $this->toObject->getType() ?>',
            guid: '<?php echo $this->toObject->getGuid() ?>',
            title: '<?php echo $this->string()->escapeJavascript($this->toObject->getTitle()) ?>'
        };
    <?php endif; ?>

    function removeFromToValue(id) {
        // code to change the values in the hidden field to have updated values
        // when recipients are removed.
        var toValues = scriptJquery('#toValues').val();
        var toValueArray = toValues.split(",");
        var toValueIndex = "";

        var checkMulti = id.search(/,/);
        if (toValueArray.length == 1) {
            scriptJquery('#toValues-wrapper').attr('style','display:none');
        }
        // check if we are removing multiple recipients
        if (checkMulti != -1) {
            var recipientsArray = id.split(",");
            for (var i = 0; i < recipientsArray.length; i++) {
                removeToValue(recipientsArray[i], toValueArray);
            }
        }
        else {
            removeToValue(id, toValueArray);
        }

        // hide the wrapper for usernames if it is empty
        if (scriptJquery('#toValues').val() == "") {
            scriptJquery('#toValues-wrapper').css('height', '0');
        }

        scriptJquery('#searchGuests').prop('disabled',false);
    }

    function removeToValue(id, toValueArray) {
        for (var i = 0; i < toValueArray.length; i++) {
            if (toValueArray[i] == id)
                toValueIndex = i;
        }

        toValueArray.splice(toValueIndex, 1);
        scriptJquery('#toValues').val(toValueArray.join());
    }
    var messageAutocomplete;
    var msgoccurr_id;
    en4.core.runonce.add(function() {
        if (scriptJquery('#filter_occurrence_date') != null && typeof (scriptJquery('#filter_occurrence_date')) != 'undefined')
            msgoccurr_id = scriptJquery('#filter_occurrence_date').val();
        else
            msgoccurr_id = 'all';

        // if( !isPopulated ) { 
        messageAutocomplete =scriptJquery('#searchGuests').selectize({

                maxItems: 1,
                valueField: 'label',
                labelField: 'label',
                searchField: 'label',
                create: true,
                    render: {
                    option: function(token, escape) {
                                 var content = '';
                                        content = content + `
                                   <li class="selectize-search" >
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
                    load: function(query, callback) {
                    if (!query.length) return callback();
                    scriptJquery.ajax({
                      url: '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'member', 'action' => 'get-guests', 'event_id' => $this->event->event_id), 'default', true) ?>',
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

        new Composer.OverText(scriptJquery('#searchGuests'), {
            'textOverride': '<?php echo $this->translate('Start typing...') ?>',
            'element': 'label',
            'isPlainText': true,
            'positionOptions': {
                position: (en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft'),
                edge: (en4.orientation == 'rtl' ? 'upperRight' : 'upperLeft'),
                offset: {
                    x: (en4.orientation == 'rtl' ? -4 : 4),
                    y: 2
                }
            }
        });
    });

    var composeInstance;
    en4.core.runonce.add(function() {
        var tel = scriptJquery.crtEle('div', {
            'id': 'compose-tray',
        }).appendTo(scriptJquery('#submit'), 'before').css('display','none');

        var mel = scriptJquery.crtEle('div', {
            'id': 'compose-menu'
        }).appendTo(scriptJquery('#submit'), 'after');

            if ( '<?php 
         $id = Engine_Api::_()->user()->getViewer()->level_id;
         echo Engine_Api::_()->getDbtable('permissions', 'authorization')->getAllowed('messages', $id, 'editor');
         ?>' == 'plaintext' ) {
      if( !Browser.Engine.trident && !DetectMobileQuick() && !DetectIpad() ) {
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

       // scriptJquery('#messages_compose').on('submit', function(event) {
         //   if (scriptJquery('#guests').length) {
          //      if (scriptJquery('#guests').value == 4 && scriptJquery('#toValues').value == '')
       //             event.stop();
        //    }
       // });
    });

    var checkGuests = function() {
        scriptJquery('#guests-wrapper').getAllNext().css('display', 'none');
        scriptJquery('#siteeventmsg_form_popup').html('');
        scriptJquery('#siteeventmsg_form_popup').appendTo(scriptJquery('#submit-wrapper'), 'after');
        scriptJquery('#siteeventmsg_form_popup').addClass('seaocore_loading_image');
        scriptJquery('#siteeventmsg_form_popup').css('display', 'block');
        en4.core.request.send(scriptJquery.ajax({
            'url': '<?php echo $this->url(array('module' => 'siteevent', 'controller' => 'member', 'action' => 'get-member-count'), 'default', true) ?>',
            'dataType':'json',
            'data': {
                'format': 'json',
                event_id: '<?php echo $this->event->event_id; ?>',
                'occurrence_id': scriptJquery('#filter_occurrence_date') != null ? scriptJquery('#filter_occurrence_date').val() : 'all',
                'rsvp': scriptJquery('#guests').val(),
            },
            success: function(responseJSON, responseText) {
                scriptJquery('#siteeventmsg_form_popup').removeClass('seaocore_loading_image');
                if (!responseJSON.member_count) {
                    if (scriptJquery('#guests').val() == 3 && scriptJquery('#filter_occurrence_date-wrapper').length) {
                        scriptJquery('#filter_occurrence_date-wrapper').getAllNext().css('display', 'none');
                    }
                    else
                        scriptJquery('#guests-wrapper').getAllNext().css('display', 'none');

                    scriptJquery('#siteeventmsg_form_popup').html('<ul class="form-errors errors" id="guestlist_error"><li>' + '<?php echo Engine_Api::_()->siteevent()->isTicketBasedEvent() ? $this->translate('You do not have any member that match your search criteria.') : $this->translate('You do not have any guest that match your search criteria.'); ?>' + '</li></ul>');
                    scriptJquery('#siteeventmsg_form_popup').css('display', 'block');
                } else {
                    if (scriptJquery('#filter_occurrence_date-wrapper').length)
                        scriptJquery('#filter_occurrence_date-wrapper').getAllNext().css('display', 'block');
                    else
                        scriptJquery('#guests-wrapper').getAllNext().css('display', 'block');
                    if (scriptJquery('#guests').val() != 4) {
                        scriptJquery('#searchGuests-wrapper').css('display', 'none');
                        if(scriptJquery('#toValues-wrapper').length)
                          scriptJquery('#toValues-wrapper').css('display', 'none');
                    }
                }
            }

        }));
    }
</script>

<?php foreach ($this->composePartials as $partial): ?>
    <?php echo $this->partial($partial[0], $partial[1]) ?>
<?php endforeach; ?>

<div class="siteevent_form_popup" >
    <?php echo $this->form->render($this) ?>
    <div id="siteeventmsg_form_popup"></div>
</div>
